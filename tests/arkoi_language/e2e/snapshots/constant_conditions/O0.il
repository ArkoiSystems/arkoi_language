fun[c] main() @s32:
L0:
  $02.0 @s32 = 1
  arg @s32 1
  $04.0 @s32 = call[arkoi] branches, 1
  $05.0 @s32 = 12
  $06.0 @bool = neq @s32 $04.0, 12
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 5
  arg @s32 5
  $10.0 @s32 = call[arkoi] skipped_loop, 1
  $11.0 @s32 = 5
  $12.0 @bool = neq @s32 $10.0, 5
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @s32 = 5
  arg @s32 5
  $16.0 @s32 = call[arkoi] removed_assignment, 1
  $17.0 @s32 = 6
  $18.0 @bool = neq @s32 $16.0, 6
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  $20.0 @s32 = 2
  arg @s32 2
  $22.0 @s32 = call[arkoi] removed_assignment, 1
  $23.0 @s32 = 3
  $24.0 @bool = neq @s32 $22.0, 3
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  $26.0 @s32 = 7
  arg @s32 7
  $28.0 @s32 = call[arkoi] removed_loop, 1
  $29.0 @s32 = 207
  $30.0 @bool = neq @s32 $28.0, 207
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  $32.0 @s32 = 1
  arg @s32 1
  $34.0 @s32 = call[arkoi] removed_loop, 1
  $35.0 @s32 = 401
  $36.0 @bool = neq @s32 $34.0, 401
  if $36.0 then L17 else L18
L18:
  $38.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.6 @s32 = phi [ L18: $01.0, L2: $01.7, L5: $01.5, L8: $01.4, L14: $01.2, L11: $01.3, L17: $01.1 ]
  $39.0 @s32 = $01.6
  ret $39.0
L17:
  $37.0 @s32 = 6
  $01.1 @s32 = 6
  goto L1
L14:
  $31.0 @s32 = 5
  $01.2 @s32 = 5
  goto L1
L11:
  $25.0 @s32 = 4
  $01.3 @s32 = 4
  goto L1
L8:
  $19.0 @s32 = 3
  $01.4 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.5 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.7 @s32 = 1
  goto L1

fun[arkoi] branches($n.0 @s32) @s32:
L20:
  $02.0 @s32 = $n.0
  $03.0 @bool = 1
  goto L22
L22:
  $04.0 @s32 = $02.0
  $05.0 @s32 = 1
  $06.0 @s32 = add @s32 $04.0, 1
  $07.0 @bool = status overflow $06.0
  if $07.0 then L25 else L26
L26:
  $02.6 @s32 = $06.0
  $02.2 @s32 = $02.6
  $12.0 @bool = 0
  goto L30
L30:
  $17.0 @s32 = $02.2
  $18.0 @s32 = 10
  $19.0 @s32 = add @s32 $17.0, 10
  $20.0 @bool = status overflow $19.0
  if $20.0 then L34 else L35
L35:
  $02.3 @s32 = $19.0
  $02.4 @s32 = $02.3
  $21.0 @s32 = $02.4
  $01.0 @s32 = $21.0
  $22.0 @s32 = $01.0
  ret $22.0
L34:
  stop "The sum doesn't fit into @s32"
L25:
  stop "The sum doesn't fit into @s32"

fun[arkoi] skipped_loop($n.0 @s32) @s32:
L36:
  $02.0 @s32 = $n.0
  $02.1 @s32 = $02.0
  $03.0 @bool = 0
  $08.0 @s32 = $02.1
  $01.0 @s32 = $08.0
  $09.0 @s32 = $01.0
  ret $09.0

fun[arkoi] removed_assignment($n.0 @s32) @s32:
L43:
  $02.0 @s32 = $n.0
  $03.0 @bool = 0
  goto L56
L56:
  $16.0 @bool = 0
  $17.0 @s32 = $02.0
  $18.0 @s32 = 2
  $19.0 @bool = lth @s32 $17.0, 2
  if $19.0 then L60 else L61
L61:
  $16.1 @bool = phi [ L59: $16.2, L60: $16.0, L56: $16.0 ]
  $23.0 @bool = $16.1
  if $23.0 then L57 else L58
L58:
  goto L47
L47:
  $02.1 @s32 = $02.0
  $25.0 @bool = 0
  $26.0 @s32 = $02.1
  $27.0 @s32 = 4
  $28.0 @bool = gth @s32 $26.0, 4
  if $28.0 then L65 else L66
L66:
  $29.0 @s32 = $02.1
  $30.0 @s32 = 2
  $31.0 @bool = equ @s32 $29.0, 2
  if $31.0 then L65 else L67
L67:
  $25.1 @bool = phi [ L65: $25.2, L66: $25.0 ]
  $32.0 @bool = $25.1
  if $32.0 then L62 else L63
L63:
  goto L64
L64:
  $02.2 @s32 = phi [ L69: $02.3, L63: $02.1 ]
  $37.0 @s32 = $02.2
  $01.1 @s32 = $37.0
  goto L44
L44:
  $01.2 @s32 = phi [ L64: $01.1, L57: $01.0 ]
  $38.0 @s32 = $01.2
  ret $38.0
L62:
  $33.0 @s32 = $02.1
  $34.0 @s32 = 1
  $35.0 @s32 = add @s32 $33.0, 1
  $36.0 @bool = status overflow $35.0
  if $36.0 then L68 else L69
L69:
  $02.3 @s32 = $35.0
  goto L64
L68:
  stop "The sum doesn't fit into @s32"
L65:
  $25.2 @bool = 1
  goto L67
L57:
  $24.0 @s32 = $02.0
  $01.0 @s32 = $24.0
  goto L44
L60:
  $20.0 @s32 = $02.0
  $21.0 @s32 = 3
  $22.0 @bool = neq @s32 $20.0, 3
  if $22.0 then L59 else L61
L59:
  $16.2 @bool = 1
  goto L61

fun[arkoi] removed_loop($n.0 @s32) @s32:
L70:
  $02.0 @s32 = $n.0
  $03.0 @bool = 1
  $04.0 @bool = 0
  $17.0 @bool = 1
  goto L87
L87:
  $18.0 @s32 = $02.0
  $19.0 @s32 = 6
  $20.0 @bool = gth @s32 $18.0, 6
  if $20.0 then L89 else L90
L90:
  goto L91
L91:
  $25.0 @s32 = $02.0
  $26.0 @s32 = 400
  $27.0 @s32 = add @s32 $25.0, 400
  $28.0 @bool = status overflow $27.0
  if $28.0 then L94 else L95
L95:
  $01.0 @s32 = $27.0
  goto L71
L71:
  $01.2 @s32 = phi [ L93: $01.1, L95: $01.0 ]
  $29.0 @s32 = $01.2
  ret $29.0
L94:
  stop "The sum doesn't fit into @s32"
L89:
  $21.0 @s32 = $02.0
  $22.0 @s32 = 200
  $23.0 @s32 = add @s32 $21.0, 200
  $24.0 @bool = status overflow $23.0
  if $24.0 then L92 else L93
L93:
  $01.1 @s32 = $23.0
  goto L71
L92:
  stop "The sum doesn't fit into @s32"

