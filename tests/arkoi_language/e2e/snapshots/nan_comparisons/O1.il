fun[c] main() @s32:
L0:
  arg @f64 1
  arg @f64 2
  $06.0 @s32 = call[arkoi] branches_f64, 2
  $08.0 @bool = neq @s32 $06.0, 35
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  arg @f64 2
  arg @f64 2
  $14.0 @s32 = call[arkoi] branches_f64, 2
  $16.0 @bool = neq @s32 $14.0, 26
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  arg @f64 2
  arg @f64 1
  $22.0 @s32 = call[arkoi] branches_f64, 2
  $24.0 @bool = neq @s32 $22.0, 44
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  arg @f64 0
  arg @f64 -0
  $30.0 @s32 = call[arkoi] branches_f64, 2
  $32.0 @bool = neq @s32 $30.0, 26
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  arg @f64 0
  $36.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $36.0
  arg @f64 1
  $40.0 @s32 = call[arkoi] branches_f64, 2
  $42.0 @bool = neq @s32 $40.0, 32
  if $42.0 then L14 else L15
L15:
  goto L16
L16:
  arg @f64 0
  $47.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 1
  arg @f64 $47.0
  $50.0 @s32 = call[arkoi] branches_f64, 2
  $52.0 @bool = neq @s32 $50.0, 32
  if $52.0 then L17 else L18
L18:
  goto L19
L19:
  arg @f64 0
  $56.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 0
  $59.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $56.0
  arg @f64 $59.0
  $62.0 @s32 = call[arkoi] branches_f64, 2
  $64.0 @bool = neq @s32 $62.0, 32
  if $64.0 then L20 else L21
L21:
  goto L22
L22:
  arg @f64 1
  arg @f64 2
  $70.0 @s32 = call[arkoi] values_f64, 2
  $72.0 @bool = neq @s32 $70.0, 35
  if $72.0 then L23 else L24
L24:
  goto L25
L25:
  arg @f64 2
  arg @f64 2
  $78.0 @s32 = call[arkoi] values_f64, 2
  $80.0 @bool = neq @s32 $78.0, 26
  if $80.0 then L26 else L27
L27:
  goto L28
L28:
  arg @f64 2
  arg @f64 1
  $86.0 @s32 = call[arkoi] values_f64, 2
  $88.0 @bool = neq @s32 $86.0, 44
  if $88.0 then L29 else L30
L30:
  goto L31
L31:
  arg @f64 0
  arg @f64 -0
  $94.0 @s32 = call[arkoi] values_f64, 2
  $96.0 @bool = neq @s32 $94.0, 26
  if $96.0 then L32 else L33
L33:
  goto L34
L34:
  arg @f64 0
  $100.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $100.0
  arg @f64 1
  $104.0 @s32 = call[arkoi] values_f64, 2
  $106.0 @bool = neq @s32 $104.0, 32
  if $106.0 then L35 else L36
L36:
  goto L37
L37:
  arg @f64 0
  $111.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 1
  arg @f64 $111.0
  $114.0 @s32 = call[arkoi] values_f64, 2
  $116.0 @bool = neq @s32 $114.0, 32
  if $116.0 then L38 else L39
L39:
  goto L40
L40:
  arg @f64 0
  $120.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 0
  $123.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $120.0
  arg @f64 $123.0
  $126.0 @s32 = call[arkoi] values_f64, 2
  $128.0 @bool = neq @s32 $126.0, 32
  if $128.0 then L41 else L42
L42:
  goto L43
L43:
  arg @f32 1
  arg @f32 2
  $134.0 @s32 = call[arkoi] branches_f32, 2
  $136.0 @bool = neq @s32 $134.0, 35
  if $136.0 then L44 else L45
L45:
  goto L46
L46:
  arg @f32 2
  arg @f32 2
  $142.0 @s32 = call[arkoi] branches_f32, 2
  $144.0 @bool = neq @s32 $142.0, 26
  if $144.0 then L47 else L48
L48:
  goto L49
L49:
  arg @f32 2
  arg @f32 1
  $150.0 @s32 = call[arkoi] branches_f32, 2
  $152.0 @bool = neq @s32 $150.0, 44
  if $152.0 then L50 else L51
L51:
  goto L52
