fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] integers, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] floats, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] precedence, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] plus, 0
  $15.0 @s32 = 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  goto L13
L13:
  $18.0 @s32 = call[arkoi] logical_not, 0
  $19.0 @s32 = 0
  $20.0 @bool = neq @s32 $18.0, 0
  if $20.0 then L14 else L15
L15:
  $22.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.5 @s32 = phi [ L15: $01.0, L2: $01.6, L5: $01.4, L11: $01.2, L8: $01.3, L14: $01.1 ]
  $23.0 @s32 = $01.5
  ret $23.0
L14:
  $21.0 @s32 = call[arkoi] logical_not, 0
  $01.1 @s32 = $21.0
  goto L1
L11:
  $17.0 @s32 = call[arkoi] plus, 0
  $01.2 @s32 = $17.0
  goto L1
L8:
  $13.0 @s32 = call[arkoi] precedence, 0
  $01.3 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] floats, 0
  $01.4 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] integers, 0
  $01.6 @s32 = $05.0
  goto L1

fun[arkoi] integers() @s32:
L17:
  $03.0 @s32 = 5
  $02.0 @s32 = 5
  $04.0 @s32 = 5
  $05.0 @s32 = sub @s32 0, 5
  $06.0 @s32 = -5
  $07.0 @bool = neq @s32 $05.0, -5
  if $07.0 then L19 else L20
L20:
  goto L21
L21:
  $09.0 @s32 = 5
  $10.0 @s32 = sub @s32 0, 5
  $11.0 @s32 = sub @s32 0, $10.0
  $12.0 @s32 = 5
  $13.0 @bool = neq @s32 $11.0, 5
  if $13.0 then L22 else L23
L23:
  goto L24
L24:
  $16.0 @s64 = -9000000000
  $15.0 @s64 = -9000000000
  $17.0 @s64 = -9000000000
  $18.0 @s64 = sub @s64 0, -9000000000
  $19.0 @s64 = 9000000000
  $20.0 @bool = neq @s64 $18.0, 9000000000
  if $20.0 then L25 else L26
L26:
  goto L27
L27:
  $23.0 @u8 = 200
  $22.0 @u8 = 200
  $24.0 @u8 = 200
  $25.0 @s32 = cast @u8 200
  $26.0 @s32 = sub @s32 0, $25.0
  $27.0 @s32 = -200
  $28.0 @bool = neq @s32 $26.0, -200
  if $28.0 then L28 else L29
L29:
  goto L30
L30:
  $30.0 @bool = 1
  $31.0 @s32 = cast @bool 1
  $32.0 @s32 = sub @s32 0, $31.0
  $33.0 @s32 = -1
  $34.0 @bool = neq @s32 $32.0, -1
  if $34.0 then L31 else L32
L32:
  goto L33
L33:
  $37.0 @u32 = 1
  $36.0 @u32 = 1
  $38.0 @u32 = 1
  $39.0 @u32 = sub @u32 0, 1
  $40.0 @u32 = 4294967295
  $41.0 @bool = neq @u32 $39.0, 4294967295
  if $41.0 then L34 else L35
L35:
  $43.0 @s32 = 0
  $01.0 @s32 = 0
  goto L18
L18:
  $01.6 @s32 = phi [ L19: $01.7, L35: $01.0, L22: $01.5, L25: $01.4, L28: $01.3, L31: $01.2, L34: $01.1 ]
  $44.0 @s32 = $01.6
  ret $44.0
L34:
  $42.0 @s32 = 6
  $01.1 @s32 = 6
  goto L18
L31:
  $35.0 @s32 = 5
  $01.2 @s32 = 5
  goto L18
L28:
  $29.0 @s32 = 4
  $01.3 @s32 = 4
  goto L18
L25:
  $21.0 @s32 = 3
  $01.4 @s32 = 3
  goto L18
L22:
  $14.0 @s32 = 2
  $01.5 @s32 = 2
  goto L18
L19:
  $08.0 @s32 = 1
  $01.7 @s32 = 1
  goto L18

fun[arkoi] floats() @s32:
L37:
  $03.0 @f64 = 1.5
  $02.0 @f64 = 1.5
  $04.0 @f64 = 1.5
  $05.0 @f64 = sub @f64 -0, 1.5
  $06.0 @f64 = -1.5
  $07.0 @bool = neq @f64 $05.0, -1.5
  if $07.0 then L39 else L40
L40:
  goto L41
L41:
  $10.0 @f32 = 0.25
  $09.0 @f32 = 0.25
  $11.0 @f32 = 0.25
  $12.0 @f32 = sub @f32 -0, 0.25
  $13.0 @f32 = -0.25
  $14.0 @bool = neq @f32 $12.0, -0.25
  if $14.0 then L42 else L43
L43:
  goto L44
