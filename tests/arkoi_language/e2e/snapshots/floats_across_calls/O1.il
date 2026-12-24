fun[c] main() @s32:
L0:
  $02.0 @f64 = call[arkoi] constant, 0
  $04.0 @bool = neq @f64 $02.0, 7
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  arg @f64 3
  arg @f64 8
  $10.0 @f64 = call[arkoi] parameter, 2
  $12.0 @bool = neq @f64 $10.0, 10
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @f32 1.5
  arg @f32 2.5
  $18.0 @f32 = call[arkoi] single_precision, 2
  $20.0 @bool = neq @f32 $18.0, 8
  if $20.0 then L8 else L9
L9:
  goto L10
L10:
  arg @f64 1
  $24.0 @f64 = call[arkoi] call_results, 1
  $26.0 @bool = neq @f64 $24.0, 55
  if $26.0 then L11 else L12
L12:
  goto L13
L13:
  arg @f64 2
  $30.0 @f64 = call[arkoi] nested, 1
  $32.0 @bool = neq @f64 $30.0, 17
  if $32.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s32 4
  $36.0 @f64 = call[arkoi] in_loop, 1
  $38.0 @bool = neq @f64 $36.0, 14
  if $38.0 then L17 else L18
L18:
  goto L19
L19:
  arg @f64 5
  $42.0 @f64 = call[arkoi] factorial, 1
  $44.0 @bool = neq @f64 $42.0, 120
  if $44.0 then L20 else L21
L21:
  goto L22
L22:
  arg @s32 3
  arg @f64 0.5
  $50.0 @f64 = call[arkoi] mixed, 2
  $52.0 @bool = neq @f64 $50.0, 11
  if $52.0 then L23 else L24
L24:
  goto L25
L25:
  arg @f64 1
  arg @f64 2
  $58.0 @s32 = call[arkoi] compared, 2
  $60.0 @bool = neq @s32 $58.0, 1
  if $60.0 then L26 else L27
L27:
  goto L28
L28:
  arg @f64 2.75
  $64.0 @s32 = call[arkoi] converted, 1
  $66.0 @bool = neq @s32 $64.0, 5
  if $66.0 then L29 else L30
L30:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.10 @s32 = phi [ L8: $01.8, L14: $01.6, L30: $01.0, L11: $01.7, L17: $01.5, L20: $01.4, L2: $01.11, L26: $01.2, L5: $01.9, L23: $01.3, L29: $01.1 ]
  ret $01.10
L29:
  $01.1 @s32 = 10
  goto L1
L26:
  $01.2 @s32 = 9
  goto L1
L23:
  $01.3 @s32 = 8
  goto L1
L20:
  $01.4 @s32 = 7
  goto L1
L17:
  $01.5 @s32 = 6
  goto L1
L14:
  $01.6 @s32 = 5
  goto L1
L11:
  $01.7 @s32 = 4
  goto L1
L8:
  $01.8 @s32 = 3
  goto L1
L5:
  $01.9 @s32 = 2
  goto L1
L2:
  $01.11 @s32 = 1
  goto L1

fun[arkoi] constant() @f64:
L32:
  arg @f64 8
  $07.0 @f64 = call[arkoi] half, 1
  $10.0 @f64 = add @f64 3, $07.0
  ret $10.0

fun[arkoi] parameter($a.0 @f64, $b.0 @f64) @f64:
L34:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  arg @f64 $03.0
  $07.0 @f64 = call[arkoi] half, 1
  $10.0 @f64 = add @f64 $02.0, $07.0
  $12.0 @f64 = add @f64 $10.0, $02.0
  ret $12.0

fun[arkoi] single_precision($a.0 @f32, $b.0 @f32) @f32:
L36:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  arg @f32 $02.0
  $07.0 @f32 = call[arkoi] identity_f32, 1
  arg @f32 $03.0
  $11.0 @f32 = call[arkoi] identity_f32, 1
  $14.0 @f32 = add @f32 $02.0, $03.0
  $16.0 @f32 = add @f32 $14.0, $07.0
  $18.0 @f32 = add @f32 $16.0, $11.0
  ret $18.0

