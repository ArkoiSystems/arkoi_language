fun[c] main() @s32:
L0:
  $02.0 @s64 = -9223372036854775808
  $03.0 @u64 = 0
  arg @s64 -9223372036854775808
  arg @u64 0
  $06.0 @s32 = call[arkoi] mask_s64_u64, 2
  $07.0 @s32 = 35
  $08.0 @bool = neq @s32 $06.0, 35
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  $10.0 @s64 = -1
  $11.0 @u64 = 18446744073709551615
  arg @s64 -1
  arg @u64 18446744073709551615
  $14.0 @s32 = call[arkoi] mask_s64_u64, 2
  $15.0 @s32 = 35
  $16.0 @bool = neq @s32 $14.0, 35
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  $18.0 @s64 = 0
  $19.0 @u64 = 0
  arg @s64 0
  arg @u64 0
  $22.0 @s32 = call[arkoi] mask_s64_u64, 2
  $23.0 @s32 = 26
  $24.0 @bool = neq @s32 $22.0, 26
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  $26.0 @s64 = 9223372036854775807
  $27.0 @u64 = 9223372036854775807
  arg @s64 9223372036854775807
  arg @u64 9223372036854775807
  $30.0 @s32 = call[arkoi] mask_s64_u64, 2
  $31.0 @s32 = 26
  $32.0 @bool = neq @s32 $30.0, 26
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  $34.0 @s64 = 9223372036854775807
  $35.0 @u64 = 9223372036854775808
  arg @s64 9223372036854775807
  arg @u64 9223372036854775808
  $38.0 @s32 = call[arkoi] mask_s64_u64, 2
  $39.0 @s32 = 35
  $40.0 @bool = neq @s32 $38.0, 35
  if $40.0 then L14 else L15
L15:
  goto L16
L16:
  $42.0 @s64 = 5
  $43.0 @u64 = 3
  arg @s64 5
  arg @u64 3
  $46.0 @s32 = call[arkoi] mask_s64_u64, 2
  $47.0 @s32 = 44
  $48.0 @bool = neq @s32 $46.0, 44
  if $48.0 then L17 else L18
L18:
  goto L19
L19:
  $50.0 @u64 = 18446744073709551615
  $51.0 @s64 = -1
  arg @u64 18446744073709551615
  arg @s64 -1
  $54.0 @s32 = call[arkoi] mask_u64_s64, 2
  $55.0 @s32 = 44
  $56.0 @bool = neq @s32 $54.0, 44
  if $56.0 then L20 else L21
L21:
  goto L22
L22:
  $58.0 @u64 = 0
  $59.0 @s64 = -9223372036854775808
  arg @u64 0
  arg @s64 -9223372036854775808
  $62.0 @s32 = call[arkoi] mask_u64_s64, 2
  $63.0 @s32 = 44
  $64.0 @bool = neq @s32 $62.0, 44
  if $64.0 then L23 else L24
L24:
  goto L25
L25:
  $66.0 @u64 = 9223372036854775808
  $67.0 @s64 = 9223372036854775807
  arg @u64 9223372036854775808
  arg @s64 9223372036854775807
  $70.0 @s32 = call[arkoi] mask_u64_s64, 2
  $71.0 @s32 = 44
  $72.0 @bool = neq @s32 $70.0, 44
  if $72.0 then L26 else L27
L27:
  goto L28
L28:
  $74.0 @u64 = 7
  $75.0 @s64 = 7
  arg @u64 7
  arg @s64 7
  $78.0 @s32 = call[arkoi] mask_u64_s64, 2
  $79.0 @s32 = 26
  $80.0 @bool = neq @s32 $78.0, 26
  if $80.0 then L29 else L30
L30:
  goto L31
L31:
  $82.0 @u64 = 3
  $83.0 @s64 = 5
  arg @u64 3
  arg @s64 5
  $86.0 @s32 = call[arkoi] mask_u64_s64, 2
  $87.0 @s32 = 35
  $88.0 @bool = neq @s32 $86.0, 35
  if $88.0 then L32 else L33
L33:
  goto L34
L34:
  $90.0 @s8 = -1
  $91.0 @u64 = 255
  arg @s32 -1
  arg @u64 255
  $94.0 @s32 = call[arkoi] mask_s8_u64, 2
  $95.0 @s32 = 35
  $96.0 @bool = neq @s32 $94.0, 35
  if $96.0 then L35 else L36