L44:
  $17.0 @f64 = 0
  $16.0 @f64 = 0
  $18.0 @f64 = 1
  $19.0 @f64 = 0
  $20.0 @f64 = sub @f64 -0, 0
  $21.0 @f64 = div @f64 1, $20.0
  $22.0 @f64 = 0
  $23.0 @bool = gth @f64 $21.0, 0
  if $23.0 then L45 else L46
L46:
  $25.0 @s32 = 0
  $01.0 @s32 = 0
  goto L38
L38:
  $01.3 @s32 = phi [ L46: $01.0, L42: $01.2, L45: $01.1, L39: $01.4 ]
  $26.0 @s32 = $01.3
  ret $26.0
L45:
  $24.0 @s32 = 9
  $01.1 @s32 = 9
  goto L38
L42:
  $15.0 @s32 = 8
  $01.2 @s32 = 8
  goto L38
L39:
  $08.0 @s32 = 7
  $01.4 @s32 = 7
  goto L38

fun[arkoi] precedence() @s32:
L48:
  $03.0 @s32 = 3
  $02.0 @s32 = 3
  $04.0 @s32 = 3
  $05.0 @s32 = sub @s32 0, 3
  $06.0 @s32 = 2
  $07.0 @s32 = mul @s32 $05.0, 2
  $08.0 @s32 = -6
  $09.0 @bool = neq @s32 $07.0, -6
  if $09.0 then L50 else L51
L51:
  goto L52
L52:
  $11.0 @s32 = 2
  $12.0 @s32 = 3
  $13.0 @s32 = sub @s32 0, 3
  $14.0 @s32 = mul @s32 2, $13.0
  $15.0 @s32 = -6
  $16.0 @bool = neq @s32 $14.0, -6
  if $16.0 then L53 else L54
L54:
  goto L55
L55:
  $18.0 @s32 = 3
  $19.0 @s32 = 1
  $20.0 @s32 = add @s32 3, 1
  $21.0 @s32 = sub @s32 0, $20.0
  $22.0 @s32 = -4
  $23.0 @bool = neq @s32 $21.0, -4
  if $23.0 then L56 else L57
L57:
  goto L58
L58:
  $25.0 @s32 = 10
  $26.0 @s32 = 3
  $27.0 @s32 = sub @s32 0, 3
  $28.0 @s32 = sub @s32 10, $27.0
  $29.0 @s32 = 13
  $30.0 @bool = neq @s32 $28.0, 13
  if $30.0 then L59 else L60
L60:
  goto L61
L61:
  $32.0 @s32 = 5
  $33.0 @s32 = sub @s32 0, 5
  $34.0 @s32 = -5
  $35.0 @bool = neq @s32 $33.0, -5
  if $35.0 then L62 else L63
L63:
  $37.0 @s32 = 0
  $01.0 @s32 = 0
  goto L49
L49:
  $01.5 @s32 = phi [ L63: $01.0, L50: $01.6, L53: $01.4, L56: $01.3, L59: $01.2, L62: $01.1 ]
  $38.0 @s32 = $01.5
  ret $38.0
L62:
  $36.0 @s32 = 14
  $01.1 @s32 = 14
  goto L49
L59:
  $31.0 @s32 = 13
  $01.2 @s32 = 13
  goto L49
L56:
  $24.0 @s32 = 12
  $01.3 @s32 = 12
  goto L49
L53:
  $17.0 @s32 = 11
  $01.4 @s32 = 11
  goto L49
L50:
  $10.0 @s32 = 10
  $01.6 @s32 = 10
  goto L49

fun[arkoi] plus() @s32:
L65:
  $03.0 @s32 = -5
  $02.0 @s32 = -5
  $04.0 @s32 = -5
  $05.0 @s32 = -5
  $06.0 @bool = neq @s32 -5, -5
  if $06.0 then L67 else L68
L68:
  goto L69
L69:
  $09.0 @u8 = 200
  $08.0 @u8 = 200
  $10.0 @u8 = 200
  $11.0 @s32 = cast @u8 200
  $12.0 @s32 = 100
  $13.0 @s32 = add @s32 $11.0, 100
  $14.0 @s32 = 300
  $15.0 @bool = neq @s32 $13.0, 300
  if $15.0 then L70 else L71
L71:
  goto L72
L72:
  $18.0 @f64 = -1.5
  $17.0 @f64 = -1.5
  $19.0 @f64 = -1.5
  $20.0 @f64 = -1.5
  $21.0 @bool = neq @f64 -1.5, -1.5
  if $21.0 then L73 else L74
L74:
  goto L75
L75:
  $23.0 @s32 = -5
  $24.0 @s32 = sub @s32 0, -5
  $25.0 @s32 = 5
  $26.0 @bool = neq @s32 $24.0, 5
  if $26.0 then L76 else L77
L77:
  goto L78
