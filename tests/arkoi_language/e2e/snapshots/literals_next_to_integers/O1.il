fun[c] main() @s32:
L0:
  $08.0 @f64 = mul @f64 3, 1.5
  $11.0 @bool = neq @f64 $08.0, 4.5
  if $11.0 then L2 else L3
L3:
  goto L4
L4:
  $18.0 @f64 = div @f64 -7, 2
  $20.0 @bool = neq @f64 $18.0, -3.5
  if $20.0 then L5 else L6
L6:
  goto L7
L7:
  $27.0 @f64 = add @f64 0.5, 255
  $29.0 @bool = neq @f64 $27.0, 255.5
  if $29.0 then L8 else L9
L9:
  goto L10
L10:
  $36.0 @f64 = add @f64 0.5, 1
  $37.0 @f64 = mul @f64 3, $36.0
  $39.0 @bool = neq @f64 $37.0, 4.5
  if $39.0 then L11 else L12
L12:
  goto L13
L13:
  $47.0 @bool = equ @f64 9007199254740992, 9007199254740992
  if $47.0 then L19 else L18
L18:
  $48.0 @bool = loe @f64 9007199254740992, 9007199254740992
  goto L17
L17:
  $45.1 @bool = phi [ L20: $45.3, L21: $45.2, L18: $48.0 ]
  if $45.1 then L14 else L15
L15:
  goto L16
L16:
  $56.0 @bool = equ @s32 2, 0
  if $56.0 then L25 else L26
L26:
  $57.0 @bool = equ @s32 2, -1
  if $57.0 then L29 else L28
L28:
  $59.0 @s32 = div @s32 3, 2
  $61.0 @bool = neq @s32 $59.0, 1
  if $61.0 then L22 else L23
L23:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.6 @s32 = phi [ L23: $01.0, L5: $01.5, L11: $01.3, L8: $01.4, L14: $01.2, L22: $01.1, L2: $01.7 ]
  ret $01.6
L22:
  $01.1 @s32 = 6
  goto L1
L29:
  $58.0 @bool = equ @s32 3, -2147483648
  if $58.0 then L27 else L28
L27:
  stop "The quotient doesn't fit into @s32"
L25:
  stop "Division by zero"
L14:
  $01.2 @s32 = 5
  goto L1
L19:
  $49.0 @bool = equ @f64 9007199254740992, 9223372036854775808
  if $49.0 then L20 else L21
L21:
  $51.0 @bool = loe @s64 9007199254740993, 9007199254740992
  $45.2 @bool = $51.0
  goto L17
L20:
  $45.3 @bool = 1
  goto L17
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