L36:
  goto L37
L37:
  $98.0 @s8 = -128
  $99.0 @u64 = 0
  arg @s32 -128
  arg @u64 0
  $102.0 @s32 = call[arkoi] mask_s8_u64, 2
  $103.0 @s32 = 35
  $104.0 @bool = neq @s32 $102.0, 35
  if $104.0 then L38 else L39
L39:
  goto L40
L40:
  $106.0 @s8 = 127
  $107.0 @u64 = 127
  arg @s32 127
  arg @u64 127
  $110.0 @s32 = call[arkoi] mask_s8_u64, 2
  $111.0 @s32 = 26
  $112.0 @bool = neq @s32 $110.0, 26
  if $112.0 then L41 else L42
L42:
  goto L43
L43:
  $114.0 @s8 = 127
  $115.0 @u64 = 18446744073709551615
  arg @s32 127
  arg @u64 18446744073709551615
  $118.0 @s32 = call[arkoi] mask_s8_u64, 2
  $119.0 @s32 = 35
  $120.0 @bool = neq @s32 $118.0, 35
  if $120.0 then L44 else L45
L45:
  goto L46
L46:
  $122.0 @s32 = -1
  $123.0 @u64 = 4294967295
  arg @s32 -1
  arg @u64 4294967295
  $126.0 @s32 = call[arkoi] mask_s32_u64, 2
  $127.0 @s32 = 35
  $128.0 @bool = neq @s32 $126.0, 35
  if $128.0 then L47 else L48
L48:
  goto L49
L49:
  $130.0 @s32 = 2147483647
  $131.0 @u64 = 2147483647
  arg @s32 2147483647
  arg @u64 2147483647
  $134.0 @s32 = call[arkoi] mask_s32_u64, 2
  $135.0 @s32 = 26
  $136.0 @bool = neq @s32 $134.0, 26
  if $136.0 then L50 else L51
L51:
  goto L52
L52:
  $138.0 @s32 = 2147483647
  $139.0 @u64 = 0
  arg @s32 2147483647
  arg @u64 0
  $142.0 @s32 = call[arkoi] mask_s32_u64, 2
  $143.0 @s32 = 44
  $144.0 @bool = neq @s32 $142.0, 44
  if $144.0 then L53 else L54
L54:
  $146.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.18 @s32 = phi [ L2: $01.19, L8: $01.16, L11: $01.15, L14: $01.14, L54: $01.0, L53: $01.1, L47: $01.3, L50: $01.2, L35: $01.7, L44: $01.4, L17: $01.13, L41: $01.5, L20: $01.12, L38: $01.6, L32: $01.8, L5: $01.17, L29: $01.9, L23: $01.11, L26: $01.10 ]
  $147.0 @s32 = $01.18
  ret $147.0
L53:
  $145.0 @s32 = 18
  $01.1 @s32 = 18
  goto L1
L50:
  $137.0 @s32 = 17
  $01.2 @s32 = 17
  goto L1
L47:
  $129.0 @s32 = 16
  $01.3 @s32 = 16
  goto L1
L44:
  $121.0 @s32 = 15
  $01.4 @s32 = 15
  goto L1
L41:
  $113.0 @s32 = 14
  $01.5 @s32 = 14
  goto L1
L38:
  $105.0 @s32 = 13
  $01.6 @s32 = 13
  goto L1
L35:
  $97.0 @s32 = 12
  $01.7 @s32 = 12
  goto L1
L32:
  $89.0 @s32 = 11
  $01.8 @s32 = 11
  goto L1
L29:
  $81.0 @s32 = 10
  $01.9 @s32 = 10
  goto L1
L26:
  $73.0 @s32 = 9
  $01.10 @s32 = 9
  goto L1
L23:
  $65.0 @s32 = 8
  $01.11 @s32 = 8
  goto L1
L20:
  $57.0 @s32 = 7
  $01.12 @s32 = 7
  goto L1
L17:
  $49.0 @s32 = 6
  $01.13 @s32 = 6
  goto L1
L14:
  $41.0 @s32 = 5
  $01.14 @s32 = 5
  goto L1
