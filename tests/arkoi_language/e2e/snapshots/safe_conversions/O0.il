fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] small_integers, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] mixed_comparisons, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] small_divisions, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  $14.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.3 @s32 = phi [ L9: $01.0, L2: $01.4, L5: $01.2, L8: $01.1 ]
  $15.0 @s32 = $01.3
  ret $15.0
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
  $03.0 @u8 = 15
  $02.0 @u8 = 15
  $05.0 @u8 = 17
  $04.0 @u8 = 17
  $07.0 @u8 = 15
  $08.0 @u8 = 17
  $09.0 @u8 = mul @u8 15, 17
  $10.0 @bool = status overflow $09.0
  if $10.0 then L13 else L14
L14:
  $06.0 @u8 = $09.0
  $11.0 @u8 = $06.0
  $12.0 @u8 = 255
  $13.0 @bool = neq @u8 $11.0, 255
  if $13.0 then L15 else L16
L16:
  goto L17
L17:
  $16.0 @s8 = -100
  $15.0 @s8 = -100
  $17.0 @s8 = -100
  $18.0 @s8 = 3
  $19.0 @s8 = div @s8 -100, 3
  $20.0 @s8 = -33
  $21.0 @bool = neq @s8 $19.0, -33
  if $21.0 then L18 else L19
L19:
  goto L20
L20:
  $24.0 @u16 = 255
  $23.0 @u16 = 255
  $25.0 @u16 = 255
  $26.0 @u16 = 257
  $27.0 @u16 = mul @u16 255, 257
  $28.0 @bool = status overflow $27.0
  if $28.0 then L24 else L25
L25:
  $29.0 @u16 = 65535
  $30.0 @bool = neq @u16 $27.0, 65535
  if $30.0 then L21 else L22
L22:
  goto L23
L23:
  $33.0 @s16 = -300
  $32.0 @s16 = -300
  $35.0 @s16 = -300
  $36.0 @s8 = -100
  $37.0 @s16 = cast @s8 -100
  $38.0 @s16 = add @s16 -300, $37.0
  $39.0 @bool = status overflow $38.0
  if $39.0 then L26 else L27
L27:
  $34.0 @s16 = $38.0
  $40.0 @s16 = $34.0
  $41.0 @s16 = -400
  $42.0 @bool = neq @s16 $40.0, -400
  if $42.0 then L28 else L29
L29:
  goto L30
L30:
  $45.0 @bool = 1
  $44.0 @bool = 1
  $46.0 @bool = 1
  $47.0 @u8 = cast @bool 1
  $48.0 @u8 = 15
  $49.0 @u8 = add @u8 $47.0, 15
  $50.0 @bool = status overflow $49.0
  if $50.0 then L34 else L35
L35:
  $51.0 @u8 = 16
  $52.0 @bool = neq @u8 $49.0, 16
  if $52.0 then L31 else L32
L32:
  goto L33
L33:
  $54.0 @s32 = 100
  $55.0 @s32 = 3
  $56.0 @s32 = mul @s32 100, 3
  $57.0 @bool = status overflow $56.0
  if $57.0 then L39 else L40
L40:
  $58.0 @s32 = 300
  $59.0 @bool = neq @s32 $56.0, 300
  if $59.0 then L36 else L37
L37:
  $61.0 @s32 = 0
  $01.0 @s32 = 0
  goto L12
L12:
  $01.6 @s32 = phi [ L37: $01.0, L18: $01.5, L21: $01.4, L28: $01.3, L15: $01.7, L31: $01.2, L36: $01.1 ]
  $62.0 @s32 = $01.6
  ret $62.0
L36:
  $60.0 @s32 = 9
  $01.1 @s32 = 9
  goto L12
L39:
  stop "The product doesn't fit into @s32"
L31:
  $53.0 @s32 = 5
  $01.2 @s32 = 5
  goto L12
L34:
  stop "The sum doesn't fit into @u8"
L28:
  $43.0 @s32 = 4
  $01.3 @s32 = 4
  goto L12
L26:
  stop "The sum doesn't fit into @s16"
L21:
  $31.0 @s32 = 3
  $01.4 @s32 = 3
  goto L12
L24:
  stop "The product doesn't fit into @u16"
L18:
  $22.0 @s32 = 2
  $01.5 @s32 = 2
  goto L12
L15:
  $14.0 @s32 = 1
  $01.7 @s32 = 1
  goto L12
L13:
  stop "The product doesn't fit into @u8"

fun[arkoi] mixed_comparisons() @s32:
L41:
  $03.0 @s32 = -1
  $02.0 @s32 = -1
  $05.0 @u32 = 1
  $04.0 @u32 = 1
  $06.0 @s32 = -1
  $07.0 @s64 = cast @s32 -1
  $08.0 @u32 = 1
  $09.0 @s64 = cast @u32 1
  $10.0 @bool = goe @s64 $07.0, $09.0
  if $10.0 then L43 else L44
L44:
  goto L45
