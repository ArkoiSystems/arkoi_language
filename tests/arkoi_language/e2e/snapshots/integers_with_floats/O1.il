fun[c] main() @s32:
L0:
  arg @s64 9007199254740993
  arg @f64 9007199254740992
  $06.0 @s32 = call[arkoi] mask_s64_f64, 2
  $08.0 @bool = neq @s32 $06.0, 44
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s64 9007199254740992
  arg @f64 9007199254740992
  $14.0 @s32 = call[arkoi] mask_s64_f64, 2
  $16.0 @bool = neq @s32 $14.0, 26
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s64 -9007199254740993
  arg @f64 -9007199254740992
  $22.0 @s32 = call[arkoi] mask_s64_f64, 2
  $24.0 @bool = neq @s32 $22.0, 35
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s64 9223372036854775807
  arg @f64 9223372036854775808
  $30.0 @s32 = call[arkoi] mask_s64_f64, 2
  $32.0 @bool = neq @s32 $30.0, 35
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s64 -9223372036854775808
  arg @f64 -9223372036854775808
  $38.0 @s32 = call[arkoi] mask_s64_f64, 2
  $40.0 @bool = neq @s32 $38.0, 26
  if $40.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s64 1
  arg @f64 1.5
  $46.0 @s32 = call[arkoi] mask_s64_f64, 2
  $48.0 @bool = neq @s32 $46.0, 35
  if $48.0 then L17 else L18
L18:
  goto L19
L19:
  arg @s64 2
  arg @f64 1.5
  $54.0 @s32 = call[arkoi] mask_s64_f64, 2
  $56.0 @bool = neq @s32 $54.0, 44
  if $56.0 then L20 else L21
L21:
  goto L22
L22:
  arg @f64 0
  $61.0 @f64 = call[arkoi] nan_f64, 1
  arg @s64 0
  arg @f64 $61.0
  $64.0 @s32 = call[arkoi] mask_s64_f64, 2
  $66.0 @bool = neq @s32 $64.0, 32
  if $66.0 then L23 else L24
L24:
  goto L25
L25:
  arg @f64 9007199254740992
  arg @s64 9007199254740993
  $72.0 @s32 = call[arkoi] mask_f64_s64, 2
  $74.0 @bool = neq @s32 $72.0, 35
  if $74.0 then L26 else L27
L27:
  goto L28
L28:
  arg @f64 9223372036854775808
  arg @s64 9223372036854775807
  $80.0 @s32 = call[arkoi] mask_f64_s64, 2
  $82.0 @bool = neq @s32 $80.0, 44
  if $82.0 then L29 else L30
L30:
  goto L31
L31:
  arg @f64 0
  $86.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $86.0
  arg @s64 0
  $90.0 @s32 = call[arkoi] mask_f64_s64, 2
  $92.0 @bool = neq @s32 $90.0, 32
  if $92.0 then L32 else L33
L33:
  goto L34
L34:
  arg @u64 18446744073709551615
  arg @f64 18446744073709551616
  $98.0 @s32 = call[arkoi] mask_u64_f64, 2
  $100.0 @bool = neq @s32 $98.0, 35
  if $100.0 then L35 else L36
L36:
  goto L37
L37:
  arg @u64 18446744073709549568
  arg @f64 18446744073709549568
  $106.0 @s32 = call[arkoi] mask_u64_f64, 2
  $108.0 @bool = neq @s32 $106.0, 26
  if $108.0 then L38 else L39
L39:
  goto L40
L40:
  arg @u64 9007199254740993
  arg @f64 9007199254740992
  $114.0 @s32 = call[arkoi] mask_u64_f64, 2
  $116.0 @bool = neq @s32 $114.0, 44
  if $116.0 then L41 else L42
L42:
  goto L43
L43:
  arg @u64 0
  arg @f64 -0.5
  $122.0 @s32 = call[arkoi] mask_u64_f64, 2
  $124.0 @bool = neq @s32 $122.0, 44
  if $124.0 then L44 else L45
L45:
  goto L46
L46:
  arg @s64 16777217
  arg @f32 16777216
  $130.0 @s32 = call[arkoi] mask_s64_f32, 2
  $132.0 @bool = neq @s32 $130.0, 44
  if $132.0 then L47 else L48
L48:
  goto L49
