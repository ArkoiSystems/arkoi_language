fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] several_arguments, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] nested_calls, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] other_types, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  $14.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.3 @s32 = phi [ L9: $01.0, L2: $01.4, L5: $01.2, L8: $01.1 ]
  $15.0 @s32 = $01.3
  ret $15.0
L8:
  $13.0 @s32 = call[arkoi] other_types, 0
  $01.1 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] nested_calls, 0
  $01.2 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] several_arguments, 0
  $01.4 @s32 = $05.0
  goto L1

fun[arkoi] several_arguments() @s32:
L11:
  $02.0 @s32 = 50
  $03.0 @s32 = 8
  arg @s32 50
  arg @s32 8
  $06.0 @s32 = call[arkoi] sub, 2
  $07.0 @s32 = 42
  $08.0 @bool = neq @s32 $06.0, 42
  if $08.0 then L13 else L14
L14:
  goto L15
L15:
  $10.0 @s32 = 1
  $11.0 @s32 = 2
  $12.0 @s32 = 3
  $13.0 @s32 = 4
  $14.0 @s32 = 5
  $15.0 @s32 = 6
  arg @s32 1
  arg @s32 2
  arg @s32 3
  arg @s32 4
  arg @s32 5
  arg @s32 6
  $22.0 @s32 = call[arkoi] weighted, 6
  $23.0 @s32 = 654321
  $24.0 @bool = neq @s32 $22.0, 654321
  if $24.0 then L16 else L17
L17:
  goto L18
L18:
  $27.0 @s32 = 50
  $26.0 @s32 = 50
  $29.0 @s32 = 8
  $28.0 @s32 = 8
  $30.0 @s32 = 50
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 50, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L22 else L23
L23:
  $34.0 @s32 = 50
  $35.0 @s32 = 8
  $36.0 @s32 = sub @s32 50, 8
  $37.0 @bool = status overflow $36.0
  if $37.0 then L24 else L25
L25:
  arg @s32 $32.0
  arg @s32 $36.0
  $40.0 @s32 = call[arkoi] sub, 2
  $41.0 @s32 = 16
  $42.0 @bool = neq @s32 $40.0, 16
  if $42.0 then L19 else L20
L20:
  $44.0 @s32 = 0
  $01.0 @s32 = 0
  goto L12
L12:
  $01.3 @s32 = phi [ L20: $01.0, L13: $01.4, L16: $01.2, L19: $01.1 ]
  $45.0 @s32 = $01.3
  ret $45.0
L19:
  $43.0 @s32 = 3
  $01.1 @s32 = 3
  goto L12
L24:
  stop "The difference doesn't fit into @s32"
L22:
  stop "The sum doesn't fit into @s32"
L16:
  $25.0 @s32 = 2
  $01.2 @s32 = 2
  goto L12
L13:
  $09.0 @s32 = 1
  $01.4 @s32 = 1
  goto L12

fun[arkoi] nested_calls() @s32:
L26:
  $02.0 @s32 = 50
  $03.0 @s32 = 7
  arg @s32 7
  $05.0 @s32 = call[arkoi] increment, 1
  arg @s32 50
  arg @s32 $05.0
  $08.0 @s32 = call[arkoi] sub, 2
  $09.0 @s32 = 42
  $10.0 @bool = neq @s32 $08.0, 42
  if $10.0 then L28 else L29
L29:
  goto L30
L30:
  $12.0 @s32 = 49
  arg @s32 49
  $14.0 @s32 = call[arkoi] increment, 1
  $15.0 @s32 = 8
  arg @s32 $14.0
  arg @s32 8
  $18.0 @s32 = call[arkoi] sub, 2
  $19.0 @s32 = 42
  $20.0 @bool = neq @s32 $18.0, 42
  if $20.0 then L31 else L32
L32:
  goto L33
L33:
  $22.0 @s32 = 100
  $23.0 @s32 = 50
  arg @s32 100
  arg @s32 50
  $26.0 @s32 = call[arkoi] sub, 2
  $27.0 @s32 = 10
  $28.0 @s32 = 2
  arg @s32 10
  arg @s32 2
  $31.0 @s32 = call[arkoi] sub, 2
  arg @s32 $26.0
  arg @s32 $31.0
  $34.0 @s32 = call[arkoi] sub, 2
  $35.0 @s32 = 42
  $36.0 @bool = neq @s32 $34.0, 42
  if $36.0 then L34 else L35
L35:
  goto L36
L36:
  $38.0 @s32 = 1
  $39.0 @s32 = 5
  $40.0 @s32 = 3
  arg @s32 5
  arg @s32 3
  $43.0 @s32 = call[arkoi] sub, 2
  $44.0 @s32 = 3
  $45.0 @s32 = 9
  $46.0 @s32 = 5
  arg @s32 9
  arg @s32 5
  $49.0 @s32 = call[arkoi] sub, 2
  $50.0 @s32 = 5
  $51.0 @s32 = 5
  arg @s32 5
  $53.0 @s32 = call[arkoi] increment, 1
  arg @s32 1
  arg @s32 $43.0
  arg @s32 3
  arg @s32 $49.0
  arg @s32 5
  arg @s32 $53.0
  $60.0 @s32 = call[arkoi] weighted, 6
  $61.0 @s32 = 654321
  $62.0 @bool = neq @s32 $60.0, 654321
  if $62.0 then L37 else L38