L45:
  $13.0 @s8 = -1
  $12.0 @s8 = -1
  $15.0 @u8 = 200
  $14.0 @u8 = 200
  $16.0 @s8 = -1
  $17.0 @s16 = cast @s8 -1
  $18.0 @u8 = 200
  $19.0 @s16 = cast @u8 200
  $20.0 @bool = lth @s16 $17.0, $19.0
  $21.0 @bool = equ @bool $20.0, 0
  if $21.0 then L46 else L47
L47:
  goto L48
L48:
  $24.0 @f32 = 0.5
  $23.0 @f32 = 0.5
  $26.0 @s32 = 1
  $25.0 @s32 = 1
  $27.0 @f32 = 0.5
  $28.0 @f64 = cast @f32 0.5
  $29.0 @s32 = 1
  $30.0 @f64 = cast @s32 1
  $31.0 @bool = goe @f64 $28.0, $30.0
  if $31.0 then L49 else L50
L50:
  $33.0 @s32 = 0
  $01.0 @s32 = 0
  goto L42
L42:
  $01.3 @s32 = phi [ L43: $01.4, L46: $01.2, L50: $01.0, L49: $01.1 ]
  $34.0 @s32 = $01.3
  ret $34.0
L49:
  $32.0 @s32 = 8
  $01.1 @s32 = 8
  goto L42
L46:
  $22.0 @s32 = 7
  $01.2 @s32 = 7
  goto L42
L43:
  $11.0 @s32 = 6
  $01.4 @s32 = 6
  goto L42

fun[arkoi] small_divisions() @s32:
L52:
  $03.0 @u8 = 250
  $02.0 @u8 = 250
  $05.0 @u8 = 7
  $04.0 @u8 = 7
  $06.0 @u8 = 250
  $07.0 @u8 = 7
  $08.0 @u8 = div @u8 250, 7
  $09.0 @u8 = 35
  $10.0 @bool = neq @u8 $08.0, 35
  if $10.0 then L54 else L55
L55:
  goto L56
L56:
  $13.0 @s16 = -30000
  $12.0 @s16 = -30000
  $15.0 @s16 = 7
  $14.0 @s16 = 7
  $16.0 @s16 = -30000
  $17.0 @s16 = 7
  $18.0 @s16 = div @s16 -30000, 7
  $19.0 @s16 = -4285
  $20.0 @bool = neq @s16 $18.0, -4285
  if $20.0 then L57 else L58
L58:
  goto L59
L59:
  $23.0 @u16 = 60000
  $22.0 @u16 = 60000
  $25.0 @u16 = 7
  $24.0 @u16 = 7
  $26.0 @u16 = 60000
  $27.0 @u16 = 7
  $28.0 @u16 = div @u16 60000, 7
  $29.0 @u16 = 8571
  $30.0 @bool = neq @u16 $28.0, 8571
  if $30.0 then L60 else L61
L61:
  goto L62
L62:
  $33.0 @s8 = -5
  $32.0 @s8 = -5
  $35.0 @s8 = 20
  $34.0 @s8 = 20
  $36.0 @s8 = -5
  $37.0 @s8 = 20
  $38.0 @s8 = mul @s8 -5, 20
  $39.0 @bool = status overflow $38.0
  if $39.0 then L66 else L67
L67:
  $40.0 @s8 = -100
  $41.0 @bool = neq @s8 $38.0, -100
  if $41.0 then L63 else L64
L64:
  goto L65
L65:
  $44.0 @s8 = -100
  $43.0 @s8 = -100
  $46.0 @s8 = 7
  $45.0 @s8 = 7
  $47.0 @s8 = -100
  $48.0 @s8 = 7
  $49.0 @s8 = div @s8 -100, 7
  $50.0 @s8 = -14
  $51.0 @bool = neq @s8 $49.0, -14
  if $51.0 then L68 else L69
L69:
  goto L70
L70:
  $54.0 @u8 = 200
  $53.0 @u8 = 200
  $56.0 @u8 = 50
  $55.0 @u8 = 50
  $57.0 @u8 = 200
  $58.0 @u8 = 50
  $59.0 @u8 = sub @u8 200, 50
  $60.0 @bool = status overflow $59.0
  if $60.0 then L74 else L75
L75:
  $61.0 @u8 = 150
  $62.0 @bool = neq @u8 $59.0, 150
  if $62.0 then L71 else L72
L72:
  $64.0 @s32 = 0
  $01.0 @s32 = 0
  goto L53
L53:
  $01.6 @s32 = phi [ L72: $01.0, L57: $01.5, L60: $01.4, L63: $01.3, L71: $01.1, L54: $01.7, L68: $01.2 ]
  $65.0 @s32 = $01.6
  ret $65.0
L71:
  $63.0 @s32 = 15
  $01.1 @s32 = 15
  goto L53
L74:
  stop "The difference doesn't fit into @u8"
L68:
  $52.0 @s32 = 14
  $01.2 @s32 = 14
  goto L53
L63:
  $42.0 @s32 = 13
  $01.3 @s32 = 13
  goto L53
L66:
  stop "The product doesn't fit into @s8"
L60:
  $31.0 @s32 = 12
  $01.4 @s32 = 12
  goto L53
L57:
  $21.0 @s32 = 11
  $01.5 @s32 = 11
  goto L53
L54:
  $11.0 @s32 = 10
  $01.7 @s32 = 10
  goto L53