L11:
  $33.0 @s32 = 4
  $01.15 @s32 = 4
  goto L1
L8:
  $25.0 @s32 = 3
  $01.16 @s32 = 3
  goto L1
L5:
  $17.0 @s32 = 2
  $01.17 @s32 = 2
  goto L1
L2:
  $09.0 @s32 = 1
  $01.19 @s32 = 1
  goto L1

fun[arkoi] mask_s64_u64($a.0 @s64, $b.0 @u64) @s32:
L56:
  $02.0 @s64 = $a.0
  $03.0 @u64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s64 = $02.0
  $07.0 @u64 = $03.0
  $09.0 @bool = lth @s64 $06.0, 0
  if $09.0 then L61 else L62
L62:
  $10.0 @u64 = cast @s64 $06.0
  $11.0 @bool = lth @u64 $10.0, $07.0
  $08.0 @bool = $11.0
  goto L63
L63:
  $08.1 @bool = phi [ L61: $08.2, L62: $08.0 ]
  $12.0 @bool = $08.1
  if $12.0 then L58 else L59
L59:
  goto L60
L60:
  $04.1 @s32 = phi [ L65: $04.12, L59: $04.0 ]
  $17.0 @s64 = $02.0
  $18.0 @u64 = $03.0
  $20.0 @bool = lth @s64 $17.0, 0
  if $20.0 then L69 else L70
L70:
  $21.0 @u64 = cast @s64 $17.0
  $22.0 @bool = loe @u64 $21.0, $18.0
  $19.0 @bool = $22.0
  goto L71
L71:
  $19.1 @bool = phi [ L69: $19.2, L70: $19.0 ]
  $23.0 @bool = $19.1
  if $23.0 then L66 else L67
L67:
  goto L68
L68:
  $04.2 @s32 = phi [ L73: $04.11, L67: $04.1 ]
  $28.0 @s64 = $02.0
  $29.0 @u64 = $03.0
  $31.0 @bool = lth @s64 $28.0, 0
  if $31.0 then L77 else L78
L78:
  $32.0 @u64 = cast @s64 $28.0
  $33.0 @bool = gth @u64 $32.0, $29.0
  $30.0 @bool = $33.0
  goto L79
L79:
  $30.1 @bool = phi [ L77: $30.2, L78: $30.0 ]
  $34.0 @bool = $30.1
  if $34.0 then L74 else L75
L75:
  goto L76
L76:
  $04.3 @s32 = phi [ L81: $04.10, L75: $04.2 ]
  $39.0 @s64 = $02.0
  $40.0 @u64 = $03.0
  $42.0 @bool = lth @s64 $39.0, 0
  if $42.0 then L85 else L86
L86:
  $43.0 @u64 = cast @s64 $39.0
  $44.0 @bool = goe @u64 $43.0, $40.0
  $41.0 @bool = $44.0
  goto L87
L87:
  $41.1 @bool = phi [ L85: $41.2, L86: $41.0 ]
  $45.0 @bool = $41.1
  if $45.0 then L82 else L83
L83:
  goto L84
L84:
  $04.4 @s32 = phi [ L89: $04.9, L83: $04.3 ]
  $50.0 @s64 = $02.0
  $51.0 @u64 = $03.0
  $53.0 @bool = lth @s64 $50.0, 0
  if $53.0 then L93 else L94
L94:
  $54.0 @u64 = cast @s64 $50.0
  $55.0 @bool = equ @u64 $54.0, $51.0
  $52.0 @bool = $55.0
  goto L95
L95:
  $52.1 @bool = phi [ L93: $52.2, L94: $52.0 ]
  $56.0 @bool = $52.1
  if $56.0 then L90 else L91
L91:
  goto L92
L92:
  $04.5 @s32 = phi [ L97: $04.8, L91: $04.4 ]
  $61.0 @s64 = $02.0
  $62.0 @u64 = $03.0
  $64.0 @bool = lth @s64 $61.0, 0
  if $64.0 then L101 else L102
L102:
  $65.0 @u64 = cast @s64 $61.0
  $66.0 @bool = neq @u64 $65.0, $62.0
  $63.0 @bool = $66.0
  goto L103
