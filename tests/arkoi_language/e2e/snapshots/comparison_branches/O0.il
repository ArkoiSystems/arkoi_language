fun[c] main() @s32:
L0:
  $02.0 @s8 = -128
  $03.0 @s8 = 127
  arg @s32 -128
  arg @s32 127
  $06.0 @s32 = call[arkoi] branches_s8, 2
  $07.0 @s32 = 35
  $08.0 @bool = neq @s32 $06.0, 35
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  $10.0 @s8 = 127
  $11.0 @s8 = -128
  arg @s32 127
  arg @s32 -128
  $14.0 @s32 = call[arkoi] branches_s8, 2
  $15.0 @s32 = 44
  $16.0 @bool = neq @s32 $14.0, 44
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  $18.0 @s8 = -1
  $19.0 @s8 = 0
  arg @s32 -1
  arg @s32 0
  $22.0 @s32 = call[arkoi] branches_s8, 2
  $23.0 @s32 = 35
  $24.0 @bool = neq @s32 $22.0, 35
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  $26.0 @s8 = -128
  $27.0 @s8 = -128
  arg @s32 -128
  arg @s32 -128
  $30.0 @s32 = call[arkoi] branches_s8, 2
  $31.0 @s32 = 26
  $32.0 @bool = neq @s32 $30.0, 26
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  $34.0 @u8 = 0
  $35.0 @u8 = 255
  arg @u32 0
  arg @u32 255
  $38.0 @s32 = call[arkoi] branches_u8, 2
  $39.0 @s32 = 35
  $40.0 @bool = neq @s32 $38.0, 35
  if $40.0 then L14 else L15
L15:
  goto L16
L16:
  $42.0 @u8 = 255
  $43.0 @u8 = 0
  arg @u32 255
  arg @u32 0
  $46.0 @s32 = call[arkoi] branches_u8, 2
  $47.0 @s32 = 44
  $48.0 @bool = neq @s32 $46.0, 44
  if $48.0 then L17 else L18
L18:
  goto L19
L19:
  $50.0 @u8 = 128
  $51.0 @u8 = 127
  arg @u32 128
  arg @u32 127
  $54.0 @s32 = call[arkoi] branches_u8, 2
  $55.0 @s32 = 44
  $56.0 @bool = neq @s32 $54.0, 44
  if $56.0 then L20 else L21
L21:
  goto L22
L22:
  $58.0 @u8 = 255
  $59.0 @u8 = 255
  arg @u32 255
  arg @u32 255
  $62.0 @s32 = call[arkoi] branches_u8, 2
  $63.0 @s32 = 26
  $64.0 @bool = neq @s32 $62.0, 26
  if $64.0 then L23 else L24
L24:
  goto L25
L25:
  $66.0 @s16 = -32768
  $67.0 @s16 = 32767
  arg @s32 -32768
  arg @s32 32767
  $70.0 @s32 = call[arkoi] branches_s16, 2
  $71.0 @s32 = 35
  $72.0 @bool = neq @s32 $70.0, 35
  if $72.0 then L26 else L27
L27:
  goto L28
L28:
  $74.0 @s16 = -1
  $75.0 @s16 = 0
  arg @s32 -1
  arg @s32 0
  $78.0 @s32 = call[arkoi] branches_s16, 2
  $79.0 @s32 = 35
  $80.0 @bool = neq @s32 $78.0, 35
  if $80.0 then L29 else L30
L30:
  goto L31
L31:
  $82.0 @u16 = 32768
  $83.0 @u16 = 32767
  arg @u32 32768
  arg @u32 32767
  $86.0 @s32 = call[arkoi] branches_u16, 2
  $87.0 @s32 = 44
  $88.0 @bool = neq @s32 $86.0, 44
  if $88.0 then L32 else L33
L33:
  goto L34
L34:
  $90.0 @u16 = 65535
  $91.0 @u16 = 0
  arg @u32 65535
  arg @u32 0
  $94.0 @s32 = call[arkoi] branches_u16, 2
  $95.0 @s32 = 44
  $96.0 @bool = neq @s32 $94.0, 44
  if $96.0 then L35 else L36
L36:
  goto L37
