fun[c] main() @s32:
L0:
  $02.0 @s32 = 5
  arg @s32 5
  $04.0 @s32 = call[arkoi] return_in_loop, 1
  $05.0 @s32 = 10
  $06.0 @bool = neq @s32 $04.0, 10
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 0
  arg @s32 0
  $10.0 @s32 = call[arkoi] return_in_branches, 1
  $11.0 @s32 = 3
  $12.0 @bool = neq @s32 $10.0, 3
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @s32 = 7
  arg @s32 7
  $16.0 @s32 = call[arkoi] return_in_branches, 1
  $17.0 @s32 = 7
  $18.0 @bool = neq @s32 $16.0, 7
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  $20.0 @s32 = 3
  arg @s32 3
  $22.0 @s32 = call[arkoi] return_in_inner_loop, 1
  $23.0 @s32 = 6
  $24.0 @bool = neq @s32 $22.0, 6
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  $26.0 @s32 = 1
  arg @s32 1
  $28.0 @s32 = call[arkoi] loop_in_branch, 1
  $29.0 @s32 = 1
  $30.0 @bool = neq @s32 $28.0, 1
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  $32.0 @s32 = 4
  arg @s32 4
  $34.0 @s32 = call[arkoi] immediate_return, 1
  $35.0 @s32 = 4
  $36.0 @bool = neq @s32 $34.0, 4
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  $38.0 @s32 = 5
  arg @s32 5
  $40.0 @s32 = call[arkoi] literal_condition, 1
  $41.0 @s32 = 5
  $42.0 @bool = neq @s32 $40.0, 5
  if $42.0 then L20 else L21
L21:
  goto L22
L22:
  $44.0 @s32 = 0
  arg @s32 0
  $46.0 @s32 = call[arkoi] loop_in_single_block, 1
  $47.0 @s32 = 0
  $48.0 @bool = neq @s32 $46.0, 0
  if $48.0 then L23 else L24
L24:
  $50.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.8 @s32 = phi [ L24: $01.0, L2: $01.9, L8: $01.6, L14: $01.4, L11: $01.5, L17: $01.3, L20: $01.2, L5: $01.7, L23: $01.1 ]
  $51.0 @s32 = $01.8
  ret $51.0
L23:
  $49.0 @s32 = 8
  $01.1 @s32 = 8
  goto L1
L20:
  $43.0 @s32 = 7
  $01.2 @s32 = 7
  goto L1
L17:
  $37.0 @s32 = 6
  $01.3 @s32 = 6
  goto L1
L14:
  $31.0 @s32 = 5
  $01.4 @s32 = 5
  goto L1
L11:
  $25.0 @s32 = 4
  $01.5 @s32 = 4
  goto L1
L8:
  $19.0 @s32 = 3
  $01.6 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.7 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.9 @s32 = 1
  goto L1

fun[arkoi] return_in_loop($n.0 @s32) @s32:
L26:
  $02.0 @s32 = $n.0
  goto L28
L28:
  $02.1 @s32 = phi [ L34: $02.2, L26: $02.0 ]
  $03.0 @bool = 1
  goto L29
L29:
  $04.0 @s32 = $02.1
  $05.0 @s32 = 1
  $06.0 @s32 = add @s32 $04.0, 1
  $07.0 @bool = status overflow $06.0
  if $07.0 then L31 else L32
L32:
  $02.2 @s32 = $06.0
  $08.0 @s32 = $02.2
  $09.0 @s32 = 10
  $10.0 @bool = equ @s32 $08.0, 10
  if $10.0 then L33 else L34
L34:
  goto L28
L33:
  $11.0 @s32 = $02.2
  $01.0 @s32 = $11.0
  $12.0 @s32 = $01.0
  ret $12.0
L31:
  stop "The sum doesn't fit into @s32"

fun[arkoi] return_in_branches($n.0 @s32) @s32:
L36:
  $02.0 @s32 = $n.0
  goto L38
L38:
  $02.1 @s32 = phi [ L45: $02.2, L36: $02.0 ]
  $03.0 @bool = 1
  goto L39
L39:
  $04.0 @s32 = $02.1
  $05.0 @s32 = 2
  $06.0 @bool = gth @s32 $04.0, 2
  if $06.0 then L41 else L42
L42:
  $08.0 @s32 = $02.1
  $09.0 @s32 = 1
  $10.0 @s32 = add @s32 $08.0, 1
  $11.0 @bool = status overflow $10.0
  if $11.0 then L44 else L45
L45:
  $02.2 @s32 = $10.0
  goto L38
L44:
  stop "The sum doesn't fit into @s32"
L41:
  $07.0 @s32 = $02.1
  $01.0 @s32 = $07.0
  $12.0 @s32 = $01.0
  ret $12.0

