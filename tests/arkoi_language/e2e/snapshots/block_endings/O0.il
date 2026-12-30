fun[c] main() @s32:
L0:
  $02.0 @s32 = 5
  arg @s32 5
  $04.0 @s32 = call[arkoi] return_in_loop, 1
  $05.0 @s32 = 5
  $06.0 @bool = neq @s32 $04.0, 5
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 20
  arg @s32 20
  $10.0 @s32 = call[arkoi] return_in_loop, 1
  $11.0 @s32 = 99
  $12.0 @bool = neq @s32 $10.0, 99
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @s32 = 5
  arg @s32 5
  $16.0 @s32 = call[arkoi] return_after_loop_body, 1
  $17.0 @s32 = 6
  $18.0 @bool = neq @s32 $16.0, 6
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  $20.0 @s32 = 0
  arg @s32 0
  $22.0 @s32 = call[arkoi] loop_in_branches, 1
  $23.0 @s32 = 10
  $24.0 @bool = neq @s32 $22.0, 10
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  $26.0 @s32 = 1
  arg @s32 1
  $28.0 @s32 = call[arkoi] loop_in_branches, 1
  $29.0 @s32 = 20
  $30.0 @bool = neq @s32 $28.0, 20
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  $32.0 @s32 = 2
  arg @s32 2
  $34.0 @s32 = call[arkoi] loop_in_branches, 1
  $35.0 @s32 = 2
  $36.0 @bool = neq @s32 $34.0, 2
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  $38.0 @s32 = 10
  arg @s32 10
  $40.0 @s32 = call[arkoi] branch_ends_loop, 1
  $41.0 @s32 = 5
  $42.0 @bool = neq @s32 $40.0, 5
  if $42.0 then L20 else L21
L21:
  goto L22
L22:
  $44.0 @s32 = 4
  arg @s32 4
  $46.0 @s32 = call[arkoi] nested_loops, 1
  $47.0 @s32 = 12
  $48.0 @bool = neq @s32 $46.0, 12
  if $48.0 then L23 else L24
L24:
  goto L25
L25:
  $50.0 @s32 = 1
  arg @s32 1
  $52.0 @s32 = call[arkoi] unreachable_code, 1
  $53.0 @s32 = 10
  $54.0 @bool = neq @s32 $52.0, 10
  if $54.0 then L26 else L27
L27:
  goto L28
L28:
  $56.0 @s32 = 2
  arg @s32 2
  $58.0 @s32 = call[arkoi] unreachable_code, 1
  $59.0 @s32 = 20
  $60.0 @bool = neq @s32 $58.0, 20
  if $60.0 then L29 else L30
L30:
  $62.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.10 @s32 = phi [ L8: $01.8, L14: $01.6, L30: $01.0, L11: $01.7, L17: $01.5, L20: $01.4, L2: $01.11, L26: $01.2, L5: $01.9, L23: $01.3, L29: $01.1 ]
  $63.0 @s32 = $01.10
  ret $63.0
L29:
  $61.0 @s32 = 10
  $01.1 @s32 = 10
  goto L1
L26:
  $55.0 @s32 = 9
  $01.2 @s32 = 9
  goto L1
L23:
  $49.0 @s32 = 8
  $01.3 @s32 = 8
  goto L1
L20:
  $43.0 @s32 = 7
  $01.4 @s32 = 7
  goto L1
L17:
  $37.0 @s32 = 6
  $01.5 @s32 = 6
  goto L1
L14:
  $31.0 @s32 = 5
  $01.6 @s32 = 5
  goto L1
L11:
  $25.0 @s32 = 4
  $01.7 @s32 = 4
  goto L1
L8:
  $19.0 @s32 = 3
  $01.8 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.9 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.11 @s32 = 1
  goto L1

fun[arkoi] return_in_loop($n.0 @s32) @s32:
L32:
  $02.0 @s32 = $n.0
  goto L34
L34:
  $03.0 @s32 = $02.0
  $04.0 @s32 = 10
  $05.0 @bool = lth @s32 $03.0, 10
  if $05.0 then L35 else L36
L36:
  $07.0 @s32 = 99
  $01.0 @s32 = 99
  goto L33
L33:
  $01.1 @s32 = phi [ L35: $01.2, L36: $01.0 ]
  $08.0 @s32 = $01.1
  ret $08.0
