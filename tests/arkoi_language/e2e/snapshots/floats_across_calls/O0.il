fun[c] main() @s32:
L0:
  $02.0 @f64 = call[arkoi] constant, 0
  $03.0 @f64 = 7
  $04.0 @bool = neq @f64 $02.0, 7
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @f64 = 3
  $07.0 @f64 = 8
  arg @f64 3
  arg @f64 8
  $10.0 @f64 = call[arkoi] parameter, 2
  $11.0 @f64 = 10
  $12.0 @bool = neq @f64 $10.0, 10
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @f32 = 1.5
  $15.0 @f32 = 2.5
  arg @f32 1.5
  arg @f32 2.5
  $18.0 @f32 = call[arkoi] single_precision, 2
  $19.0 @f32 = 8
  $20.0 @bool = neq @f32 $18.0, 8
  if $20.0 then L8 else L9
L9:
  goto L10
L10:
  $22.0 @f64 = 1
  arg @f64 1
  $24.0 @f64 = call[arkoi] call_results, 1
  $25.0 @f64 = 55
  $26.0 @bool = neq @f64 $24.0, 55
  if $26.0 then L11 else L12
L12:
  goto L13
L13:
  $28.0 @f64 = 2
  arg @f64 2
  $30.0 @f64 = call[arkoi] nested, 1
  $31.0 @f64 = 17
  $32.0 @bool = neq @f64 $30.0, 17
  if $32.0 then L14 else L15
L15:
  goto L16
L16:
  $34.0 @s32 = 4
  arg @s32 4
  $36.0 @f64 = call[arkoi] in_loop, 1
  $37.0 @f64 = 14
  $38.0 @bool = neq @f64 $36.0, 14
  if $38.0 then L17 else L18
L18:
  goto L19
L19:
  $40.0 @f64 = 5
  arg @f64 5
  $42.0 @f64 = call[arkoi] factorial, 1
  $43.0 @f64 = 120
  $44.0 @bool = neq @f64 $42.0, 120
  if $44.0 then L20 else L21
L21:
  goto L22
L22:
  $46.0 @s32 = 3
  $47.0 @f64 = 0.5
  arg @s32 3
  arg @f64 0.5
  $50.0 @f64 = call[arkoi] mixed, 2
  $51.0 @f64 = 11
  $52.0 @bool = neq @f64 $50.0, 11
  if $52.0 then L23 else L24
L24:
  goto L25
L25:
  $54.0 @f64 = 1
  $55.0 @f64 = 2
  arg @f64 1
  arg @f64 2
  $58.0 @s32 = call[arkoi] compared, 2
  $59.0 @s32 = 1
  $60.0 @bool = neq @s32 $58.0, 1
  if $60.0 then L26 else L27
L27:
  goto L28
L28:
  $62.0 @f64 = 2.75
  arg @f64 2.75
  $64.0 @s32 = call[arkoi] converted, 1
  $65.0 @s32 = 5
  $66.0 @bool = neq @s32 $64.0, 5
  if $66.0 then L29 else L30
L30:
  $68.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.10 @s32 = phi [ L8: $01.8, L14: $01.6, L30: $01.0, L11: $01.7, L17: $01.5, L20: $01.4, L2: $01.11, L26: $01.2, L5: $01.9, L23: $01.3, L29: $01.1 ]
  $69.0 @s32 = $01.10
  ret $69.0
L29:
  $67.0 @s32 = 10
  $01.1 @s32 = 10
  goto L1
L26:
  $61.0 @s32 = 9
  $01.2 @s32 = 9
  goto L1
L23:
  $53.0 @s32 = 8
  $01.3 @s32 = 8
  goto L1
L20:
  $45.0 @s32 = 7
  $01.4 @s32 = 7
  goto L1
L17:
  $39.0 @s32 = 6
  $01.5 @s32 = 6
  goto L1
L14:
  $33.0 @s32 = 5
  $01.6 @s32 = 5
  goto L1