L103:
  $63.1 @bool = phi [ L101: $63.2, L102: $63.0 ]
  $67.0 @bool = $63.1
  if $67.0 then L98 else L99
L99:
  goto L100
L100:
  $04.6 @s32 = phi [ L105: $04.7, L99: $04.5 ]
  $72.0 @s32 = $04.6
  $01.0 @s32 = $72.0
  $73.0 @s32 = $01.0
  ret $73.0
L98:
  $68.0 @s32 = $04.5
  $69.0 @s32 = 32
  $70.0 @s32 = add @s32 $68.0, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L104 else L105
L105:
  $04.7 @s32 = $70.0
  goto L100
L104:
  stop "The sum doesn't fit into @s32"
L101:
  $63.2 @bool = 1
  goto L103
L90:
  $57.0 @s32 = $04.4
  $58.0 @s32 = 16
  $59.0 @s32 = add @s32 $57.0, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L96 else L97
L97:
  $04.8 @s32 = $59.0
  goto L92
L96:
  stop "The sum doesn't fit into @s32"
L93:
  $52.2 @bool = 0
  goto L95
L82:
  $46.0 @s32 = $04.3
  $47.0 @s32 = 8
  $48.0 @s32 = add @s32 $46.0, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L88 else L89
L89:
  $04.9 @s32 = $48.0
  goto L84
L88:
  stop "The sum doesn't fit into @s32"
L85:
  $41.2 @bool = 0
  goto L87
L74:
  $35.0 @s32 = $04.2
  $36.0 @s32 = 4
  $37.0 @s32 = add @s32 $35.0, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L80 else L81
L81:
  $04.10 @s32 = $37.0
  goto L76
L80:
  stop "The sum doesn't fit into @s32"
L77:
  $30.2 @bool = 0
  goto L79
L66:
  $24.0 @s32 = $04.1
  $25.0 @s32 = 2
  $26.0 @s32 = add @s32 $24.0, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L72 else L73
L73:
  $04.11 @s32 = $26.0
  goto L68
L72:
  stop "The sum doesn't fit into @s32"
L69:
  $19.2 @bool = 1
  goto L71
L58:
  $13.0 @s32 = 0
  $14.0 @s32 = 1
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L64 else L65
L65:
  $04.12 @s32 = $15.0
  goto L60
L64:
  stop "The sum doesn't fit into @s32"
L61:
  $08.2 @bool = 1
  goto L63

fun[arkoi] mask_u64_s64($a.0 @u64, $b.0 @s64) @s32:
L106:
  $02.0 @u64 = $a.0
  $03.0 @s64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @u64 = $02.0
  $07.0 @s64 = $03.0
  $09.0 @bool = lth @s64 $07.0, 0
  if $09.0 then L111 else L112
L112:
  $10.0 @u64 = cast @s64 $07.0
  $11.0 @bool = gth @u64 $10.0, $06.0
  $08.0 @bool = $11.0
  goto L113
L113:
  $08.1 @bool = phi [ L111: $08.2, L112: $08.0 ]
  $12.0 @bool = $08.1
  if $12.0 then L108 else L109
L109:
  goto L110
L110:
  $04.1 @s32 = phi [ L115: $04.12, L109: $04.0 ]
  $17.0 @u64 = $02.0
  $18.0 @s64 = $03.0
  $20.0 @bool = lth @s64 $18.0, 0
  if $20.0 then L119 else L120
L120:
  $21.0 @u64 = cast @s64 $18.0
  $22.0 @bool = goe @u64 $21.0, $17.0
  $19.0 @bool = $22.0
  goto L121
L121:
  $19.1 @bool = phi [ L119: $19.2, L120: $19.0 ]
  $23.0 @bool = $19.1
  if $23.0 then L116 else L117
L117:
  goto L118
L118:
  $04.2 @s32 = phi [ L123: $04.11, L117: $04.1 ]
  $28.0 @u64 = $02.0
  $29.0 @s64 = $03.0
  $31.0 @bool = lth @s64 $29.0, 0
  if $31.0 then L127 else L128
L128:
  $32.0 @u64 = cast @s64 $29.0
  $33.0 @bool = lth @u64 $32.0, $28.0
  $30.0 @bool = $33.0
  goto L129
L129:
  $30.1 @bool = phi [ L127: $30.2, L128: $30.0 ]
  $34.0 @bool = $30.1
  if $34.0 then L124 else L125
