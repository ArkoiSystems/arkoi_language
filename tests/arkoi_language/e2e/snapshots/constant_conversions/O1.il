fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] widened_sign, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] widened_unsigned, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] narrowed, 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] written, 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.4 @s32 = phi [ L12: $01.0, L2: $01.5, L5: $01.3, L8: $01.2, L11: $01.1 ]
  ret $01.4
L11:
  $17.0 @s32 = call[arkoi] written, 0
  $01.1 @s32 = $17.0
  goto L1
L8:
  $13.0 @s32 = call[arkoi] narrowed, 0
  $01.2 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] widened_unsigned, 0
  $01.3 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] widened_sign, 0
  $01.5 @s32 = $05.0
  goto L1

fun[arkoi] widened_sign() @s32:
L14:
  $15.0 @bool = neq @s16 -1, -1
  if $15.0 then L16 else L17
L17:
  goto L18
L18:
  $19.0 @bool = neq @s32 -1, -1
  if $19.0 then L19 else L20
L20:
  goto L21
L21:
  $23.0 @bool = neq @s64 -1, -1
  if $23.0 then L22 else L23
L23:
  goto L24
L24:
  $27.0 @bool = goe @s64 -1, 0
  if $27.0 then L25 else L26
L26:
  goto L27
L27:
  $34.0 @bool = neq @f64 -1, -1
  if $34.0 then L28 else L29
L29:
  $01.0 @s32 = 0
  goto L15
L15:
  $01.5 @s32 = phi [ L29: $01.0, L16: $01.6, L19: $01.4, L22: $01.3, L25: $01.2, L28: $01.1 ]
  ret $01.5
L28:
  $01.1 @s32 = 5
  goto L15
L25:
  $01.2 @s32 = 4
  goto L15
L22:
  $01.3 @s32 = 3
  goto L15
L19:
  $01.4 @s32 = 2
  goto L15
L16:
  $01.6 @s32 = 1
  goto L15

fun[arkoi] widened_unsigned() @s32:
L31:
  $09.0 @bool = neq @s32 200, 200
  if $09.0 then L33 else L34
L34:
  goto L35
L35:
  $18.0 @bool = neq @u64 4000000000, 4000000000
  if $18.0 then L36 else L37
L37:
  goto L38
L38:
  $24.0 @bool = lth @s32 2000000000, 0
  if $24.0 then L39 else L40
L40:
  $28.0 @bool = neq @u64 2000000000, 2000000000
  if $28.0 then L41 else L42
L42:
  $01.0 @s32 = 0
  goto L32
L32:
  $01.3 @s32 = phi [ L42: $01.0, L33: $01.4, L36: $01.2, L41: $01.1 ]
  ret $01.3
L41:
  $01.1 @s32 = 8
  goto L32
L39:
  stop "The value doesn't fit into @u64"
L36:
  $01.2 @s32 = 7
  goto L32
L33:
  $01.4 @s32 = 6
  goto L32

fun[arkoi] narrowed() @s32:
L44:
  $06.0 @bool = lth @s32 200, 0
  if $06.0 then L46 else L47
L47:
  $07.0 @bool = gth @s32 200, 255
  if $07.0 then L46 else L48
L48:
  $11.0 @bool = neq @u8 200, 200
  if $11.0 then L49 else L50
L50:
  goto L51
L51:
  $17.0 @bool = lth @s32 -56, -128
  if $17.0 then L52 else L53
L53:
  $18.0 @bool = gth @s32 -56, 127
  if $18.0 then L52 else L54
L54:
  $25.0 @bool = neq @s64 -56, -56
  if $25.0 then L55 else L56
L56:
  $01.0 @s32 = 0
  goto L45
L45:
  $01.2 @s32 = phi [ L56: $01.0, L49: $01.3, L55: $01.1 ]
  ret $01.2
L55:
  $01.1 @s32 = 10
  goto L45
L52:
  stop "The value doesn't fit into @s8"
L49:
  $01.3 @s32 = 9
  goto L45
L46:
  stop "The value doesn't fit into @u8"

fun[arkoi] written() @s32:
L58:
  $05.0 @bool = lth @f64 2.9, 2147483648
  if $05.0 then L64 else L63
L63:
  stop "The value doesn't fit into @s32"
L64:
  $06.0 @bool = gth @f64 2.9, -2147483649
  if $06.0 then L65 else L63
L65:
  $09.0 @bool = neq @s32 2, 2
  if $09.0 then L60 else L61
L61:
  goto L62
L62:
  $14.0 @bool = lth @s32 200, 0
  if $14.0 then L69 else L70
L70:
  $15.0 @bool = gth @s32 200, 255
  if $15.0 then L69 else L71
L71:
  $18.0 @bool = neq @u8 200, 200
  if $18.0 then L66 else L67
L67:
  goto L68
L68:
  $21.0 @bool = lth @s32 200, 0
  if $21.0 then L75 else L76
L76:
  $22.0 @bool = gth @s32 200, 255
  if $22.0 then L75 else L77
L77:
  $26.0 @s32 = add @s32 200, 1
  $27.0 @bool = status overflow $26.0
  if $27.0 then L78 else L79
L79:
  $29.0 @bool = neq @s32 $26.0, 201
  if $29.0 then L72 else L73
L73:
  goto L74
L74:
  $32.0 @bool = lth @f64 2.9, 2147483648
  if $32.0 then L84 else L83
L83:
  stop "The value doesn't fit into @s32"
L84:
  $33.0 @bool = gth @f64 2.9, -2147483649
  if $33.0 then L85 else L83
L85:
  $37.0 @f64 = div @f64 2, 4
  $39.0 @bool = neq @f64 $37.0, 0.5
  if $39.0 then L80 else L81
L81:
  $01.0 @s32 = 0
  goto L59
L59:
  $01.4 @s32 = phi [ L81: $01.0, L60: $01.5, L66: $01.3, L72: $01.2, L80: $01.1 ]
  ret $01.4
L80:
  $01.1 @s32 = 14
  goto L59
L72:
  $01.2 @s32 = 13
  goto L59
L78:
  stop "The sum doesn't fit into @s32"
L75:
  stop "The value doesn't fit into @u8"
L66:
  $01.3 @s32 = 12
  goto L59
L69:
  stop "The value doesn't fit into @u8"
L60:
  $01.5 @s32 = 11
  goto L59