L49:
  arg @s64 9223372036854775807
  arg @f32 9.223372e+18
  $138.0 @s32 = call[arkoi] mask_s64_f32, 2
  $140.0 @bool = neq @s32 $138.0, 35
  if $140.0 then L50 else L51
L51:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.17 @s32 = phi [ L2: $01.18, L8: $01.15, L11: $01.14, L51: $01.0, L14: $01.13, L50: $01.1, L35: $01.6, L47: $01.2, L44: $01.3, L20: $01.11, L38: $01.5, L32: $01.7, L5: $01.16, L29: $01.8, L23: $01.10, L26: $01.9, L41: $01.4, L17: $01.12 ]
  ret $01.17
L50:
  $01.1 @s32 = 17
  goto L1
L47:
  $01.2 @s32 = 16
  goto L1
L44:
  $01.3 @s32 = 15
  goto L1
L41:
  $01.4 @s32 = 14
  goto L1
L38:
  $01.5 @s32 = 13
  goto L1
L35:
  $01.6 @s32 = 12
  goto L1
L32:
  $01.7 @s32 = 11
  goto L1
L29:
  $01.8 @s32 = 10
  goto L1
L26:
  $01.9 @s32 = 9
  goto L1
L23:
  $01.10 @s32 = 8
  goto L1
L20:
  $01.11 @s32 = 7
  goto L1
L17:
  $01.12 @s32 = 6
  goto L1
L14:
  $01.13 @s32 = 5
  goto L1
L11:
  $01.14 @s32 = 4
  goto L1
L8:
  $01.15 @s32 = 3
  goto L1
L5:
  $01.16 @s32 = 2
  goto L1
L2:
  $01.18 @s32 = 1
  goto L1

fun[arkoi] nan_f64($zero.0 @f64) @f64:
L53:
  $02.0 @f64 = $zero.0
  $05.0 @f64 = div @f64 $02.0, $02.0
  ret $05.0

fun[arkoi] mask_s64_f64($a.0 @s64, $b.0 @f64) @s32:
L55:
  $02.0 @s64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @s32 = 0
  $09.0 @f64 = cast @s64 $02.0
  $10.0 @bool = equ @f64 $09.0, $03.0
  if $10.0 then L62 else L61
L61:
  $11.0 @bool = lth @f64 $09.0, $03.0
  goto L60
L60:
  $08.1 @bool = phi [ L63: $08.3, L64: $08.2, L61: $11.0 ]
  if $08.1 then L57 else L58
L58:
  goto L59
L59:
  $04.1 @s32 = phi [ L66: $04.12, L58: $04.0 ]
  $23.0 @f64 = cast @s64 $02.0
  $24.0 @bool = equ @f64 $23.0, $03.0
  if $24.0 then L72 else L71
L71:
  $25.0 @bool = loe @f64 $23.0, $03.0
  goto L70
L70:
  $22.1 @bool = phi [ L73: $22.3, L74: $22.2, L71: $25.0 ]
  if $22.1 then L67 else L68
L68:
  goto L69
L69:
  $04.2 @s32 = phi [ L76: $04.11, L68: $04.1 ]
  $37.0 @f64 = cast @s64 $02.0
  $38.0 @bool = equ @f64 $37.0, $03.0
  if $38.0 then L82 else L81
L81:
  $39.0 @bool = gth @f64 $37.0, $03.0
  goto L80
L80:
  $36.1 @bool = phi [ L83: $36.3, L84: $36.2, L81: $39.0 ]
  if $36.1 then L77 else L78
L78:
  goto L79
L79:
  $04.3 @s32 = phi [ L86: $04.10, L78: $04.2 ]
  $51.0 @f64 = cast @s64 $02.0
  $52.0 @bool = equ @f64 $51.0, $03.0
  if $52.0 then L92 else L91
L91:
  $53.0 @bool = goe @f64 $51.0, $03.0
  goto L90
L90:
  $50.1 @bool = phi [ L93: $50.3, L94: $50.2, L91: $53.0 ]
  if $50.1 then L87 else L88
L88:
  goto L89
L89:
  $04.4 @s32 = phi [ L96: $04.9, L88: $04.3 ]
  $65.0 @f64 = cast @s64 $02.0
  $66.0 @bool = equ @f64 $65.0, $03.0
  if $66.0 then L102 else L101
L101:
  $67.0 @bool = equ @f64 $65.0, $03.0
  goto L100
L100:
  $64.1 @bool = phi [ L104: $64.2, L103: $64.3, L101: $67.0 ]
  if $64.1 then L97 else L98