L11:
  $27.0 @s32 = 4
  $01.7 @s32 = 4
  goto L1
L8:
  $21.0 @s32 = 3
  $01.8 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.9 @s32 = 2
  goto L1
L2:
  $05.0 @s32 = 1
  $01.11 @s32 = 1
  goto L1

fun[arkoi] constant() @f64:
L32:
  $03.0 @f64 = 3
  $02.0 @f64 = 3
  $05.0 @f64 = 8
  arg @f64 8
  $07.0 @f64 = call[arkoi] half, 1
  $04.0 @f64 = $07.0
  $08.0 @f64 = 3
  $09.0 @f64 = $04.0
  $10.0 @f64 = add @f64 3, $09.0
  $01.0 @f64 = $10.0
  $11.0 @f64 = $01.0
  ret $11.0

fun[arkoi] parameter($a.0 @f64, $b.0 @f64) @f64:
L34:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @f64 = $03.0
  arg @f64 $05.0
  $07.0 @f64 = call[arkoi] half, 1
  $04.0 @f64 = $07.0
  $08.0 @f64 = $02.0
  $09.0 @f64 = $04.0
  $10.0 @f64 = add @f64 $08.0, $09.0
  $11.0 @f64 = $02.0
  $12.0 @f64 = add @f64 $10.0, $11.0
  $01.0 @f64 = $12.0
  $13.0 @f64 = $01.0
  ret $13.0

fun[arkoi] single_precision($a.0 @f32, $b.0 @f32) @f32:
L36:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  $05.0 @f32 = $02.0
  arg @f32 $05.0
  $07.0 @f32 = call[arkoi] identity_f32, 1
  $04.0 @f32 = $07.0
  $09.0 @f32 = $03.0
  arg @f32 $09.0
  $11.0 @f32 = call[arkoi] identity_f32, 1
  $08.0 @f32 = $11.0
  $12.0 @f32 = $02.0
  $13.0 @f32 = $03.0
  $14.0 @f32 = add @f32 $12.0, $13.0
  $15.0 @f32 = $04.0
  $16.0 @f32 = add @f32 $14.0, $15.0
  $17.0 @f32 = $08.0
  $18.0 @f32 = add @f32 $16.0, $17.0
  $01.0 @f32 = $18.0
  $19.0 @f32 = $01.0
  ret $19.0

