/*
 * 趕投胎：低延遲鼓聲 + 延遲測試
 * 在 Android 觸控事件一進來（UI 執行緒）就直接出聲，不等遊戲畫面那一幀，
 * 也不經過遊戲引擎的混音。遊戲照常收到觸控做判定和畫面。
 * GDScript 用 JavaClassWrapper.wrap("org.godotengine.godot.input.DrumFast") 呼叫。
 */
package org.godotengine.godot.input;

import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.AudioTimestamp;
import android.media.AudioTrack;
import android.media.MediaRecorder;
import android.os.Build;
import android.os.Process;
import android.os.SystemClock;
import android.view.MotionEvent;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Random;
import java.util.concurrent.ConcurrentLinkedQueue;

public class DrumFast {
	private static final int RATE = 48000;
	private static final int MAXC = 8;

	// 圓形按鈕：x, y, r（螢幕像素），kind 0=咚 1=噠；-1 表示沒用
	private static final float[] cx = new float[MAXC], cy = new float[MAXC], cr = new float[MAXC];
	private static final int[] ck = new int[MAXC];
	static { Arrays.fill(ck, -1); }

	private static volatile boolean enabled = false; // 快速出聲
	private static volatile boolean armed = false;   // 有圓形按鈕
	private static volatile float gain = 1.0f;
	private static final short[][] samples = new short[4][]; // c1 c2 e1 e2
	private static final Random rnd = new Random();
	private static int alt = 0;

	private static final ConcurrentLinkedQueue<int[]> pending = new ConcurrentLinkedQueue<>();
	private static Thread outThread;
	private static volatile boolean running = false;
	private static volatile int gen = 0;
	private static AudioTrack track;
	private static volatile String info = "";

	// 觸控紀錄（給遊戲和測試用）
	private static final long[] tapNs = new long[4096];
	private static final int[] tapKind = new int[4096];
	private static volatile int tapCount = 0;

	// ---------- 給 GDScript ----------
	public static boolean ping() { return true; }

	public static void setSample(int idx, byte[] pcm16le) {
		if (idx < 0 || idx > 3 || pcm16le == null) return;
		short[] s = new short[pcm16le.length / 2];
		for (int i = 0; i < s.length; i++) s[i] = (short) ((pcm16le[2 * i] & 0xff) | (pcm16le[2 * i + 1] << 8));
		samples[idx] = s;
	}

	public static void setCircle(int i, double x, double y, double r, int kind) {
		if (i < 0 || i >= MAXC) return;
		cx[i] = (float) x; cy[i] = (float) y; cr[i] = (float) r; ck[i] = kind;
		updateArmed();
	}

	public static void clearCircles() {
		Arrays.fill(ck, -1);
		updateArmed();
	}

	private static void updateArmed() {
		boolean a = false;
		for (int k : ck) if (k >= 0) a = true;
		armed = a;
	}

	public static void setGain(double g) { gain = (float) Math.max(0, Math.min(2, g)); }

	public static void setEnabled(boolean on) {
		enabled = on;
		if (on) startOut();
	}

	public static boolean isEnabled() { return enabled; }

	public static String getInfo() { return info; }

	public static void play(int kind) { trigger(kind); }

	public static int getTapCount() { return tapCount; }

	// ---------- 觸控掛鉤（GodotInputHandler.onTouchEvent 最前面呼叫） ----------
	public static void onTouch(MotionEvent ev) {
		if (!armed) return;
		int am = ev.getActionMasked();
		if (am != MotionEvent.ACTION_DOWN && am != MotionEvent.ACTION_POINTER_DOWN) return;
		int pi = ev.getActionIndex();
		float x = ev.getX(pi), y = ev.getY(pi);
		for (int i = 0; i < MAXC; i++) {
			if (ck[i] < 0) continue;
			float dx = x - cx[i], dy = y - cy[i];
			if (dx * dx + dy * dy <= cr[i] * cr[i]) {
				long t = eventNanos(ev);
				int n = tapCount;
				tapNs[n % tapNs.length] = t;
				tapKind[n % tapNs.length] = ck[i];
				tapCount = n + 1;
				if (enabled) trigger(ck[i]);
				return;
			}
		}
	}

	private static long eventNanos(MotionEvent ev) {
		if (Build.VERSION.SDK_INT >= 34) {
			try { return ev.getEventTimeNanos(); } catch (Throwable ignored) {}
		}
		return ev.getEventTime() * 1000000L;
	}

