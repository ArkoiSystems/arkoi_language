fun[c] main() @s32:
L0:
  arg @s64 -9223372036854775808
  arg @u64 0
  $06.0 @s32 = call[arkoi] mask_s64_u64, 2
  $08.0 @bool = neq @s32 $06.0, 35
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s64 -1
  arg @u64 18446744073709551615
  $14.0 @s32 = call[arkoi] mask_s64_u64, 2
  $16.0 @bool = neq @s32 $14.0, 35
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s64 0
  arg @u64 0
  $22.0 @s32 = call[arkoi] mask_s64_u64, 2
  $24.0 @bool = neq @s32 $22.0, 26
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s64 9223372036854775807
  arg @u64 9223372036854775807
  $30.0 @s32 = call[arkoi] mask_s64_u64, 2
  $32.0 @bool = neq @s32 $30.0, 26
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s64 9223372036854775807
  arg @u64 9223372036854775808
  $38.0 @s32 = call[arkoi] mask_s64_u64, 2
  $40.0 @bool = neq @s32 $38.0, 35
  if $40.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s64 5
  arg @u64 3
  $46.0 @s32 = call[arkoi] mask_s64_u64, 2
  $48.0 @bool = neq @s32 $46.0, 44
  if $48.0 then L17 else L18
L18:
  goto L19
L19:
  arg @u64 18446744073709551615
  arg @s64 -1
  $54.0 @s32 = call[arkoi] mask_u64_s64, 2
  $56.0 @bool = neq @s32 $54.0, 44
  if $56.0 then L20 else L21
L21:
  goto L22
L22:
  arg @u64 0
  arg @s64 -9223372036854775808
  $62.0 @s32 = call[arkoi] mask_u64_s64, 2
  $64.0 @bool = neq @s32 $62.0, 44
  if $64.0 then L23 else L24
L24:
  goto L25
L25:
  arg @u64 9223372036854775808
  arg @s64 9223372036854775807
  $70.0 @s32 = call[arkoi] mask_u64_s64, 2
  $72.0 @bool = neq @s32 $70.0, 44
  if $72.0 then L26 else L27
L27:
  goto L28
L28:
  arg @u64 7
  arg @s64 7
  $78.0 @s32 = call[arkoi] mask_u64_s64, 2
  $80.0 @bool = neq @s32 $78.0, 26
  if $80.0 then L29 else L30
L30:
  goto L31
L31:
  arg @u64 3
  arg @s64 5
  $86.0 @s32 = call[arkoi] mask_u64_s64, 2
  $88.0 @bool = neq @s32 $86.0, 35
  if $88.0 then L32 else L33
L33:
  goto L34
L34:
  arg @s32 -1
  arg @u64 255
  $94.0 @s32 = call[arkoi] mask_s8_u64, 2
  $96.0 @bool = neq @s32 $94.0, 35
  if $96.0 then L35 else L36
L36:
  goto L37
L37:
  arg @s32 -128
  arg @u64 0
  $102.0 @s32 = call[arkoi] mask_s8_u64, 2
  $104.0 @bool = neq @s32 $102.0, 35
  if $104.0 then L38 else L39
L39:
  goto L40
L40:
  arg @s32 127
  arg @u64 127
  $110.0 @s32 = call[arkoi] mask_s8_u64, 2
  $112.0 @bool = neq @s32 $110.0, 26
  if $112.0 then L41 else L42
L42:
  goto L43
L43:
  arg @s32 127
  arg @u64 18446744073709551615
  $118.0 @s32 = call[arkoi] mask_s8_u64, 2
  $120.0 @bool = neq @s32 $118.0, 35
  if $120.0 then L44 else L45
L45:
  goto L46
L46:
  arg @s32 -1
  arg @u64 4294967295
  $126.0 @s32 = call[arkoi] mask_s32_u64, 2
  $128.0 @bool = neq @s32 $126.0, 35
  if $128.0 then L47 else L48
L48:
  goto L49
L49:
  arg @s32 2147483647
  arg @u64 2147483647
  $134.0 @s32 = call[arkoi] mask_s32_u64, 2
  $136.0 @bool = neq @s32 $134.0, 26
  if $136.0 then L50 else L51