fun[arkoi] call_results($p.0 @f64) @f64:
L38:
  $02.0 @f64 = $p.0
  $04.0 @f64 = $02.0
  arg @f64 $04.0
  $06.0 @f64 = call[arkoi] identity, 1
  $03.0 @f64 = $06.0
  $08.0 @f64 = $02.0
  $09.0 @f64 = 1
  $10.0 @f64 = add @f64 $08.0, 1
  arg @f64 $10.0
  $12.0 @f64 = call[arkoi] identity, 1
  $07.0 @f64 = $12.0
  $14.0 @f64 = $02.0
  $15.0 @f64 = 2
  $16.0 @f64 = add @f64 $14.0, 2
  arg @f64 $16.0
  $18.0 @f64 = call[arkoi] identity, 1
  $13.0 @f64 = $18.0
  $20.0 @f64 = $02.0
  $21.0 @f64 = 3
  $22.0 @f64 = add @f64 $20.0, 3
  arg @f64 $22.0
  $24.0 @f64 = call[arkoi] identity, 1
  $19.0 @f64 = $24.0
  $26.0 @f64 = $02.0
  $27.0 @f64 = 4
  $28.0 @f64 = add @f64 $26.0, 4
  arg @f64 $28.0
  $30.0 @f64 = call[arkoi] identity, 1
  $25.0 @f64 = $30.0
  $32.0 @f64 = $02.0
  $33.0 @f64 = 5
  $34.0 @f64 = add @f64 $32.0, 5
  arg @f64 $34.0
  $36.0 @f64 = call[arkoi] identity, 1
  $31.0 @f64 = $36.0
  $38.0 @f64 = $02.0
  $39.0 @f64 = 6
  $40.0 @f64 = add @f64 $38.0, 6
  arg @f64 $40.0
  $42.0 @f64 = call[arkoi] identity, 1
  $37.0 @f64 = $42.0
  $44.0 @f64 = $02.0
  $45.0 @f64 = 7
  $46.0 @f64 = add @f64 $44.0, 7
  arg @f64 $46.0
  $48.0 @f64 = call[arkoi] identity, 1
  $43.0 @f64 = $48.0
  $50.0 @f64 = $02.0
  $51.0 @f64 = 8
  $52.0 @f64 = add @f64 $50.0, 8
  arg @f64 $52.0
  $54.0 @f64 = call[arkoi] identity, 1
  $49.0 @f64 = $54.0
  $56.0 @f64 = $02.0
  $57.0 @f64 = 9
  $58.0 @f64 = add @f64 $56.0, 9
  arg @f64 $58.0
  $60.0 @f64 = call[arkoi] identity, 1
  $55.0 @f64 = $60.0
  $61.0 @f64 = $03.0
  $62.0 @f64 = $07.0
  $63.0 @f64 = add @f64 $61.0, $62.0
  $64.0 @f64 = $13.0
  $65.0 @f64 = add @f64 $63.0, $64.0
  $66.0 @f64 = $19.0
  $67.0 @f64 = add @f64 $65.0, $66.0
  $68.0 @f64 = $25.0
  $69.0 @f64 = add @f64 $67.0, $68.0
  $70.0 @f64 = $31.0
  $71.0 @f64 = add @f64 $69.0, $70.0
  $72.0 @f64 = $37.0
  $73.0 @f64 = add @f64 $71.0, $72.0
  $74.0 @f64 = $43.0
  $75.0 @f64 = add @f64 $73.0, $74.0
  $76.0 @f64 = $49.0
  $77.0 @f64 = add @f64 $75.0, $76.0
  $78.0 @f64 = $55.0
  $79.0 @f64 = add @f64 $77.0, $78.0
  $01.0 @f64 = $79.0
  $80.0 @f64 = $01.0
  ret $80.0

fun[arkoi] nested($a.0 @f64) @f64:
L40:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = $02.0
  $06.0 @f64 = 8
  $07.0 @f64 = mul @f64 $05.0, 8
  arg @f64 $07.0
  $09.0 @f64 = call[arkoi] half, 1
  $10.0 @f64 = $02.0
  $11.0 @f64 = mul @f64 $09.0, $10.0
  $12.0 @f64 = add @f64 $04.0, $11.0
  $13.0 @f64 = $02.0
  arg @f64 $13.0
  $15.0 @f64 = call[arkoi] identity, 1
  $16.0 @f64 = add @f64 $12.0, $15.0
  arg @f64 $16.0
  $18.0 @f64 = call[arkoi] half, 1
  $19.0 @f64 = add @f64 $03.0, $18.0
  $20.0 @f64 = $02.0
  arg @f64 $20.0
  $22.0 @f64 = call[arkoi] identity, 1
  $23.0 @f64 = add @f64 $19.0, $22.0
  $24.0 @f64 = $02.0
  arg @f64 $24.0
  $26.0 @f64 = call[arkoi] half, 1
  $27.0 @f64 = 0
  $28.0 @f64 = mul @f64 $26.0, 0
  $29.0 @f64 = sub @f64 $23.0, $28.0
  $30.0 @f64 = $02.0
  $31.0 @f64 = 2
  $32.0 @f64 = mul @f64 $30.0, 2
  arg @f64 $32.0
  $34.0 @f64 = call[arkoi] half, 1
  $35.0 @f64 = add @f64 $29.0, $34.0
  $36.0 @f64 = $02.0
  arg @f64 $36.0
  $38.0 @f64 = call[arkoi] half, 1
  $39.0 @f64 = add @f64 $35.0, $38.0
  $01.0 @f64 = $39.0
  $40.0 @f64 = $01.0
  ret $40.0