L98:
  goto L99
L99:
  $04.5 @s32 = phi [ L106: $04.8, L98: $04.4 ]
  $79.0 @f64 = cast @s64 $02.0
  $80.0 @bool = equ @f64 $79.0, $03.0
  if $80.0 then L112 else L111
L111:
  $81.0 @bool = neq @f64 $79.0, $03.0
  goto L110
L110:
  $78.1 @bool = phi [ L113: $78.3, L114: $78.2, L111: $81.0 ]
  if $78.1 then L107 else L108
L108:
  goto L109
L109:
  $04.6 @s32 = phi [ L116: $04.7, L108: $04.5 ]
  ret $04.6
L107:
  $88.0 @s32 = add @s32 $04.5, 32
  $89.0 @bool = status overflow $88.0
  if $89.0 then L115 else L116
L116:
  $04.7 @s32 = $88.0
  goto L109
L115:
  stop "The sum doesn't fit into @s32"
L112:
  $82.0 @bool = equ @f64 $03.0, 9223372036854775808
  if $82.0 then L113 else L114
L114:
  $83.0 @s64 = cast @f64 $03.0
  $84.0 @bool = neq @s64 $02.0, $83.0
  $78.2 @bool = $84.0
  goto L110
L113:
  $78.3 @bool = 1
  goto L110
L97:
  $74.0 @s32 = add @s32 $04.4, 16
  $75.0 @bool = status overflow $74.0
  if $75.0 then L105 else L106
L106:
  $04.8 @s32 = $74.0
  goto L99
L105:
  stop "The sum doesn't fit into @s32"
L102:
  $68.0 @bool = equ @f64 $03.0, 9223372036854775808
  if $68.0 then L103 else L104
L104:
  $69.0 @s64 = cast @f64 $03.0
  $70.0 @bool = equ @s64 $02.0, $69.0
  $64.2 @bool = $70.0
  goto L100
L103:
  $64.3 @bool = 0
  goto L100
L87:
  $60.0 @s32 = add @s32 $04.3, 8
  $61.0 @bool = status overflow $60.0
  if $61.0 then L95 else L96
L96:
  $04.9 @s32 = $60.0
  goto L89
L95:
  stop "The sum doesn't fit into @s32"
L92:
  $54.0 @bool = equ @f64 $03.0, 9223372036854775808
  if $54.0 then L93 else L94
L94:
  $55.0 @s64 = cast @f64 $03.0
  $56.0 @bool = goe @s64 $02.0, $55.0
  $50.2 @bool = $56.0
  goto L90
L93:
  $50.3 @bool = 0
  goto L90
L77:
  $46.0 @s32 = add @s32 $04.2, 4
  $47.0 @bool = status overflow $46.0
  if $47.0 then L85 else L86
L86:
  $04.10 @s32 = $46.0
  goto L79
L85:
  stop "The sum doesn't fit into @s32"
L82:
  $40.0 @bool = equ @f64 $03.0, 9223372036854775808
  if $40.0 then L83 else L84
L84:
  $41.0 @s64 = cast @f64 $03.0
  $42.0 @bool = gth @s64 $02.0, $41.0
  $36.2 @bool = $42.0
  goto L80
L83:
  $36.3 @bool = 0
  goto L80
L67:
  $32.0 @s32 = add @s32 $04.1, 2
  $33.0 @bool = status overflow $32.0
  if $33.0 then L75 else L76
L76:
  $04.11 @s32 = $32.0
  goto L69
L75:
  stop "The sum doesn't fit into @s32"
L72:
  $26.0 @bool = equ @f64 $03.0, 9223372036854775808
  if $26.0 then L73 else L74
L74:
  $27.0 @s64 = cast @f64 $03.0
  $28.0 @bool = loe @s64 $02.0, $27.0
  $22.2 @bool = $28.0
  goto L70
L73:
  $22.3 @bool = 1
  goto L70
L57:
  $18.0 @s32 = add @s32 0, 1
  $19.0 @bool = status overflow $18.0
  if $19.0 then L65 else L66
L66:
  $04.12 @s32 = $18.0
  goto L59
L65:
  stop "The sum doesn't fit into @s32"
L62:
  $12.0 @bool = equ @f64 $03.0, 9223372036854775808
  if $12.0 then L63 else L64
L64:
  $13.0 @s64 = cast @f64 $03.0
  $14.0 @bool = lth @s64 $02.0, $13.0
  $08.2 @bool = $14.0
  goto L60
