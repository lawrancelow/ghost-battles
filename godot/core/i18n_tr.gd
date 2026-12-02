# [i18n] 掛喺 TranslationServer 嘅「翻譯」：Label／Button／RichTextLabel 等 Control 顯示文字時自動經呢度
# 只喺外語／偽語言模式先裝（DB._tr_install）；繁中、粵語唔裝，行為不變。查表全部由 DB.tx() 做（完整句）。
extends Translation

func _get_message(src_message: StringName, _context: StringName) -> StringName:
	var s := String(src_message)
	var r: String = DB.tx(s)
	return StringName(r)

func _get_plural_message(src_message: StringName, _src_plural_message: StringName, _n: int, _context: StringName) -> StringName:
	return StringName(DB.tx(String(src_message)))