	private static void trigger(int kind) {
		alt ^= 1;
		int idx = (kind == 0 ? 0 : 2) + alt;
		if (samples[idx] == null) idx = (kind == 0 ? 0 : 2);
		if (samples[idx] == null) return;
		float g = gain * (kind == 0 ? 1.0f : 0.85f) * (0.92f + 0.08f * rnd.nextFloat());
		pending.add(new int[] { idx, 0, Float.floatToIntBits(g) });
	}

	// ---------- 低延遲輸出 ----------
	private static synchronized void startOut() {
		if (running) return;
		running = true;
		final int g = ++gen;
		outThread = new Thread(() -> outLoop(g), "DrumFastOut");
		outThread.start();
	}

	public static synchronized void stopOut() {
		running = false;
		gen++;
		enabled = false;
	}

	private static void outLoop(int myGen) {
		Process.setThreadPriority(Process.THREAD_PRIORITY_URGENT_AUDIO);
		AudioTrack t = null;
		try {
			int minB = AudioTrack.getMinBufferSize(RATE, AudioFormat.CHANNEL_OUT_STEREO, AudioFormat.ENCODING_PCM_16BIT);
			AudioTrack.Builder b = new AudioTrack.Builder()
					.setAudioAttributes(new AudioAttributes.Builder()
							.setUsage(AudioAttributes.USAGE_GAME)
							.setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build())
					.setAudioFormat(new AudioFormat.Builder()
							.setEncoding(AudioFormat.ENCODING_PCM_16BIT)
							.setSampleRate(RATE)
							.setChannelMask(AudioFormat.CHANNEL_OUT_STEREO).build())
					.setTransferMode(AudioTrack.MODE_STREAM)
					.setBufferSizeInBytes(minB);
			if (Build.VERSION.SDK_INT >= 26) b.setPerformanceMode(AudioTrack.PERFORMANCE_MODE_LOW_LATENCY);
			t = b.build();
			track = t;
			int burst = 96;
			if (Build.VERSION.SDK_INT >= 26) {
				// 把緩衝縮到最小能用的大小
				int cap = t.getBufferCapacityInFrames();
				int want = Math.max(burst * 2, 192);
				t.setBufferSizeInFrames(Math.min(cap, want));
			}
			info = "fast rate=" + t.getSampleRate() + " buf=" + (Build.VERSION.SDK_INT >= 24 ? t.getBufferSizeInFrames() : -1)
					+ " min=" + minB / 4 + (Build.VERSION.SDK_INT >= 26 ? " perf=" + t.getPerformanceMode() : "");
			t.play();
			short[] out = new short[burst * 2];
			float[] mix = new float[burst];
			ArrayList<int[]> voices = new ArrayList<>();
			while (running && myGen == gen) {
				int[] v;
				while ((v = pending.poll()) != null) {
					voices.add(v);
					if (voices.size() > 8) voices.remove(0);
				}
				Arrays.fill(mix, 0f);
				for (int vi = voices.size() - 1; vi >= 0; vi--) {
					int[] vo = voices.get(vi);
					short[] s = samples[vo[0]];
					float g = Float.intBitsToFloat(vo[2]) * gain;
					int p = vo[1];
					int n = Math.min(burst, s.length - p);
					for (int i = 0; i < n; i++) mix[i] += s[p + i] * g;
					vo[1] = p + n;
					if (vo[1] >= s.length) voices.remove(vi);
				}
				for (int i = 0; i < burst; i++) {
					float m = mix[i];
					if (m > 32767f || m < -32767f) m = (float) (32767.0 * Math.tanh(m / 32767.0));
					short sv = (short) m;
					out[2 * i] = sv;
					out[2 * i + 1] = sv;
				}
				t.write(out, 0, out.length); // 阻塞寫：緩衝很小，所以延遲很短
			}
		} catch (Throwable e) {
			info = "fast error " + e;
			enabled = false;
		} finally {
			if (t != null) { try { t.stop(); } catch (Throwable ignored) {} t.release(); }
			synchronized (DrumFast.class) {
				if (myGen == gen) { running = false; track = null; }
			}
		}
	}

	// ---------- 延遲測試：用麥克風聽鼓聲，對照觸控時間 ----------
	private static Thread recThread;
	private static volatile boolean recording = false;
	private static short[] recBuf;
	private static volatile int recFrames = 0;
	private static long tsFrame = -1, tsNanos = 0;
	private static int testStartTap = 0;
	private static volatile String recInfo = "";

