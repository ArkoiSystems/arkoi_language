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
  $06.0 @bool = status overflow $05.0
  if $06.0 then L22 else L23
L23:
  $07.0 @s32 = -5
  $08.0 @bool = neq @s32 $05.0, -5
  if $08.0 then L19 else L20
L20:
  goto L21
L21:
  $10.0 @s32 = 5
  $11.0 @s32 = sub @s32 0, 5
  $12.0 @bool = status overflow $11.0
  if $12.0 then L27 else L28
L28:
  $13.0 @s32 = sub @s32 0, $11.0
  $14.0 @bool = status overflow $13.0
  if $14.0 then L29 else L30
L30:
  $15.0 @s32 = 5
  $16.0 @bool = neq @s32 $13.0, 5
  if $16.0 then L24 else L25
L25:
  goto L26
L26:
  $19.0 @s64 = -9000000000
  $18.0 @s64 = -9000000000
  $20.0 @s64 = -9000000000
  $21.0 @s64 = sub @s64 0, -9000000000
  $22.0 @bool = status overflow $21.0
  if $22.0 then L34 else L35
L35:
  $23.0 @s64 = 9000000000
  $24.0 @bool = neq @s64 $21.0, 9000000000
  if $24.0 then L31 else L32
L32:
  goto L33
L33:
  $27.0 @u8 = 200
  $26.0 @u8 = 200
  $28.0 @u8 = 200
  $29.0 @s32 = cast @u8 200
  $30.0 @s32 = sub @s32 0, $29.0
  $31.0 @bool = status overflow $30.0
  if $31.0 then L39 else L40
L40:
  $32.0 @s32 = -200
  $33.0 @bool = neq @s32 $30.0, -200
  if $33.0 then L36 else L37
L37:
  goto L38
L38:
  $35.0 @bool = 1
  $36.0 @s32 = cast @bool 1
  $37.0 @s32 = sub @s32 0, $36.0
  $38.0 @bool = status overflow $37.0
  if $38.0 then L44 else L45
L45:
  $39.0 @s32 = -1
  $40.0 @bool = neq @s32 $37.0, -1
  if $40.0 then L41 else L42
L42:
  goto L43
L43:
  $43.0 @s32 = 2147483647
  $42.0 @s32 = 2147483647
  $44.0 @s32 = 2147483647
  $45.0 @s32 = sub @s32 0, 2147483647
  $46.0 @bool = status overflow $45.0
  if $46.0 then L49 else L50
L50:
  $47.0 @s32 = -2147483647
  $48.0 @bool = neq @s32 $45.0, -2147483647
  if $48.0 then L46 else L47
L47:
  $50.0 @s32 = 0
  $01.0 @s32 = 0
  goto L18
L18:
  $01.6 @s32 = phi [ L47: $01.0, L19: $01.7, L24: $01.5, L31: $01.4, L36: $01.3, L41: $01.2, L46: $01.1 ]
  $51.0 @s32 = $01.6
  ret $51.0
L46:
  $49.0 @s32 = 6
  $01.1 @s32 = 6
  goto L18
L49:
  stop "The negated value doesn't fit into @s32"
L41:
  $41.0 @s32 = 5
  $01.2 @s32 = 5
  goto L18
L44:
  stop "The negated value doesn't fit into @s32"
L36:
  $34.0 @s32 = 4
  $01.3 @s32 = 4
  goto L18
L39:
  stop "The negated value doesn't fit into @s32"
L31:
  $25.0 @s32 = 3
  $01.4 @s32 = 3
  goto L18
L34:
  stop "The negated value doesn't fit into @s64"
L24:
  $17.0 @s32 = 2
  $01.5 @s32 = 2
  goto L18
L29:
  stop "The negated value doesn't fit into @s32"
L27:
  stop "The negated value doesn't fit into @s32"
L19:
  $09.0 @s32 = 1
  $01.7 @s32 = 1
  goto L18
L22:
  stop "The negated value doesn't fit into @s32"

fun[arkoi] floats() @s32:
L51:
  $03.0 @f64 = 1.5
  $02.0 @f64 = 1.5
  $04.0 @f64 = 1.5
  $05.0 @f64 = sub @f64 -0, 1.5
  $06.0 @f64 = -1.5
  $07.0 @bool = neq @f64 $05.0, -1.5
  if $07.0 then L53 else L54
L54:
  goto L55
L55:
  $10.0 @f32 = 0.25
  $09.0 @f32 = 0.25
  $11.0 @f32 = 0.25
  $12.0 @f32 = sub @f32 -0, 0.25
  $13.0 @f32 = -0.25
  $14.0 @bool = neq @f32 $12.0, -0.25
  if $14.0 then L56 else L57
L57:
  goto L58
L58:
  $17.0 @f64 = 0
  $16.0 @f64 = 0
  $18.0 @f64 = 1
  $19.0 @f64 = 0
  $20.0 @f64 = sub @f64 -0, 0
  $21.0 @f64 = div @f64 1, $20.0
  $22.0 @f64 = 0
  $23.0 @bool = gth @f64 $21.0, 0
  if $23.0 then L59 else L60