L38:
  $64.0 @s32 = 0
  $01.0 @s32 = 0
  goto L27
L27:
  $01.4 @s32 = phi [ L38: $01.0, L28: $01.5, L31: $01.3, L34: $01.2, L37: $01.1 ]
  $65.0 @s32 = $01.4
  ret $65.0
L37:
  $63.0 @s32 = 7
  $01.1 @s32 = 7
  goto L27
L34:
  $37.0 @s32 = 6
  $01.2 @s32 = 6
  goto L27
L31:
  $21.0 @s32 = 5
  $01.3 @s32 = 5
  goto L27
L28:
  $11.0 @s32 = 4
  $01.5 @s32 = 4
  goto L27

fun[arkoi] other_types() @s32:
L40:
  $02.0 @f64 = 50.5
  $03.0 @f64 = 8.5
  arg @f64 50.5
  arg @f64 8.5
  $06.0 @f64 = call[arkoi] sub_float, 2
  $07.0 @f64 = 42
  $08.0 @bool = neq @f64 $06.0, 42
  if $08.0 then L42 else L43
L43:
  goto L44
L44:
  $10.0 @s32 = 50
  $11.0 @f64 = 4
  $12.0 @s32 = 2
  $13.0 @f64 = 4
  arg @s32 50
  arg @f64 4
  arg @s32 2
  arg @f64 4
  $18.0 @f64 = call[arkoi] mixed, 4
  $19.0 @f64 = 42
  $20.0 @bool = neq @f64 $18.0, 42
  if $20.0 then L45 else L46
L46:
  goto L47
L47:
  $23.0 @s32 = 5
  $22.0 @s32 = 5
  $24.0 @s32 = 42
  $25.0 @s32 = 7
  $26.0 @bool = 0
  $27.0 @s32 = 5
  $28.0 @s32 = 1
  $29.0 @bool = gth @s32 5, 1
  if $29.0 then L52 else L53
L53:
  $26.1 @bool = phi [ L51: $26.2, L52: $26.0, L47: $26.0 ]
  $33.0 @bool = $26.1
  arg @s32 42
  arg @s32 7
  arg @bool $33.0
  $37.0 @s32 = call[arkoi] select, 3
  $38.0 @s32 = 42
  $39.0 @bool = neq @s32 $37.0, 42
  if $39.0 then L48 else L49
L49:
  goto L50
L50:
  $41.0 @s32 = 42
  $42.0 @s32 = 7
  $43.0 @bool = 0
  $44.0 @s32 = 5
  $45.0 @s32 = 9
  $46.0 @bool = gth @s32 5, 9
  if $46.0 then L57 else L58
L58:
  $47.0 @s32 = 5
  $48.0 @s32 = 1
  $49.0 @bool = lth @s32 5, 1
  if $49.0 then L57 else L59
L59:
  $43.1 @bool = phi [ L57: $43.2, L58: $43.0 ]
  $50.0 @bool = $43.1
  arg @s32 42
  arg @s32 7
  arg @bool $50.0
  $54.0 @s32 = call[arkoi] select, 3
  $55.0 @s32 = 7
  $56.0 @bool = neq @s32 $54.0, 7
  if $56.0 then L54 else L55
L55:
  $58.0 @s32 = 0
  $01.0 @s32 = 0
  goto L41
L41:
  $01.4 @s32 = phi [ L55: $01.0, L42: $01.5, L45: $01.3, L48: $01.2, L54: $01.1 ]
  $59.0 @s32 = $01.4
  ret $59.0
L54:
  $57.0 @s32 = 11
  $01.1 @s32 = 11
  goto L41
L57:
  $43.2 @bool = 1
  goto L59
L48:
  $40.0 @s32 = 10
  $01.2 @s32 = 10
  goto L41
L52:
  $30.0 @s32 = 5
  $31.0 @s32 = 9
  $32.0 @bool = lth @s32 5, 9
  if $32.0 then L51 else L53
L51:
  $26.2 @bool = 1
  goto L53
L45:
  $21.0 @s32 = 9
  $01.3 @s32 = 9
  goto L41
L42:
  $09.0 @s32 = 8
  $01.5 @s32 = 8
  goto L41

fun[arkoi] sub($a.0 @s32, $b.0 @s32) @s32:
L60:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = $03.0
  $06.0 @s32 = sub @s32 $04.0, $05.0
  $07.0 @bool = status overflow $06.0
  if $07.0 then L62 else L63
L63:
  $01.0 @s32 = $06.0
  $08.0 @s32 = $01.0
  ret $08.0
L62:
  stop "The difference doesn't fit into @s32"