fun[arkoi] return_in_inner_loop($n.0 @s32) @s32:
L46:
  $02.0 @s32 = $n.0
  $02.1 @s32 = $02.0
  $03.0 @bool = 1
  goto L51
L51:
  $02.2 @s32 = phi [ L46: $02.1, L55: $02.3 ]
  $04.0 @s32 = $02.2
  $05.0 @s32 = 6
  $06.0 @bool = lth @s32 $04.0, 6
  if $06.0 then L52 else L53
L53:
  $11.0 @bool = 1
  $12.0 @s32 = $02.2
  $01.0 @s32 = $12.0
  $13.0 @s32 = $01.0
  ret $13.0
L52:
  $07.0 @s32 = $02.2
  $08.0 @s32 = 1
  $09.0 @s32 = add @s32 $07.0, 1
  $10.0 @bool = status overflow $09.0
  if $10.0 then L54 else L55
L55:
  $02.3 @s32 = $09.0
  goto L51
L54:
  stop "The sum doesn't fit into @s32"

fun[arkoi] loop_in_branch($n.0 @s32) @s32:
L59:
  $02.0 @s32 = $n.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = 1
  $05.0 @bool = equ @s32 $03.0, 1
  if $05.0 then L61 else L62
L62:
  $07.0 @s32 = $02.0
  $08.0 @s32 = 2
  $09.0 @bool = equ @s32 $07.0, 2
  if $09.0 then L64 else L65
L65:
  goto L70
L70:
  $02.1 @s32 = phi [ L74: $02.2, L65: $02.0 ]
  $12.0 @bool = 1
  goto L71
L71:
  $13.0 @s32 = $02.1
  $14.0 @s32 = 1
  $15.0 @s32 = add @s32 $13.0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L73 else L74
L74:
  $02.2 @s32 = $15.0
  goto L70
L73:
  stop "The sum doesn't fit into @s32"
L64:
  goto L67
L67:
  $10.0 @bool = 1
  $11.0 @s32 = 5
  $02.3 @s32 = 5
  goto L67
L61:
  $06.0 @s32 = $02.0
  $01.0 @s32 = $06.0
  $17.0 @s32 = $01.0
  ret $17.0

fun[arkoi] immediate_return($n.0 @s32) @s32:
L75:
  $02.0 @s32 = $n.0
  $03.0 @bool = 1
  $04.0 @s32 = $02.0
  $01.0 @s32 = $04.0
  $05.0 @s32 = $01.0
  ret $05.0

fun[arkoi] literal_condition($n.0 @s32) @s32:
L80:
  $02.0 @s32 = $n.0
  $03.0 @bool = 1
  $04.0 @s32 = $02.0
  $01.0 @s32 = $04.0
  $05.0 @s32 = $01.0
  ret $05.0

fun[arkoi] loop_in_single_block($n.0 @s32) @s32:
L85:
  $02.0 @s32 = $n.0
  $04.0 @s32 = 1
  $03.0 @s32 = 1
  $06.0 @s32 = 2
  $05.0 @s32 = 2
  $07.0 @s32 = $02.0
  $08.0 @s32 = 0
  $09.0 @bool = equ @s32 $07.0, 0
  if $09.0 then L87 else L88
L88:
  goto L90
L90:
  $05.1 @s32 = phi [ L88: $05.0, L98: $05.2 ]
  $03.1 @s32 = phi [ L88: $03.0, L98: $03.2 ]
  $02.1 @s32 = phi [ L88: $02.0, L98: $02.2 ]
  $11.0 @bool = 1
  goto L91
L91:
  $12.0 @s32 = $03.1
  $13.0 @s32 = $05.1
  $14.0 @s32 = add @s32 $12.0, $13.0
  $15.0 @bool = status overflow $14.0
  if $15.0 then L93 else L94
L94:
  $03.2 @s32 = $14.0
  $16.0 @s32 = $05.1
  $17.0 @s32 = $02.1
  $18.0 @s32 = add @s32 $16.0, $17.0
  $19.0 @bool = status overflow $18.0
  if $19.0 then L95 else L96
L96:
  $05.2 @s32 = $18.0
  $20.0 @s32 = $02.1
  $21.0 @s32 = $03.2
  $22.0 @s32 = add @s32 $20.0, $21.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L97 else L98
L98:
  $02.2 @s32 = $22.0
  goto L90
L97:
  stop "The sum doesn't fit into @s32"
L95:
  stop "The sum doesn't fit into @s32"
L93:
  stop "The sum doesn't fit into @s32"
L87:
  $10.0 @s32 = $02.0
  $01.0 @s32 = $10.0
  $24.0 @s32 = $01.0
  ret $24.0

