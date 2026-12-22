fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] widened_sign, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] widened_unsigned, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] truncated, 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.3 @s32 = phi [ L9: $01.0, L2: $01.4, L5: $01.2, L8: $01.1 ]
  ret $01.3
L8:
  $13.0 @s32 = call[arkoi] truncated, 0
  $01.1 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] widened_unsigned, 0
  $01.2 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] widened_sign, 0
  $01.4 @s32 = $05.0
  goto L1

fun[arkoi] widened_sign() @s32:
L11:
  $07.0 @s32 = -1
  $10.0 @s64 = -1
  $17.0 @bool = neq @s32 -1, -1
  if $17.0 then L13 else L14
L14:
  goto L15
L15:
  $21.0 @bool = neq @s32 $07.0, -1
  if $21.0 then L16 else L17
L17:
  goto L18
L18:
  $25.0 @bool = neq @s64 $10.0, -1
  if $25.0 then L19 else L20
L20:
  goto L21
L21:
  $29.0 @bool = goe @s64 $10.0, 0
  if $29.0 then L22 else L23
L23:
  goto L24
L24:
  $33.0 @f64 = cast @s32 $07.0
  $36.0 @bool = neq @f64 $33.0, -1
  if $36.0 then L25 else L26
L26:
  $01.0 @s32 = 0
  goto L12
L12:
  $01.5 @s32 = phi [ L26: $01.0, L13: $01.6, L16: $01.4, L22: $01.2, L25: $01.1, L19: $01.3 ]
  ret $01.5
L25:
  $01.1 @s32 = 5
  goto L12
L22:
  $01.2 @s32 = 4
  goto L12
L19:
  $01.3 @s32 = 3
  goto L12
L16:
  $01.4 @s32 = 2
  goto L12
L13:
  $01.6 @s32 = 1
  goto L12

fun[arkoi] widened_unsigned() @s32:
L28:
  $09.0 @bool = neq @s32 200, 200
  if $09.0 then L30 else L31
L31:
  goto L32
L32:
  $18.0 @bool = neq @u64 4000000000, 4000000000
  if $18.0 then L33 else L34
L34:
  goto L35
L35:
  $27.0 @bool = neq @u64 18446744073709551615, 18446744073709551615
  if $27.0 then L36 else L37
L37:
  $01.0 @s32 = 0
  goto L29
L29:
  $01.3 @s32 = phi [ L37: $01.0, L30: $01.4, L36: $01.1, L33: $01.2 ]
  ret $01.3
L36:
  $01.1 @s32 = 8
  goto L29
L33:
  $01.2 @s32 = 7
  goto L29
L30:
  $01.4 @s32 = 6
  goto L29

fun[arkoi] truncated() @s32:
L39:
  $02.0 @s32 = 456
  $11.0 @bool = neq @s32 200, 200
  if $11.0 then L41 else L42
L42:
  goto L43
L43:
  $15.0 @s8 = cast @s32 $02.0
  $18.0 @s64 = cast @s8 $15.0
  $21.0 @bool = neq @s64 $18.0, -56
  if $21.0 then L44 else L45
L45:
  $01.0 @s32 = 0
  goto L40
L40:
  $01.2 @s32 = phi [ L45: $01.0, L41: $01.3, L44: $01.1 ]
  ret $01.2
L44:
  $01.1 @s32 = 10
  goto L40
L41:
  $01.3 @s32 = 9
  goto L40

