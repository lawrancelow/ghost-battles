# 《趕投胎》手機版熱更新

這個分支只放《趕投胎》Android 版的更新檔，遊戲開啟時會讀取 `version.json`：

- `apk_code`：目前最新 APK 的版本號。比手機上的 APK 新，遊戲會提示下載新 APK（`apk_url`）。
- `patch`、`patch_url`、`patch_md5`：熱更新包。編號比手機上已裝的新，就在背景下載，核對 md5 後下次開啟遊戲時套用。