	public static boolean startTest() {
		if (recording) return true;
		recBuf = new short[RATE * 40];
		recFrames = 0;
		tsFrame = -1;
		testStartTap = tapCount;
		recording = true;
		recThread = new Thread(DrumFast::recLoop, "DrumFastRec");
		recThread.start();
		return true;
	}

	private static void recLoop() {
		Process.setThreadPriority(Process.THREAD_PRIORITY_URGENT_AUDIO);
		AudioRecord r = null;
		try {
			int src = MediaRecorder.AudioSource.UNPROCESSED;
			int minB = AudioRecord.getMinBufferSize(RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
			try {
				r = new AudioRecord(src, RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, Math.max(minB, 4096));
				if (r.getState() != AudioRecord.STATE_INITIALIZED) { r.release(); r = null; }
			} catch (Throwable e) { r = null; }
			if (r == null) {
				src = MediaRecorder.AudioSource.MIC;
				r = new AudioRecord(src, RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, Math.max(minB, 4096));
			}
			if (r.getState() != AudioRecord.STATE_INITIALIZED) { recInfo = "mic init fail"; return; }
			r.startRecording();
			short[] tmp = new short[480];
			AudioTimestamp ts = new AudioTimestamp();
			recInfo = "mic src=" + src;
			while (recording) {
				int n = r.read(tmp, 0, tmp.length);
				if (n <= 0) continue;
				int f = recFrames;
				int m = Math.min(n, recBuf.length - f);
				if (m > 0) System.arraycopy(tmp, 0, recBuf, f, m);
				recFrames = f + n;
				if (Build.VERSION.SDK_INT >= 24 && r.getTimestamp(ts, AudioTimestamp.TIMEBASE_MONOTONIC) == AudioRecord.SUCCESS) {
					tsFrame = ts.framePosition; tsNanos = ts.nanoTime;
				} else if (tsFrame < 0) {
					// 沒有硬體時間戳：用讀到的時間估（會偏大一點）
					tsFrame = recFrames; tsNanos = System.nanoTime(); recInfo = "mic src=" + src + " noTS";
				}
				if (recFrames >= recBuf.length) break;
			}
		} catch (Throwable e) {
			recInfo = "mic error " + e;
		} finally {
			if (r != null) { try { r.stop(); } catch (Throwable ignored) {} r.release(); }
			recording = false;
		}
	}

	/** 停止錄音並分析。回傳 "ok|資訊|延遲1,延遲2,..."（毫秒，-1 表示找不到） */
	public static String stopTest() {
		recording = false;
		try { if (recThread != null) recThread.join(1000); } catch (InterruptedException ignored) {}
		int frames = Math.min(recFrames, recBuf == null ? 0 : recBuf.length);
		StringBuilder sb = new StringBuilder();
		sb.append("ok|").append(recInfo).append(" frames=").append(frames).append(" ").append(info).append("|");
		if (frames <= 0 || tsFrame < 0) return sb.toString();
		// 1 毫秒能量包絡
		int win = RATE / 1000;
		int nb = frames / win;
		float[] env = new float[nb];
		for (int b = 0; b < nb; b++) {
			float m = 0;
			for (int i = b * win; i < (b + 1) * win; i++) { float a = Math.abs(recBuf[i]); if (a > m) m = a; }
			env[b] = m;
		}
		int end = tapCount;
		boolean first = true;
		for (int k = testStartTap; k < end; k++) {
			long t = tapNs[k % tapNs.length];
			double fr = tsFrame + (t - tsNanos) * (RATE / 1e9);
			int b0 = (int) Math.floor(fr / win);
			if (b0 < 30 || b0 + 400 >= nb) { sb.append(first ? "" : ",").append(-1); first = false; continue; }
			// 觸控前 25ms 的底噪，觸控後 400ms 內的最大值
			float floor = 0;
			for (int b = b0 - 25; b < b0 - 2; b++) floor = Math.max(floor, env[b]);
			float peak = 0;
			for (int b = b0 - 5; b < b0 + 400; b++) peak = Math.max(peak, env[b]);
			float thr = Math.max(floor * 2.5f, peak * 0.3f);
			int on = -1;
			for (int b = b0 - 5; b < b0 + 400; b++) if (env[b] >= thr) { on = b; break; }
			double ms = on < 0 || peak < 1500 ? -1 : (on - fr / win);
			sb.append(first ? "" : ",").append(Math.round(ms));
			first = false;
		}
		return sb.toString();
	}
}
