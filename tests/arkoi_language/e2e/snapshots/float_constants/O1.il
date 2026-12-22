fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] doubles, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] singles, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.2 @s32 = phi [ L6: $01.0, L2: $01.3, L5: $01.1 ]
  ret $01.2
L5:
  $09.0 @s32 = call[arkoi] singles, 0
  $01.1 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] doubles, 0
  $01.3 @s32 = $05.0
  goto L1

fun[arkoi] doubles() @s32:
L8:
  $06.0 @bool = equ @f64 1e-07, 0
  if $06.0 then L10 else L11
L11:
  goto L12
L12:
  $12.0 @bool = equ @f64 1.0000001, 1
  if $12.0 then L13 else L14
L14:
  goto L15
L15:
  $18.0 @f64 = mul @f64 3.141592653589793, 1e+09
  $20.0 @bool = gth @f64 $18.0, 3141592654
  if $20.0 then L16 else L17
L17:
  $01.0 @s32 = 0
  goto L9
L9:
  $01.3 @s32 = phi [ L17: $01.0, L10: $01.4, L13: $01.2, L16: $01.1 ]
  ret $01.3
L16:
  $01.1 @s32 = 3
  goto L9
L13:
  $01.2 @s32 = 2
  goto L9
L10:
  $01.4 @s32 = 1
  goto L9

fun[arkoi] singles() @s32:
L19:
  $06.0 @bool = equ @f32 1.5e-07, 0
  if $06.0 then L21 else L22
L22:
  goto L23
L23:
  $12.0 @bool = equ @f32 1.0000001, 1
  if $12.0 then L24 else L25
L25:
  $01.0 @s32 = 0
  goto L20
L20:
  $01.2 @s32 = phi [ L25: $01.0, L21: $01.3, L24: $01.1 ]
  ret $01.2
L24:
  $01.1 @s32 = 5
  goto L20
L21:
  $01.3 @s32 = 4
  goto L20