L60:
  $25.0 @s32 = 0
  $01.0 @s32 = 0
  goto L52
L52:
  $01.3 @s32 = phi [ L60: $01.0, L53: $01.4, L56: $01.2, L59: $01.1 ]
  $26.0 @s32 = $01.3
  ret $26.0
L59:
  $24.0 @s32 = 9
  $01.1 @s32 = 9
  goto L52
L56:
  $15.0 @s32 = 8
  $01.2 @s32 = 8
  goto L52
L53:
  $08.0 @s32 = 7
  $01.4 @s32 = 7
  goto L52

fun[arkoi] precedence() @s32:
L62:
  $03.0 @s32 = 3
  $02.0 @s32 = 3
  $04.0 @s32 = 3
  $05.0 @s32 = sub @s32 0, 3
  $06.0 @bool = status overflow $05.0
  if $06.0 then L67 else L68
L68:
  $07.0 @s32 = 2
  $08.0 @s32 = mul @s32 $05.0, 2
  $09.0 @s32 = -6
  $10.0 @bool = neq @s32 $08.0, -6
  if $10.0 then L64 else L65
L65:
  goto L66
L66:
  $12.0 @s32 = 2
  $13.0 @s32 = 3
  $14.0 @s32 = sub @s32 0, 3
  $15.0 @bool = status overflow $14.0
  if $15.0 then L72 else L73
L73:
  $16.0 @s32 = mul @s32 2, $14.0
  $17.0 @s32 = -6
  $18.0 @bool = neq @s32 $16.0, -6
  if $18.0 then L69 else L70
L70:
  goto L71
L71:
  $20.0 @s32 = 3
  $21.0 @s32 = 1
  $22.0 @s32 = add @s32 3, 1
  $23.0 @bool = status overflow $22.0
  if $23.0 then L77 else L78
L78:
  $24.0 @s32 = sub @s32 0, $22.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L79 else L80
L80:
  $26.0 @s32 = -4
  $27.0 @bool = neq @s32 $24.0, -4
  if $27.0 then L74 else L75
L75:
  goto L76
L76:
  $29.0 @s32 = 10
  $30.0 @s32 = 3
  $31.0 @s32 = sub @s32 0, 3
  $32.0 @bool = status overflow $31.0
  if $32.0 then L84 else L85
L85:
  $33.0 @s32 = sub @s32 10, $31.0
  $34.0 @bool = status overflow $33.0
  if $34.0 then L86 else L87
L87:
  $35.0 @s32 = 13
  $36.0 @bool = neq @s32 $33.0, 13
  if $36.0 then L81 else L82
L82:
  goto L83
L83:
  $38.0 @s32 = 5
  $39.0 @s32 = sub @s32 0, 5
  $40.0 @bool = status overflow $39.0
  if $40.0 then L91 else L92
L92:
  $41.0 @s32 = -5
  $42.0 @bool = neq @s32 $39.0, -5
  if $42.0 then L88 else L89
L89:
  $44.0 @s32 = 0
  $01.0 @s32 = 0
  goto L63
L63:
  $01.5 @s32 = phi [ L89: $01.0, L64: $01.6, L69: $01.4, L74: $01.3, L81: $01.2, L88: $01.1 ]
  $45.0 @s32 = $01.5
  ret $45.0
L88:
  $43.0 @s32 = 14
  $01.1 @s32 = 14
  goto L63
L91:
  stop "The negated value doesn't fit into @s32"
L81:
  $37.0 @s32 = 13
  $01.2 @s32 = 13
  goto L63
L86:
  stop "The difference doesn't fit into @s32"
L84:
  stop "The negated value doesn't fit into @s32"
L74:
  $28.0 @s32 = 12
  $01.3 @s32 = 12
  goto L63
L79:
  stop "The negated value doesn't fit into @s32"
L77:
  stop "The sum doesn't fit into @s32"
L69:
  $19.0 @s32 = 11
  $01.4 @s32 = 11
  goto L63
L72:
  stop "The negated value doesn't fit into @s32"
L64:
  $11.0 @s32 = 10
  $01.6 @s32 = 10
  goto L63
L67:
  stop "The negated value doesn't fit into @s32"

fun[arkoi] plus() @s32:
L93:
  $03.0 @s32 = -5
  $02.0 @s32 = -5
  $04.0 @s32 = -5
  $05.0 @s32 = -5
  $06.0 @bool = neq @s32 -5, -5
  if $06.0 then L95 else L96
L96:
  goto L97
L97:
  $09.0 @u8 = 200
  $08.0 @u8 = 200
  $10.0 @u8 = 200
  $11.0 @s32 = cast @u8 200
  $12.0 @s32 = 100
  $13.0 @s32 = add @s32 $11.0, 100
  $14.0 @bool = status overflow $13.0
  if $14.0 then L101 else L102
L102:
  $15.0 @s32 = 300
  $16.0 @bool = neq @s32 $13.0, 300
  if $16.0 then L98 else L99
L99:
  goto L100