L52:
  arg @f32 0
  arg @f32 -0
  $158.0 @s32 = call[arkoi] branches_f32, 2
  $160.0 @bool = neq @s32 $158.0, 26
  if $160.0 then L53 else L54
L54:
  goto L55
L55:
  arg @f32 0
  $164.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 $164.0
  arg @f32 1
  $168.0 @s32 = call[arkoi] branches_f32, 2
  $170.0 @bool = neq @s32 $168.0, 32
  if $170.0 then L56 else L57
L57:
  goto L58
L58:
  arg @f32 0
  $175.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 1
  arg @f32 $175.0
  $178.0 @s32 = call[arkoi] branches_f32, 2
  $180.0 @bool = neq @s32 $178.0, 32
  if $180.0 then L59 else L60
L60:
  goto L61
L61:
  arg @f32 0
  $184.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 0
  $187.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 $184.0
  arg @f32 $187.0
  $190.0 @s32 = call[arkoi] branches_f32, 2
  $192.0 @bool = neq @s32 $190.0, 32
  if $192.0 then L62 else L63
L63:
  goto L64
L64:
  arg @f32 1
  arg @f32 2
  $198.0 @s32 = call[arkoi] values_f32, 2
  $200.0 @bool = neq @s32 $198.0, 35
  if $200.0 then L65 else L66
L66:
  goto L67
L67:
  arg @f32 2
  arg @f32 2
  $206.0 @s32 = call[arkoi] values_f32, 2
  $208.0 @bool = neq @s32 $206.0, 26
  if $208.0 then L68 else L69
L69:
  goto L70
L70:
  arg @f32 2
  arg @f32 1
  $214.0 @s32 = call[arkoi] values_f32, 2
  $216.0 @bool = neq @s32 $214.0, 44
  if $216.0 then L71 else L72
L72:
  goto L73
L73:
  arg @f32 0
  arg @f32 -0
  $222.0 @s32 = call[arkoi] values_f32, 2
  $224.0 @bool = neq @s32 $222.0, 26
  if $224.0 then L74 else L75
L75:
  goto L76
L76:
  arg @f32 0
  $228.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 $228.0
  arg @f32 1
  $232.0 @s32 = call[arkoi] values_f32, 2
  $234.0 @bool = neq @s32 $232.0, 32
  if $234.0 then L77 else L78
L78:
  goto L79
L79:
  arg @f32 0
  $239.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 1
  arg @f32 $239.0
  $242.0 @s32 = call[arkoi] values_f32, 2
  $244.0 @bool = neq @s32 $242.0, 32
  if $244.0 then L80 else L81
L81:
  goto L82
L82:
  arg @f32 0
  $248.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 0
  $251.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 $248.0
  arg @f32 $251.0
  $254.0 @s32 = call[arkoi] values_f32, 2
  $256.0 @bool = neq @s32 $254.0, 32
  if $256.0 then L83 else L84
L84:
  goto L85
L85:
  arg @f64 0
  $260.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $260.0
  $262.0 @s32 = call[arkoi] loop_with_nan, 1
  $264.0 @bool = neq @s32 $262.0, 0
  if $264.0 then L86 else L87
L87:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.29 @s32 = phi [ L2: $01.30, L62: $01.9, L68: $01.7, L83: $01.2, L71: $01.6, L77: $01.4, L53: $01.12, L80: $01.3, L8: $01.27, L86: $01.1, L65: $01.8, L50: $01.13, L35: $01.18, L47: $01.14, L44: $01.15, L87: $01.0, L41: $01.16, L17: $01.24, L38: $01.17, L56: $01.11, L32: $01.19, L74: $01.5, L29: $01.20, L5: $01.28, L26: $01.21, L59: $01.10, L23: $01.22, L20: $01.23, L14: $01.25, L11: $01.26 ]
  ret $01.29
L86:
  $01.1 @s32 = 29
  goto L1
L83:
  $01.2 @s32 = 28
  goto L1
L80:
  $01.3 @s32 = 27
  goto L1
L77:
  $01.4 @s32 = 26
  goto L1
L74:
  $01.5 @s32 = 25
  goto L1
L71:
  $01.6 @s32 = 24
  goto L1
L68:
  $01.7 @s32 = 23
  goto L1
L65:
  $01.8 @s32 = 22
  goto L1
L62:
  $01.9 @s32 = 21
  goto L1
