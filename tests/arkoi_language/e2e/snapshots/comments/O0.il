fun[c] main() @s32:
L0:
  $03.0 @s32 = 0
  $02.0 @s32 = 0
  $04.0 @s32 = 1
  $05.0 @s32 = 2
  arg @s32 1
  arg @s32 2
  $08.0 @s32 = call[arkoi] add, 2
  $09.0 @s32 = 3
  $10.0 @bool = neq @s32 $08.0, 3
  if $10.0 then L2 else L3
L3:
  $12.0 @s32 = 2
  $13.0 @s32 = 2
  arg @s32 2
  arg @s32 2
  $16.0 @s32 = call[arkoi] add, 2
  $17.0 @s32 = 4
  $18.0 @bool = neq @s32 $16.0, 4
  if $18.0 then L5 else L6
L6:
  $20.0 @s32 = 0
  $02.1 @s32 = 0
  goto L7
L7:
  $02.2 @s32 = phi [ L5: $02.3, L6: $02.1 ]
  goto L4
L4:
  $02.4 @s32 = phi [ L2: $02.5, L7: $02.2 ]
  goto L8
L8:
  $21.0 @s32 = $02.4
  $22.0 @s32 = 0
  $23.0 @bool = gth @s32 $21.0, 0
  if $23.0 then L9 else L10
L10:
  $25.0 @s32 = call[arkoi] print_nothing, 0
  $26.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.1 @s32 = phi [ L9: $01.2, L10: $01.0 ]
  $27.0 @s32 = $01.1
  ret $27.0
L9:
  $24.0 @s32 = $02.4
  $01.2 @s32 = $24.0
  goto L1
L5:
  $19.0 @s32 = 2
  $02.3 @s32 = 2
  goto L7
L2:
  $11.0 @s32 = 1
  $02.5 @s32 = 1
  goto L4

fun[arkoi] add($left.0 @s32, $right.0 @s32) @s32:
L11:
  $02.0 @s32 = $left.0
  $03.0 @s32 = $right.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = $03.0
  $06.0 @s32 = add @s32 $04.0, $05.0
  $07.0 @bool = status overflow $06.0
  if $07.0 then L13 else L14
L14:
  $01.0 @s32 = $06.0
  $08.0 @s32 = $01.0
  ret $08.0
L13:
  stop "The sum doesn't fit into @s32"

fun[arkoi] print_nothing() @s32:
L15:
  $02.0 @s32 = 0
  $01.0 @s32 = 0
  $03.0 @s32 = 0
  ret 0