fun[arkoi] increment($a.0 @s32) @s32:
L64:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = 1
  $05.0 @s32 = add @s32 $03.0, 1
  $06.0 @bool = status overflow $05.0
  if $06.0 then L66 else L67
L67:
  $01.0 @s32 = $05.0
  $07.0 @s32 = $01.0
  ret $07.0
L66:
  stop "The sum doesn't fit into @s32"

fun[arkoi] weighted($a.0 @s32, $b.0 @s32, $c.0 @s32, $d.0 @s32, $e.0 @s32, $f.0 @s32) @s32:
L68:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $c.0
  $05.0 @s32 = $d.0
  $06.0 @s32 = $e.0
  $07.0 @s32 = $f.0
  $08.0 @s32 = $02.0
  $09.0 @s32 = $03.0
  $10.0 @s32 = 10
  $11.0 @s32 = mul @s32 $09.0, 10
  $12.0 @bool = status overflow $11.0
  if $12.0 then L70 else L71
L71:
  $13.0 @s32 = add @s32 $08.0, $11.0
  $14.0 @bool = status overflow $13.0
  if $14.0 then L72 else L73
L73:
  $15.0 @s32 = $04.0
  $16.0 @s32 = 100
  $17.0 @s32 = mul @s32 $15.0, 100
  $18.0 @bool = status overflow $17.0
  if $18.0 then L74 else L75
L75:
  $19.0 @s32 = add @s32 $13.0, $17.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L76 else L77
L77:
  $21.0 @s32 = $05.0
  $22.0 @s32 = 1000
  $23.0 @s32 = mul @s32 $21.0, 1000
  $24.0 @bool = status overflow $23.0
  if $24.0 then L78 else L79
L79:
  $25.0 @s32 = add @s32 $19.0, $23.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L80 else L81
L81:
  $27.0 @s32 = $06.0
  $28.0 @s32 = 10000
  $29.0 @s32 = mul @s32 $27.0, 10000
  $30.0 @bool = status overflow $29.0
  if $30.0 then L82 else L83
L83:
  $31.0 @s32 = add @s32 $25.0, $29.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L84 else L85
L85:
  $33.0 @s32 = $07.0
  $34.0 @s32 = 100000
  $35.0 @s32 = mul @s32 $33.0, 100000
  $36.0 @bool = status overflow $35.0
  if $36.0 then L86 else L87
L87:
  $37.0 @s32 = add @s32 $31.0, $35.0
  $38.0 @bool = status overflow $37.0
  if $38.0 then L88 else L89
L89:
  $01.0 @s32 = $37.0
  $39.0 @s32 = $01.0
  ret $39.0
L88:
  stop "The sum doesn't fit into @s32"
L86:
  stop "The product doesn't fit into @s32"
L84:
  stop "The sum doesn't fit into @s32"
L82:
  stop "The product doesn't fit into @s32"
L80:
  stop "The sum doesn't fit into @s32"
L78:
  stop "The product doesn't fit into @s32"
L76:
  stop "The sum doesn't fit into @s32"
L74:
  stop "The product doesn't fit into @s32"
L72:
  stop "The sum doesn't fit into @s32"
L70:
  stop "The product doesn't fit into @s32"

fun[arkoi] sub_float($a.0 @f64, $b.0 @f64) @f64:
L90:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = $03.0
  $06.0 @f64 = sub @f64 $04.0, $05.0
  $01.0 @f64 = $06.0
  $07.0 @f64 = $01.0
  ret $07.0

fun[arkoi] mixed($a.0 @s32, $b.0 @f64, $c.0 @s32, $d.0 @f64) @f64:
L92:
  $02.0 @s32 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @s32 = $c.0
  $05.0 @f64 = $d.0
  $06.0 @s32 = $02.0
  $07.0 @f64 = cast @s32 $06.0
  $08.0 @f64 = $03.0
  $09.0 @f64 = sub @f64 $07.0, $08.0
  $10.0 @s32 = $04.0
  $11.0 @f64 = cast @s32 $10.0
  $12.0 @f64 = $05.0
  $13.0 @f64 = mul @f64 $11.0, $12.0
  $14.0 @f64 = 4
  $15.0 @f64 = sub @f64 $13.0, 4
  $16.0 @f64 = sub @f64 $09.0, $15.0
  $01.0 @f64 = $16.0
  $17.0 @f64 = $01.0
  ret $17.0

fun[arkoi] select($a.0 @s32, $b.0 @s32, $condition.0 @bool) @s32:
L94:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @bool = $condition.0
  $05.0 @bool = $04.0
  if $05.0 then L96 else L97
L97:
  $07.0 @s32 = $03.0
  $01.0 @s32 = $07.0
  goto L95
L95:
  $01.1 @s32 = phi [ L97: $01.0, L96: $01.2 ]
  $08.0 @s32 = $01.1
  ret $08.0
L96:
  $06.0 @s32 = $02.0
  $01.2 @s32 = $06.0
  goto L95

