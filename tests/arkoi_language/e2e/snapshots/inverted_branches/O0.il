fun[c] main() @s32:
L0:
  $02.0 @f64 = 1
  $03.0 @f64 = 1
  $04.0 @bool = 1
  arg @f64 1
  arg @f64 1
  arg @bool 1
  $08.0 @s32 = call[arkoi] both_equal, 3
  $09.0 @s32 = 1
  $10.0 @bool = neq @s32 $08.0, 1
  if $10.0 then L2 else L4
L4:
  $12.0 @f64 = 1
  $13.0 @f64 = 2
  $14.0 @bool = 1
  arg @f64 1
  arg @f64 2
  arg @bool 1
  $18.0 @s32 = call[arkoi] both_equal, 3
  $19.0 @s32 = 0
  $20.0 @bool = neq @s32 $18.0, 0
  if $20.0 then L5 else L7
L7:
  $22.0 @f64 = 0
  arg @f64 0
  $24.0 @f64 = call[arkoi] nan_f64, 1
  $25.0 @f64 = 0
  arg @f64 0
  $27.0 @f64 = call[arkoi] nan_f64, 1
  $28.0 @bool = 1
  arg @f64 $24.0
  arg @f64 $27.0
  arg @bool 1
  $32.0 @s32 = call[arkoi] both_equal, 3
  $33.0 @s32 = 0
  $34.0 @bool = neq @s32 $32.0, 0
  if $34.0 then L8 else L10
L10:
  $36.0 @f64 = 1
  $37.0 @f64 = 1
  $38.0 @bool = 1
  arg @f64 1
  arg @f64 1
  arg @bool 1
  $42.0 @s32 = call[arkoi] both_unequal, 3
  $43.0 @s32 = 0
  $44.0 @bool = neq @s32 $42.0, 0
  if $44.0 then L11 else L13
L13:
  $46.0 @f64 = 1
  $47.0 @f64 = 2
  $48.0 @bool = 1
  arg @f64 1
  arg @f64 2
  arg @bool 1
  $52.0 @s32 = call[arkoi] both_unequal, 3
  $53.0 @s32 = 1
  $54.0 @bool = neq @s32 $52.0, 1
  if $54.0 then L14 else L16
L16:
  $56.0 @f64 = 0
  arg @f64 0
  $58.0 @f64 = call[arkoi] nan_f64, 1
  $59.0 @f64 = 0
  arg @f64 0
  $61.0 @f64 = call[arkoi] nan_f64, 1
  $62.0 @bool = 1
  arg @f64 $58.0
  arg @f64 $61.0
  arg @bool 1
  $66.0 @s32 = call[arkoi] both_unequal, 3
  $67.0 @s32 = 1
  $68.0 @bool = neq @s32 $66.0, 1
  if $68.0 then L17 else L19
L19:
  $70.0 @f64 = 2
  $71.0 @f64 = 1
  $72.0 @bool = 1
  arg @f64 2
  arg @f64 1
  arg @bool 1
  $76.0 @s32 = call[arkoi] both_greater, 3
  $77.0 @s32 = 1
  $78.0 @bool = neq @s32 $76.0, 1
  if $78.0 then L20 else L22
L22:
  $80.0 @f64 = 1
  $81.0 @f64 = 1
  $82.0 @bool = 1
  arg @f64 1
  arg @f64 1
  arg @bool 1
  $86.0 @s32 = call[arkoi] both_greater, 3
  $87.0 @s32 = 0
  $88.0 @bool = neq @s32 $86.0, 0
  if $88.0 then L23 else L25
L25:
  $90.0 @f64 = 0
  arg @f64 0
  $92.0 @f64 = call[arkoi] nan_f64, 1
  $93.0 @f64 = 1
  $94.0 @bool = 1
  arg @f64 $92.0
  arg @f64 1
  arg @bool 1
  $98.0 @s32 = call[arkoi] both_greater, 3
  $99.0 @s32 = 0
  $100.0 @bool = neq @s32 $98.0, 0
  if $100.0 then L26 else L28
L28:
  $102.0 @s32 = 1
  $103.0 @s32 = 2
  $104.0 @bool = 1
  arg @s32 1
  arg @s32 2
  arg @bool 1
  $108.0 @s32 = call[arkoi] both_less, 3
  $109.0 @s32 = 1
  $110.0 @bool = neq @s32 $108.0, 1
  if $110.0 then L29 else L31
L31:
  $112.0 @s32 = 2
  $113.0 @s32 = 2
  $114.0 @bool = 1
  arg @s32 2
  arg @s32 2
  arg @bool 1
  $118.0 @s32 = call[arkoi] both_less, 3
  $119.0 @s32 = 0
  $120.0 @bool = neq @s32 $118.0, 0
  if $120.0 then L32 else L34
L34:
  $122.0 @s32 = 1
  $123.0 @s32 = 2
  $124.0 @bool = 0
  arg @s32 1
  arg @s32 2
  arg @bool 0
  $128.0 @s32 = call[arkoi] both_less, 3
  $129.0 @s32 = 0
  $130.0 @bool = neq @s32 $128.0, 0
  if $130.0 then L35 else L37
L37:
  $132.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.12 @s32 = phi [ L8: $01.10, L14: $01.8, L11: $01.9, L17: $01.7, L20: $01.6, L2: $01.13, L26: $01.4, L5: $01.11, L23: $01.5, L29: $01.3, L32: $01.2, L35: $01.1, L37: $01.0 ]
  $133.0 @s32 = $01.12
  ret $133.0