L51:
  goto L52
L52:
  arg @s32 2147483647
  arg @u64 0
  $142.0 @s32 = call[arkoi] mask_s32_u64, 2
  $144.0 @bool = neq @s32 $142.0, 44
  if $144.0 then L53 else L54
L54:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.18 @s32 = phi [ L2: $01.19, L8: $01.16, L11: $01.15, L14: $01.14, L54: $01.0, L53: $01.1, L47: $01.3, L50: $01.2, L35: $01.7, L44: $01.4, L17: $01.13, L41: $01.5, L20: $01.12, L38: $01.6, L32: $01.8, L5: $01.17, L29: $01.9, L23: $01.11, L26: $01.10 ]
  ret $01.18
L53:
  $01.1 @s32 = 18
  goto L1
L50:
  $01.2 @s32 = 17
  goto L1
L47:
  $01.3 @s32 = 16
  goto L1
L44:
  $01.4 @s32 = 15
  goto L1
L41:
  $01.5 @s32 = 14
  goto L1
L38:
  $01.6 @s32 = 13
  goto L1
L35:
  $01.7 @s32 = 12
  goto L1
L32:
  $01.8 @s32 = 11
  goto L1
L29:
  $01.9 @s32 = 10
  goto L1
L26:
  $01.10 @s32 = 9
  goto L1
L23:
  $01.11 @s32 = 8
  goto L1
L20:
  $01.12 @s32 = 7
  goto L1
L17:
  $01.13 @s32 = 6
  goto L1
L14:
  $01.14 @s32 = 5
  goto L1
L11:
  $01.15 @s32 = 4
  goto L1
L8:
  $01.16 @s32 = 3
  goto L1
L5:
  $01.17 @s32 = 2
  goto L1
L2:
  $01.19 @s32 = 1
  goto L1

fun[arkoi] mask_s64_u64($a.0 @s64, $b.0 @u64) @s32:
L56:
  $02.0 @s64 = $a.0
  $03.0 @u64 = $b.0
  $04.0 @s32 = 0
  $09.0 @bool = lth @s64 $02.0, 0
  if $09.0 then L62 else L63
L63:
  $10.0 @u64 = cast @s64 $02.0
  $11.0 @bool = lth @u64 $10.0, $03.0
  goto L61
L61:
  $08.1 @bool = phi [ L62: $08.2, L63: $11.0 ]
  if $08.1 then L58 else L59
L59:
  goto L60
L60:
  $04.1 @s32 = phi [ L65: $04.12, L59: $04.0 ]
  $20.0 @bool = lth @s64 $02.0, 0
  if $20.0 then L70 else L71
L71:
  $21.0 @u64 = cast @s64 $02.0
  $22.0 @bool = loe @u64 $21.0, $03.0
  goto L69
L69:
  $19.1 @bool = phi [ L70: $19.2, L71: $22.0 ]
  if $19.1 then L66 else L67
L67:
  goto L68
L68:
  $04.2 @s32 = phi [ L73: $04.11, L67: $04.1 ]
  $31.0 @bool = lth @s64 $02.0, 0
  if $31.0 then L78 else L79
L79:
  $32.0 @u64 = cast @s64 $02.0
  $33.0 @bool = gth @u64 $32.0, $03.0
  goto L77
L77:
  $30.1 @bool = phi [ L78: $30.2, L79: $33.0 ]
  if $30.1 then L74 else L75
L75:
  goto L76
L76:
  $04.3 @s32 = phi [ L81: $04.10, L75: $04.2 ]
  $42.0 @bool = lth @s64 $02.0, 0
  if $42.0 then L86 else L87
L87:
  $43.0 @u64 = cast @s64 $02.0
  $44.0 @bool = goe @u64 $43.0, $03.0
  goto L85
L85:
  $41.1 @bool = phi [ L86: $41.2, L87: $44.0 ]
  if $41.1 then L82 else L83
L83:
  goto L84
L84:
  $04.4 @s32 = phi [ L89: $04.9, L83: $04.3 ]
  $53.0 @bool = lth @s64 $02.0, 0
  if $53.0 then L94 else L95