L59:
  $01.10 @s32 = 20
  goto L1
L56:
  $01.11 @s32 = 19
  goto L1
L53:
  $01.12 @s32 = 18
  goto L1
L50:
  $01.13 @s32 = 17
  goto L1
L47:
  $01.14 @s32 = 16
  goto L1
L44:
  $01.15 @s32 = 15
  goto L1
L41:
  $01.16 @s32 = 14
  goto L1
L38:
  $01.17 @s32 = 13
  goto L1
L35:
  $01.18 @s32 = 12
  goto L1
L32:
  $01.19 @s32 = 11
  goto L1
L29:
  $01.20 @s32 = 10
  goto L1
L26:
  $01.21 @s32 = 9
  goto L1
L23:
  $01.22 @s32 = 8
  goto L1
L20:
  $01.23 @s32 = 7
  goto L1
L17:
  $01.24 @s32 = 6
  goto L1
L14:
  $01.25 @s32 = 5
  goto L1
L11:
  $01.26 @s32 = 4
  goto L1
L8:
  $01.27 @s32 = 3
  goto L1
L5:
  $01.28 @s32 = 2
  goto L1
L2:
  $01.30 @s32 = 1
  goto L1

fun[arkoi] nan_f64($zero.0 @f64) @f64:
L89:
  $02.0 @f64 = $zero.0
  $05.0 @f64 = div @f64 $02.0, $02.0
  ret $05.0

fun[arkoi] branches_f64($a.0 @f64, $b.0 @f64) @s32:
L91:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @s32 = 0
  $08.0 @bool = lth @f64 $02.0, $03.0
  if $08.0 then L93 else L94
L94:
  goto L95
L95:
  $04.1 @s32 = phi [ L93: $04.12, L94: $04.0 ]
  $14.0 @bool = loe @f64 $02.0, $03.0
  if $14.0 then L96 else L97
L97:
  goto L98
L98:
  $04.2 @s32 = phi [ L96: $04.11, L97: $04.1 ]
  $20.0 @bool = gth @f64 $02.0, $03.0
  if $20.0 then L99 else L100
L100:
  goto L101
L101:
  $04.3 @s32 = phi [ L99: $04.10, L100: $04.2 ]
  $26.0 @bool = goe @f64 $02.0, $03.0
  if $26.0 then L102 else L103
L103:
  goto L104
L104:
  $04.4 @s32 = phi [ L102: $04.9, L103: $04.3 ]
  $32.0 @bool = equ @f64 $02.0, $03.0
  if $32.0 then L105 else L106
L106:
  goto L107
L107:
  $04.5 @s32 = phi [ L105: $04.8, L106: $04.4 ]
  $38.0 @bool = neq @f64 $02.0, $03.0
  if $38.0 then L108 else L109
L109:
  goto L110
L110:
  $04.6 @s32 = phi [ L108: $04.7, L109: $04.5 ]
  ret $04.6
L108:
  $41.0 @s32 = add @s32 $04.5, 32
  $04.7 @s32 = $41.0
  goto L110
L105:
  $35.0 @s32 = add @s32 $04.4, 16
  $04.8 @s32 = $35.0
  goto L107
L102:
  $29.0 @s32 = add @s32 $04.3, 8
  $04.9 @s32 = $29.0
  goto L104
L99:
  $23.0 @s32 = add @s32 $04.2, 4
  $04.10 @s32 = $23.0
  goto L101
L96:
  $17.0 @s32 = add @s32 $04.1, 2
  $04.11 @s32 = $17.0
  goto L98
L93:
  $11.0 @s32 = add @s32 $04.0, 1
  $04.12 @s32 = $11.0
  goto L95