L63:
  $08.3 @bool = 1
  goto L60

fun[arkoi] mask_f64_s64($a.0 @f64, $b.0 @s64) @s32:
L117:
  $02.0 @f64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s32 = 0
  $09.0 @f64 = cast @s64 $03.0
  $10.0 @bool = equ @f64 $09.0, $02.0
  if $10.0 then L124 else L123
L123:
  $11.0 @bool = gth @f64 $09.0, $02.0
  goto L122
L122:
  $08.1 @bool = phi [ L125: $08.3, L126: $08.2, L123: $11.0 ]
  if $08.1 then L119 else L120
L120:
  goto L121
L121:
  $04.1 @s32 = phi [ L128: $04.12, L120: $04.0 ]
  $23.0 @f64 = cast @s64 $03.0
  $24.0 @bool = equ @f64 $23.0, $02.0
  if $24.0 then L134 else L133
L133:
  $25.0 @bool = goe @f64 $23.0, $02.0
  goto L132
L132:
  $22.1 @bool = phi [ L136: $22.2, L135: $22.3, L133: $25.0 ]
  if $22.1 then L129 else L130
L130:
  goto L131
L131:
  $04.2 @s32 = phi [ L138: $04.11, L130: $04.1 ]
  $37.0 @f64 = cast @s64 $03.0
  $38.0 @bool = equ @f64 $37.0, $02.0
  if $38.0 then L144 else L143
L143:
  $39.0 @bool = lth @f64 $37.0, $02.0
  goto L142
L142:
  $36.1 @bool = phi [ L145: $36.3, L146: $36.2, L143: $39.0 ]
  if $36.1 then L139 else L140
L140:
  goto L141
L141:
  $04.3 @s32 = phi [ L148: $04.10, L140: $04.2 ]
  $51.0 @f64 = cast @s64 $03.0
  $52.0 @bool = equ @f64 $51.0, $02.0
  if $52.0 then L154 else L153
L153:
  $53.0 @bool = loe @f64 $51.0, $02.0
  goto L152
L152:
  $50.1 @bool = phi [ L155: $50.3, L156: $50.2, L153: $53.0 ]
  if $50.1 then L149 else L150
L150:
  goto L151
L151:
  $04.4 @s32 = phi [ L158: $04.9, L150: $04.3 ]
  $65.0 @f64 = cast @s64 $03.0
  $66.0 @bool = equ @f64 $65.0, $02.0
  if $66.0 then L164 else L163
L163:
  $67.0 @bool = equ @f64 $65.0, $02.0
  goto L162
L162:
  $64.1 @bool = phi [ L165: $64.3, L166: $64.2, L163: $67.0 ]
  if $64.1 then L159 else L160
L160:
  goto L161
L161:
  $04.5 @s32 = phi [ L168: $04.8, L160: $04.4 ]
  $79.0 @f64 = cast @s64 $03.0
  $80.0 @bool = equ @f64 $79.0, $02.0
  if $80.0 then L174 else L173
L173:
  $81.0 @bool = neq @f64 $79.0, $02.0
  goto L172
L172:
  $78.1 @bool = phi [ L175: $78.3, L176: $78.2, L173: $81.0 ]
  if $78.1 then L169 else L170
L170:
  goto L171
L171:
  $04.6 @s32 = phi [ L178: $04.7, L170: $04.5 ]
  ret $04.6
L169:
  $88.0 @s32 = add @s32 $04.5, 32
  $89.0 @bool = status overflow $88.0
  if $89.0 then L177 else L178
L178:
  $04.7 @s32 = $88.0
  goto L171
L177:
  stop "The sum doesn't fit into @s32"
L174:
  $82.0 @bool = equ @f64 $02.0, 9223372036854775808
  if $82.0 then L175 else L176
L176:
  $83.0 @s64 = cast @f64 $02.0
  $84.0 @bool = neq @s64 $03.0, $83.0
  $78.2 @bool = $84.0
  goto L172
L175:
  $78.3 @bool = 1
  goto L172
L159:
  $74.0 @s32 = add @s32 $04.4, 16
  $75.0 @bool = status overflow $74.0
  if $75.0 then L167 else L168
L168:
  $04.8 @s32 = $74.0
  goto L161
L167:
  stop "The sum doesn't fit into @s32"