fun[arkoi] in_loop($count.0 @s32) @f64:
L42:
  $02.0 @s32 = $count.0
  $04.0 @f64 = 0
  $03.0 @f64 = 0
  $06.0 @f64 = 0.5
  $05.0 @f64 = 0.5
  $08.0 @s32 = 0
  $07.0 @s32 = 0
  goto L44
L44:
  $07.1 @s32 = phi [ L48: $07.2, L42: $07.0 ]
  $05.1 @f64 = phi [ L48: $05.2, L42: $05.0 ]
  $03.1 @f64 = phi [ L48: $03.2, L42: $03.0 ]
  $09.0 @s32 = $07.1
  $10.0 @s32 = $02.0
  $11.0 @bool = lth @s32 $09.0, $10.0
  if $11.0 then L45 else L46
L46:
  $32.0 @f64 = $03.1
  $01.0 @f64 = $32.0
  $33.0 @f64 = $01.0
  ret $33.0
L45:
  $12.0 @f64 = $05.1
  $13.0 @f64 = 0.5
  $14.0 @f64 = add @f64 $12.0, 0.5
  $05.2 @f64 = $14.0
  $15.0 @f64 = $03.1
  $16.0 @f64 = $05.2
  arg @f64 $16.0
  $18.0 @f64 = call[arkoi] identity, 1
  $19.0 @f64 = add @f64 $15.0, $18.0
  $20.0 @f64 = $05.2
  $21.0 @f64 = 0.5
  $22.0 @f64 = mul @f64 $20.0, 0.5
  $23.0 @f64 = add @f64 $19.0, $22.0
  $24.0 @f64 = $05.2
  arg @f64 $24.0
  $26.0 @f64 = call[arkoi] half, 1
  $27.0 @f64 = add @f64 $23.0, $26.0
  $03.2 @f64 = $27.0
  $28.0 @s32 = $07.1
  $29.0 @s32 = 1
  $30.0 @s32 = add @s32 $28.0, 1
  $31.0 @bool = status overflow $30.0
  if $31.0 then L47 else L48
L48:
  $07.2 @s32 = $30.0
  goto L44
L47:
  stop "The sum doesn't fit into @s32"

fun[arkoi] factorial($n.0 @f64) @f64:
L49:
  $02.0 @f64 = $n.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = 1
  $05.0 @bool = loe @f64 $03.0, 1
  if $05.0 then L51 else L52
L52:
  $07.0 @f64 = $02.0
  $08.0 @f64 = $02.0
  $09.0 @f64 = 1
  $10.0 @f64 = sub @f64 $08.0, 1
  arg @f64 $10.0
  $12.0 @f64 = call[arkoi] factorial, 1
  $13.0 @f64 = mul @f64 $07.0, $12.0
  $01.0 @f64 = $13.0
  goto L50
L50:
  $01.1 @f64 = phi [ L52: $01.0, L51: $01.2 ]
  $14.0 @f64 = $01.1
  ret $14.0
L51:
  $06.0 @f64 = 1
  $01.2 @f64 = 1
  goto L50

fun[arkoi] mixed($a.0 @s32, $b.0 @f64) @f64:
L54:
  $02.0 @s32 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @s32 = $02.0
  arg @s32 $05.0
  $07.0 @s32 = call[arkoi] identity_s32, 1
  $04.0 @s32 = $07.0
  $09.0 @f64 = $03.0
  arg @f64 $09.0
  $11.0 @f64 = call[arkoi] identity, 1
  $08.0 @f64 = $11.0
  $13.0 @s32 = $04.0
  arg @s32 $13.0
  $15.0 @s32 = call[arkoi] identity_s32, 1
  $16.0 @f64 = cast @s32 $15.0
  $12.0 @f64 = $16.0
  $17.0 @f64 = $03.0
  $18.0 @f64 = $08.0
  $19.0 @f64 = add @f64 $17.0, $18.0
  $20.0 @f64 = $12.0
  $21.0 @f64 = add @f64 $19.0, $20.0
  $22.0 @s32 = $02.0
  $23.0 @f64 = cast @s32 $22.0
  $24.0 @f64 = add @f64 $21.0, $23.0
  $25.0 @f64 = $08.0
  arg @f64 $25.0
  $27.0 @f64 = call[arkoi] identity, 1
  $28.0 @f64 = 2
  $29.0 @f64 = mul @f64 $27.0, 2
  $30.0 @f64 = add @f64 $24.0, $29.0
  $31.0 @s32 = $02.0
  $32.0 @f64 = cast @s32 $31.0
  $33.0 @f64 = add @f64 $30.0, $32.0
  $01.0 @f64 = $33.0
  $34.0 @f64 = $01.0
  ret $34.0