fun[arkoi] values_f64($a.0 @f64, $b.0 @f64) @s32:
L111:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $07.0 @bool = lth @f64 $02.0, $03.0
  $11.0 @bool = loe @f64 $02.0, $03.0
  $15.0 @bool = gth @f64 $02.0, $03.0
  $19.0 @bool = goe @f64 $02.0, $03.0
  $23.0 @bool = equ @f64 $02.0, $03.0
  $27.0 @bool = neq @f64 $02.0, $03.0
  $31.0 @bool = lth @f64 $02.0, $03.0
  $35.0 @bool = loe @f64 $02.0, $03.0
  $39.0 @bool = gth @f64 $02.0, $03.0
  $43.0 @bool = goe @f64 $02.0, $03.0
  $47.0 @bool = equ @f64 $02.0, $03.0
  $51.0 @bool = neq @f64 $02.0, $03.0
  arg @bool $07.0
  arg @bool $11.0
  arg @bool $15.0
  arg @bool $19.0
  arg @bool $23.0
  arg @bool $27.0
  $65.0 @s32 = call[arkoi] combine, 6
  $52.0 @s32 = $65.0
  arg @bool $31.0
  arg @bool $35.0
  arg @bool $39.0
  arg @bool $43.0
  arg @bool $47.0
  arg @bool $51.0
  $79.0 @s32 = call[arkoi] combine, 6
  $82.0 @bool = neq @s32 $65.0, $79.0
  if $82.0 then L113 else L114
L114:
  $01.0 @s32 = $52.0
  goto L112
L112:
  $01.1 @s32 = phi [ L114: $01.0, L113: $01.2 ]
  ret $01.1
L113:
  $01.2 @s32 = 0
  goto L112

fun[arkoi] nan_f32($zero.0 @f32) @f32:
L116:
  $02.0 @f32 = $zero.0
  $05.0 @f32 = div @f32 $02.0, $02.0
  ret $05.0

fun[arkoi] branches_f32($a.0 @f32, $b.0 @f32) @s32:
L118:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  $04.0 @s32 = 0
  $08.0 @bool = lth @f32 $02.0, $03.0
  if $08.0 then L120 else L121
L121:
  goto L122
L122:
  $04.1 @s32 = phi [ L120: $04.12, L121: $04.0 ]
  $14.0 @bool = loe @f32 $02.0, $03.0
  if $14.0 then L123 else L124
L124:
  goto L125
L125:
  $04.2 @s32 = phi [ L123: $04.11, L124: $04.1 ]
  $20.0 @bool = gth @f32 $02.0, $03.0
  if $20.0 then L126 else L127
L127:
  goto L128
L128:
  $04.3 @s32 = phi [ L126: $04.10, L127: $04.2 ]
  $26.0 @bool = goe @f32 $02.0, $03.0
  if $26.0 then L129 else L130
L130:
  goto L131
L131:
  $04.4 @s32 = phi [ L129: $04.9, L130: $04.3 ]
  $32.0 @bool = equ @f32 $02.0, $03.0
  if $32.0 then L132 else L133
L133:
  goto L134
L134:
  $04.5 @s32 = phi [ L132: $04.8, L133: $04.4 ]
  $38.0 @bool = neq @f32 $02.0, $03.0
  if $38.0 then L135 else L136
L136:
  goto L137
L137:
  $04.6 @s32 = phi [ L135: $04.7, L136: $04.5 ]
  ret $04.6
L135:
  $41.0 @s32 = add @s32 $04.5, 32
  $04.7 @s32 = $41.0
  goto L137
L132:
  $35.0 @s32 = add @s32 $04.4, 16
  $04.8 @s32 = $35.0
  goto L134
L129:
  $29.0 @s32 = add @s32 $04.3, 8
  $04.9 @s32 = $29.0
  goto L131
L126:
  $23.0 @s32 = add @s32 $04.2, 4
  $04.10 @s32 = $23.0
  goto L128
L123:
  $17.0 @s32 = add @s32 $04.1, 2
  $04.11 @s32 = $17.0
  goto L125
L120:
  $11.0 @s32 = add @s32 $04.0, 1
  $04.12 @s32 = $11.0
  goto L122