L37:
  $98.0 @s32 = -2147483648
  $99.0 @s32 = 2147483647
  arg @s32 -2147483648
  arg @s32 2147483647
  $102.0 @s32 = call[arkoi] branches_s32, 2
  $103.0 @s32 = 35
  $104.0 @bool = neq @s32 $102.0, 35
  if $104.0 then L38 else L39
L39:
  goto L40
L40:
  $106.0 @s32 = -1
  $107.0 @s32 = 1
  arg @s32 -1
  arg @s32 1
  $110.0 @s32 = call[arkoi] branches_s32, 2
  $111.0 @s32 = 35
  $112.0 @bool = neq @s32 $110.0, 35
  if $112.0 then L41 else L42
L42:
  goto L43
L43:
  $114.0 @s32 = 5
  $115.0 @s32 = 5
  arg @s32 5
  arg @s32 5
  $118.0 @s32 = call[arkoi] branches_s32, 2
  $119.0 @s32 = 26
  $120.0 @bool = neq @s32 $118.0, 26
  if $120.0 then L44 else L45
L45:
  goto L46
L46:
  $122.0 @u32 = 2147483648
  $123.0 @u32 = 2147483647
  arg @u32 2147483648
  arg @u32 2147483647
  $126.0 @s32 = call[arkoi] branches_u32, 2
  $127.0 @s32 = 44
  $128.0 @bool = neq @s32 $126.0, 44
  if $128.0 then L47 else L48
L48:
  goto L49
L49:
  $130.0 @u32 = 4294967295
  $131.0 @u32 = 0
  arg @u32 4294967295
  arg @u32 0
  $134.0 @s32 = call[arkoi] branches_u32, 2
  $135.0 @s32 = 44
  $136.0 @bool = neq @s32 $134.0, 44
  if $136.0 then L50 else L51
L51:
  goto L52
L52:
  $138.0 @s64 = -9223372036854775808
  $139.0 @s64 = 9223372036854775807
  arg @s64 -9223372036854775808
  arg @s64 9223372036854775807
  $142.0 @s32 = call[arkoi] branches_s64, 2
  $143.0 @s32 = 35
  $144.0 @bool = neq @s32 $142.0, 35
  if $144.0 then L53 else L54
L54:
  goto L55
L55:
  $146.0 @s64 = -1
  $147.0 @s64 = 0
  arg @s64 -1
  arg @s64 0
  $150.0 @s32 = call[arkoi] branches_s64, 2
  $151.0 @s32 = 35
  $152.0 @bool = neq @s32 $150.0, 35
  if $152.0 then L56 else L57
L57:
  goto L58
L58:
  $154.0 @u64 = 9223372036854775808
  $155.0 @u64 = 9223372036854775807
  arg @u64 9223372036854775808
  arg @u64 9223372036854775807
  $158.0 @s32 = call[arkoi] branches_u64, 2
  $159.0 @s32 = 44
  $160.0 @bool = neq @s32 $158.0, 44
  if $160.0 then L59 else L60
L60:
  goto L61
L61:
  $162.0 @u64 = 18446744073709551615
  $163.0 @u64 = 0
  arg @u64 18446744073709551615
  arg @u64 0
  $166.0 @s32 = call[arkoi] branches_u64, 2
  $167.0 @s32 = 44
  $168.0 @bool = neq @s32 $166.0, 44
  if $168.0 then L62 else L63
L63:
  goto L64
L64:
  $170.0 @s32 = 1
  $171.0 @s32 = 2
  arg @s32 1
  arg @s32 2
  $174.0 @s32 = call[arkoi] kept, 2
  $175.0 @s32 = 2
  $176.0 @bool = neq @s32 $174.0, 2
  if $176.0 then L65 else L66
L66:
  goto L67
L67:
  $178.0 @s32 = 2
  $179.0 @s32 = 1
  arg @s32 2
  arg @s32 1
  $182.0 @s32 = call[arkoi] kept, 2
  $183.0 @s32 = 0
  $184.0 @bool = neq @s32 $182.0, 0
  if $184.0 then L68 else L69
L69:
  $186.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.23 @s32 = phi [ L69: $01.0, L2: $01.24, L8: $01.21, L11: $01.20, L14: $01.19, L23: $01.16, L26: $01.15, L5: $01.22, L29: $01.14, L32: $01.13, L20: $01.17, L65: $01.2, L59: $01.4, L68: $01.1, L62: $01.3, L56: $01.5, L53: $01.6, L47: $01.8, L50: $01.7, L35: $01.12, L44: $01.9, L17: $01.18, L41: $01.10, L38: $01.11 ]
  $187.0 @s32 = $01.23
  ret $187.0