fun[arkoi] call_results($p.0 @f64) @f64:
L38:
  $02.0 @f64 = $p.0
  arg @f64 $02.0
  $06.0 @f64 = call[arkoi] identity, 1
  $10.0 @f64 = add @f64 $02.0, 1
  arg @f64 $10.0
  $12.0 @f64 = call[arkoi] identity, 1
  $16.0 @f64 = add @f64 $02.0, 2
  arg @f64 $16.0
  $18.0 @f64 = call[arkoi] identity, 1
  $22.0 @f64 = add @f64 $02.0, 3
  arg @f64 $22.0
  $24.0 @f64 = call[arkoi] identity, 1
  $28.0 @f64 = add @f64 $02.0, 4
  arg @f64 $28.0
  $30.0 @f64 = call[arkoi] identity, 1
  $34.0 @f64 = add @f64 $02.0, 5
  arg @f64 $34.0
  $36.0 @f64 = call[arkoi] identity, 1
  $40.0 @f64 = add @f64 $02.0, 6
  arg @f64 $40.0
  $42.0 @f64 = call[arkoi] identity, 1
  $46.0 @f64 = add @f64 $02.0, 7
  arg @f64 $46.0
  $48.0 @f64 = call[arkoi] identity, 1
  $52.0 @f64 = add @f64 $02.0, 8
  arg @f64 $52.0
  $54.0 @f64 = call[arkoi] identity, 1
  $58.0 @f64 = add @f64 $02.0, 9
  arg @f64 $58.0
  $60.0 @f64 = call[arkoi] identity, 1
  $63.0 @f64 = add @f64 $06.0, $12.0
  $65.0 @f64 = add @f64 $63.0, $18.0
  $67.0 @f64 = add @f64 $65.0, $24.0
  $69.0 @f64 = add @f64 $67.0, $30.0
  $71.0 @f64 = add @f64 $69.0, $36.0
  $73.0 @f64 = add @f64 $71.0, $42.0
  $75.0 @f64 = add @f64 $73.0, $48.0
  $77.0 @f64 = add @f64 $75.0, $54.0
  $79.0 @f64 = add @f64 $77.0, $60.0
  ret $79.0

fun[arkoi] nested($a.0 @f64) @f64:
L40:
  $02.0 @f64 = $a.0
  $07.0 @f64 = mul @f64 $02.0, 8
  arg @f64 $07.0
  $09.0 @f64 = call[arkoi] half, 1
  $11.0 @f64 = mul @f64 $09.0, $02.0
  $12.0 @f64 = add @f64 $02.0, $11.0
  arg @f64 $02.0
  $15.0 @f64 = call[arkoi] identity, 1
  $16.0 @f64 = add @f64 $12.0, $15.0
  arg @f64 $16.0
  $18.0 @f64 = call[arkoi] half, 1
  $19.0 @f64 = add @f64 $02.0, $18.0
  arg @f64 $02.0
  $22.0 @f64 = call[arkoi] identity, 1
  $23.0 @f64 = add @f64 $19.0, $22.0
  arg @f64 $02.0
  $26.0 @f64 = call[arkoi] half, 1
  $28.0 @f64 = mul @f64 $26.0, 0
  $29.0 @f64 = sub @f64 $23.0, $28.0
  $32.0 @f64 = mul @f64 $02.0, 2
  arg @f64 $32.0
  $34.0 @f64 = call[arkoi] half, 1
  $35.0 @f64 = add @f64 $29.0, $34.0
  arg @f64 $02.0
  $38.0 @f64 = call[arkoi] half, 1
  $39.0 @f64 = add @f64 $35.0, $38.0
  ret $39.0

fun[arkoi] in_loop($count.0 @s32) @f64:
L42:
  $02.0 @s32 = $count.0
  $03.0 @f64 = 0
  $05.0 @f64 = 0.5
  $07.0 @s32 = 0
  goto L44
