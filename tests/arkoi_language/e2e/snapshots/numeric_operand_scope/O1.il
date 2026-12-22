fun[c] main() @s32:
L0:
  arg @bool 1
  arg @f64 42.5
  $06.0 @f64 = call[arkoi] select, 2
  $08.0 @bool = equ @f64 $06.0, 42.5
  if $08.0 then L2 else L3
L3:
  $01.0 @s32 = 1
  goto L1
L1:
  $01.1 @s32 = phi [ L2: $01.2, L3: $01.0 ]
  ret $01.1
L2:
  $01.2 @s32 = 0
  goto L1

fun[arkoi] select($condition.0 @bool, $value.0 @f64) @f64:
L5:
  $02.0 @bool = $condition.0
  $03.0 @f64 = $value.0
  if $02.0 then L7 else L8
L8:
  $01.0 @f64 = 0
  goto L6
L6:
  $01.1 @f64 = phi [ L7: $01.2, L8: $01.0 ]
  ret $01.1
L7:
  $01.2 @f64 = $03.0
  goto L6

