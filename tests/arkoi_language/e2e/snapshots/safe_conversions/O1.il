fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] small_integers, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] mixed_comparisons, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] small_divisions, 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.3 @s32 = phi [ L9: $01.0, L2: $01.4, L5: $01.2, L8: $01.1 ]
  ret $01.3
L8:
  $13.0 @s32 = call[arkoi] small_divisions, 0
  $01.1 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] mixed_comparisons, 0
  $01.2 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] small_integers, 0
  $01.4 @s32 = $05.0
  goto L1

fun[arkoi] small_integers() @s32:
L11:
  $02.0 @u8 = 15
  $09.0 @u8 = mul @u8 15, 17
  $12.0 @bool = neq @u8 $09.0, 255
  if $12.0 then L13 else L14
L14:
  goto L15
L15:
  $14.0 @s8 = -100
  $18.0 @s8 = div @s8 -100, 3
  $20.0 @bool = neq @s8 $18.0, -33
  if $20.0 then L16 else L17
L17:
  goto L18
L18:
  $26.0 @u16 = mul @u16 255, 257
  $28.0 @bool = neq @u16 $26.0, 65535
  if $28.0 then L19 else L20
L20:
  goto L21
L21:
  $35.0 @s16 = cast @s8 $14.0
  $36.0 @s16 = add @s16 -300, $35.0
  $39.0 @bool = neq @s16 $36.0, -400
  if $39.0 then L22 else L23
L23:
  goto L24
L24:
  $46.0 @u8 = add @u8 1, $02.0
  $48.0 @bool = neq @u8 $46.0, 16
  if $48.0 then L25 else L26
L26:
  goto L27
L27:
  $52.0 @s32 = mul @s32 100, 3
  $54.0 @bool = neq @s32 $52.0, 300
  if $54.0 then L28 else L29
L29:
  $01.0 @s32 = 0
  goto L12
L12:
  $01.6 @s32 = phi [ L29: $01.0, L13: $01.7, L16: $01.5, L19: $01.4, L22: $01.3, L25: $01.2, L28: $01.1 ]
  ret $01.6
L28:
  $01.1 @s32 = 9
  goto L12
L25:
  $01.2 @s32 = 5
  goto L12
L22:
  $01.3 @s32 = 4
  goto L12
L19:
  $01.4 @s32 = 3
  goto L12
L16:
  $01.5 @s32 = 2
  goto L12
L13:
  $01.7 @s32 = 1
  goto L12

fun[arkoi] mixed_comparisons() @s32:
L31:
  $10.0 @bool = goe @s64 -1, 1
  if $10.0 then L33 else L34
L34:
  goto L35
L35:
  $20.0 @bool = lth @s16 -1, 200
  $21.0 @bool = equ @bool $20.0, 0
  if $21.0 then L36 else L37
L37:
  goto L38
L38:
  $31.0 @bool = goe @f64 0.5, 1
  if $31.0 then L39 else L40
L40:
  $01.0 @s32 = 0
  goto L32
L32:
  $01.3 @s32 = phi [ L40: $01.0, L33: $01.4, L36: $01.2, L39: $01.1 ]
  ret $01.3
L39:
  $01.1 @s32 = 8
  goto L32
L36:
  $01.2 @s32 = 7
  goto L32
L33:
  $01.4 @s32 = 6
  goto L32

fun[arkoi] small_divisions() @s32:
L42:
  $08.0 @u8 = div @u8 250, 7
  $10.0 @bool = neq @u8 $08.0, 35
  if $10.0 then L44 else L45
L45:
  goto L46
L46:
  $18.0 @s16 = div @s16 -30000, 7
  $20.0 @bool = neq @s16 $18.0, -4285
  if $20.0 then L47 else L48
L48:
  goto L49
L49:
  $28.0 @u16 = div @u16 60000, 7
  $30.0 @bool = neq @u16 $28.0, 8571
  if $30.0 then L50 else L51
L51:
  goto L52
L52:
  $38.0 @s8 = mul @s8 -5, 20
  $40.0 @bool = neq @s8 $38.0, -100
  if $40.0 then L53 else L54
L54:
  goto L55
L55:
  $48.0 @s8 = div @s8 -100, 7
  $50.0 @bool = neq @s8 $48.0, -14
  if $50.0 then L56 else L57
L57:
  goto L58
L58:
  $58.0 @u8 = sub @u8 200, 50
  $60.0 @bool = neq @u8 $58.0, 150
  if $60.0 then L59 else L60
L60:
  $01.0 @s32 = 0
  goto L43
L43:
  $01.6 @s32 = phi [ L60: $01.0, L44: $01.7, L50: $01.4, L47: $01.5, L53: $01.3, L56: $01.2, L59: $01.1 ]
  ret $01.6
L59:
  $01.1 @s32 = 15
  goto L43
L56:
  $01.2 @s32 = 14
  goto L43
L53:
  $01.3 @s32 = 13
  goto L43
L50:
  $01.4 @s32 = 12
  goto L43
L47:
  $01.5 @s32 = 11
  goto L43
L44:
  $01.7 @s32 = 10
  goto L43