L95:
  $54.0 @u64 = cast @s64 $02.0
  $55.0 @bool = equ @u64 $54.0, $03.0
  goto L93
L93:
  $52.1 @bool = phi [ L94: $52.2, L95: $55.0 ]
  if $52.1 then L90 else L91
L91:
  goto L92
L92:
  $04.5 @s32 = phi [ L97: $04.8, L91: $04.4 ]
  $64.0 @bool = lth @s64 $02.0, 0
  if $64.0 then L102 else L103
L103:
  $65.0 @u64 = cast @s64 $02.0
  $66.0 @bool = neq @u64 $65.0, $03.0
  goto L101
L101:
  $63.1 @bool = phi [ L102: $63.2, L103: $66.0 ]
  if $63.1 then L98 else L99
L99:
  goto L100
L100:
  $04.6 @s32 = phi [ L105: $04.7, L99: $04.5 ]
  ret $04.6
L98:
  $70.0 @s32 = add @s32 $04.5, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L104 else L105
L105:
  $04.7 @s32 = $70.0
  goto L100
L104:
  stop "The sum doesn't fit into @s32"
L102:
  $63.2 @bool = 1
  goto L101
L90:
  $59.0 @s32 = add @s32 $04.4, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L96 else L97
L97:
  $04.8 @s32 = $59.0
  goto L92
L96:
  stop "The sum doesn't fit into @s32"
L94:
  $52.2 @bool = 0
  goto L93
L82:
  $48.0 @s32 = add @s32 $04.3, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L88 else L89
L89:
  $04.9 @s32 = $48.0
  goto L84
L88:
  stop "The sum doesn't fit into @s32"
L86:
  $41.2 @bool = 0
  goto L85
L74:
  $37.0 @s32 = add @s32 $04.2, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L80 else L81
L81:
  $04.10 @s32 = $37.0
  goto L76
L80:
  stop "The sum doesn't fit into @s32"
L78:
  $30.2 @bool = 0
  goto L77
L66:
  $26.0 @s32 = add @s32 $04.1, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L72 else L73
L73:
  $04.11 @s32 = $26.0
  goto L68
L72:
  stop "The sum doesn't fit into @s32"
L70:
  $19.2 @bool = 1
  goto L69
L58:
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L64 else L65
L65:
  $04.12 @s32 = $15.0
  goto L60
L64:
  stop "The sum doesn't fit into @s32"
L62:
  $08.2 @bool = 1
  goto L61

fun[arkoi] mask_u64_s64($a.0 @u64, $b.0 @s64) @s32:
L106:
  $02.0 @u64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s32 = 0
  $09.0 @bool = lth @s64 $03.0, 0
  if $09.0 then L112 else L113
L113:
  $10.0 @u64 = cast @s64 $03.0
  $11.0 @bool = gth @u64 $10.0, $02.0
  goto L111
L111:
  $08.1 @bool = phi [ L112: $08.2, L113: $11.0 ]
  if $08.1 then L108 else L109
L109:
  goto L110
L110:
  $04.1 @s32 = phi [ L115: $04.12, L109: $04.0 ]
  $20.0 @bool = lth @s64 $03.0, 0
  if $20.0 then L120 else L121
L121:
  $21.0 @u64 = cast @s64 $03.0
  $22.0 @bool = goe @u64 $21.0, $02.0
  goto L119
L119:
  $19.1 @bool = phi [ L120: $19.2, L121: $22.0 ]
  if $19.1 then L116 else L117
L117:
  goto L118
L118:
  $04.2 @s32 = phi [ L123: $04.11, L117: $04.1 ]
  $31.0 @bool = lth @s64 $03.0, 0
  if $31.0 then L128 else L129
L129:
  $32.0 @u64 = cast @s64 $03.0
  $33.0 @bool = lth @u64 $32.0, $02.0
  goto L127
L127:
  $30.1 @bool = phi [ L128: $30.2, L129: $33.0 ]
  if $30.1 then L124 else L125
L125:
  goto L126
L126:
  $04.3 @s32 = phi [ L131: $04.10, L125: $04.2 ]
  $42.0 @bool = lth @s64 $03.0, 0
  if $42.0 then L136 else L137