L68:
  $185.0 @s32 = 23
  $01.1 @s32 = 23
  goto L1
L65:
  $177.0 @s32 = 22
  $01.2 @s32 = 22
  goto L1
L62:
  $169.0 @s32 = 21
  $01.3 @s32 = 21
  goto L1
L59:
  $161.0 @s32 = 20
  $01.4 @s32 = 20
  goto L1
L56:
  $153.0 @s32 = 19
  $01.5 @s32 = 19
  goto L1
L53:
  $145.0 @s32 = 18
  $01.6 @s32 = 18
  goto L1
L50:
  $137.0 @s32 = 17
  $01.7 @s32 = 17
  goto L1
L47:
  $129.0 @s32 = 16
  $01.8 @s32 = 16
  goto L1
L44:
  $121.0 @s32 = 15
  $01.9 @s32 = 15
  goto L1
L41:
  $113.0 @s32 = 14
  $01.10 @s32 = 14
  goto L1
L38:
  $105.0 @s32 = 13
  $01.11 @s32 = 13
  goto L1
L35:
  $97.0 @s32 = 12
  $01.12 @s32 = 12
  goto L1
L32:
  $89.0 @s32 = 11
  $01.13 @s32 = 11
  goto L1
L29:
  $81.0 @s32 = 10
  $01.14 @s32 = 10
  goto L1
L26:
  $73.0 @s32 = 9
  $01.15 @s32 = 9
  goto L1
L23:
  $65.0 @s32 = 8
  $01.16 @s32 = 8
  goto L1
L20:
  $57.0 @s32 = 7
  $01.17 @s32 = 7
  goto L1
L17:
  $49.0 @s32 = 6
  $01.18 @s32 = 6
  goto L1
L14:
  $41.0 @s32 = 5
  $01.19 @s32 = 5
  goto L1
L11:
  $33.0 @s32 = 4
  $01.20 @s32 = 4
  goto L1
L8:
  $25.0 @s32 = 3
  $01.21 @s32 = 3
  goto L1
L5:
  $17.0 @s32 = 2
  $01.22 @s32 = 2
  goto L1
L2:
  $09.0 @s32 = 1
  $01.24 @s32 = 1
  goto L1

fun[arkoi] branches_s8($a.0 @s8, $b.0 @s8) @s32:
L71:
  $02.0 @s8 = $a.0
  $03.0 @s8 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s8 = $02.0
  $07.0 @s8 = $03.0
  $08.0 @bool = lth @s8 $06.0, $07.0
  if $08.0 then L73 else L74
L74:
  goto L75
L75:
  $04.1 @s32 = phi [ L77: $04.12, L74: $04.0 ]
  $13.0 @s8 = $02.0
  $14.0 @s8 = $03.0
  $15.0 @bool = loe @s8 $13.0, $14.0
  if $15.0 then L78 else L79
L79:
  goto L80
L80:
  $04.2 @s32 = phi [ L82: $04.11, L79: $04.1 ]
  $20.0 @s8 = $02.0
  $21.0 @s8 = $03.0
  $22.0 @bool = gth @s8 $20.0, $21.0
  if $22.0 then L83 else L84
L84:
  goto L85
L85:
  $04.3 @s32 = phi [ L87: $04.10, L84: $04.2 ]
  $27.0 @s8 = $02.0
  $28.0 @s8 = $03.0
  $29.0 @bool = goe @s8 $27.0, $28.0
  if $29.0 then L88 else L89
L89:
  goto L90
L90:
  $04.4 @s32 = phi [ L92: $04.9, L89: $04.3 ]
  $34.0 @s8 = $02.0
  $35.0 @s8 = $03.0
  $36.0 @bool = equ @s8 $34.0, $35.0
  if $36.0 then L93 else L94
L94:
  goto L95
L95:
  $04.5 @s32 = phi [ L97: $04.8, L94: $04.4 ]
  $41.0 @s8 = $02.0
  $42.0 @s8 = $03.0
  $43.0 @bool = neq @s8 $41.0, $42.0
  if $43.0 then L98 else L99
L99:
  goto L100