L164:
  $68.0 @bool = equ @f64 $02.0, 9223372036854775808
  if $68.0 then L165 else L166
L166:
  $69.0 @s64 = cast @f64 $02.0
  $70.0 @bool = equ @s64 $03.0, $69.0
  $64.2 @bool = $70.0
  goto L162
L165:
  $64.3 @bool = 0
  goto L162
L149:
  $60.0 @s32 = add @s32 $04.3, 8
  $61.0 @bool = status overflow $60.0
  if $61.0 then L157 else L158
L158:
  $04.9 @s32 = $60.0
  goto L151
L157:
  stop "The sum doesn't fit into @s32"
L154:
  $54.0 @bool = equ @f64 $02.0, 9223372036854775808
  if $54.0 then L155 else L156
L156:
  $55.0 @s64 = cast @f64 $02.0
  $56.0 @bool = loe @s64 $03.0, $55.0
  $50.2 @bool = $56.0
  goto L152
L155:
  $50.3 @bool = 1
  goto L152
L139:
  $46.0 @s32 = add @s32 $04.2, 4
  $47.0 @bool = status overflow $46.0
  if $47.0 then L147 else L148
L148:
  $04.10 @s32 = $46.0
  goto L141
L147:
  stop "The sum doesn't fit into @s32"
L144:
  $40.0 @bool = equ @f64 $02.0, 9223372036854775808
  if $40.0 then L145 else L146
L146:
  $41.0 @s64 = cast @f64 $02.0
  $42.0 @bool = lth @s64 $03.0, $41.0
  $36.2 @bool = $42.0
  goto L142
L145:
  $36.3 @bool = 1
  goto L142
L129:
  $32.0 @s32 = add @s32 $04.1, 2
  $33.0 @bool = status overflow $32.0
  if $33.0 then L137 else L138
L138:
  $04.11 @s32 = $32.0
  goto L131
L137:
  stop "The sum doesn't fit into @s32"
L134:
  $26.0 @bool = equ @f64 $02.0, 9223372036854775808
  if $26.0 then L135 else L136
L136:
  $27.0 @s64 = cast @f64 $02.0
  $28.0 @bool = goe @s64 $03.0, $27.0
  $22.2 @bool = $28.0
  goto L132
L135:
  $22.3 @bool = 0
  goto L132
L119:
  $18.0 @s32 = add @s32 0, 1
  $19.0 @bool = status overflow $18.0
  if $19.0 then L127 else L128
L128:
  $04.12 @s32 = $18.0
  goto L121
L127:
  stop "The sum doesn't fit into @s32"
L124:
  $12.0 @bool = equ @f64 $02.0, 9223372036854775808
  if $12.0 then L125 else L126
L126:
  $13.0 @s64 = cast @f64 $02.0
  $14.0 @bool = gth @s64 $03.0, $13.0
  $08.2 @bool = $14.0
  goto L122
L125:
  $08.3 @bool = 0
  goto L122

fun[arkoi] mask_u64_f64($a.0 @u64, $b.0 @f64) @s32:
L179:
  $02.0 @u64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @s32 = 0
  $09.0 @f64 = cast @u64 $02.0
  $10.0 @bool = equ @f64 $09.0, $03.0
  if $10.0 then L186 else L185
L185:
  $11.0 @bool = lth @f64 $09.0, $03.0
  goto L184
L184:
  $08.1 @bool = phi [ L187: $08.3, L188: $08.2, L185: $11.0 ]
  if $08.1 then L181 else L182
L182:
  goto L183
L183:
  $04.1 @s32 = phi [ L190: $04.12, L182: $04.0 ]
  $23.0 @f64 = cast @u64 $02.0
  $24.0 @bool = equ @f64 $23.0, $03.0
  if $24.0 then L196 else L195
L195:
  $25.0 @bool = loe @f64 $23.0, $03.0
  goto L194
L194:
  $22.1 @bool = phi [ L197: $22.3, L198: $22.2, L195: $25.0 ]
  if $22.1 then L191 else L192
L192:
  goto L193
L193:
  $04.2 @s32 = phi [ L200: $04.11, L192: $04.1 ]
  $37.0 @f64 = cast @u64 $02.0
  $38.0 @bool = equ @f64 $37.0, $03.0
  if $38.0 then L206 else L205
L205:
  $39.0 @bool = gth @f64 $37.0, $03.0
  goto L204