L125:
  goto L126
L126:
  $04.3 @s32 = phi [ L131: $04.10, L125: $04.2 ]
  $39.0 @u64 = $02.0
  $40.0 @s64 = $03.0
  $42.0 @bool = lth @s64 $40.0, 0
  if $42.0 then L135 else L136
L136:
  $43.0 @u64 = cast @s64 $40.0
  $44.0 @bool = loe @u64 $43.0, $39.0
  $41.0 @bool = $44.0
  goto L137
L137:
  $41.1 @bool = phi [ L135: $41.2, L136: $41.0 ]
  $45.0 @bool = $41.1
  if $45.0 then L132 else L133
L133:
  goto L134
L134:
  $04.4 @s32 = phi [ L139: $04.9, L133: $04.3 ]
  $50.0 @u64 = $02.0
  $51.0 @s64 = $03.0
  $53.0 @bool = lth @s64 $51.0, 0
  if $53.0 then L143 else L144
L144:
  $54.0 @u64 = cast @s64 $51.0
  $55.0 @bool = equ @u64 $54.0, $50.0
  $52.0 @bool = $55.0
  goto L145
L145:
  $52.1 @bool = phi [ L143: $52.2, L144: $52.0 ]
  $56.0 @bool = $52.1
  if $56.0 then L140 else L141
L141:
  goto L142
L142:
  $04.5 @s32 = phi [ L147: $04.8, L141: $04.4 ]
  $61.0 @u64 = $02.0
  $62.0 @s64 = $03.0
  $64.0 @bool = lth @s64 $62.0, 0
  if $64.0 then L151 else L152
L152:
  $65.0 @u64 = cast @s64 $62.0
  $66.0 @bool = neq @u64 $65.0, $61.0
  $63.0 @bool = $66.0
  goto L153
L153:
  $63.1 @bool = phi [ L151: $63.2, L152: $63.0 ]
  $67.0 @bool = $63.1
  if $67.0 then L148 else L149
L149:
  goto L150
L150:
  $04.6 @s32 = phi [ L155: $04.7, L149: $04.5 ]
  $72.0 @s32 = $04.6
  $01.0 @s32 = $72.0
  $73.0 @s32 = $01.0
  ret $73.0
L148:
  $68.0 @s32 = $04.5
  $69.0 @s32 = 32
  $70.0 @s32 = add @s32 $68.0, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L154 else L155
L155:
  $04.7 @s32 = $70.0
  goto L150
L154:
  stop "The sum doesn't fit into @s32"
L151:
  $63.2 @bool = 1
  goto L153
L140:
  $57.0 @s32 = $04.4
  $58.0 @s32 = 16
  $59.0 @s32 = add @s32 $57.0, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L146 else L147
L147:
  $04.8 @s32 = $59.0
  goto L142
L146:
  stop "The sum doesn't fit into @s32"
L143:
  $52.2 @bool = 0
  goto L145
L132:
  $46.0 @s32 = $04.3
  $47.0 @s32 = 8
  $48.0 @s32 = add @s32 $46.0, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L138 else L139
L139:
  $04.9 @s32 = $48.0
  goto L134
L138:
  stop "The sum doesn't fit into @s32"
L135:
  $41.2 @bool = 1
  goto L137
L124:
  $35.0 @s32 = $04.2
  $36.0 @s32 = 4
  $37.0 @s32 = add @s32 $35.0, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L130 else L131
L131:
  $04.10 @s32 = $37.0
  goto L126
L130:
  stop "The sum doesn't fit into @s32"
L127:
  $30.2 @bool = 1
  goto L129
L116:
  $24.0 @s32 = $04.1
  $25.0 @s32 = 2
  $26.0 @s32 = add @s32 $24.0, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L122 else L123
L123:
  $04.11 @s32 = $26.0
  goto L118
L122:
  stop "The sum doesn't fit into @s32"
L119:
  $19.2 @bool = 0
  goto L121
L108:
  $13.0 @s32 = 0
  $14.0 @s32 = 1
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L114 else L115
L115:
  $04.12 @s32 = $15.0
  goto L110
L114:
  stop "The sum doesn't fit into @s32"
L111:
  $08.2 @bool = 0
  goto L113

