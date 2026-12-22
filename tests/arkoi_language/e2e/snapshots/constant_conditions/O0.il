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
  $04.0 @s32 = $02.0
  $05.0 @s32 = 1
  $06.0 @s32 = add @s32 $04.0, 1
  $02.6 @s32 = $06.0
  $02.2 @s32 = $02.6
  $10.0 @bool = 0
  $14.0 @s32 = $02.2
  $15.0 @s32 = 10
  $16.0 @s32 = add @s32 $14.0, 10
  $02.3 @s32 = $16.0
  $02.4 @s32 = $02.3
  $17.0 @s32 = $02.4
  $01.0 @s32 = $17.0
  $18.0 @s32 = $01.0
  ret $18.0

fun[arkoi] skipped_loop($n.0 @s32) @s32:
L28:
  $02.0 @s32 = $n.0
  $02.1 @s32 = $02.0
  $03.0 @bool = 0
  $07.0 @s32 = $02.1
  $01.0 @s32 = $07.0
  $08.0 @s32 = $01.0
  ret $08.0

fun[arkoi] removed_assignment($n.0 @s32) @s32:
L33:
  $02.0 @s32 = $n.0
  $03.0 @bool = 0
  goto L44
L44:
  $15.0 @bool = 0
  $16.0 @s32 = $02.0
  $17.0 @s32 = 2
  $18.0 @bool = lth @s32 $16.0, 2
  if $18.0 then L48 else L49
L49:
  $15.1 @bool = phi [ L47: $15.2, L48: $15.0, L44: $15.0 ]
  $22.0 @bool = $15.1
  if $22.0 then L45 else L46
L46:
  goto L37
L37:
  $02.1 @s32 = $02.0
  $24.0 @bool = 0
  $25.0 @s32 = $02.1
  $26.0 @s32 = 4
  $27.0 @bool = gth @s32 $25.0, 4
  if $27.0 then L53 else L54
L54:
  $28.0 @s32 = $02.1
  $29.0 @s32 = 2
  $30.0 @bool = equ @s32 $28.0, 2
  if $30.0 then L53 else L55
L55:
  $24.1 @bool = phi [ L53: $24.2, L54: $24.0 ]
  $31.0 @bool = $24.1
  if $31.0 then L50 else L51
L51:
  goto L52
L52:
  $02.2 @s32 = phi [ L50: $02.3, L51: $02.1 ]
  $35.0 @s32 = $02.2
  $01.1 @s32 = $35.0
  goto L34
L34:
  $01.2 @s32 = phi [ L52: $01.1, L45: $01.0 ]
  $36.0 @s32 = $01.2
  ret $36.0
L50:
  $32.0 @s32 = $02.1
  $33.0 @s32 = 1
  $34.0 @s32 = add @s32 $32.0, 1
  $02.3 @s32 = $34.0
  goto L52
L53:
  $24.2 @bool = 1
  goto L55
L45:
  $23.0 @s32 = $02.0
  $01.0 @s32 = $23.0
  goto L34
L48:
  $19.0 @s32 = $02.0
  $20.0 @s32 = 3
  $21.0 @bool = neq @s32 $19.0, 3
  if $21.0 then L47 else L49
L47:
  $15.2 @bool = 1
  goto L49

fun[arkoi] removed_loop($n.0 @s32) @s32:
L56:
  $02.0 @s32 = $n.0
  $03.0 @bool = 1
  $04.0 @bool = 0
  $16.0 @bool = 1
  goto L71
L71:
  $17.0 @s32 = $02.0
  $18.0 @s32 = 6
  $19.0 @bool = gth @s32 $17.0, 6
  if $19.0 then L73 else L74
L74:
  $23.0 @s32 = $02.0
  $24.0 @s32 = 400
  $25.0 @s32 = add @s32 $23.0, 400
  $01.0 @s32 = $25.0
  goto L57
L57:
  $01.2 @s32 = phi [ L74: $01.0, L73: $01.1 ]
  $26.0 @s32 = $01.2
  ret $26.0
L73:
  $20.0 @s32 = $02.0
  $21.0 @s32 = 200
  $22.0 @s32 = add @s32 $20.0, 200
  $01.1 @s32 = $22.0
  goto L57