L44:
  $07.1 @s32 = phi [ L45: $07.2, L42: $07.0 ]
  $05.1 @f64 = phi [ L45: $05.2, L42: $05.0 ]
  $03.1 @f64 = phi [ L45: $03.2, L42: $03.0 ]
  $11.0 @bool = lth @s32 $07.1, $02.0
  if $11.0 then L45 else L46
L46:
  ret $03.1
L45:
  $14.0 @f64 = add @f64 $05.1, 0.5
  $05.2 @f64 = $14.0
  arg @f64 $14.0
  $18.0 @f64 = call[arkoi] identity, 1
  $19.0 @f64 = add @f64 $03.1, $18.0
  $22.0 @f64 = mul @f64 $14.0, 0.5
  $23.0 @f64 = add @f64 $19.0, $22.0
  arg @f64 $14.0
  $26.0 @f64 = call[arkoi] half, 1
  $27.0 @f64 = add @f64 $23.0, $26.0
  $03.2 @f64 = $27.0
  $30.0 @s32 = add @s32 $07.1, 1
  $07.2 @s32 = $30.0
  goto L44

fun[arkoi] factorial($n.0 @f64) @f64:
L47:
  $02.0 @f64 = $n.0
  $05.0 @bool = loe @f64 $02.0, 1
  if $05.0 then L49 else L50
L50:
  $10.0 @f64 = sub @f64 $02.0, 1
  arg @f64 $10.0
  $12.0 @f64 = call[arkoi] factorial, 1
  $13.0 @f64 = mul @f64 $02.0, $12.0
  $01.0 @f64 = $13.0
  goto L48
L48:
  $01.1 @f64 = phi [ L50: $01.0, L49: $01.2 ]
  ret $01.1
L49:
  $01.2 @f64 = 1
  goto L48

fun[arkoi] mixed($a.0 @s32, $b.0 @f64) @f64:
L52:
  $02.0 @s32 = $a.0
  $03.0 @f64 = $b.0
  arg @s32 $02.0
  $07.0 @s32 = call[arkoi] identity_s32, 1
  arg @f64 $03.0
  $11.0 @f64 = call[arkoi] identity, 1
  arg @s32 $07.0
  $15.0 @s32 = call[arkoi] identity_s32, 1
  $16.0 @f64 = cast @s32 $15.0
  $19.0 @f64 = add @f64 $03.0, $11.0
  $21.0 @f64 = add @f64 $19.0, $16.0
  $23.0 @f64 = cast @s32 $02.0
  $24.0 @f64 = add @f64 $21.0, $23.0
  arg @f64 $11.0
  $27.0 @f64 = call[arkoi] identity, 1
  $29.0 @f64 = mul @f64 $27.0, 2
  $30.0 @f64 = add @f64 $24.0, $29.0
  $32.0 @f64 = cast @s32 $02.0
  $33.0 @f64 = add @f64 $30.0, $32.0
  ret $33.0

fun[arkoi] compared($a.0 @f64, $b.0 @f64) @s32:
L54:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  arg @f64 $02.0
  $07.0 @f64 = call[arkoi] identity, 1
  $04.0 @f64 = $07.0
  arg @f64 $03.0
  $11.0 @f64 = call[arkoi] identity, 1
  $08.0 @f64 = $11.0
  arg @f64 0
  $15.0 @f64 = call[arkoi] identity, 1
  $12.0 @f64 = $15.0
  $18.0 @bool = neq @f64 $02.0, $07.0
  if $18.0 then L56 else L57
L57:
  goto L58
L58:
  $22.0 @bool = loe @f64 $03.0, $02.0
  if $22.0 then L59 else L60
L60:
  goto L61
L61:
  $26.0 @bool = gth @f64 $08.0, $03.0
  if $26.0 then L62 else L63
L63:
  goto L64
L64:
  $30.0 @bool = goe @f64 $04.0, $08.0
  if $30.0 then L65 else L66
L66:
  goto L67
L67:
  $34.0 @bool = equ @f64 $12.0, $02.0
  if $34.0 then L68 else L69