fun[arkoi] mask_s8_u64($a.0 @s8, $b.0 @u64) @s32:
L156:
  $02.0 @s8 = $a.0
  $03.0 @u64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s8 = $02.0
  $07.0 @u64 = $03.0
  $09.0 @bool = lth @s8 $06.0, 0
  if $09.0 then L161 else L162
L162:
  $10.0 @u64 = cast @s8 $06.0
  $11.0 @bool = lth @u64 $10.0, $07.0
  $08.0 @bool = $11.0
  goto L163
L163:
  $08.1 @bool = phi [ L161: $08.2, L162: $08.0 ]
  $12.0 @bool = $08.1
  if $12.0 then L158 else L159
L159:
  goto L160
L160:
  $04.1 @s32 = phi [ L165: $04.12, L159: $04.0 ]
  $17.0 @s8 = $02.0
  $18.0 @u64 = $03.0
  $20.0 @bool = lth @s8 $17.0, 0
  if $20.0 then L169 else L170
L170:
  $21.0 @u64 = cast @s8 $17.0
  $22.0 @bool = loe @u64 $21.0, $18.0
  $19.0 @bool = $22.0
  goto L171
L171:
  $19.1 @bool = phi [ L169: $19.2, L170: $19.0 ]
  $23.0 @bool = $19.1
  if $23.0 then L166 else L167
L167:
  goto L168
L168:
  $04.2 @s32 = phi [ L173: $04.11, L167: $04.1 ]
  $28.0 @s8 = $02.0
  $29.0 @u64 = $03.0
  $31.0 @bool = lth @s8 $28.0, 0
  if $31.0 then L177 else L178
L178:
  $32.0 @u64 = cast @s8 $28.0
  $33.0 @bool = gth @u64 $32.0, $29.0
  $30.0 @bool = $33.0
  goto L179
L179:
  $30.1 @bool = phi [ L177: $30.2, L178: $30.0 ]
  $34.0 @bool = $30.1
  if $34.0 then L174 else L175
L175:
  goto L176
L176:
  $04.3 @s32 = phi [ L181: $04.10, L175: $04.2 ]
  $39.0 @s8 = $02.0
  $40.0 @u64 = $03.0
  $42.0 @bool = lth @s8 $39.0, 0
  if $42.0 then L185 else L186
L186:
  $43.0 @u64 = cast @s8 $39.0
  $44.0 @bool = goe @u64 $43.0, $40.0
  $41.0 @bool = $44.0
  goto L187
L187:
  $41.1 @bool = phi [ L185: $41.2, L186: $41.0 ]
  $45.0 @bool = $41.1
  if $45.0 then L182 else L183
L183:
  goto L184
L184:
  $04.4 @s32 = phi [ L189: $04.9, L183: $04.3 ]
  $50.0 @s8 = $02.0
  $51.0 @u64 = $03.0
  $53.0 @bool = lth @s8 $50.0, 0
  if $53.0 then L193 else L194
L194:
  $54.0 @u64 = cast @s8 $50.0
  $55.0 @bool = equ @u64 $54.0, $51.0
  $52.0 @bool = $55.0
  goto L195
L195:
  $52.1 @bool = phi [ L193: $52.2, L194: $52.0 ]
  $56.0 @bool = $52.1
  if $56.0 then L190 else L191
L191:
  goto L192
L192:
  $04.5 @s32 = phi [ L197: $04.8, L191: $04.4 ]
  $61.0 @s8 = $02.0
  $62.0 @u64 = $03.0
  $64.0 @bool = lth @s8 $61.0, 0
  if $64.0 then L201 else L202
L202:
  $65.0 @u64 = cast @s8 $61.0
  $66.0 @bool = neq @u64 $65.0, $62.0
  $63.0 @bool = $66.0
  goto L203
L203:
  $63.1 @bool = phi [ L201: $63.2, L202: $63.0 ]
  $67.0 @bool = $63.1
  if $67.0 then L198 else L199
L199:
  goto L200
L200:
  $04.6 @s32 = phi [ L205: $04.7, L199: $04.5 ]
  $72.0 @s32 = $04.6
  $01.0 @s32 = $72.0
  $73.0 @s32 = $01.0
  ret $73.0
