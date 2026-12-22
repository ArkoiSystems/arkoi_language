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
  $06.0 @s32 = add @s32 $02.0, 1
  $16.0 @s32 = add @s32 $06.0, 10
  ret $16.0

fun[arkoi] skipped_loop($n.0 @s32) @s32:
L28:
  $02.0 @s32 = $n.0
  ret $02.0

fun[arkoi] removed_assignment($n.0 @s32) @s32:
L33:
  $02.0 @s32 = $n.0
  goto L44
L44:
  $15.0 @bool = 0
  $18.0 @bool = lth @s32 $02.0, 2
  if $18.0 then L48 else L49
L49:
  $15.1 @bool = phi [ L47: $15.2, L48: $15.0, L44: $15.0 ]
  if $15.1 then L45 else L46
L46:
  goto L37
L37:
  $02.1 @s32 = $02.0
  $24.0 @bool = 0
  $27.0 @bool = gth @s32 $02.0, 4
  if $27.0 then L53 else L54
L54:
  $30.0 @bool = equ @s32 $02.1, 2
  if $30.0 then L53 else L55
L55:
  $24.1 @bool = phi [ L53: $24.2, L54: $24.0 ]
  if $24.1 then L50 else L51
L51:
  goto L52
L52:
  $02.2 @s32 = phi [ L50: $02.3, L51: $02.1 ]
  $01.1 @s32 = $02.2
  goto L34
L34:
  $01.2 @s32 = phi [ L52: $01.1, L45: $01.0 ]
  ret $01.2
L50:
  $34.0 @s32 = add @s32 $02.1, 1
  $02.3 @s32 = $34.0
  goto L52
L53:
  $24.2 @bool = 1
  goto L55
L45:
  $01.0 @s32 = $02.0
  goto L34
L48:
  $21.0 @bool = neq @s32 $02.0, 3
  if $21.0 then L47 else L49
L47:
  $15.2 @bool = 1
  goto L49

fun[arkoi] removed_loop($n.0 @s32) @s32:
L56:
  $02.0 @s32 = $n.0
  goto L71
L71:
  $19.0 @bool = gth @s32 $02.0, 6
  if $19.0 then L73 else L74
L74:
  $25.0 @s32 = add @s32 $02.0, 400
  $01.0 @s32 = $25.0
  goto L57
L57:
  $01.2 @s32 = phi [ L74: $01.0, L73: $01.1 ]
  ret $01.2
L73:
  $22.0 @s32 = add @s32 $02.0, 200
  $01.1 @s32 = $22.0
  goto L57

