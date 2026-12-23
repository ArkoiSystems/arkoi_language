fun[c] main() @s32:
L0:
  $02.0 @s32 = 41
  $06.0 @s32 = add @s32 41, 1
  $08.0 @bool = neq @s32 $06.0, 42
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  $12.0 @s32 = sub @s32 $02.0, 1
  $14.0 @bool = neq @s32 $12.0, 40
  if $14.0 then L5 else L6
L6:
  goto L7
L7:
  $18.0 @s32 = sub @s32 $02.0, -1
  $20.0 @bool = neq @s32 $18.0, 42
  if $20.0 then L8 else L9
L9:
  goto L10
L10:
  $24.0 @s32 = add @s32 -1, 1
  $26.0 @bool = neq @s32 $24.0, 0
  if $26.0 then L11 else L12
L12:
  goto L13
L13:
  $31.0 @bool = neq @s32 101, 101
  if $31.0 then L14 else L15
L15:
  goto L16
L16:
  $36.0 @bool = neq @s32 46, 46
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  $41.0 @bool = neq @s32 69, 69
  if $41.0 then L20 else L21
L21:
  goto L22
L22:
  $47.0 @bool = neq @u32 0, 0
  if $47.0 then L23 else L24
L24:
  goto L25
L25:
  $51.0 @s32 = add @s32 255, 10
  $53.0 @s32 = add @s32 $51.0, 15
  $56.0 @s32 = sub @s32 1000, 720
  $57.0 @bool = neq @s32 $53.0, $56.0
  if $57.0 then L26 else L27
L27:
  goto L28
L28:
  $62.0 @u8 = sub @u8 5, 1
  $64.0 @bool = neq @u8 $62.0, 4
  if $64.0 then L29 else L30
L30:
  goto L31
L31:
  $68.0 @f64 = add @f64 0.1, 0.2
  $70.0 @bool = equ @f64 $68.0, 0.3
  if $70.0 then L32 else L33
L33:
  goto L34
L34:
  $72.0 @bool = 0
  $76.0 @bool = neq @s32 10, 10
  if $76.0 then L38 else L39
L39:
  $80.0 @bool = neq @s32 0, 0
  if $80.0 then L38 else L40
L40:
  $72.1 @bool = phi [ L38: $72.2, L39: $72.0 ]
  if $72.1 then L35 else L36
L36:
  goto L37
L37:
  $83.0 @bool = 0
  $87.0 @bool = neq @s32 92, 92
  if $87.0 then L44 else L45
L45:
  $91.0 @bool = neq @s32 39, 39
  if $91.0 then L44 else L46
L46:
  $83.1 @bool = phi [ L44: $83.2, L45: $83.0 ]
  if $83.1 then L41 else L42
L42:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.13 @s32 = phi [ L2: $01.14, L26: $01.5, L20: $01.7, L35: $01.2, L32: $01.3, L42: $01.0, L23: $01.6, L29: $01.4, L5: $01.12, L41: $01.1, L17: $01.8, L11: $01.10, L14: $01.9, L8: $01.11 ]
  ret $01.13
L41:
  $01.1 @s32 = 13
  goto L1
L44:
  $83.2 @bool = 1
  goto L46
L35:
  $01.2 @s32 = 12
  goto L1
L38:
  $72.2 @bool = 1
  goto L40
L32:
  $01.3 @s32 = 11
  goto L1
L29:
  $01.4 @s32 = 10
  goto L1
L26:
  $01.5 @s32 = 9
  goto L1
L23:
  $01.6 @s32 = 8
  goto L1
L20:
  $01.7 @s32 = 7
  goto L1
L17:
  $01.8 @s32 = 6
  goto L1
L14:
  $01.9 @s32 = 5
  goto L1
L11:
  $01.10 @s32 = 4
  goto L1
L8:
  $01.11 @s32 = 3
  goto L1
L5:
  $01.12 @s32 = 2
  goto L1
L2:
  $01.14 @s32 = 1
  goto L1