L204:
  $36.1 @bool = phi [ L207: $36.3, L208: $36.2, L205: $39.0 ]
  if $36.1 then L201 else L202
L202:
  goto L203
L203:
  $04.3 @s32 = phi [ L210: $04.10, L202: $04.2 ]
  $51.0 @f64 = cast @u64 $02.0
  $52.0 @bool = equ @f64 $51.0, $03.0
  if $52.0 then L216 else L215
L215:
  $53.0 @bool = goe @f64 $51.0, $03.0
  goto L214
L214:
  $50.1 @bool = phi [ L217: $50.3, L218: $50.2, L215: $53.0 ]
  if $50.1 then L211 else L212
L212:
  goto L213
L213:
  $04.4 @s32 = phi [ L220: $04.9, L212: $04.3 ]
  $65.0 @f64 = cast @u64 $02.0
  $66.0 @bool = equ @f64 $65.0, $03.0
  if $66.0 then L226 else L225
L225:
  $67.0 @bool = equ @f64 $65.0, $03.0
  goto L224
L224:
  $64.1 @bool = phi [ L227: $64.3, L228: $64.2, L225: $67.0 ]
  if $64.1 then L221 else L222
L222:
  goto L223
L223:
  $04.5 @s32 = phi [ L230: $04.8, L222: $04.4 ]
  $79.0 @f64 = cast @u64 $02.0
  $80.0 @bool = equ @f64 $79.0, $03.0
  if $80.0 then L236 else L235
L235:
  $81.0 @bool = neq @f64 $79.0, $03.0
  goto L234
L234:
  $78.1 @bool = phi [ L237: $78.3, L238: $78.2, L235: $81.0 ]
  if $78.1 then L231 else L232
L232:
  goto L233
L233:
  $04.6 @s32 = phi [ L240: $04.7, L232: $04.5 ]
  ret $04.6
L231:
  $88.0 @s32 = add @s32 $04.5, 32
  $89.0 @bool = status overflow $88.0
  if $89.0 then L239 else L240
L240:
  $04.7 @s32 = $88.0
  goto L233
L239:
  stop "The sum doesn't fit into @s32"
L236:
  $82.0 @bool = equ @f64 $03.0, 18446744073709551616
  if $82.0 then L237 else L238
L238:
  $83.0 @u64 = cast @f64 $03.0
  $84.0 @bool = neq @u64 $02.0, $83.0
  $78.2 @bool = $84.0
  goto L234
L237:
  $78.3 @bool = 1
  goto L234
L221:
  $74.0 @s32 = add @s32 $04.4, 16
  $75.0 @bool = status overflow $74.0
  if $75.0 then L229 else L230
L230:
  $04.8 @s32 = $74.0
  goto L223
L229:
  stop "The sum doesn't fit into @s32"
L226:
  $68.0 @bool = equ @f64 $03.0, 18446744073709551616
  if $68.0 then L227 else L228
L228:
  $69.0 @u64 = cast @f64 $03.0
  $70.0 @bool = equ @u64 $02.0, $69.0
  $64.2 @bool = $70.0
  goto L224
L227:
  $64.3 @bool = 0
  goto L224
L211:
  $60.0 @s32 = add @s32 $04.3, 8
  $61.0 @bool = status overflow $60.0
  if $61.0 then L219 else L220
L220:
  $04.9 @s32 = $60.0
  goto L213
L219:
  stop "The sum doesn't fit into @s32"
L216:
  $54.0 @bool = equ @f64 $03.0, 18446744073709551616
  if $54.0 then L217 else L218
L218:
  $55.0 @u64 = cast @f64 $03.0
  $56.0 @bool = goe @u64 $02.0, $55.0
  $50.2 @bool = $56.0
  goto L214
L217:
  $50.3 @bool = 0
  goto L214
L201:
  $46.0 @s32 = add @s32 $04.2, 4
  $47.0 @bool = status overflow $46.0
  if $47.0 then L209 else L210
L210:
  $04.10 @s32 = $46.0
  goto L203
L209:
  stop "The sum doesn't fit into @s32"
L206:
  $40.0 @bool = equ @f64 $03.0, 18446744073709551616
  if $40.0 then L207 else L208
L208:
  $41.0 @u64 = cast @f64 $03.0
  $42.0 @bool = gth @u64 $02.0, $41.0
  $36.2 @bool = $42.0
  goto L204
L207:
  $36.3 @bool = 0
  goto L204
