;; extends

; f"..."  r'...'  rb"..."
((string_start) @string.prefix
  (#lua-match? @string.prefix "^%a+[\"']$")
  (#offset! @string.prefix 0 0 0 -1)
  (#set! priority 130))

; f"""..."""
((string_start) @string.prefix
  (#lua-match? @string.prefix "^%a+[\"'][\"'][\"']$")
  (#offset! @string.prefix 0 0 0 -3)
  (#set! priority 130))