fun[arkoi] compared($a.0 @f64, $b.0 @f64) @s32:
L56:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @f64 = $02.0
  arg @f64 $05.0
  $07.0 @f64 = call[arkoi] identity, 1
  $04.0 @f64 = $07.0
  $09.0 @f64 = $03.0
  arg @f64 $09.0
  $11.0 @f64 = call[arkoi] identity, 1
  $08.0 @f64 = $11.0
  $13.0 @f64 = 0
  arg @f64 0
  $15.0 @f64 = call[arkoi] identity, 1
  $12.0 @f64 = $15.0
  $16.0 @f64 = $02.0
  $17.0 @f64 = $04.0
  $18.0 @bool = neq @f64 $16.0, $17.0
  if $18.0 then L58 else L59
L59:
  goto L60
L60:
  $20.0 @f64 = $03.0
  $21.0 @f64 = $02.0
  $22.0 @bool = loe @f64 $20.0, $21.0
  if $22.0 then L61 else L62
L62:
  goto L63
L63:
  $24.0 @f64 = $08.0
  $25.0 @f64 = $03.0
  $26.0 @bool = gth @f64 $24.0, $25.0
  if $26.0 then L64 else L65
L65:
  goto L66
L66:
  $28.0 @f64 = $04.0
  $29.0 @f64 = $08.0
  $30.0 @bool = goe @f64 $28.0, $29.0
  if $30.0 then L67 else L68
L68:
  goto L69
L69:
  $32.0 @f64 = $12.0
  $33.0 @f64 = $02.0
  $34.0 @bool = equ @f64 $32.0, $33.0
  if $34.0 then L70 else L71
L71:
  $36.0 @s32 = 1
  $01.0 @s32 = 1
  goto L57
L57:
  $01.5 @s32 = phi [ L71: $01.0, L58: $01.6, L64: $01.3, L67: $01.2, L70: $01.1, L61: $01.4 ]
  $37.0 @s32 = $01.5
  ret $37.0
L70:
  $35.0 @s32 = 6
  $01.1 @s32 = 6
  goto L57
L67:
  $31.0 @s32 = 5
  $01.2 @s32 = 5
  goto L57
L64:
  $27.0 @s32 = 4
  $01.3 @s32 = 4
  goto L57
L61:
  $23.0 @s32 = 3
  $01.4 @s32 = 3
  goto L57
L58:
  $19.0 @s32 = 2
  $01.6 @s32 = 2
  goto L57

fun[arkoi] converted($a.0 @f64) @s32:
L73:
  $02.0 @f64 = $a.0
  $04.0 @f64 = $02.0
  $05.0 @bool = goe @f64 $04.0, 3.4028235677973366e+38
  if $05.0 then L77 else L76
L76:
  $07.0 @bool = loe @f64 $04.0, -3.4028235677973366e+38
  if $07.0 then L79 else L78
L78:
  $09.0 @f32 = cast @f64 $04.0
  $03.0 @f32 = $09.0
  $11.0 @f64 = $02.0
  arg @f64 $11.0
  $13.0 @f64 = call[arkoi] identity, 1
  $14.0 @bool = lth @f64 $13.0, 2147483648
  if $14.0 then L81 else L80
L80:
  stop "The value doesn't fit into @s32"