L100:
  $19.0 @f64 = -1.5
  $18.0 @f64 = -1.5
  $20.0 @f64 = -1.5
  $21.0 @f64 = -1.5
  $22.0 @bool = neq @f64 -1.5, -1.5
  if $22.0 then L103 else L104
L104:
  goto L105
L105:
  $24.0 @s32 = -5
  $25.0 @s32 = sub @s32 0, -5
  $26.0 @bool = status overflow $25.0
  if $26.0 then L109 else L110
L110:
  $27.0 @s32 = 5
  $28.0 @bool = neq @s32 $25.0, 5
  if $28.0 then L106 else L107
L107:
  goto L108
L108:
  $30.0 @s32 = 5
  $31.0 @s32 = 5
  $32.0 @bool = neq @s32 5, 5
  if $32.0 then L111 else L112
L112:
  $34.0 @s32 = 0
  $01.0 @s32 = 0
  goto L94
L94:
  $01.5 @s32 = phi [ L95: $01.6, L98: $01.4, L103: $01.3, L106: $01.2, L112: $01.0, L111: $01.1 ]
  $35.0 @s32 = $01.5
  ret $35.0
L111:
  $33.0 @s32 = 19
  $01.1 @s32 = 19
  goto L94
L106:
  $29.0 @s32 = 18
  $01.2 @s32 = 18
  goto L94
L109:
  stop "The negated value doesn't fit into @s32"
L103:
  $23.0 @s32 = 17
  $01.3 @s32 = 17
  goto L94
L98:
  $17.0 @s32 = 16
  $01.4 @s32 = 16
  goto L94
L101:
  stop "The sum doesn't fit into @s32"
L95:
  $07.0 @s32 = 15
  $01.6 @s32 = 15
  goto L94

fun[arkoi] logical_not() @s32:
L114:
  $03.0 @bool = 0
  $02.0 @bool = 0
  $05.0 @bool = 0
  $06.0 @bool = equ @bool 0, 0
  $04.0 @bool = $06.0
  $07.0 @bool = $04.0
  $08.0 @bool = 1
  $09.0 @bool = neq @bool $07.0, 1
  if $09.0 then L116 else L117
L117:
  goto L118
L118:
  $11.0 @bool = 0
  $12.0 @bool = equ @bool 0, 0
  $13.0 @bool = equ @bool $12.0, 0
  if $13.0 then L119 else L120
L120:
  goto L121
L121:
  $16.0 @s32 = 0
  $15.0 @s32 = 0
  $18.0 @s32 = 0
  $19.0 @bool = cast @s32 0
  $20.0 @bool = equ @bool $19.0, 0
  $17.0 @bool = $20.0
  $21.0 @bool = $17.0
  $22.0 @bool = 1
  $23.0 @bool = neq @bool $21.0, 1
  if $23.0 then L122 else L123
L123:
  goto L124
L124:
  $25.0 @s32 = 3
  $15.1 @s32 = 3
  $26.0 @s32 = 3
  $27.0 @bool = cast @s32 3
  $28.0 @bool = equ @bool $27.0, 0
  if $28.0 then L125 else L126
L126:
  goto L127
L127:
  $31.0 @f64 = 0
  $30.0 @f64 = 0
  $32.0 @f64 = 0
  $33.0 @bool = cast @f64 0
  $34.0 @bool = equ @bool $33.0, 0
  $35.0 @bool = equ @bool $34.0, 0
  if $35.0 then L128 else L129
L129:
  goto L130
L130:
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
  if $46.0 then L131 else L132
L132:
  goto L133
L133:
  $49.0 @bool = 1
  $48.0 @bool = 1
  $51.0 @bool = 0
  $50.0 @bool = 0
  $53.0 @bool = 0
  $54.0 @bool = 1
  $55.0 @bool = equ @bool 1, 0
  if $55.0 then L135 else L136
L136:
  $53.1 @bool = phi [ L135: $53.0, L133: $53.0 ]
  $57.0 @bool = $53.1
  $52.0 @bool = $57.0
  $58.0 @bool = $52.0
  if $58.0 then L137 else L138
L138:
  $60.0 @s32 = 0
  $01.0 @s32 = 0
  goto L115
L115:
  $01.7 @s32 = phi [ L119: $01.6, L128: $01.3, L116: $01.8, L131: $01.2, L137: $01.1, L138: $01.0, L122: $01.5, L125: $01.4 ]
  $61.0 @s32 = $01.7
  ret $61.0
L137:
  $59.0 @s32 = 26
  $01.1 @s32 = 26
  goto L115
L135:
  $56.0 @bool = 0
  goto L136
L131:
  $47.0 @s32 = 25
  $01.2 @s32 = 25
  goto L115
L128:
  $36.0 @s32 = 24
  $01.3 @s32 = 24
  goto L115
L125:
  $29.0 @s32 = 23
  $01.4 @s32 = 23
  goto L115
L122:
  $24.0 @s32 = 22
  $01.5 @s32 = 22
  goto L115
L119:
  $14.0 @s32 = 21
  $01.6 @s32 = 21
  goto L115
L116:
  $10.0 @s32 = 20
  $01.8 @s32 = 20
  goto L115