L137:
  $43.0 @u64 = cast @s64 $03.0
  $44.0 @bool = loe @u64 $43.0, $02.0
  goto L135
L135:
  $41.1 @bool = phi [ L136: $41.2, L137: $44.0 ]
  if $41.1 then L132 else L133
L133:
  goto L134
L134:
  $04.4 @s32 = phi [ L139: $04.9, L133: $04.3 ]
  $53.0 @bool = lth @s64 $03.0, 0
  if $53.0 then L144 else L145
L145:
  $54.0 @u64 = cast @s64 $03.0
  $55.0 @bool = equ @u64 $54.0, $02.0
  goto L143
L143:
  $52.1 @bool = phi [ L144: $52.2, L145: $55.0 ]
  if $52.1 then L140 else L141
L141:
  goto L142
L142:
  $04.5 @s32 = phi [ L147: $04.8, L141: $04.4 ]
  $64.0 @bool = lth @s64 $03.0, 0
  if $64.0 then L152 else L153
L153:
  $65.0 @u64 = cast @s64 $03.0
  $66.0 @bool = neq @u64 $65.0, $02.0
  goto L151
L151:
  $63.1 @bool = phi [ L152: $63.2, L153: $66.0 ]
  if $63.1 then L148 else L149
L149:
  goto L150
L150:
  $04.6 @s32 = phi [ L155: $04.7, L149: $04.5 ]
  ret $04.6
L148:
  $70.0 @s32 = add @s32 $04.5, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L154 else L155
L155:
  $04.7 @s32 = $70.0
  goto L150
L154:
  stop "The sum doesn't fit into @s32"
L152:
  $63.2 @bool = 1
  goto L151
L140:
  $59.0 @s32 = add @s32 $04.4, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L146 else L147
L147:
  $04.8 @s32 = $59.0
  goto L142
L146:
  stop "The sum doesn't fit into @s32"
L144:
  $52.2 @bool = 0
  goto L143
L132:
  $48.0 @s32 = add @s32 $04.3, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L138 else L139
L139:
  $04.9 @s32 = $48.0
  goto L134
L138:
  stop "The sum doesn't fit into @s32"
L136:
  $41.2 @bool = 1
  goto L135
L124:
  $37.0 @s32 = add @s32 $04.2, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L130 else L131
L131:
  $04.10 @s32 = $37.0
  goto L126
L130:
  stop "The sum doesn't fit into @s32"
L128:
  $30.2 @bool = 1
  goto L127
L116:
  $26.0 @s32 = add @s32 $04.1, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L122 else L123
L123:
  $04.11 @s32 = $26.0
  goto L118
L122:
  stop "The sum doesn't fit into @s32"
L120:
  $19.2 @bool = 0
  goto L119
L108:
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L114 else L115
L115:
  $04.12 @s32 = $15.0
  goto L110
L114:
  stop "The sum doesn't fit into @s32"
L112:
  $08.2 @bool = 0
  goto L111

fun[arkoi] mask_s8_u64($a.0 @s8, $b.0 @u64) @s32:
L156:
  $02.0 @s8 = $a.0
  $03.0 @u64 = $b.0
  $04.0 @s32 = 0
  $09.0 @bool = lth @s8 $02.0, 0
  if $09.0 then L162 else L163
L163:
  $10.0 @u64 = cast @s8 $02.0
  $11.0 @bool = lth @u64 $10.0, $03.0
  goto L161
L161:
  $08.1 @bool = phi [ L162: $08.2, L163: $11.0 ]
  if $08.1 then L158 else L159
L159:
  goto L160
L160:
  $04.1 @s32 = phi [ L165: $04.12, L159: $04.0 ]
  $20.0 @bool = lth @s8 $02.0, 0
  if $20.0 then L170 else L171
L171:
  $21.0 @u64 = cast @s8 $02.0
  $22.0 @bool = loe @u64 $21.0, $03.0
  goto L169
L169:
  $19.1 @bool = phi [ L170: $19.2, L171: $22.0 ]
  if $19.1 then L166 else L167
L167:
  goto L168
