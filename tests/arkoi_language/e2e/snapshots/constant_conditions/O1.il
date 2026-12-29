fun[c] main() @s32:
L0:
  arg @s32 1
  $04.0 @s32 = call[arkoi] branches, 1
  $06.0 @bool = neq @s32 $04.0, 12
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 5
  $10.0 @s32 = call[arkoi] skipped_loop, 1
  $12.0 @bool = neq @s32 $10.0, 5
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s32 5
  $16.0 @s32 = call[arkoi] removed_assignment, 1
  $18.0 @bool = neq @s32 $16.0, 6
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s32 2
  $22.0 @s32 = call[arkoi] removed_assignment, 1
  $24.0 @bool = neq @s32 $22.0, 3
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s32 7
  $28.0 @s32 = call[arkoi] removed_loop, 1
  $30.0 @bool = neq @s32 $28.0, 207
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s32 1
  $34.0 @s32 = call[arkoi] removed_loop, 1
  $36.0 @bool = neq @s32 $34.0, 401
  if $36.0 then L17 else L18
L18:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.6 @s32 = phi [ L18: $01.0, L2: $01.7, L5: $01.5, L8: $01.4, L14: $01.2, L11: $01.3, L17: $01.1 ]
  ret $01.6
L17:
  $01.1 @s32 = 6
  goto L1
L14:
  $01.2 @s32 = 5
  goto L1
L11:
  $01.3 @s32 = 4
  goto L1
L8:
  $01.4 @s32 = 3
  goto L1
L5:
  $01.5 @s32 = 2
  goto L1
L2:
  $01.7 @s32 = 1
  goto L1

fun[arkoi] branches($n.0 @s32) @s32:
L20:
  $02.0 @s32 = $n.0
  goto L22
L22:
  $08.0 @s32 = add @s32 $02.0, 1
  $09.0 @bool = status overflow $08.0
  if $09.0 then L25 else L26
L26:
  goto L30
L30:
  $21.0 @s32 = add @s32 $08.0, 10
  $22.0 @bool = status overflow $21.0
  if $22.0 then L34 else L35
L35:
  ret $21.0
L34:
  stop "The sum doesn't fit into @s32"
L25:
  stop "The sum doesn't fit into @s32"

fun[arkoi] skipped_loop($n.0 @s32) @s32:
L36:
  $02.0 @s32 = $n.0
  ret $02.0

fun[arkoi] removed_assignment($n.0 @s32) @s32:
L43:
  $02.0 @s32 = $n.0
  goto L56
L56:
  $18.0 @bool = 0
  $21.0 @bool = lth @s32 $02.0, 2
  if $21.0 then L60 else L61
L61:
  $18.1 @bool = phi [ L59: $18.2, L60: $18.0, L56: $18.0 ]
  if $18.1 then L57 else L58
L58:
  goto L47
L47:
  $27.0 @bool = 0
  $30.0 @bool = gth @s32 $02.0, 4
  if $30.0 then L65 else L66
L66:
  $33.0 @bool = equ @s32 $02.0, 2
  if $33.0 then L65 else L67
L67:
  $27.1 @bool = phi [ L65: $27.2, L66: $27.0 ]
  if $27.1 then L62 else L63
L63:
  goto L64
L64:
  $03.2 @s32 = phi [ L69: $03.3, L63: $02.0 ]
  $01.1 @s32 = $03.2
  goto L44
L44:
  $01.2 @s32 = phi [ L64: $01.1, L57: $01.0 ]
  ret $01.2
L62:
  $37.0 @s32 = add @s32 $02.0, 1
  $38.0 @bool = status overflow $37.0
  if $38.0 then L68 else L69
L69:
  $03.3 @s32 = $37.0
  goto L64
L68:
  stop "The sum doesn't fit into @s32"
L65:
  $27.2 @bool = 1
  goto L67
L57:
  $01.0 @s32 = $02.0
  goto L44
L60:
  $24.0 @bool = neq @s32 $02.0, 3
  if $24.0 then L59 else L61
L59:
  $18.2 @bool = 1
  goto L61

fun[arkoi] removed_loop($n.0 @s32) @s32:
L70:
  $02.0 @s32 = $n.0
  goto L87
L87:
  $20.0 @bool = gth @s32 $02.0, 6
  if $20.0 then L89 else L90
L90:
  goto L91
L91:
  $27.0 @s32 = add @s32 $02.0, 400
  $28.0 @bool = status overflow $27.0
  if $28.0 then L94 else L95
L95:
  goto L71
L71:
  $01.2 @s32 = phi [ L93: $01.1, L95: $27.0 ]
  ret $01.2
L94:
  stop "The sum doesn't fit into @s32"
L89:
  $23.0 @s32 = add @s32 $02.0, 200
  $24.0 @bool = status overflow $23.0
  if $24.0 then L92 else L93
L93:
  $01.1 @s32 = $23.0
  goto L71
L92:
  stop "The sum doesn't fit into @s32"