L35:
  $06.0 @s32 = $02.0
  $01.2 @s32 = $06.0
  goto L33

fun[arkoi] return_after_loop_body($n.0 @s32) @s32:
L37:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $03.0 @s32 = $04.0
  goto L39
L39:
  $05.0 @s32 = $03.0
  $06.0 @s32 = 10
  $07.0 @bool = lth @s32 $05.0, 10
  if $07.0 then L40 else L41
L41:
  $13.0 @s32 = 99
  $01.0 @s32 = 99
  goto L38
L38:
  $01.1 @s32 = phi [ L43: $01.2, L41: $01.0 ]
  $14.0 @s32 = $01.1
  ret $14.0
L40:
  $08.0 @s32 = $03.0
  $09.0 @s32 = 1
  $10.0 @s32 = add @s32 $08.0, 1
  $11.0 @bool = status overflow $10.0
  if $11.0 then L42 else L43
L43:
  $03.1 @s32 = $10.0
  $12.0 @s32 = $03.1
  $01.2 @s32 = $12.0
  goto L38
L42:
  stop "The sum doesn't fit into @s32"

fun[arkoi] loop_in_branches($n.0 @s32) @s32:
L44:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $03.0 @s32 = $04.0
  $05.0 @s32 = $02.0
  $06.0 @s32 = 0
  $07.0 @bool = equ @s32 $05.0, 0
  if $07.0 then L46 else L47
L47:
  $15.0 @s32 = $02.0
  $16.0 @s32 = 1
  $17.0 @bool = equ @s32 $15.0, 1
  if $17.0 then L54 else L55
L55:
  goto L56
L56:
  $03.1 @s32 = phi [ L59: $03.2, L55: $03.0 ]
  goto L48
L48:
  $03.4 @s32 = phi [ L51: $03.5, L56: $03.1 ]
  $25.0 @s32 = $03.4
  $01.0 @s32 = $25.0
  $26.0 @s32 = $01.0
  ret $26.0
L54:
  goto L57
L57:
  $03.2 @s32 = phi [ L61: $03.3, L54: $03.0 ]
  $18.0 @s32 = $03.2
  $19.0 @s32 = 20
  $20.0 @bool = lth @s32 $18.0, 20
  if $20.0 then L58 else L59
L59:
  goto L56
L58:
  $21.0 @s32 = $03.2
  $22.0 @s32 = 1
  $23.0 @s32 = add @s32 $21.0, 1
  $24.0 @bool = status overflow $23.0
  if $24.0 then L60 else L61
L61:
  $03.3 @s32 = $23.0
  goto L57
L60:
  stop "The sum doesn't fit into @s32"
L46:
  goto L49
L49:
  $03.5 @s32 = phi [ L53: $03.6, L46: $03.0 ]
  $08.0 @s32 = $03.5
  $09.0 @s32 = 10
  $10.0 @bool = lth @s32 $08.0, 10
  if $10.0 then L50 else L51
L51:
  goto L48
L50:
  $11.0 @s32 = $03.5
  $12.0 @s32 = 1
  $13.0 @s32 = add @s32 $11.0, 1
  $14.0 @bool = status overflow $13.0
  if $14.0 then L52 else L53
L53:
  $03.6 @s32 = $13.0
  goto L49
L52:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branch_ends_loop($limit.0 @s32) @s32:
L62:
  $02.0 @s32 = $limit.0
  $04.0 @s32 = 0
  $03.0 @s32 = 0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  goto L64
L64:
  $05.1 @s32 = phi [ L71: $05.2, L62: $05.0 ]
  $03.1 @s32 = phi [ L71: $03.2, L62: $03.0 ]
  $07.0 @s32 = $05.1
  $08.0 @s32 = $02.0
  $09.0 @bool = lth @s32 $07.0, $08.0
  if $09.0 then L65 else L66
L66:
  $29.0 @s32 = $03.1
  $01.0 @s32 = $29.0
  $30.0 @s32 = $01.0
  ret $30.0
L65:
  $10.0 @s32 = $05.1
  $11.0 @s32 = 1
  $12.0 @s32 = add @s32 $10.0, 1
  $13.0 @bool = status overflow $12.0
  if $13.0 then L67 else L68
