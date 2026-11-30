# [i18n] 掛喺 TranslationServer：Label／Button／RichTextLabel 等節點設文字時 Godot 會自動經呢度（auto_translate）
# 只喺外語／偽語言模式先掛（DB._ts_apply）；粵語、繁中唔掛，行為零改動
extends Translation

func _get_message(src_message: StringName, _context: StringName) -> StringName:
	var s := String(src_message)
	var r: String = DB.tr_ui(s)
	return StringName(r)