L100:
  $04.6 @s32 = phi [ L102: $04.7, L99: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L98:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L101 else L102
L102:
  $04.7 @s32 = $46.0
  goto L100
L101:
  stop "The sum doesn't fit into @s32"
L93:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L96 else L97
L97:
  $04.8 @s32 = $39.0
  goto L95
L96:
  stop "The sum doesn't fit into @s32"
L88:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L91 else L92
L92:
  $04.9 @s32 = $32.0
  goto L90
L91:
  stop "The sum doesn't fit into @s32"
L83:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L86 else L87
L87:
  $04.10 @s32 = $25.0
  goto L85
L86:
  stop "The sum doesn't fit into @s32"
L78:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L81 else L82
L82:
  $04.11 @s32 = $18.0
  goto L80
L81:
  stop "The sum doesn't fit into @s32"
L73:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L76 else L77
L77:
  $04.12 @s32 = $11.0
  goto L75
L76:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_u8($a.0 @u8, $b.0 @u8) @s32:
L103:
  $02.0 @u8 = $a.0
  $03.0 @u8 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @u8 = $02.0
  $07.0 @u8 = $03.0
  $08.0 @bool = lth @u8 $06.0, $07.0
  if $08.0 then L105 else L106
L106:
  goto L107
L107:
  $04.1 @s32 = phi [ L109: $04.12, L106: $04.0 ]
  $13.0 @u8 = $02.0
  $14.0 @u8 = $03.0
  $15.0 @bool = loe @u8 $13.0, $14.0
  if $15.0 then L110 else L111
L111:
  goto L112
L112:
  $04.2 @s32 = phi [ L114: $04.11, L111: $04.1 ]
  $20.0 @u8 = $02.0
  $21.0 @u8 = $03.0
  $22.0 @bool = gth @u8 $20.0, $21.0
  if $22.0 then L115 else L116
L116:
  goto L117
L117:
  $04.3 @s32 = phi [ L119: $04.10, L116: $04.2 ]
  $27.0 @u8 = $02.0
  $28.0 @u8 = $03.0
  $29.0 @bool = goe @u8 $27.0, $28.0
  if $29.0 then L120 else L121
L121:
  goto L122
L122:
  $04.4 @s32 = phi [ L124: $04.9, L121: $04.3 ]
  $34.0 @u8 = $02.0
  $35.0 @u8 = $03.0
  $36.0 @bool = equ @u8 $34.0, $35.0
  if $36.0 then L125 else L126
L126:
  goto L127
L127:
  $04.5 @s32 = phi [ L129: $04.8, L126: $04.4 ]
  $41.0 @u8 = $02.0
  $42.0 @u8 = $03.0
  $43.0 @bool = neq @u8 $41.0, $42.0
  if $43.0 then L130 else L131
L131:
  goto L132
L132:
  $04.6 @s32 = phi [ L134: $04.7, L131: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L130:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L133 else L134
L134:
  $04.7 @s32 = $46.0
  goto L132
L133:
  stop "The sum doesn't fit into @s32"
L125:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L128 else L129
L129:
  $04.8 @s32 = $39.0
  goto L127
L128:
  stop "The sum doesn't fit into @s32"
L120:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L123 else L124
L124:
  $04.9 @s32 = $32.0
  goto L122
L123:
  stop "The sum doesn't fit into @s32"
L115:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L118 else L119
L119:
  $04.10 @s32 = $25.0
  goto L117
L118:
  stop "The sum doesn't fit into @s32"
L110:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L113 else L114
L114:
  $04.11 @s32 = $18.0
  goto L112
L113:
  stop "The sum doesn't fit into @s32"
L105:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L108 else L109
L109:
  $04.12 @s32 = $11.0
  goto L107
L108:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_s16($a.0 @s16, $b.0 @s16) @s32:
L135:
  $02.0 @s16 = $a.0
  $03.0 @s16 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s16 = $02.0
  $07.0 @s16 = $03.0
  $08.0 @bool = lth @s16 $06.0, $07.0
  if $08.0 then L137 else L138
L138:
  goto L139
L139:
  $04.1 @s32 = phi [ L141: $04.12, L138: $04.0 ]
  $13.0 @s16 = $02.0
  $14.0 @s16 = $03.0
  $15.0 @bool = loe @s16 $13.0, $14.0
  if $15.0 then L142 else L143
L143:
  goto L144
L144:
  $04.2 @s32 = phi [ L146: $04.11, L143: $04.1 ]
  $20.0 @s16 = $02.0
  $21.0 @s16 = $03.0
  $22.0 @bool = gth @s16 $20.0, $21.0
  if $22.0 then L147 else L148
L148:
  goto L149
L149:
  $04.3 @s32 = phi [ L151: $04.10, L148: $04.2 ]
  $27.0 @s16 = $02.0
  $28.0 @s16 = $03.0
  $29.0 @bool = goe @s16 $27.0, $28.0
  if $29.0 then L152 else L153
L153:
  goto L154
L154:
  $04.4 @s32 = phi [ L156: $04.9, L153: $04.3 ]
  $34.0 @s16 = $02.0
  $35.0 @s16 = $03.0
  $36.0 @bool = equ @s16 $34.0, $35.0
  if $36.0 then L157 else L158
L158:
  goto L159
L159:
  $04.5 @s32 = phi [ L161: $04.8, L158: $04.4 ]
  $41.0 @s16 = $02.0
  $42.0 @s16 = $03.0
  $43.0 @bool = neq @s16 $41.0, $42.0
  if $43.0 then L162 else L163
L163:
  goto L164
L164:
  $04.6 @s32 = phi [ L166: $04.7, L163: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L162:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L165 else L166
L166:
  $04.7 @s32 = $46.0
  goto L164
L165:
  stop "The sum doesn't fit into @s32"
L157:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L160 else L161
L161:
  $04.8 @s32 = $39.0
  goto L159
L160:
  stop "The sum doesn't fit into @s32"
L152:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L155 else L156
L156:
  $04.9 @s32 = $32.0
  goto L154
L155:
  stop "The sum doesn't fit into @s32"
L147:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L150 else L151
L151:
  $04.10 @s32 = $25.0
  goto L149
L150:
  stop "The sum doesn't fit into @s32"
L142:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L145 else L146
L146:
  $04.11 @s32 = $18.0
  goto L144
L145:
  stop "The sum doesn't fit into @s32"
L137:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L140 else L141
L141:
  $04.12 @s32 = $11.0
  goto L139
L140:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_u16($a.0 @u16, $b.0 @u16) @s32:
L167:
  $02.0 @u16 = $a.0
  $03.0 @u16 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @u16 = $02.0
  $07.0 @u16 = $03.0
  $08.0 @bool = lth @u16 $06.0, $07.0
  if $08.0 then L169 else L170
L170:
  goto L171
L171:
  $04.1 @s32 = phi [ L173: $04.12, L170: $04.0 ]
  $13.0 @u16 = $02.0
  $14.0 @u16 = $03.0
  $15.0 @bool = loe @u16 $13.0, $14.0
  if $15.0 then L174 else L175
L175:
  goto L176
L176:
  $04.2 @s32 = phi [ L178: $04.11, L175: $04.1 ]
  $20.0 @u16 = $02.0
  $21.0 @u16 = $03.0
  $22.0 @bool = gth @u16 $20.0, $21.0
  if $22.0 then L179 else L180
L180:
  goto L181
L181:
  $04.3 @s32 = phi [ L183: $04.10, L180: $04.2 ]
  $27.0 @u16 = $02.0
  $28.0 @u16 = $03.0
  $29.0 @bool = goe @u16 $27.0, $28.0
  if $29.0 then L184 else L185
L185:
  goto L186
L186:
  $04.4 @s32 = phi [ L188: $04.9, L185: $04.3 ]
  $34.0 @u16 = $02.0
  $35.0 @u16 = $03.0
  $36.0 @bool = equ @u16 $34.0, $35.0
  if $36.0 then L189 else L190
L190:
  goto L191
L191:
  $04.5 @s32 = phi [ L193: $04.8, L190: $04.4 ]
  $41.0 @u16 = $02.0
  $42.0 @u16 = $03.0
  $43.0 @bool = neq @u16 $41.0, $42.0
  if $43.0 then L194 else L195
L195:
  goto L196
L196:
  $04.6 @s32 = phi [ L198: $04.7, L195: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L194:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L197 else L198
L198:
  $04.7 @s32 = $46.0
  goto L196
L197:
  stop "The sum doesn't fit into @s32"
L189:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L192 else L193
L193:
  $04.8 @s32 = $39.0
  goto L191
L192:
  stop "The sum doesn't fit into @s32"
L184:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L187 else L188
L188:
  $04.9 @s32 = $32.0
  goto L186
L187:
  stop "The sum doesn't fit into @s32"
L179:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L182 else L183
L183:
  $04.10 @s32 = $25.0
  goto L181
L182:
  stop "The sum doesn't fit into @s32"
L174:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L177 else L178
L178:
  $04.11 @s32 = $18.0
  goto L176
L177:
  stop "The sum doesn't fit into @s32"
L169:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L172 else L173
L173:
  $04.12 @s32 = $11.0
  goto L171
L172:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_s32($a.0 @s32, $b.0 @s32) @s32:
L199:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s32 = $02.0
  $07.0 @s32 = $03.0
  $08.0 @bool = lth @s32 $06.0, $07.0
  if $08.0 then L201 else L202
L202:
  goto L203
L203:
  $04.1 @s32 = phi [ L205: $04.12, L202: $04.0 ]
  $13.0 @s32 = $02.0
  $14.0 @s32 = $03.0
  $15.0 @bool = loe @s32 $13.0, $14.0
  if $15.0 then L206 else L207
L207:
  goto L208
L208:
  $04.2 @s32 = phi [ L210: $04.11, L207: $04.1 ]
  $20.0 @s32 = $02.0
  $21.0 @s32 = $03.0
  $22.0 @bool = gth @s32 $20.0, $21.0
  if $22.0 then L211 else L212
L212:
  goto L213
L213:
  $04.3 @s32 = phi [ L215: $04.10, L212: $04.2 ]
  $27.0 @s32 = $02.0
  $28.0 @s32 = $03.0
  $29.0 @bool = goe @s32 $27.0, $28.0
  if $29.0 then L216 else L217
L217:
  goto L218
L218:
  $04.4 @s32 = phi [ L220: $04.9, L217: $04.3 ]
  $34.0 @s32 = $02.0
  $35.0 @s32 = $03.0
  $36.0 @bool = equ @s32 $34.0, $35.0
  if $36.0 then L221 else L222
L222:
  goto L223
L223:
  $04.5 @s32 = phi [ L225: $04.8, L222: $04.4 ]
  $41.0 @s32 = $02.0
  $42.0 @s32 = $03.0
  $43.0 @bool = neq @s32 $41.0, $42.0
  if $43.0 then L226 else L227
L227:
  goto L228
L228:
  $04.6 @s32 = phi [ L230: $04.7, L227: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L226:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L229 else L230
L230:
  $04.7 @s32 = $46.0
  goto L228
L229:
  stop "The sum doesn't fit into @s32"
L221:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L224 else L225
L225:
  $04.8 @s32 = $39.0
  goto L223
L224:
  stop "The sum doesn't fit into @s32"
L216:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L219 else L220
L220:
  $04.9 @s32 = $32.0
  goto L218
L219:
  stop "The sum doesn't fit into @s32"
L211:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L214 else L215
L215:
  $04.10 @s32 = $25.0
  goto L213
L214:
  stop "The sum doesn't fit into @s32"
L206:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L209 else L210
L210:
  $04.11 @s32 = $18.0
  goto L208
L209:
  stop "The sum doesn't fit into @s32"
L201:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L204 else L205
L205:
  $04.12 @s32 = $11.0
  goto L203
L204:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_u32($a.0 @u32, $b.0 @u32) @s32:
L231:
  $02.0 @u32 = $a.0
  $03.0 @u32 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @u32 = $02.0
  $07.0 @u32 = $03.0
  $08.0 @bool = lth @u32 $06.0, $07.0
  if $08.0 then L233 else L234
L234:
  goto L235
L235:
  $04.1 @s32 = phi [ L237: $04.12, L234: $04.0 ]
  $13.0 @u32 = $02.0
  $14.0 @u32 = $03.0
  $15.0 @bool = loe @u32 $13.0, $14.0
  if $15.0 then L238 else L239
L239:
  goto L240
L240:
  $04.2 @s32 = phi [ L242: $04.11, L239: $04.1 ]
  $20.0 @u32 = $02.0
  $21.0 @u32 = $03.0
  $22.0 @bool = gth @u32 $20.0, $21.0
  if $22.0 then L243 else L244
L244:
  goto L245
L245:
  $04.3 @s32 = phi [ L247: $04.10, L244: $04.2 ]
  $27.0 @u32 = $02.0
  $28.0 @u32 = $03.0
  $29.0 @bool = goe @u32 $27.0, $28.0
  if $29.0 then L248 else L249
L249:
  goto L250
L250:
  $04.4 @s32 = phi [ L252: $04.9, L249: $04.3 ]
  $34.0 @u32 = $02.0
  $35.0 @u32 = $03.0
  $36.0 @bool = equ @u32 $34.0, $35.0
  if $36.0 then L253 else L254
L254:
  goto L255
L255:
  $04.5 @s32 = phi [ L257: $04.8, L254: $04.4 ]
  $41.0 @u32 = $02.0
  $42.0 @u32 = $03.0
  $43.0 @bool = neq @u32 $41.0, $42.0
  if $43.0 then L258 else L259
L259:
  goto L260
L260:
  $04.6 @s32 = phi [ L262: $04.7, L259: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L258:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L261 else L262
L262:
  $04.7 @s32 = $46.0
  goto L260
L261:
  stop "The sum doesn't fit into @s32"
L253:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L256 else L257
L257:
  $04.8 @s32 = $39.0
  goto L255
L256:
  stop "The sum doesn't fit into @s32"
L248:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L251 else L252
L252:
  $04.9 @s32 = $32.0
  goto L250
L251:
  stop "The sum doesn't fit into @s32"
L243:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L246 else L247
L247:
  $04.10 @s32 = $25.0
  goto L245
L246:
  stop "The sum doesn't fit into @s32"
L238:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L241 else L242
L242:
  $04.11 @s32 = $18.0
  goto L240
L241:
  stop "The sum doesn't fit into @s32"
L233:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L236 else L237
L237:
  $04.12 @s32 = $11.0
  goto L235
L236:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_s64($a.0 @s64, $b.0 @s64) @s32:
L263:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s64 = $02.0
  $07.0 @s64 = $03.0
  $08.0 @bool = lth @s64 $06.0, $07.0
  if $08.0 then L265 else L266
L266:
  goto L267
L267:
  $04.1 @s32 = phi [ L269: $04.12, L266: $04.0 ]
  $13.0 @s64 = $02.0
  $14.0 @s64 = $03.0
  $15.0 @bool = loe @s64 $13.0, $14.0
  if $15.0 then L270 else L271
L271:
  goto L272
L272:
  $04.2 @s32 = phi [ L274: $04.11, L271: $04.1 ]
  $20.0 @s64 = $02.0
  $21.0 @s64 = $03.0
  $22.0 @bool = gth @s64 $20.0, $21.0
  if $22.0 then L275 else L276
L276:
  goto L277
L277:
  $04.3 @s32 = phi [ L279: $04.10, L276: $04.2 ]
  $27.0 @s64 = $02.0
  $28.0 @s64 = $03.0
  $29.0 @bool = goe @s64 $27.0, $28.0
  if $29.0 then L280 else L281
L281:
  goto L282
L282:
  $04.4 @s32 = phi [ L284: $04.9, L281: $04.3 ]
  $34.0 @s64 = $02.0
  $35.0 @s64 = $03.0
  $36.0 @bool = equ @s64 $34.0, $35.0
  if $36.0 then L285 else L286
L286:
  goto L287
L287:
  $04.5 @s32 = phi [ L289: $04.8, L286: $04.4 ]
  $41.0 @s64 = $02.0
  $42.0 @s64 = $03.0
  $43.0 @bool = neq @s64 $41.0, $42.0
  if $43.0 then L290 else L291
L291:
  goto L292
L292:
  $04.6 @s32 = phi [ L294: $04.7, L291: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L290:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L293 else L294
L294:
  $04.7 @s32 = $46.0
  goto L292
L293:
  stop "The sum doesn't fit into @s32"
L285:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L288 else L289
L289:
  $04.8 @s32 = $39.0
  goto L287
L288:
  stop "The sum doesn't fit into @s32"
L280:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L283 else L284
L284:
  $04.9 @s32 = $32.0
  goto L282
L283:
  stop "The sum doesn't fit into @s32"
L275:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L278 else L279
L279:
  $04.10 @s32 = $25.0
  goto L277
L278:
  stop "The sum doesn't fit into @s32"
L270:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L273 else L274
L274:
  $04.11 @s32 = $18.0
  goto L272
L273:
  stop "The sum doesn't fit into @s32"
L265:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L268 else L269
L269:
  $04.12 @s32 = $11.0
  goto L267
L268:
  stop "The sum doesn't fit into @s32"

fun[arkoi] branches_u64($a.0 @u64, $b.0 @u64) @s32:
L295:
  $02.0 @u64 = $a.0
  $03.0 @u64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @u64 = $02.0
  $07.0 @u64 = $03.0
  $08.0 @bool = lth @u64 $06.0, $07.0
  if $08.0 then L297 else L298
L298:
  goto L299
L299:
  $04.1 @s32 = phi [ L301: $04.12, L298: $04.0 ]
  $13.0 @u64 = $02.0
  $14.0 @u64 = $03.0
  $15.0 @bool = loe @u64 $13.0, $14.0
  if $15.0 then L302 else L303
L303:
  goto L304
L304:
  $04.2 @s32 = phi [ L306: $04.11, L303: $04.1 ]
  $20.0 @u64 = $02.0
  $21.0 @u64 = $03.0
  $22.0 @bool = gth @u64 $20.0, $21.0
  if $22.0 then L307 else L308
L308:
  goto L309
L309:
  $04.3 @s32 = phi [ L311: $04.10, L308: $04.2 ]
  $27.0 @u64 = $02.0
  $28.0 @u64 = $03.0
  $29.0 @bool = goe @u64 $27.0, $28.0
  if $29.0 then L312 else L313
L313:
  goto L314
L314:
  $04.4 @s32 = phi [ L316: $04.9, L313: $04.3 ]
  $34.0 @u64 = $02.0
  $35.0 @u64 = $03.0
  $36.0 @bool = equ @u64 $34.0, $35.0
  if $36.0 then L317 else L318
L318:
  goto L319
L319:
  $04.5 @s32 = phi [ L321: $04.8, L318: $04.4 ]
  $41.0 @u64 = $02.0
  $42.0 @u64 = $03.0
  $43.0 @bool = neq @u64 $41.0, $42.0
  if $43.0 then L322 else L323
L323:
  goto L324
L324:
  $04.6 @s32 = phi [ L326: $04.7, L323: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L322:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L325 else L326
L326:
  $04.7 @s32 = $46.0
  goto L324
L325:
  stop "The sum doesn't fit into @s32"
L317:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L320 else L321
L321:
  $04.8 @s32 = $39.0
  goto L319
L320:
  stop "The sum doesn't fit into @s32"
L312:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L315 else L316
L316:
  $04.9 @s32 = $32.0
  goto L314
L315:
  stop "The sum doesn't fit into @s32"
L307:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L310 else L311
L311:
  $04.10 @s32 = $25.0
  goto L309
L310:
  stop "The sum doesn't fit into @s32"
L302:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L305 else L306
L306:
  $04.11 @s32 = $18.0
  goto L304
L305:
  stop "The sum doesn't fit into @s32"
L297:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L300 else L301
L301:
  $04.12 @s32 = $11.0
  goto L299
L300:
  stop "The sum doesn't fit into @s32"

fun[arkoi] kept($a.0 @s32, $b.0 @s32) @s32:
L327:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $05.0 @s32 = $02.0
  $06.0 @s32 = $03.0
  $07.0 @bool = lth @s32 $05.0, $06.0
  $04.0 @bool = $07.0
  $08.0 @bool = $04.0
  if $08.0 then L329 else L330
L330:
  $14.0 @bool = $04.0
  $15.0 @s32 = cast @bool $14.0
  $01.0 @s32 = $15.0
  goto L328
L328:
  $01.1 @s32 = phi [ L330: $01.0, L333: $01.2 ]
  $16.0 @s32 = $01.1
  ret $16.0
L329:
  $09.0 @bool = $04.0
  $10.0 @s32 = cast @bool $09.0
  $11.0 @s32 = 1
  $12.0 @s32 = add @s32 $10.0, 1
  $13.0 @bool = status overflow $12.0
  if $13.0 then L332 else L333
L333:
  $01.2 @s32 = $12.0
  goto L328
L332:
  stop "The sum doesn't fit into @s32"