L35:
  $131.0 @s32 = 12
  $01.1 @s32 = 12
  goto L1
L32:
  $121.0 @s32 = 11
  $01.2 @s32 = 11
  goto L1
L29:
  $111.0 @s32 = 10
  $01.3 @s32 = 10
  goto L1
L26:
  $101.0 @s32 = 9
  $01.4 @s32 = 9
  goto L1
L23:
  $89.0 @s32 = 8
  $01.5 @s32 = 8
  goto L1
L20:
  $79.0 @s32 = 7
  $01.6 @s32 = 7
  goto L1
L17:
  $69.0 @s32 = 6
  $01.7 @s32 = 6
  goto L1
L14:
  $55.0 @s32 = 5
  $01.8 @s32 = 5
  goto L1
L11:
  $45.0 @s32 = 4
  $01.9 @s32 = 4
  goto L1
L8:
  $35.0 @s32 = 3
  $01.10 @s32 = 3
  goto L1
L5:
  $21.0 @s32 = 2
  $01.11 @s32 = 2
  goto L1
L2:
  $11.0 @s32 = 1
  $01.13 @s32 = 1
  goto L1

fun[arkoi] nan_f64($zero.0 @f64) @f64:
L38:
  $02.0 @f64 = $zero.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = div @f64 $03.0, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] both_equal($a.0 @f64, $b.0 @f64, $c.0 @bool) @s32:
L40:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @bool = $c.0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  $07.0 @bool = 0
  $08.0 @bool = $04.0
  if $08.0 then L46 else L47
L47:
  $07.1 @bool = phi [ L45: $07.2, L46: $07.0, L40: $07.0 ]
  $12.0 @bool = $07.1
  if $12.0 then L42 else L43
L43:
  goto L44
L44:
  $05.1 @s32 = phi [ L42: $05.2, L43: $05.0 ]
  $14.0 @s32 = $05.1
  $01.0 @s32 = $14.0
  $15.0 @s32 = $01.0
  ret $15.0
L42:
  $13.0 @s32 = 1
  $05.2 @s32 = 1
  goto L44
L46:
  $09.0 @f64 = $02.0
  $10.0 @f64 = $03.0
  $11.0 @bool = equ @f64 $09.0, $10.0
  if $11.0 then L45 else L47
L45:
  $07.2 @bool = 1
  goto L47

fun[arkoi] both_unequal($a.0 @f64, $b.0 @f64, $c.0 @bool) @s32:
L48:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @bool = $c.0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  $07.0 @bool = 0
  $08.0 @bool = $04.0
  if $08.0 then L54 else L55
L55:
  $07.1 @bool = phi [ L53: $07.2, L54: $07.0, L48: $07.0 ]
  $12.0 @bool = $07.1
  if $12.0 then L50 else L51
L51:
  goto L52
L52:
  $05.1 @s32 = phi [ L50: $05.2, L51: $05.0 ]
  $14.0 @s32 = $05.1
  $01.0 @s32 = $14.0
  $15.0 @s32 = $01.0
  ret $15.0
L50:
  $13.0 @s32 = 1
  $05.2 @s32 = 1
  goto L52
L54:
  $09.0 @f64 = $02.0
  $10.0 @f64 = $03.0
  $11.0 @bool = neq @f64 $09.0, $10.0
  if $11.0 then L53 else L55
L53:
  $07.2 @bool = 1
  goto L55

fun[arkoi] both_greater($a.0 @f64, $b.0 @f64, $c.0 @bool) @s32:
L56:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @bool = $c.0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  $07.0 @bool = 0
  $08.0 @bool = $04.0
  if $08.0 then L62 else L63
L63:
  $07.1 @bool = phi [ L61: $07.2, L62: $07.0, L56: $07.0 ]
  $12.0 @bool = $07.1
  if $12.0 then L58 else L59
L59:
  goto L60
L60:
  $05.1 @s32 = phi [ L58: $05.2, L59: $05.0 ]
  $14.0 @s32 = $05.1
  $01.0 @s32 = $14.0
  $15.0 @s32 = $01.0
  ret $15.0
L58:
  $13.0 @s32 = 1
  $05.2 @s32 = 1
  goto L60
L62:
  $09.0 @f64 = $02.0
  $10.0 @f64 = $03.0
  $11.0 @bool = gth @f64 $09.0, $10.0
  if $11.0 then L61 else L63
L61:
  $07.2 @bool = 1
  goto L63

fun[arkoi] both_less($a.0 @s32, $b.0 @s32, $c.0 @bool) @s32:
L64:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @bool = $c.0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  $07.0 @bool = 0
  $08.0 @bool = $04.0
  if $08.0 then L70 else L71
L71:
  $07.1 @bool = phi [ L69: $07.2, L70: $07.0, L64: $07.0 ]
  $12.0 @bool = $07.1
  if $12.0 then L66 else L67
L67:
  goto L68
L68:
  $05.1 @s32 = phi [ L66: $05.2, L67: $05.0 ]
  $14.0 @s32 = $05.1
  $01.0 @s32 = $14.0
  $15.0 @s32 = $01.0
  ret $15.0
L66:
  $13.0 @s32 = 1
  $05.2 @s32 = 1
  goto L68
L70:
  $09.0 @s32 = $02.0
  $10.0 @s32 = $03.0
  $11.0 @bool = lth @s32 $09.0, $10.0
  if $11.0 then L69 else L71
L69:
  $07.2 @bool = 1
  goto L71