L81:
  $15.0 @bool = gth @f64 $13.0, -2147483649
  if $15.0 then L82 else L80
L82:
  $16.0 @s32 = cast @f64 $13.0
  $10.0 @s32 = $16.0
  $18.0 @f64 = $02.0
  $19.0 @bool = lth @f64 $18.0, 2147483648
  if $19.0 then L84 else L83
L83:
  stop "The value doesn't fit into @s32"
L84:
  $20.0 @bool = gth @f64 $18.0, -2147483649
  if $20.0 then L85 else L83
L85:
  $21.0 @s32 = cast @f64 $18.0
  $17.0 @s32 = $21.0
  $23.0 @f32 = $03.0
  arg @f32 $23.0
  $25.0 @f32 = call[arkoi] identity_f32, 1
  $26.0 @bool = lth @f32 $25.0, 2147483648
  if $26.0 then L87 else L86
L86:
  stop "The value doesn't fit into @s32"
L87:
  $27.0 @bool = goe @f32 $25.0, -2147483648
  if $27.0 then L88 else L86
L88:
  $28.0 @s32 = cast @f32 $25.0
  $22.0 @s32 = $28.0
  $30.0 @f32 = $03.0
  $31.0 @bool = lth @f32 $30.0, 2147483648
  if $31.0 then L90 else L89
L89:
  stop "The value doesn't fit into @s32"
L90:
  $32.0 @bool = goe @f32 $30.0, -2147483648
  if $32.0 then L91 else L89
L91:
  $33.0 @s32 = cast @f32 $30.0
  $29.0 @s32 = $33.0
  $34.0 @s32 = $10.0
  $35.0 @s32 = $17.0
  $36.0 @s32 = add @s32 $34.0, $35.0
  $37.0 @bool = status overflow $36.0
  if $37.0 then L92 else L93
L93:
  $38.0 @s32 = $22.0
  $39.0 @s32 = add @s32 $36.0, $38.0
  $40.0 @bool = status overflow $39.0
  if $40.0 then L94 else L95
L95:
  $41.0 @s32 = $29.0
  $42.0 @s32 = add @s32 $39.0, $41.0
  $43.0 @bool = status overflow $42.0
  if $43.0 then L96 else L97
L97:
  $44.0 @s32 = 3
  $45.0 @s32 = sub @s32 $42.0, 3
  $46.0 @bool = status overflow $45.0
  if $46.0 then L98 else L99
L99:
  $01.0 @s32 = $45.0
  $47.0 @s32 = $01.0
  ret $47.0
L98:
  stop "The difference doesn't fit into @s32"
L96:
  stop "The sum doesn't fit into @s32"
L94:
  stop "The sum doesn't fit into @s32"
L92:
  stop "The sum doesn't fit into @s32"
L79:
  $08.0 @bool = goe @f64 $04.0, -1.7976931348623157e+308
  if $08.0 then L75 else L78
L75:
  stop "The value doesn't fit into @f32"
L77:
  $06.0 @bool = loe @f64 $04.0, 1.7976931348623157e+308
  if $06.0 then L75 else L76

fun[arkoi] half($x.0 @f64) @f64:
L100:
  $02.0 @f64 = $x.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = 0.5
  $05.0 @f64 = mul @f64 $03.0, 0.5
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] identity($x.0 @f64) @f64:
L102:
  $02.0 @f64 = $x.0
  $03.0 @f64 = $02.0
  $01.0 @f64 = $03.0
  $04.0 @f64 = $01.0
  ret $04.0

fun[arkoi] identity_f32($x.0 @f32) @f32:
L104:
  $02.0 @f32 = $x.0
  $03.0 @f32 = $02.0
  $01.0 @f32 = $03.0
  $04.0 @f32 = $01.0
  ret $04.0

fun[arkoi] identity_s32($x.0 @s32) @s32:
L106:
  $02.0 @s32 = $x.0
  $03.0 @s32 = $02.0
  $01.0 @s32 = $03.0
  $04.0 @s32 = $01.0
  ret $04.0