L168:
  $04.2 @s32 = phi [ L173: $04.11, L167: $04.1 ]
  $31.0 @bool = lth @s8 $02.0, 0
  if $31.0 then L178 else L179
L179:
  $32.0 @u64 = cast @s8 $02.0
  $33.0 @bool = gth @u64 $32.0, $03.0
  goto L177
L177:
  $30.1 @bool = phi [ L178: $30.2, L179: $33.0 ]
  if $30.1 then L174 else L175
L175:
  goto L176
L176:
  $04.3 @s32 = phi [ L181: $04.10, L175: $04.2 ]
  $42.0 @bool = lth @s8 $02.0, 0
  if $42.0 then L186 else L187
L187:
  $43.0 @u64 = cast @s8 $02.0
  $44.0 @bool = goe @u64 $43.0, $03.0
  goto L185
L185:
  $41.1 @bool = phi [ L186: $41.2, L187: $44.0 ]
  if $41.1 then L182 else L183
L183:
  goto L184
L184:
  $04.4 @s32 = phi [ L189: $04.9, L183: $04.3 ]
  $53.0 @bool = lth @s8 $02.0, 0
  if $53.0 then L194 else L195
L195:
  $54.0 @u64 = cast @s8 $02.0
  $55.0 @bool = equ @u64 $54.0, $03.0
  goto L193
L193:
  $52.1 @bool = phi [ L194: $52.2, L195: $55.0 ]
  if $52.1 then L190 else L191
L191:
  goto L192
L192:
  $04.5 @s32 = phi [ L197: $04.8, L191: $04.4 ]
  $64.0 @bool = lth @s8 $02.0, 0
  if $64.0 then L202 else L203
L203:
  $65.0 @u64 = cast @s8 $02.0
  $66.0 @bool = neq @u64 $65.0, $03.0
  goto L201
L201:
  $63.1 @bool = phi [ L202: $63.2, L203: $66.0 ]
  if $63.1 then L198 else L199
L199:
  goto L200
L200:
  $04.6 @s32 = phi [ L205: $04.7, L199: $04.5 ]
  ret $04.6
L198:
  $70.0 @s32 = add @s32 $04.5, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L204 else L205
L205:
  $04.7 @s32 = $70.0
  goto L200
L204:
  stop "The sum doesn't fit into @s32"
L202:
  $63.2 @bool = 1
  goto L201
L190:
  $59.0 @s32 = add @s32 $04.4, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L196 else L197
L197:
  $04.8 @s32 = $59.0
  goto L192
L196:
  stop "The sum doesn't fit into @s32"
L194:
  $52.2 @bool = 0
  goto L193
L182:
  $48.0 @s32 = add @s32 $04.3, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L188 else L189
L189:
  $04.9 @s32 = $48.0
  goto L184
L188:
  stop "The sum doesn't fit into @s32"
L186:
  $41.2 @bool = 0
  goto L185
L174:
  $37.0 @s32 = add @s32 $04.2, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L180 else L181
L181:
  $04.10 @s32 = $37.0
  goto L176
L180:
  stop "The sum doesn't fit into @s32"
L178:
  $30.2 @bool = 0
  goto L177
L166:
  $26.0 @s32 = add @s32 $04.1, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L172 else L173
L173:
  $04.11 @s32 = $26.0
  goto L168
L172:
  stop "The sum doesn't fit into @s32"
L170:
  $19.2 @bool = 1
  goto L169
L158:
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L164 else L165
L165:
  $04.12 @s32 = $15.0
  goto L160
L164:
  stop "The sum doesn't fit into @s32"
L162:
  $08.2 @bool = 1
  goto L161

fun[arkoi] mask_s32_u64($a.0 @s32, $b.0 @u64) @s32:
L206:
  $02.0 @s32 = $a.0
  $03.0 @u64 = $b.0
  $04.0 @s32 = 0
  $09.0 @bool = lth @s32 $02.0, 0
  if $09.0 then L212 else L213
L213:
  $10.0 @u64 = cast @s32 $02.0
  $11.0 @bool = lth @u64 $10.0, $03.0
  goto L211
L211:
  $08.1 @bool = phi [ L212: $08.2, L213: $11.0 ]
  if $08.1 then L208 else L209
