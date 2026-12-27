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
  $09.0 @bool = status overflow $08.0
  if $09.0 then L69 else L70
L70:
  $10.0 @s32 = -6
  $11.0 @bool = neq @s32 $08.0, -6
  if $11.0 then L64 else L65
L65:
  goto L66
L66:
  $13.0 @s32 = 2
  $14.0 @s32 = 3
  $15.0 @s32 = sub @s32 0, 3
  $16.0 @bool = status overflow $15.0
  if $16.0 then L74 else L75
L75:
  $17.0 @s32 = mul @s32 2, $15.0
  $18.0 @bool = status overflow $17.0
  if $18.0 then L76 else L77
L77:
  $19.0 @s32 = -6
  $20.0 @bool = neq @s32 $17.0, -6
  if $20.0 then L71 else L72
L72:
  goto L73
L73:
  $22.0 @s32 = 3
  $23.0 @s32 = 1
  $24.0 @s32 = add @s32 3, 1
  $25.0 @bool = status overflow $24.0
  if $25.0 then L81 else L82
L82:
  $26.0 @s32 = sub @s32 0, $24.0
  $27.0 @bool = status overflow $26.0
  if $27.0 then L83 else L84
L84:
  $28.0 @s32 = -4
  $29.0 @bool = neq @s32 $26.0, -4
  if $29.0 then L78 else L79
L79:
  goto L80
L80:
  $31.0 @s32 = 10
  $32.0 @s32 = 3
  $33.0 @s32 = sub @s32 0, 3
  $34.0 @bool = status overflow $33.0
  if $34.0 then L88 else L89
L89:
  $35.0 @s32 = sub @s32 10, $33.0
  $36.0 @bool = status overflow $35.0
  if $36.0 then L90 else L91
L91:
  $37.0 @s32 = 13
  $38.0 @bool = neq @s32 $35.0, 13
  if $38.0 then L85 else L86
L86:
  goto L87
L87:
  $40.0 @s32 = 5
  $41.0 @s32 = sub @s32 0, 5
  $42.0 @bool = status overflow $41.0
  if $42.0 then L95 else L96
L96:
  $43.0 @s32 = -5
  $44.0 @bool = neq @s32 $41.0, -5
  if $44.0 then L92 else L93
L93:
  $46.0 @s32 = 0
  $01.0 @s32 = 0
  goto L63
L63:
  $01.5 @s32 = phi [ L93: $01.0, L64: $01.6, L71: $01.4, L78: $01.3, L85: $01.2, L92: $01.1 ]
  $47.0 @s32 = $01.5
  ret $47.0
L92:
  $45.0 @s32 = 14
  $01.1 @s32 = 14
  goto L63
L95:
  stop "The negated value doesn't fit into @s32"
L85:
  $39.0 @s32 = 13
  $01.2 @s32 = 13
  goto L63
L90:
  stop "The difference doesn't fit into @s32"
L88:
  stop "The negated value doesn't fit into @s32"
L78:
  $30.0 @s32 = 12
  $01.3 @s32 = 12
  goto L63
L83:
  stop "The negated value doesn't fit into @s32"
L81:
  stop "The sum doesn't fit into @s32"
L71:
  $21.0 @s32 = 11
  $01.4 @s32 = 11
  goto L63
L76:
  stop "The product doesn't fit into @s32"
L74:
  stop "The negated value doesn't fit into @s32"
L64:
  $12.0 @s32 = 10
  $01.6 @s32 = 10
  goto L63
L69:
  stop "The product doesn't fit into @s32"
L67:
  stop "The negated value doesn't fit into @s32"

fun[arkoi] plus() @s32:
L97:
  $03.0 @s32 = -5
  $02.0 @s32 = -5
  $04.0 @s32 = -5
  $05.0 @s32 = -5
  $06.0 @bool = neq @s32 -5, -5
  if $06.0 then L99 else L100
L100:
  goto L101
L101:
  $09.0 @u8 = 200
  $08.0 @u8 = 200
  $10.0 @u8 = 200
  $11.0 @s32 = cast @u8 200
  $12.0 @s32 = 100
  $13.0 @s32 = add @s32 $11.0, 100
  $14.0 @bool = status overflow $13.0
  if $14.0 then L105 else L106
L106:
  $15.0 @s32 = 300
  $16.0 @bool = neq @s32 $13.0, 300
  if $16.0 then L102 else L103
L103:
  goto L104
L104:
  $19.0 @f64 = -1.5
  $18.0 @f64 = -1.5
  $20.0 @f64 = -1.5
  $21.0 @f64 = -1.5
  $22.0 @bool = neq @f64 -1.5, -1.5
  if $22.0 then L107 else L108
L108:
  goto L109
