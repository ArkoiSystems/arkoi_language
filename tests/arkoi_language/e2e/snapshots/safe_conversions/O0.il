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
  $19.0 @bool = equ @s8 3, 0
  if $19.0 then L21 else L22
L22:
  $20.0 @bool = equ @s8 3, -1
  if $20.0 then L25 else L24
L24:
  $22.0 @s8 = div @s8 -100, 3
  $23.0 @s8 = -33
  $24.0 @bool = neq @s8 $22.0, -33
  if $24.0 then L18 else L19
L19:
  goto L20
L20:
  $27.0 @u16 = 255
  $26.0 @u16 = 255
  $28.0 @u16 = 255
  $29.0 @u16 = 257
  $30.0 @u16 = mul @u16 255, 257
  $31.0 @bool = status overflow $30.0
  if $31.0 then L29 else L30
L30:
  $32.0 @u16 = 65535
  $33.0 @bool = neq @u16 $30.0, 65535
  if $33.0 then L26 else L27
L27:
  goto L28
L28:
  $36.0 @s16 = -300
  $35.0 @s16 = -300
  $38.0 @s16 = -300
  $39.0 @s8 = -100
  $40.0 @s16 = cast @s8 -100
  $41.0 @s16 = add @s16 -300, $40.0
  $42.0 @bool = status overflow $41.0
  if $42.0 then L31 else L32
L32:
  $37.0 @s16 = $41.0
  $43.0 @s16 = $37.0
  $44.0 @s16 = -400
  $45.0 @bool = neq @s16 $43.0, -400
  if $45.0 then L33 else L34
L34:
  goto L35
L35:
  $48.0 @bool = 1
  $47.0 @bool = 1
  $49.0 @bool = 1
  $50.0 @u8 = cast @bool 1
  $51.0 @u8 = 15
  $52.0 @u8 = add @u8 $50.0, 15
  $53.0 @bool = status overflow $52.0
  if $53.0 then L39 else L40
L40:
  $54.0 @u8 = 16
  $55.0 @bool = neq @u8 $52.0, 16
  if $55.0 then L36 else L37
L37:
  goto L38
L38:
  $57.0 @s32 = 100
  $58.0 @s32 = 3
  $59.0 @s32 = mul @s32 100, 3
  $60.0 @bool = status overflow $59.0
  if $60.0 then L44 else L45
L45:
  $61.0 @s32 = 300
  $62.0 @bool = neq @s32 $59.0, 300
  if $62.0 then L41 else L42
L42:
  $64.0 @s32 = 0
  $01.0 @s32 = 0
  goto L12
L12:
  $01.6 @s32 = phi [ L15: $01.7, L18: $01.5, L33: $01.3, L36: $01.2, L41: $01.1, L42: $01.0, L26: $01.4 ]
  $65.0 @s32 = $01.6
  ret $65.0
L41:
  $63.0 @s32 = 9
  $01.1 @s32 = 9
  goto L12
L44:
  stop "The product doesn't fit into @s32"
L36:
  $56.0 @s32 = 5
  $01.2 @s32 = 5
  goto L12
L39:
  stop "The sum doesn't fit into @u8"
L33:
  $46.0 @s32 = 4
  $01.3 @s32 = 4
  goto L12
L31:
  stop "The sum doesn't fit into @s16"
L26:
  $34.0 @s32 = 3
  $01.4 @s32 = 3
  goto L12
L29:
  stop "The product doesn't fit into @u16"
L18:
  $25.0 @s32 = 2
  $01.5 @s32 = 2
  goto L12
L25:
  $21.0 @bool = equ @s8 -100, -128
  if $21.0 then L23 else L24
L23:
  stop "The quotient doesn't fit into @s8"
L21:
  stop "Division by zero"
L15:
  $14.0 @s32 = 1
  $01.7 @s32 = 1
  goto L12
L13:
  stop "The product doesn't fit into @u8"

fun[arkoi] mixed_comparisons() @s32:
L46:
  $03.0 @s32 = -1
  $02.0 @s32 = -1
  $05.0 @u32 = 1
  $04.0 @u32 = 1
  $06.0 @s32 = -1
  $07.0 @s64 = cast @s32 -1
  $08.0 @u32 = 1
  $09.0 @s64 = cast @u32 1
  $10.0 @bool = goe @s64 $07.0, $09.0
  if $10.0 then L48 else L49
L49:
  goto L50
L50:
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
  if $21.0 then L51 else L52
L52:
  goto L53
L53:
  $24.0 @f32 = 0.5
  $23.0 @f32 = 0.5
  $26.0 @s32 = 1
  $25.0 @s32 = 1
  $27.0 @f32 = 0.5
  $28.0 @f64 = cast @f32 0.5
  $29.0 @s32 = 1
  $30.0 @f64 = cast @s32 1
  $31.0 @bool = goe @f64 $28.0, $30.0
  if $31.0 then L54 else L55
L55:
  $33.0 @s32 = 0
  $01.0 @s32 = 0
  goto L47
L47:
  $01.3 @s32 = phi [ L55: $01.0, L48: $01.4, L54: $01.1, L51: $01.2 ]
  $34.0 @s32 = $01.3
  ret $34.0
