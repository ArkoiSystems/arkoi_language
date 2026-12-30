fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] widened_sign, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] widened_unsigned, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] narrowed, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] written, 0
  $15.0 @s32 = 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  $18.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.4 @s32 = phi [ L12: $01.0, L2: $01.5, L5: $01.3, L8: $01.2, L11: $01.1 ]
  $19.0 @s32 = $01.4
  ret $19.0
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
  $03.0 @s8 = -1
  $02.0 @s8 = -1
  $05.0 @s8 = -1
  $06.0 @s16 = cast @s8 -1
  $04.0 @s16 = $06.0
  $08.0 @s16 = $04.0
  $09.0 @s32 = cast @s16 $08.0
  $07.0 @s32 = $09.0
  $11.0 @s32 = $07.0
  $12.0 @s64 = cast @s32 $11.0
  $10.0 @s64 = $12.0
  $13.0 @s16 = $04.0
  $14.0 @s16 = -1
  $15.0 @bool = neq @s16 $13.0, -1
  if $15.0 then L16 else L17
L17:
  goto L18
L18:
  $17.0 @s32 = $07.0
  $18.0 @s32 = -1
  $19.0 @bool = neq @s32 $17.0, -1
  if $19.0 then L19 else L20
L20:
  goto L21
L21:
  $21.0 @s64 = $10.0
  $22.0 @s64 = -1
  $23.0 @bool = neq @s64 $21.0, -1
  if $23.0 then L22 else L23
L23:
  goto L24
L24:
  $25.0 @s64 = $10.0
  $26.0 @s64 = 0
  $27.0 @bool = goe @s64 $25.0, 0
  if $27.0 then L25 else L26
L26:
  goto L27
L27:
  $30.0 @s32 = $07.0
  $31.0 @f64 = cast @s32 $30.0
  $29.0 @f64 = $31.0
  $32.0 @f64 = $29.0
  $33.0 @f64 = -1
  $34.0 @bool = neq @f64 $32.0, -1
  if $34.0 then L28 else L29
L29:
  $36.0 @s32 = 0
  $01.0 @s32 = 0
  goto L15
L15:
  $01.5 @s32 = phi [ L29: $01.0, L16: $01.6, L19: $01.4, L22: $01.3, L25: $01.2, L28: $01.1 ]
  $37.0 @s32 = $01.5
  ret $37.0
L28:
  $35.0 @s32 = 5
  $01.1 @s32 = 5
  goto L15
L25:
  $28.0 @s32 = 4
  $01.2 @s32 = 4
  goto L15
L22:
  $24.0 @s32 = 3
  $01.3 @s32 = 3
  goto L15
L19:
  $20.0 @s32 = 2
  $01.4 @s32 = 2
  goto L15
L16:
  $16.0 @s32 = 1
  $01.6 @s32 = 1
  goto L15

fun[arkoi] widened_unsigned() @s32:
L31:
  $03.0 @u8 = 200
  $02.0 @u8 = 200
  $05.0 @u8 = 200
  $06.0 @s32 = cast @u8 200
  $04.0 @s32 = $06.0
  $07.0 @s32 = $04.0
  $08.0 @s32 = 200
  $09.0 @bool = neq @s32 $07.0, 200
  if $09.0 then L33 else L34
L34:
  goto L35
L35:
  $12.0 @u32 = 4000000000
  $11.0 @u32 = 4000000000
  $14.0 @u32 = 4000000000
  $15.0 @u64 = cast @u32 4000000000
  $13.0 @u64 = $15.0
  $16.0 @u64 = $13.0
  $17.0 @u64 = 4000000000
  $18.0 @bool = neq @u64 $16.0, 4000000000
  if $18.0 then L36 else L37
L37:
  goto L38
L38:
  $21.0 @s32 = 2000000000
  $20.0 @s32 = 2000000000
  $23.0 @s32 = 2000000000
  $24.0 @bool = lth @s32 2000000000, 0
  if $24.0 then L39 else L40
L40:
  $25.0 @u64 = cast @s32 2000000000
  $22.0 @u64 = $25.0
  $26.0 @u64 = $22.0
  $27.0 @u64 = 2000000000
  $28.0 @bool = neq @u64 $26.0, 2000000000
  if $28.0 then L41 else L42
L42:
  $30.0 @s32 = 0
  $01.0 @s32 = 0
  goto L32
L32:
  $01.3 @s32 = phi [ L42: $01.0, L33: $01.4, L36: $01.2, L41: $01.1 ]
  $31.0 @s32 = $01.3
  ret $31.0
L41:
  $29.0 @s32 = 8
  $01.1 @s32 = 8
  goto L32
L39:
  stop "The value doesn't fit into @u64"
L36:
  $19.0 @s32 = 7
  $01.2 @s32 = 7
  goto L32
L33:
  $10.0 @s32 = 6
  $01.4 @s32 = 6
  goto L32

fun[arkoi] narrowed() @s32:
L44:
  $03.0 @s32 = 200
  $02.0 @s32 = 200
  $05.0 @s32 = 200
  $06.0 @bool = lth @s32 200, 0
  if $06.0 then L46 else L47