L109:
  $24.0 @s32 = -5
  $25.0 @s32 = sub @s32 0, -5
  $26.0 @bool = status overflow $25.0
  if $26.0 then L113 else L114
L114:
  $27.0 @s32 = 5
  $28.0 @bool = neq @s32 $25.0, 5
  if $28.0 then L110 else L111
L111:
  goto L112
L112:
  $30.0 @s32 = 5
  $31.0 @s32 = 5
  $32.0 @bool = neq @s32 5, 5
  if $32.0 then L115 else L116
L116:
  $34.0 @s32 = 0
  $01.0 @s32 = 0
  goto L98
L98:
  $01.5 @s32 = phi [ L116: $01.0, L99: $01.6, L107: $01.3, L110: $01.2, L115: $01.1, L102: $01.4 ]
  $35.0 @s32 = $01.5
  ret $35.0
L115:
  $33.0 @s32 = 19
  $01.1 @s32 = 19
  goto L98
L110:
  $29.0 @s32 = 18
  $01.2 @s32 = 18
  goto L98
L113:
  stop "The negated value doesn't fit into @s32"
L107:
  $23.0 @s32 = 17
  $01.3 @s32 = 17
  goto L98
L102:
  $17.0 @s32 = 16
  $01.4 @s32 = 16
  goto L98
L105:
  stop "The sum doesn't fit into @s32"
L99:
  $07.0 @s32 = 15
  $01.6 @s32 = 15
  goto L98

fun[arkoi] logical_not() @s32:
L118:
  $03.0 @bool = 0
  $02.0 @bool = 0
  $05.0 @bool = 0
  $06.0 @bool = equ @bool 0, 0
  $04.0 @bool = $06.0
  $07.0 @bool = $04.0
  $08.0 @bool = 1
  $09.0 @bool = neq @bool $07.0, 1
  if $09.0 then L120 else L121
L121:
  goto L122
L122:
  $11.0 @bool = 0
  $12.0 @bool = equ @bool 0, 0
  $13.0 @bool = equ @bool $12.0, 0
  if $13.0 then L123 else L124
L124:
  goto L125
L125:
  $16.0 @s32 = 0
  $15.0 @s32 = 0
  $18.0 @s32 = 0
  $19.0 @bool = cast @s32 0
  $20.0 @bool = equ @bool $19.0, 0
  $17.0 @bool = $20.0
  $21.0 @bool = $17.0
  $22.0 @bool = 1
  $23.0 @bool = neq @bool $21.0, 1
  if $23.0 then L126 else L127
L127:
  goto L128
L128:
  $25.0 @s32 = 3
  $15.1 @s32 = 3
  $26.0 @s32 = 3
  $27.0 @bool = cast @s32 3
  $28.0 @bool = equ @bool $27.0, 0
  if $28.0 then L129 else L130
L130:
  goto L131
L131:
  $31.0 @f64 = 0
  $30.0 @f64 = 0
  $32.0 @f64 = 0
  $33.0 @bool = cast @f64 0
  $34.0 @bool = equ @bool $33.0, 0
  $35.0 @bool = equ @bool $34.0, 0
  if $35.0 then L132 else L133
L133:
  goto L134
L134:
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
  if $46.0 then L135 else L136
L136:
  goto L137
L137:
  $49.0 @bool = 1
  $48.0 @bool = 1
  $51.0 @bool = 0
  $50.0 @bool = 0
  $53.0 @bool = 0
  $54.0 @bool = 1
  $55.0 @bool = equ @bool 1, 0
  if $55.0 then L139 else L140
L140:
  $53.1 @bool = phi [ L139: $53.0, L137: $53.0 ]
  $57.0 @bool = $53.1
  $52.0 @bool = $57.0
  $58.0 @bool = $52.0
  if $58.0 then L141 else L142
L142:
  $60.0 @s32 = 0
  $01.0 @s32 = 0
  goto L119
L119:
  $01.7 @s32 = phi [ L142: $01.0, L120: $01.8, L123: $01.6, L129: $01.4, L132: $01.3, L135: $01.2, L141: $01.1, L126: $01.5 ]
  $61.0 @s32 = $01.7
  ret $61.0
L141:
  $59.0 @s32 = 26
  $01.1 @s32 = 26
  goto L119
L139:
  $56.0 @bool = 0
  goto L140
L135:
  $47.0 @s32 = 25
  $01.2 @s32 = 25
  goto L119
L132:
  $36.0 @s32 = 24
  $01.3 @s32 = 24
  goto L119
L129:
  $29.0 @s32 = 23
  $01.4 @s32 = 23
  goto L119
L126:
  $24.0 @s32 = 22
  $01.5 @s32 = 22
  goto L119
L123:
  $14.0 @s32 = 21
  $01.6 @s32 = 21
  goto L119
L120:
  $10.0 @s32 = 20
  $01.8 @s32 = 20
  goto L119

