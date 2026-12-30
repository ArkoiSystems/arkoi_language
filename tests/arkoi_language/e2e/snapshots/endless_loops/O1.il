fun[c] main() @s32:
L0:
  arg @s32 5
  $04.0 @s32 = call[arkoi] return_in_loop, 1
  $06.0 @bool = neq @s32 $04.0, 10
  if $06.0 then L2 else L4
L4:
  arg @s32 0
  $10.0 @s32 = call[arkoi] return_in_branches, 1
  $12.0 @bool = neq @s32 $10.0, 3
  if $12.0 then L5 else L7
L7:
  arg @s32 7
  $16.0 @s32 = call[arkoi] return_in_branches, 1
  $18.0 @bool = neq @s32 $16.0, 7
  if $18.0 then L8 else L10
L10:
  arg @s32 3
  $22.0 @s32 = call[arkoi] return_in_inner_loop, 1
  $24.0 @bool = neq @s32 $22.0, 6
  if $24.0 then L11 else L13
L13:
  arg @s32 1
  $28.0 @s32 = call[arkoi] loop_in_branch, 1
  $30.0 @bool = neq @s32 $28.0, 1
  if $30.0 then L14 else L16
L16:
  arg @s32 4
  $34.0 @s32 = call[arkoi] immediate_return, 1
  $36.0 @bool = neq @s32 $34.0, 4
  if $36.0 then L17 else L19
L19:
  arg @s32 5
  $40.0 @s32 = call[arkoi] literal_condition, 1
  $42.0 @bool = neq @s32 $40.0, 5
  if $42.0 then L20 else L22
L22:
  arg @s32 0
  $46.0 @s32 = call[arkoi] loop_in_single_block, 1
  $48.0 @bool = neq @s32 $46.0, 0
  if $48.0 then L23 else L25
L25:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.8 @s32 = phi [ L2: $01.9, L8: $01.6, L14: $01.4, L11: $01.5, L17: $01.3, L20: $01.2, L5: $01.7, L23: $01.1, L25: $01.0 ]
  ret $01.8
L23:
  $01.1 @s32 = 8
  goto L1
L20:
  $01.2 @s32 = 7
  goto L1
L17:
  $01.3 @s32 = 6
  goto L1
L14:
  $01.4 @s32 = 5
  goto L1
L11:
  $01.5 @s32 = 4
  goto L1
L8:
  $01.6 @s32 = 3
  goto L1
L5:
  $01.7 @s32 = 2
  goto L1
L2:
  $01.9 @s32 = 1
  goto L1

fun[arkoi] return_in_loop($n.0 @s32) @s32:
L26:
  $02.0 @s32 = $n.0
  goto L28
L28:
  $03.1 @s32 = phi [ L35: $03.2, L26: $02.0 ]
  goto L29
L29:
  $08.0 @s32 = add @s32 $03.1, 1
  $09.0 @bool = status overflow $08.0
  if $09.0 then L31 else L32
L32:
  $03.2 @s32 = $08.0
  $12.0 @bool = equ @s32 $08.0, 10
  if $12.0 then L33 else L35
L35:
  goto L28
L33:
  ret $08.0
L31:
  stop "The sum doesn't fit into @s32"

fun[arkoi] return_in_branches($n.0 @s32) @s32:
L36:
  $02.0 @s32 = $n.0
  goto L38
L38:
  $03.1 @s32 = phi [ L45: $03.2, L36: $02.0 ]
  goto L39
L39:
  $08.0 @bool = gth @s32 $03.1, 2
  if $08.0 then L41 else L42
L42:
  $12.0 @s32 = add @s32 $03.1, 1
  $13.0 @bool = status overflow $12.0
  if $13.0 then L44 else L45
L45:
  $03.2 @s32 = $12.0
  goto L38
L44:
  stop "The sum doesn't fit into @s32"
L41:
  ret $03.1

fun[arkoi] return_in_inner_loop($n.0 @s32) @s32:
L46:
  $02.0 @s32 = $n.0
  goto L51
L51:
  $03.2 @s32 = phi [ L46: $02.0, L55: $03.3 ]
  $08.0 @bool = lth @s32 $03.2, 6
  if $08.0 then L52 else L56
L56:
  ret $03.2
L52:
  $11.0 @s32 = add @s32 $03.2, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L54 else L55
L55:
  $03.3 @s32 = $11.0
  goto L51
L54:
  stop "The sum doesn't fit into @s32"

fun[arkoi] loop_in_branch($n.0 @s32) @s32:
L59:
  $02.0 @s32 = $n.0
  $07.0 @bool = equ @s32 $02.0, 1
  if $07.0 then L61 else L62
L62:
  $11.0 @bool = equ @s32 $02.0, 2
  if $11.0 then L67 else L65
L65:
  goto L70
L70:
  $03.1 @s32 = phi [ L74: $03.2, L65: $02.0 ]
  goto L71
L71:
  $17.0 @s32 = add @s32 $03.1, 1
  $18.0 @bool = status overflow $17.0
  if $18.0 then L73 else L74
L74:
  $03.2 @s32 = $17.0
  goto L70
L73:
  stop "The sum doesn't fit into @s32"
L67:
  goto L67
L61:
  ret $02.0

fun[arkoi] immediate_return($n.0 @s32) @s32:
L75:
  $02.0 @s32 = $n.0
  ret $02.0

fun[arkoi] literal_condition($n.0 @s32) @s32:
L80:
  $02.0 @s32 = $n.0
  ret $02.0

fun[arkoi] loop_in_single_block($n.0 @s32) @s32:
L85:
  $02.0 @s32 = $n.0
  $05.0 @s32 = 1
  $07.0 @s32 = 2
  $11.0 @bool = equ @s32 $02.0, 0
  if $11.0 then L87 else L89
L89:
  goto L90
L90:
  $07.1 @s32 = phi [ L98: $07.2, L89: $07.0 ]
  $05.1 @s32 = phi [ L98: $05.2, L89: $05.0 ]
  $03.1 @s32 = phi [ L98: $03.2, L89: $02.0 ]
  goto L91
L91:
  $16.0 @s32 = add @s32 $05.1, $07.1
  $17.0 @bool = status overflow $16.0
  if $17.0 then L93 else L94
L94:
  $05.2 @s32 = $16.0
  $20.0 @s32 = add @s32 $07.1, $03.1
  $21.0 @bool = status overflow $20.0
  if $21.0 then L95 else L96
L96:
  $07.2 @s32 = $20.0
  $24.0 @s32 = add @s32 $03.1, $16.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L97 else L98
L98:
  $03.2 @s32 = $24.0
  goto L90
L97:
  stop "The sum doesn't fit into @s32"
L95:
  stop "The sum doesn't fit into @s32"
L93:
  stop "The sum doesn't fit into @s32"
L87:
  ret $02.0