L47:
  $07.0 @bool = gth @s32 200, 255
  if $07.0 then L46 else L48
L48:
  $08.0 @u8 = cast @s32 200
  $04.0 @u8 = $08.0
  $09.0 @u8 = $04.0
  $10.0 @u8 = 200
  $11.0 @bool = neq @u8 $09.0, 200
  if $11.0 then L49 else L50
L50:
  goto L51
L51:
  $14.0 @s32 = -56
  $13.0 @s32 = -56
  $16.0 @s32 = -56
  $17.0 @bool = lth @s32 -56, -128
  if $17.0 then L52 else L53
L53:
  $18.0 @bool = gth @s32 -56, 127
  if $18.0 then L52 else L54
L54:
  $19.0 @s8 = cast @s32 -56
  $15.0 @s8 = $19.0
  $21.0 @s8 = $15.0
  $22.0 @s64 = cast @s8 $21.0
  $20.0 @s64 = $22.0
  $23.0 @s64 = $20.0
  $24.0 @s64 = -56
  $25.0 @bool = neq @s64 $23.0, -56
  if $25.0 then L55 else L56
L56:
  $27.0 @s32 = 0
  $01.0 @s32 = 0
  goto L45
L45:
  $01.2 @s32 = phi [ L56: $01.0, L49: $01.3, L55: $01.1 ]
  $28.0 @s32 = $01.2
  ret $28.0
L55:
  $26.0 @s32 = 10
  $01.1 @s32 = 10
  goto L45
L52:
  stop "The value doesn't fit into @s8"
L49:
  $12.0 @s32 = 9
  $01.3 @s32 = 9
  goto L45
L46:
  stop "The value doesn't fit into @u8"

fun[arkoi] written() @s32:
L58:
  $03.0 @f64 = 2.9
  $02.0 @f64 = 2.9
  $04.0 @f64 = 2.9
  $05.0 @bool = lth @f64 2.9, 2147483648
  if $05.0 then L64 else L63
L63:
  stop "The value doesn't fit into @s32"
L64:
  $06.0 @bool = gth @f64 2.9, -2147483649
  if $06.0 then L65 else L63
L65:
  $07.0 @s32 = cast @f64 2.9
  $08.0 @s32 = 2
  $09.0 @bool = neq @s32 $07.0, 2
  if $09.0 then L60 else L61
L61:
  goto L62
L62:
  $12.0 @s32 = 200
  $11.0 @s32 = 200
  $13.0 @s32 = 200
  $14.0 @bool = lth @s32 200, 0
  if $14.0 then L69 else L70
L70:
  $15.0 @bool = gth @s32 200, 255
  if $15.0 then L69 else L71
L71:
  $16.0 @u8 = cast @s32 200
  $17.0 @u8 = 200
  $18.0 @bool = neq @u8 $16.0, 200
  if $18.0 then L66 else L67
L67:
  goto L68
L68:
  $20.0 @s32 = 200
  $21.0 @bool = lth @s32 200, 0
  if $21.0 then L75 else L76
L76:
  $22.0 @bool = gth @s32 200, 255
  if $22.0 then L75 else L77
L77:
  $23.0 @u8 = cast @s32 200
  $24.0 @s32 = cast @u8 $23.0
  $25.0 @s32 = 1
  $26.0 @s32 = add @s32 $24.0, 1
  $27.0 @bool = status overflow $26.0
  if $27.0 then L78 else L79
L79:
  $28.0 @s32 = 201
  $29.0 @bool = neq @s32 $26.0, 201
  if $29.0 then L72 else L73
L73:
  goto L74
L74:
  $31.0 @f64 = 2.9
  $32.0 @bool = lth @f64 2.9, 2147483648
  if $32.0 then L84 else L83
L83:
  stop "The value doesn't fit into @s32"
L84:
  $33.0 @bool = gth @f64 2.9, -2147483649
  if $33.0 then L85 else L83
L85:
  $34.0 @s32 = cast @f64 2.9
  $35.0 @f64 = cast @s32 $34.0
  $36.0 @f64 = 4
  $37.0 @f64 = div @f64 $35.0, 4
  $38.0 @f64 = 0.5
  $39.0 @bool = neq @f64 $37.0, 0.5
  if $39.0 then L80 else L81
L81:
  $41.0 @s32 = 0
  $01.0 @s32 = 0
  goto L59
L59:
  $01.4 @s32 = phi [ L81: $01.0, L60: $01.5, L66: $01.3, L72: $01.2, L80: $01.1 ]
  $42.0 @s32 = $01.4
  ret $42.0
L80:
  $40.0 @s32 = 14
  $01.1 @s32 = 14
  goto L59
L72:
  $30.0 @s32 = 13
  $01.2 @s32 = 13
  goto L59
L78:
  stop "The sum doesn't fit into @s32"
L75:
  stop "The value doesn't fit into @u8"
L66:
  $19.0 @s32 = 12
  $01.3 @s32 = 12
  goto L59
L69:
  stop "The value doesn't fit into @u8"
L60:
  $10.0 @s32 = 11
  $01.5 @s32 = 11
  goto L59