L191:
  $32.0 @s32 = add @s32 $04.1, 2
  $33.0 @bool = status overflow $32.0
  if $33.0 then L199 else L200
L200:
  $04.11 @s32 = $32.0
  goto L193
L199:
  stop "The sum doesn't fit into @s32"
L196:
  $26.0 @bool = equ @f64 $03.0, 18446744073709551616
  if $26.0 then L197 else L198
L198:
  $27.0 @u64 = cast @f64 $03.0
  $28.0 @bool = loe @u64 $02.0, $27.0
  $22.2 @bool = $28.0
  goto L194
L197:
  $22.3 @bool = 1
  goto L194
L181:
  $18.0 @s32 = add @s32 0, 1
  $19.0 @bool = status overflow $18.0
  if $19.0 then L189 else L190
L190:
  $04.12 @s32 = $18.0
  goto L183
L189:
  stop "The sum doesn't fit into @s32"
L186:
  $12.0 @bool = equ @f64 $03.0, 18446744073709551616
  if $12.0 then L187 else L188
L188:
  $13.0 @u64 = cast @f64 $03.0
  $14.0 @bool = lth @u64 $02.0, $13.0
  $08.2 @bool = $14.0
  goto L184
L187:
  $08.3 @bool = 1
  goto L184

fun[arkoi] mask_s64_f32($a.0 @s64, $b.0 @f32) @s32:
L241:
  $02.0 @s64 = $a.0
  $03.0 @f32 = $b.0
  $04.0 @s32 = 0
  $08.0 @f64 = cast @f32 $03.0
  $10.0 @f64 = cast @s64 $02.0
  $11.0 @bool = equ @f64 $10.0, $08.0
  if $11.0 then L248 else L247
L247:
  $12.0 @bool = lth @f64 $10.0, $08.0
  goto L246
L246:
  $09.1 @bool = phi [ L249: $09.3, L250: $09.2, L247: $12.0 ]
  if $09.1 then L243 else L244
L244:
  goto L245
L245:
  $04.1 @s32 = phi [ L252: $04.12, L244: $04.0 ]
  $23.0 @f64 = cast @f32 $03.0
  $25.0 @f64 = cast @s64 $02.0
  $26.0 @bool = equ @f64 $25.0, $23.0
  if $26.0 then L258 else L257
L257:
  $27.0 @bool = loe @f64 $25.0, $23.0
  goto L256
L256:
  $24.1 @bool = phi [ L259: $24.3, L260: $24.2, L257: $27.0 ]
  if $24.1 then L253 else L254
L254:
  goto L255
L255:
  $04.2 @s32 = phi [ L262: $04.11, L254: $04.1 ]
  $38.0 @f64 = cast @f32 $03.0
  $40.0 @f64 = cast @s64 $02.0
  $41.0 @bool = equ @f64 $40.0, $38.0
  if $41.0 then L268 else L267
L267:
  $42.0 @bool = gth @f64 $40.0, $38.0
  goto L266
L266:
  $39.1 @bool = phi [ L269: $39.3, L270: $39.2, L267: $42.0 ]
  if $39.1 then L263 else L264
L264:
  goto L265
L265:
  $04.3 @s32 = phi [ L272: $04.10, L264: $04.2 ]
  $53.0 @f64 = cast @f32 $03.0
  $55.0 @f64 = cast @s64 $02.0
  $56.0 @bool = equ @f64 $55.0, $53.0
  if $56.0 then L278 else L277
L277:
  $57.0 @bool = goe @f64 $55.0, $53.0
  goto L276
L276:
  $54.1 @bool = phi [ L279: $54.3, L280: $54.2, L277: $57.0 ]
  if $54.1 then L273 else L274
L274:
  goto L275
L275:
  $04.4 @s32 = phi [ L282: $04.9, L274: $04.3 ]
  $68.0 @f64 = cast @f32 $03.0
  $70.0 @f64 = cast @s64 $02.0
  $71.0 @bool = equ @f64 $70.0, $68.0
  if $71.0 then L288 else L287
L287:
  $72.0 @bool = equ @f64 $70.0, $68.0
  goto L286
L286:
  $69.1 @bool = phi [ L289: $69.3, L290: $69.2, L287: $72.0 ]
  if $69.1 then L283 else L284
L284:
  goto L285