L198:
  $68.0 @s32 = $04.5
  $69.0 @s32 = 32
  $70.0 @s32 = add @s32 $68.0, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L204 else L205
L205:
  $04.7 @s32 = $70.0
  goto L200
L204:
  stop "The sum doesn't fit into @s32"
L201:
  $63.2 @bool = 1
  goto L203
L190:
  $57.0 @s32 = $04.4
  $58.0 @s32 = 16
  $59.0 @s32 = add @s32 $57.0, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L196 else L197
L197:
  $04.8 @s32 = $59.0
  goto L192
L196:
  stop "The sum doesn't fit into @s32"
L193:
  $52.2 @bool = 0
  goto L195
L182:
  $46.0 @s32 = $04.3
  $47.0 @s32 = 8
  $48.0 @s32 = add @s32 $46.0, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L188 else L189
L189:
  $04.9 @s32 = $48.0
  goto L184
L188:
  stop "The sum doesn't fit into @s32"
L185:
  $41.2 @bool = 0
  goto L187
L174:
  $35.0 @s32 = $04.2
  $36.0 @s32 = 4
  $37.0 @s32 = add @s32 $35.0, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L180 else L181
L181:
  $04.10 @s32 = $37.0
  goto L176
L180:
  stop "The sum doesn't fit into @s32"
L177:
  $30.2 @bool = 0
  goto L179
L166:
  $24.0 @s32 = $04.1
  $25.0 @s32 = 2
  $26.0 @s32 = add @s32 $24.0, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L172 else L173
L173:
  $04.11 @s32 = $26.0
  goto L168
L172:
  stop "The sum doesn't fit into @s32"
L169:
  $19.2 @bool = 1
  goto L171
L158:
  $13.0 @s32 = 0
  $14.0 @s32 = 1
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L164 else L165
L165:
  $04.12 @s32 = $15.0
  goto L160
L164:
  stop "The sum doesn't fit into @s32"
L161:
  $08.2 @bool = 1
  goto L163

fun[arkoi] mask_s32_u64($a.0 @s32, $b.0 @u64) @s32:
L206:
  $02.0 @s32 = $a.0
  $03.0 @u64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s32 = $02.0
  $07.0 @u64 = $03.0
  $09.0 @bool = lth @s32 $06.0, 0
  if $09.0 then L211 else L212
L212:
  $10.0 @u64 = cast @s32 $06.0
  $11.0 @bool = lth @u64 $10.0, $07.0
  $08.0 @bool = $11.0
  goto L213
L213:
  $08.1 @bool = phi [ L211: $08.2, L212: $08.0 ]
  $12.0 @bool = $08.1
  if $12.0 then L208 else L209
L209:
  goto L210
L210:
  $04.1 @s32 = phi [ L215: $04.12, L209: $04.0 ]
  $17.0 @s32 = $02.0
  $18.0 @u64 = $03.0
  $20.0 @bool = lth @s32 $17.0, 0
  if $20.0 then L219 else L220
L220:
  $21.0 @u64 = cast @s32 $17.0
  $22.0 @bool = loe @u64 $21.0, $18.0
  $19.0 @bool = $22.0
  goto L221
L221:
  $19.1 @bool = phi [ L219: $19.2, L220: $19.0 ]
  $23.0 @bool = $19.1
  if $23.0 then L216 else L217
L217:
  goto L218
L218:
  $04.2 @s32 = phi [ L223: $04.11, L217: $04.1 ]
  $28.0 @s32 = $02.0
  $29.0 @u64 = $03.0
  $31.0 @bool = lth @s32 $28.0, 0
  if $31.0 then L227 else L228
L228:
  $32.0 @u64 = cast @s32 $28.0
  $33.0 @bool = gth @u64 $32.0, $29.0
  $30.0 @bool = $33.0
  goto L229
L229:
  $30.1 @bool = phi [ L227: $30.2, L228: $30.0 ]
  $34.0 @bool = $30.1
  if $34.0 then L224 else L225
L225:
  goto L226
L226:
  $04.3 @s32 = phi [ L231: $04.10, L225: $04.2 ]
  $39.0 @s32 = $02.0
  $40.0 @u64 = $03.0
  $42.0 @bool = lth @s32 $39.0, 0
  if $42.0 then L235 else L236