L54:
  $32.0 @s32 = 8
  $01.1 @s32 = 8
  goto L47
L51:
  $22.0 @s32 = 7
  $01.2 @s32 = 7
  goto L47
L48:
  $11.0 @s32 = 6
  $01.4 @s32 = 6
  goto L47

fun[arkoi] small_divisions() @s32:
L57:
  $03.0 @u8 = 250
  $02.0 @u8 = 250
  $05.0 @u8 = 7
  $04.0 @u8 = 7
  $06.0 @u8 = 250
  $07.0 @u8 = 7
  $08.0 @bool = equ @u8 7, 0
  if $08.0 then L62 else L63
L63:
  $09.0 @u8 = div @u8 250, 7
  $10.0 @u8 = 35
  $11.0 @bool = neq @u8 $09.0, 35
  if $11.0 then L59 else L60
L60:
  goto L61
L61:
  $14.0 @s16 = -30000
  $13.0 @s16 = -30000
  $16.0 @s16 = 7
  $15.0 @s16 = 7
  $17.0 @s16 = -30000
  $18.0 @s16 = 7
  $19.0 @bool = equ @s16 7, 0
  if $19.0 then L67 else L68
L68:
  $20.0 @bool = equ @s16 7, -1
  if $20.0 then L71 else L70
L70:
  $22.0 @s16 = div @s16 -30000, 7
  $23.0 @s16 = -4285
  $24.0 @bool = neq @s16 $22.0, -4285
  if $24.0 then L64 else L65
L65:
  goto L66
L66:
  $27.0 @u16 = 60000
  $26.0 @u16 = 60000
  $29.0 @u16 = 7
  $28.0 @u16 = 7
  $30.0 @u16 = 60000
  $31.0 @u16 = 7
  $32.0 @bool = equ @u16 7, 0
  if $32.0 then L75 else L76
L76:
  $33.0 @u16 = div @u16 60000, 7
  $34.0 @u16 = 8571
  $35.0 @bool = neq @u16 $33.0, 8571
  if $35.0 then L72 else L73
L73:
  goto L74
L74:
  $38.0 @s8 = -5
  $37.0 @s8 = -5
  $40.0 @s8 = 20
  $39.0 @s8 = 20
  $41.0 @s8 = -5
  $42.0 @s8 = 20
  $43.0 @s8 = mul @s8 -5, 20
  $44.0 @bool = status overflow $43.0
  if $44.0 then L80 else L81
L81:
  $45.0 @s8 = -100
  $46.0 @bool = neq @s8 $43.0, -100
  if $46.0 then L77 else L78
L78:
  goto L79
L79:
  $49.0 @s8 = -100
  $48.0 @s8 = -100
  $51.0 @s8 = 7
  $50.0 @s8 = 7
  $52.0 @s8 = -100
  $53.0 @s8 = 7
  $54.0 @bool = equ @s8 7, 0
  if $54.0 then L85 else L86
L86:
  $55.0 @bool = equ @s8 7, -1
  if $55.0 then L89 else L88
L88:
  $57.0 @s8 = div @s8 -100, 7
  $58.0 @s8 = -14
  $59.0 @bool = neq @s8 $57.0, -14
  if $59.0 then L82 else L83
L83:
  goto L84
L84:
  $62.0 @u8 = 200
  $61.0 @u8 = 200
  $64.0 @u8 = 50
  $63.0 @u8 = 50
  $65.0 @u8 = 200
  $66.0 @u8 = 50
  $67.0 @u8 = sub @u8 200, 50
  $68.0 @bool = status overflow $67.0
  if $68.0 then L93 else L94
L94:
  $69.0 @u8 = 150
  $70.0 @bool = neq @u8 $67.0, 150
  if $70.0 then L90 else L91
L91:
  $72.0 @s32 = 0
  $01.0 @s32 = 0
  goto L58
L58:
  $01.6 @s32 = phi [ L59: $01.7, L64: $01.5, L91: $01.0, L72: $01.4, L77: $01.3, L82: $01.2, L90: $01.1 ]
  $73.0 @s32 = $01.6
  ret $73.0
L90:
  $71.0 @s32 = 15
  $01.1 @s32 = 15
  goto L58
L93:
  stop "The difference doesn't fit into @u8"
L82:
  $60.0 @s32 = 14
  $01.2 @s32 = 14
  goto L58
L89:
  $56.0 @bool = equ @s8 -100, -128
  if $56.0 then L87 else L88
L87:
  stop "The quotient doesn't fit into @s8"
L85:
  stop "Division by zero"
L77:
  $47.0 @s32 = 13
  $01.3 @s32 = 13
  goto L58
L80:
  stop "The product doesn't fit into @s8"
L72:
  $36.0 @s32 = 12
  $01.4 @s32 = 12
  goto L58
L75:
  stop "Division by zero"
L64:
  $25.0 @s32 = 11
  $01.5 @s32 = 11
  goto L58
L71:
  $21.0 @bool = equ @s16 -30000, -32768
  if $21.0 then L69 else L70
L69:
  stop "The quotient doesn't fit into @s16"
L67:
  stop "Division by zero"
L59:
  $12.0 @s32 = 10
  $01.7 @s32 = 10
  goto L58
L62:
  stop "Division by zero"