L69:
  $01.0 @s32 = 1
  goto L55
L55:
  $01.5 @s32 = phi [ L69: $01.0, L56: $01.6, L62: $01.3, L59: $01.4, L65: $01.2, L68: $01.1 ]
  ret $01.5
L68:
  $01.1 @s32 = 6
  goto L55
L65:
  $01.2 @s32 = 5
  goto L55
L62:
  $01.3 @s32 = 4
  goto L55
L59:
  $01.4 @s32 = 3
  goto L55
L56:
  $01.6 @s32 = 2
  goto L55

fun[arkoi] converted($a.0 @f64) @s32:
L71:
  $02.0 @f64 = $a.0
  $04.0 @f64 = $02.0
  $05.0 @bool = goe @f64 $02.0, 3.4028235677973366e+38
  if $05.0 then L75 else L74
L74:
  $07.0 @bool = loe @f64 $04.0, -3.4028235677973366e+38
  if $07.0 then L77 else L76
L76:
  $09.0 @f32 = cast @f64 $04.0
  $03.0 @f32 = $09.0
  arg @f64 $02.0
  $13.0 @f64 = call[arkoi] identity, 1
  $14.0 @bool = lth @f64 $13.0, 2147483648
  if $14.0 then L79 else L78
L78:
  stop "The value doesn't fit into @s32"
L79:
  $15.0 @bool = gth @f64 $13.0, -2147483649
  if $15.0 then L80 else L78
L80:
  $16.0 @s32 = cast @f64 $13.0
  $10.0 @s32 = $16.0
  $18.0 @f64 = $02.0
  $19.0 @bool = lth @f64 $02.0, 2147483648
  if $19.0 then L82 else L81
L81:
  stop "The value doesn't fit into @s32"
L82:
  $20.0 @bool = gth @f64 $18.0, -2147483649
  if $20.0 then L83 else L81
L83:
  $21.0 @s32 = cast @f64 $18.0
  $17.0 @s32 = $21.0
  arg @f32 $03.0
  $25.0 @f32 = call[arkoi] identity_f32, 1
  $26.0 @bool = lth @f32 $25.0, 2147483648
  if $26.0 then L85 else L84
L84:
  stop "The value doesn't fit into @s32"
L85:
  $27.0 @bool = goe @f32 $25.0, -2147483648
  if $27.0 then L86 else L84
L86:
  $28.0 @s32 = cast @f32 $25.0
  $22.0 @s32 = $28.0
  $30.0 @f32 = $03.0
  $31.0 @bool = lth @f32 $03.0, 2147483648
  if $31.0 then L88 else L87
L87:
  stop "The value doesn't fit into @s32"
L88:
  $32.0 @bool = goe @f32 $30.0, -2147483648
  if $32.0 then L89 else L87
L89:
  $33.0 @s32 = cast @f32 $30.0
  $36.0 @s32 = add @s32 $10.0, $17.0
  $38.0 @s32 = add @s32 $36.0, $22.0
  $40.0 @s32 = add @s32 $38.0, $33.0
  $42.0 @s32 = sub @s32 $40.0, 3
  ret $42.0
L77:
  $08.0 @bool = goe @f64 $04.0, -1.7976931348623157e+308
  if $08.0 then L73 else L76
L73:
  stop "The value doesn't fit into @f32"
L75:
  $06.0 @bool = loe @f64 $04.0, 1.7976931348623157e+308
  if $06.0 then L73 else L74

fun[arkoi] half($x.0 @f64) @f64:
L90:
  $02.0 @f64 = $x.0
  $05.0 @f64 = mul @f64 $02.0, 0.5
  ret $05.0

fun[arkoi] identity($x.0 @f64) @f64:
L92:
  $02.0 @f64 = $x.0
  ret $02.0

fun[arkoi] identity_f32($x.0 @f32) @f32:
L94:
  $02.0 @f32 = $x.0
  ret $02.0

fun[arkoi] identity_s32($x.0 @s32) @s32:
L96:
  $02.0 @s32 = $x.0
  ret $02.0