L78:
  $28.0 @s32 = 5
  $29.0 @s32 = 5
  $30.0 @bool = neq @s32 5, 5
  if $30.0 then L79 else L80
L80:
  $32.0 @s32 = 0
  $01.0 @s32 = 0
  goto L66
L66:
  $01.5 @s32 = phi [ L80: $01.0, L67: $01.6, L70: $01.4, L76: $01.2, L73: $01.3, L79: $01.1 ]
  $33.0 @s32 = $01.5
  ret $33.0
L79:
  $31.0 @s32 = 19
  $01.1 @s32 = 19
  goto L66
L76:
  $27.0 @s32 = 18
  $01.2 @s32 = 18
  goto L66
L73:
  $22.0 @s32 = 17
  $01.3 @s32 = 17
  goto L66
L70:
  $16.0 @s32 = 16
  $01.4 @s32 = 16
  goto L66
L67:
  $07.0 @s32 = 15
  $01.6 @s32 = 15
  goto L66

fun[arkoi] logical_not() @s32:
L82:
  $03.0 @bool = 0
  $02.0 @bool = 0
  $05.0 @bool = 0
  $06.0 @bool = equ @bool 0, 0
  $04.0 @bool = $06.0
  $07.0 @bool = $04.0
  $08.0 @bool = 1
  $09.0 @bool = neq @bool $07.0, 1
  if $09.0 then L84 else L85
L85:
  goto L86
L86:
  $11.0 @bool = 0
  $12.0 @bool = equ @bool 0, 0
  $13.0 @bool = equ @bool $12.0, 0
  if $13.0 then L87 else L88
L88:
  goto L89
L89:
  $16.0 @s32 = 0
  $15.0 @s32 = 0
  $18.0 @s32 = 0
  $19.0 @bool = cast @s32 0
  $20.0 @bool = equ @bool $19.0, 0
  $17.0 @bool = $20.0
  $21.0 @bool = $17.0
  $22.0 @bool = 1
  $23.0 @bool = neq @bool $21.0, 1
  if $23.0 then L90 else L91
L91:
  goto L92
L92:
  $25.0 @s32 = 3
  $15.1 @s32 = 3
  $26.0 @s32 = 3
  $27.0 @bool = cast @s32 3
  $28.0 @bool = equ @bool $27.0, 0
  if $28.0 then L93 else L94
L94:
  goto L95
L95:
  $31.0 @f64 = 0
  $30.0 @f64 = 0
  $32.0 @f64 = 0
  $33.0 @bool = cast @f64 0
  $34.0 @bool = equ @bool $33.0, 0
  $35.0 @bool = equ @bool $34.0, 0
  if $35.0 then L96 else L97
L97:
  goto L98
L98:
  $38.0 @s32 = 5
  $37.0 @s32 = 5
  $40.0 @s32 = 5
  $41.0 @s32 = 1
  $42.0 @bool = equ @s32 5, 1
  $43.0 @bool = equ @bool $42.0, 0
  $39.0 @bool = $43.0
  $44.0 @bool = $39.0
  $45.0 @bool = 1
  $46.0 @bool = neq @bool $44.0, 1
  if $46.0 then L99 else L100
L100:
  goto L101
L101:
  $49.0 @bool = 1
  $48.0 @bool = 1
  $51.0 @bool = 0
  $50.0 @bool = 0
  $53.0 @bool = 0
  $54.0 @bool = 1
  $55.0 @bool = equ @bool 1, 0
  if $55.0 then L103 else L104
L104:
  $53.1 @bool = phi [ L103: $53.0, L101: $53.0 ]
  $57.0 @bool = $53.1
  $52.0 @bool = $57.0
  $58.0 @bool = $52.0
  if $58.0 then L105 else L106
L106:
  $60.0 @s32 = 0
  $01.0 @s32 = 0
  goto L83
L83:
  $01.7 @s32 = phi [ L106: $01.0, L84: $01.8, L87: $01.6, L90: $01.5, L96: $01.3, L93: $01.4, L105: $01.1, L99: $01.2 ]
  $61.0 @s32 = $01.7
  ret $61.0
L105:
  $59.0 @s32 = 26
  $01.1 @s32 = 26
  goto L83
L103:
  $56.0 @bool = 0
  goto L104
L99:
  $47.0 @s32 = 25
  $01.2 @s32 = 25
  goto L83
L96:
  $36.0 @s32 = 24
  $01.3 @s32 = 24
  goto L83
L93:
  $29.0 @s32 = 23
  $01.4 @s32 = 23
  goto L83
L90:
  $24.0 @s32 = 22
  $01.5 @s32 = 22
  goto L83
L87:
  $14.0 @s32 = 21
  $01.6 @s32 = 21
  goto L83
L84:
  $10.0 @s32 = 20
  $01.8 @s32 = 20
  goto L83