L285:
  $04.5 @s32 = phi [ L292: $04.8, L284: $04.4 ]
  $83.0 @f64 = cast @f32 $03.0
  $85.0 @f64 = cast @s64 $02.0
  $86.0 @bool = equ @f64 $85.0, $83.0
  if $86.0 then L298 else L297
L297:
  $87.0 @bool = neq @f64 $85.0, $83.0
  goto L296
L296:
  $84.1 @bool = phi [ L299: $84.3, L300: $84.2, L297: $87.0 ]
  if $84.1 then L293 else L294
L294:
  goto L295
L295:
  $04.6 @s32 = phi [ L302: $04.7, L294: $04.5 ]
  ret $04.6
L293:
  $94.0 @s32 = add @s32 $04.5, 32
  $95.0 @bool = status overflow $94.0
  if $95.0 then L301 else L302
L302:
  $04.7 @s32 = $94.0
  goto L295
L301:
  stop "The sum doesn't fit into @s32"
L298:
  $88.0 @bool = equ @f64 $83.0, 9223372036854775808
  if $88.0 then L299 else L300
L300:
  $89.0 @s64 = cast @f64 $83.0
  $90.0 @bool = neq @s64 $02.0, $89.0
  $84.2 @bool = $90.0
  goto L296
L299:
  $84.3 @bool = 1
  goto L296
L283:
  $79.0 @s32 = add @s32 $04.4, 16
  $80.0 @bool = status overflow $79.0
  if $80.0 then L291 else L292
L292:
  $04.8 @s32 = $79.0
  goto L285
L291:
  stop "The sum doesn't fit into @s32"
L288:
  $73.0 @bool = equ @f64 $68.0, 9223372036854775808
  if $73.0 then L289 else L290
L290:
  $74.0 @s64 = cast @f64 $68.0
  $75.0 @bool = equ @s64 $02.0, $74.0
  $69.2 @bool = $75.0
  goto L286
L289:
  $69.3 @bool = 0
  goto L286
L273:
  $64.0 @s32 = add @s32 $04.3, 8
  $65.0 @bool = status overflow $64.0
  if $65.0 then L281 else L282
L282:
  $04.9 @s32 = $64.0
  goto L275
L281:
  stop "The sum doesn't fit into @s32"
L278:
  $58.0 @bool = equ @f64 $53.0, 9223372036854775808
  if $58.0 then L279 else L280
L280:
  $59.0 @s64 = cast @f64 $53.0
  $60.0 @bool = goe @s64 $02.0, $59.0
  $54.2 @bool = $60.0
  goto L276
L279:
  $54.3 @bool = 0
  goto L276
L263:
  $49.0 @s32 = add @s32 $04.2, 4
  $50.0 @bool = status overflow $49.0
  if $50.0 then L271 else L272
L272:
  $04.10 @s32 = $49.0
  goto L265
L271:
  stop "The sum doesn't fit into @s32"
L268:
  $43.0 @bool = equ @f64 $38.0, 9223372036854775808
  if $43.0 then L269 else L270
L270:
  $44.0 @s64 = cast @f64 $38.0
  $45.0 @bool = gth @s64 $02.0, $44.0
  $39.2 @bool = $45.0
  goto L266
L269:
  $39.3 @bool = 0
  goto L266
L253:
  $34.0 @s32 = add @s32 $04.1, 2
  $35.0 @bool = status overflow $34.0
  if $35.0 then L261 else L262
L262:
  $04.11 @s32 = $34.0
  goto L255
L261:
  stop "The sum doesn't fit into @s32"
L258:
  $28.0 @bool = equ @f64 $23.0, 9223372036854775808
  if $28.0 then L259 else L260
L260:
  $29.0 @s64 = cast @f64 $23.0
  $30.0 @bool = loe @s64 $02.0, $29.0
  $24.2 @bool = $30.0
  goto L256
L259:
  $24.3 @bool = 1
  goto L256
L243:
  $19.0 @s32 = add @s32 0, 1
  $20.0 @bool = status overflow $19.0
  if $20.0 then L251 else L252
L252:
  $04.12 @s32 = $19.0
  goto L245
L251:
  stop "The sum doesn't fit into @s32"
L248:
  $13.0 @bool = equ @f64 $08.0, 9223372036854775808
  if $13.0 then L249 else L250
L250:
  $14.0 @s64 = cast @f64 $08.0
  $15.0 @bool = lth @s64 $02.0, $14.0
  $09.2 @bool = $15.0
  goto L246
L249:
  $09.3 @bool = 1
  goto L246