L209:
  goto L210
L210:
  $04.1 @s32 = phi [ L215: $04.12, L209: $04.0 ]
  $20.0 @bool = lth @s32 $02.0, 0
  if $20.0 then L220 else L221
L221:
  $21.0 @u64 = cast @s32 $02.0
  $22.0 @bool = loe @u64 $21.0, $03.0
  goto L219
L219:
  $19.1 @bool = phi [ L220: $19.2, L221: $22.0 ]
  if $19.1 then L216 else L217
L217:
  goto L218
L218:
  $04.2 @s32 = phi [ L223: $04.11, L217: $04.1 ]
  $31.0 @bool = lth @s32 $02.0, 0
  if $31.0 then L228 else L229
L229:
  $32.0 @u64 = cast @s32 $02.0
  $33.0 @bool = gth @u64 $32.0, $03.0
  goto L227
L227:
  $30.1 @bool = phi [ L228: $30.2, L229: $33.0 ]
  if $30.1 then L224 else L225
L225:
  goto L226
L226:
  $04.3 @s32 = phi [ L231: $04.10, L225: $04.2 ]
  $42.0 @bool = lth @s32 $02.0, 0
  if $42.0 then L236 else L237
L237:
  $43.0 @u64 = cast @s32 $02.0
  $44.0 @bool = goe @u64 $43.0, $03.0
  goto L235
L235:
  $41.1 @bool = phi [ L236: $41.2, L237: $44.0 ]
  if $41.1 then L232 else L233
L233:
  goto L234
L234:
  $04.4 @s32 = phi [ L239: $04.9, L233: $04.3 ]
  $53.0 @bool = lth @s32 $02.0, 0
  if $53.0 then L244 else L245
L245:
  $54.0 @u64 = cast @s32 $02.0
  $55.0 @bool = equ @u64 $54.0, $03.0
  goto L243
L243:
  $52.1 @bool = phi [ L244: $52.2, L245: $55.0 ]
  if $52.1 then L240 else L241
L241:
  goto L242
L242:
  $04.5 @s32 = phi [ L247: $04.8, L241: $04.4 ]
  $64.0 @bool = lth @s32 $02.0, 0
  if $64.0 then L252 else L253
L253:
  $65.0 @u64 = cast @s32 $02.0
  $66.0 @bool = neq @u64 $65.0, $03.0
  goto L251
L251:
  $63.1 @bool = phi [ L252: $63.2, L253: $66.0 ]
  if $63.1 then L248 else L249
L249:
  goto L250
L250:
  $04.6 @s32 = phi [ L255: $04.7, L249: $04.5 ]
  ret $04.6
L248:
  $70.0 @s32 = add @s32 $04.5, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L254 else L255
L255:
  $04.7 @s32 = $70.0
  goto L250
L254:
  stop "The sum doesn't fit into @s32"
L252:
  $63.2 @bool = 1
  goto L251
L240:
  $59.0 @s32 = add @s32 $04.4, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L246 else L247
L247:
  $04.8 @s32 = $59.0
  goto L242
L246:
  stop "The sum doesn't fit into @s32"
L244:
  $52.2 @bool = 0
  goto L243
L232:
  $48.0 @s32 = add @s32 $04.3, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L238 else L239
L239:
  $04.9 @s32 = $48.0
  goto L234
L238:
  stop "The sum doesn't fit into @s32"
L236:
  $41.2 @bool = 0
  goto L235
L224:
  $37.0 @s32 = add @s32 $04.2, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L230 else L231
L231:
  $04.10 @s32 = $37.0
  goto L226
L230:
  stop "The sum doesn't fit into @s32"
L228:
  $30.2 @bool = 0
  goto L227
L216:
  $26.0 @s32 = add @s32 $04.1, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L222 else L223
L223:
  $04.11 @s32 = $26.0
  goto L218
L222:
  stop "The sum doesn't fit into @s32"
L220:
  $19.2 @bool = 1
  goto L219
L208:
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L214 else L215
L215:
  $04.12 @s32 = $15.0
  goto L210
L214:
  stop "The sum doesn't fit into @s32"
L212:
  $08.2 @bool = 1
  goto L211