fun[arkoi] values_f32($a.0 @f32, $b.0 @f32) @s32:
L138:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  $07.0 @bool = lth @f32 $02.0, $03.0
  $11.0 @bool = loe @f32 $02.0, $03.0
  $15.0 @bool = gth @f32 $02.0, $03.0
  $19.0 @bool = goe @f32 $02.0, $03.0
  $23.0 @bool = equ @f32 $02.0, $03.0
  $27.0 @bool = neq @f32 $02.0, $03.0
  $31.0 @bool = lth @f32 $02.0, $03.0
  $35.0 @bool = loe @f32 $02.0, $03.0
  $39.0 @bool = gth @f32 $02.0, $03.0
  $43.0 @bool = goe @f32 $02.0, $03.0
  $47.0 @bool = equ @f32 $02.0, $03.0
  $51.0 @bool = neq @f32 $02.0, $03.0
  arg @bool $07.0
  arg @bool $11.0
  arg @bool $15.0
  arg @bool $19.0
  arg @bool $23.0
  arg @bool $27.0
  $65.0 @s32 = call[arkoi] combine, 6
  $52.0 @s32 = $65.0
  arg @bool $31.0
  arg @bool $35.0
  arg @bool $39.0
  arg @bool $43.0
  arg @bool $47.0
  arg @bool $51.0
  $79.0 @s32 = call[arkoi] combine, 6
  $82.0 @bool = neq @s32 $65.0, $79.0
  if $82.0 then L140 else L141
L141:
  $01.0 @s32 = $52.0
  goto L139
L139:
  $01.1 @s32 = phi [ L141: $01.0, L140: $01.2 ]
  ret $01.1
L140:
  $01.2 @s32 = 0
  goto L139

fun[arkoi] combine($less.0 @bool, $less_equal.0 @bool, $greater.0 @bool, $greater_equal.0 @bool, $equal.0 @bool, $not_equal.0 @bool) @s32:
L143:
  $02.0 @bool = $less.0
  $03.0 @bool = $less_equal.0
  $04.0 @bool = $greater.0
  $05.0 @bool = $greater_equal.0
  $06.0 @bool = $equal.0
  $07.0 @bool = $not_equal.0
  $08.0 @s32 = 0
  if $02.0 then L145 else L146
L146:
  goto L147
L147:
  $08.1 @s32 = phi [ L145: $08.12, L146: $08.0 ]
  if $03.0 then L148 else L149
L149:
  goto L150
L150:
  $08.2 @s32 = phi [ L148: $08.11, L149: $08.1 ]
  if $04.0 then L151 else L152
L152:
  goto L153
L153:
  $08.3 @s32 = phi [ L151: $08.10, L152: $08.2 ]
  if $05.0 then L154 else L155
L155:
  goto L156
L156:
  $08.4 @s32 = phi [ L154: $08.9, L155: $08.3 ]
  if $06.0 then L157 else L158
L158:
  goto L159
L159:
  $08.5 @s32 = phi [ L157: $08.8, L158: $08.4 ]
  if $07.0 then L160 else L161
L161:
  goto L162
L162:
  $08.6 @s32 = phi [ L160: $08.7, L161: $08.5 ]
  ret $08.6
L160:
  $33.0 @s32 = add @s32 $08.5, 32
  $08.7 @s32 = $33.0
  goto L162
L157:
  $29.0 @s32 = add @s32 $08.4, 16
  $08.8 @s32 = $29.0
  goto L159
L154:
  $25.0 @s32 = add @s32 $08.3, 8
  $08.9 @s32 = $25.0
  goto L156
L151:
  $21.0 @s32 = add @s32 $08.2, 4
  $08.10 @s32 = $21.0
  goto L153
L148:
  $17.0 @s32 = add @s32 $08.1, 2
  $08.11 @s32 = $17.0
  goto L150
L145:
  $13.0 @s32 = add @s32 $08.0, 1
  $08.12 @s32 = $13.0
  goto L147

fun[arkoi] loop_with_nan($value.0 @f64) @s32:
L163:
  $02.0 @f64 = $value.0
  $03.0 @s32 = 0
  goto L165
L165:
  $03.1 @s32 = phi [ L169: $03.2, L163: $03.0 ]
  $02.1 @f64 = phi [ L169: $02.2, L163: $02.0 ]
  $07.0 @bool = lth @f64 $02.1, 10
  if $07.0 then L166 else L167
L167:
  $01.0 @s32 = $03.1
  goto L164
L164:
  $01.1 @s32 = phi [ L168: $01.2, L167: $01.0 ]
  ret $01.1
L166:
  $10.0 @s32 = add @s32 $03.1, 1
  $03.2 @s32 = $10.0
  $13.0 @f64 = add @f64 $02.1, 1
  $02.2 @f64 = $13.0
  $16.0 @bool = equ @s32 $10.0, 3
  if $16.0 then L168 else L169
L169:
  goto L165
L168:
  $01.2 @s32 = $03.2
  goto L164