L68:
  $05.2 @s32 = $12.0
  $14.0 @s32 = $05.2
  $15.0 @s32 = 2
  $16.0 @bool = equ @s32 2, 0
  if $16.0 then L72 else L73
L73:
  $17.0 @bool = equ @s32 2, -1
  if $17.0 then L76 else L75
L75:
  $19.0 @s32 = div @s32 $14.0, 2
  $20.0 @s32 = 2
  $21.0 @s32 = mul @s32 $19.0, 2
  $22.0 @bool = status overflow $21.0
  if $22.0 then L77 else L78
L78:
  $23.0 @s32 = $05.2
  $24.0 @bool = equ @s32 $21.0, $23.0
  if $24.0 then L69 else L70
L70:
  goto L71
L71:
  $03.2 @s32 = phi [ L80: $03.3, L70: $03.1 ]
  goto L64
L69:
  $25.0 @s32 = $03.1
  $26.0 @s32 = 1
  $27.0 @s32 = add @s32 $25.0, 1
  $28.0 @bool = status overflow $27.0
  if $28.0 then L79 else L80
L80:
  $03.3 @s32 = $27.0
  goto L71
L79:
  stop "The sum doesn't fit into @s32"
L77:
  stop "The product doesn't fit into @s32"
L76:
  $18.0 @bool = equ @s32 $14.0, -2147483648
  if $18.0 then L74 else L75
L74:
  stop "The quotient doesn't fit into @s32"
L72:
  stop "Division by zero"
L67:
  stop "The sum doesn't fit into @s32"

fun[arkoi] nested_loops($n.0 @s32) @s32:
L81:
  $02.0 @s32 = $n.0
  $04.0 @s32 = 0
  $03.0 @s32 = 0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  goto L83
L83:
  $05.1 @s32 = phi [ L90: $05.2, L81: $05.0 ]
  $03.1 @s32 = phi [ L90: $03.2, L81: $03.0 ]
  $07.0 @s32 = $05.1
  $08.0 @s32 = $02.0
  $09.0 @bool = lth @s32 $07.0, $08.0
  if $09.0 then L84 else L85
L85:
  $27.0 @s32 = $03.1
  $01.0 @s32 = $27.0
  $28.0 @s32 = $01.0
  ret $28.0
L84:
  $10.0 @s32 = $05.1
  $11.0 @s32 = 1
  $12.0 @s32 = add @s32 $10.0, 1
  $13.0 @bool = status overflow $12.0
  if $13.0 then L86 else L87
L87:
  $05.2 @s32 = $12.0
  $15.0 @s32 = 0
  $14.0 @s32 = 0
  goto L88
L88:
  $14.1 @s32 = phi [ L94: $14.2, L87: $14.0 ]
  $03.2 @s32 = phi [ L94: $03.3, L87: $03.1 ]
  $16.0 @s32 = $14.1
  $17.0 @s32 = 3
  $18.0 @bool = lth @s32 $16.0, 3
  if $18.0 then L89 else L90
L90:
  goto L83
L89:
  $19.0 @s32 = $14.1
  $20.0 @s32 = 1
  $21.0 @s32 = add @s32 $19.0, 1
  $22.0 @bool = status overflow $21.0
  if $22.0 then L91 else L92
L92:
  $14.2 @s32 = $21.0
  $23.0 @s32 = $03.2
  $24.0 @s32 = 1
  $25.0 @s32 = add @s32 $23.0, 1
  $26.0 @bool = status overflow $25.0
  if $26.0 then L93 else L94
L94:
  $03.3 @s32 = $25.0
  goto L88
L93:
  stop "The sum doesn't fit into @s32"
L91:
  stop "The sum doesn't fit into @s32"
L86:
  stop "The sum doesn't fit into @s32"

fun[arkoi] unreachable_code($n.0 @s32) @s32:
L95:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $03.0 @s32 = $04.0
  $05.0 @s32 = $03.0
  $06.0 @s32 = 1
  $07.0 @bool = equ @s32 $05.0, 1
  if $07.0 then L97 else L98
L98:
  $09.0 @s32 = 20
  $01.0 @s32 = 20
  goto L96
L96:
  $01.1 @s32 = phi [ L97: $01.2, L98: $01.0 ]
  $10.0 @s32 = $01.1
  ret $10.0
L97:
  $08.0 @s32 = 10
  $01.2 @s32 = 10
  goto L96