L236:
  $43.0 @u64 = cast @s32 $39.0
  $44.0 @bool = goe @u64 $43.0, $40.0
  $41.0 @bool = $44.0
  goto L237
L237:
  $41.1 @bool = phi [ L235: $41.2, L236: $41.0 ]
  $45.0 @bool = $41.1
  if $45.0 then L232 else L233
L233:
  goto L234
L234:
  $04.4 @s32 = phi [ L239: $04.9, L233: $04.3 ]
  $50.0 @s32 = $02.0
  $51.0 @u64 = $03.0
  $53.0 @bool = lth @s32 $50.0, 0
  if $53.0 then L243 else L244
L244:
  $54.0 @u64 = cast @s32 $50.0
  $55.0 @bool = equ @u64 $54.0, $51.0
  $52.0 @bool = $55.0
  goto L245
L245:
  $52.1 @bool = phi [ L243: $52.2, L244: $52.0 ]
  $56.0 @bool = $52.1
  if $56.0 then L240 else L241
L241:
  goto L242
L242:
  $04.5 @s32 = phi [ L247: $04.8, L241: $04.4 ]
  $61.0 @s32 = $02.0
  $62.0 @u64 = $03.0
  $64.0 @bool = lth @s32 $61.0, 0
  if $64.0 then L251 else L252
L252:
  $65.0 @u64 = cast @s32 $61.0
  $66.0 @bool = neq @u64 $65.0, $62.0
  $63.0 @bool = $66.0
  goto L253
L253:
  $63.1 @bool = phi [ L251: $63.2, L252: $63.0 ]
  $67.0 @bool = $63.1
  if $67.0 then L248 else L249
L249:
  goto L250
L250:
  $04.6 @s32 = phi [ L255: $04.7, L249: $04.5 ]
  $72.0 @s32 = $04.6
  $01.0 @s32 = $72.0
  $73.0 @s32 = $01.0
  ret $73.0
L248:
  $68.0 @s32 = $04.5
  $69.0 @s32 = 32
  $70.0 @s32 = add @s32 $68.0, 32
  $71.0 @bool = status overflow $70.0
  if $71.0 then L254 else L255
L255:
  $04.7 @s32 = $70.0
  goto L250
L254:
  stop "The sum doesn't fit into @s32"
L251:
  $63.2 @bool = 1
  goto L253
L240:
  $57.0 @s32 = $04.4
  $58.0 @s32 = 16
  $59.0 @s32 = add @s32 $57.0, 16
  $60.0 @bool = status overflow $59.0
  if $60.0 then L246 else L247
L247:
  $04.8 @s32 = $59.0
  goto L242
L246:
  stop "The sum doesn't fit into @s32"
L243:
  $52.2 @bool = 0
  goto L245
L232:
  $46.0 @s32 = $04.3
  $47.0 @s32 = 8
  $48.0 @s32 = add @s32 $46.0, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L238 else L239
L239:
  $04.9 @s32 = $48.0
  goto L234
L238:
  stop "The sum doesn't fit into @s32"
L235:
  $41.2 @bool = 0
  goto L237
L224:
  $35.0 @s32 = $04.2
  $36.0 @s32 = 4
  $37.0 @s32 = add @s32 $35.0, 4
  $38.0 @bool = status overflow $37.0
  if $38.0 then L230 else L231
L231:
  $04.10 @s32 = $37.0
  goto L226
L230:
  stop "The sum doesn't fit into @s32"
L227:
  $30.2 @bool = 0
  goto L229
L216:
  $24.0 @s32 = $04.1
  $25.0 @s32 = 2
  $26.0 @s32 = add @s32 $24.0, 2
  $27.0 @bool = status overflow $26.0
  if $27.0 then L222 else L223
L223:
  $04.11 @s32 = $26.0
  goto L218
L222:
  stop "The sum doesn't fit into @s32"
L219:
  $19.2 @bool = 1
  goto L221
L208:
  $13.0 @s32 = 0
  $14.0 @s32 = 1
  $15.0 @s32 = add @s32 0, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L214 else L215
L215:
  $04.12 @s32 = $15.0
  goto L210
L214:
  stop "The sum doesn't fit into @s32"
L211:
  $08.2 @bool = 1
  goto L213

