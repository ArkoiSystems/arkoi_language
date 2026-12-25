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
  $09.0 @u8 = mul @u8 15, 17
  $12.0 @bool = neq @u8 $09.0, 255
  if $12.0 then L13 else L14
L14:
  goto L15
L15:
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
  $36.0 @s16 = add @s16 -300, -100
  $37.0 @bool = status overflow $36.0
  if $37.0 then L22 else L23
L23:
  $40.0 @bool = neq @s16 $36.0, -400
  if $40.0 then L24 else L25
L25:
  goto L26
L26:
  $47.0 @u8 = add @u8 1, 15
  $48.0 @bool = status overflow $47.0
  if $48.0 then L30 else L31
L31:
  $50.0 @bool = neq @u8 $47.0, 16
  if $50.0 then L27 else L28
L28:
  goto L29
L29:
  $54.0 @s32 = mul @s32 100, 3
  $56.0 @bool = neq @s32 $54.0, 300
  if $56.0 then L32 else L33
L33:
  $01.0 @s32 = 0
  goto L12
L12:
  $01.6 @s32 = phi [ L33: $01.0, L13: $01.7, L16: $01.5, L24: $01.3, L19: $01.4, L27: $01.2, L32: $01.1 ]
  ret $01.6
L32:
  $01.1 @s32 = 9
  goto L12
L27:
  $01.2 @s32 = 5
  goto L12
L30:
  stop "The sum doesn't fit into @u8"
L24:
  $01.3 @s32 = 4
  goto L12
L22:
  stop "The sum doesn't fit into @s16"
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
L35:
  $10.0 @bool = goe @s64 -1, 1
  if $10.0 then L37 else L38
L38:
  goto L39
L39:
  $20.0 @bool = lth @s16 -1, 200
  $21.0 @bool = equ @bool $20.0, 0
  if $21.0 then L40 else L41
L41:
  goto L42
L42:
  $31.0 @bool = goe @f64 0.5, 1
  if $31.0 then L43 else L44
L44:
  $01.0 @s32 = 0
  goto L36
L36:
  $01.3 @s32 = phi [ L44: $01.0, L37: $01.4, L40: $01.2, L43: $01.1 ]
  ret $01.3
L43:
  $01.1 @s32 = 8
  goto L36
L40:
  $01.2 @s32 = 7
  goto L36
L37:
  $01.4 @s32 = 6
  goto L36

fun[arkoi] small_divisions() @s32:
L46:
  $08.0 @u8 = div @u8 250, 7
  $10.0 @bool = neq @u8 $08.0, 35
  if $10.0 then L48 else L49
L49:
  goto L50
L50:
  $18.0 @s16 = div @s16 -30000, 7
  $20.0 @bool = neq @s16 $18.0, -4285
  if $20.0 then L51 else L52
L52:
  goto L53
L53:
  $28.0 @u16 = div @u16 60000, 7
  $30.0 @bool = neq @u16 $28.0, 8571
  if $30.0 then L54 else L55
L55:
  goto L56
L56:
  $38.0 @s8 = mul @s8 -5, 20
  $40.0 @bool = neq @s8 $38.0, -100
  if $40.0 then L57 else L58
L58:
  goto L59
L59:
  $48.0 @s8 = div @s8 -100, 7
  $50.0 @bool = neq @s8 $48.0, -14
  if $50.0 then L60 else L61
L61:
  goto L62
L62:
  $58.0 @u8 = sub @u8 200, 50
  $59.0 @bool = status overflow $58.0
  if $59.0 then L66 else L67
L67:
  $61.0 @bool = neq @u8 $58.0, 150
  if $61.0 then L63 else L64
L64:
  $01.0 @s32 = 0
  goto L47
L47:
  $01.6 @s32 = phi [ L51: $01.5, L48: $01.7, L54: $01.4, L64: $01.0, L57: $01.3, L60: $01.2, L63: $01.1 ]
  ret $01.6
L63:
  $01.1 @s32 = 15
  goto L47
L66:
  stop "The difference doesn't fit into @u8"
L60:
  $01.2 @s32 = 14
  goto L47
L57:
  $01.3 @s32 = 13
  goto L47
L54:
  $01.4 @s32 = 12
  goto L47
L51:
  $01.5 @s32 = 11
  goto L47
L48:
  $01.7 @s32 = 10
  goto L47

