fun[c] main() @s32:
L0:
  $02.0 @s64 = 9007199254740993
  $03.0 @f64 = 9007199254740992
  arg @s64 9007199254740993
  arg @f64 9007199254740992
  $06.0 @s32 = call[arkoi] mask_s64_f64, 2
  $07.0 @s32 = 44
  $08.0 @bool = neq @s32 $06.0, 44
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  $10.0 @s64 = 9007199254740992
  $11.0 @f64 = 9007199254740992
  arg @s64 9007199254740992
  arg @f64 9007199254740992
  $14.0 @s32 = call[arkoi] mask_s64_f64, 2
  $15.0 @s32 = 26
  $16.0 @bool = neq @s32 $14.0, 26
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  $18.0 @s64 = -9007199254740993
  $19.0 @f64 = -9007199254740992
  arg @s64 -9007199254740993
  arg @f64 -9007199254740992
  $22.0 @s32 = call[arkoi] mask_s64_f64, 2
  $23.0 @s32 = 35
  $24.0 @bool = neq @s32 $22.0, 35
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  $26.0 @s64 = 9223372036854775807
  $27.0 @f64 = 9223372036854775808
  arg @s64 9223372036854775807
  arg @f64 9223372036854775808
  $30.0 @s32 = call[arkoi] mask_s64_f64, 2
  $31.0 @s32 = 35
  $32.0 @bool = neq @s32 $30.0, 35
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  $34.0 @s64 = -9223372036854775808
  $35.0 @f64 = -9223372036854775808
  arg @s64 -9223372036854775808
  arg @f64 -9223372036854775808
  $38.0 @s32 = call[arkoi] mask_s64_f64, 2
  $39.0 @s32 = 26
  $40.0 @bool = neq @s32 $38.0, 26
  if $40.0 then L14 else L15
L15:
  goto L16
L16:
  $42.0 @s64 = 1
  $43.0 @f64 = 1.5
  arg @s64 1
  arg @f64 1.5
  $46.0 @s32 = call[arkoi] mask_s64_f64, 2
  $47.0 @s32 = 35
  $48.0 @bool = neq @s32 $46.0, 35
  if $48.0 then L17 else L18
L18:
  goto L19
L19:
  $50.0 @s64 = 2
  $51.0 @f64 = 1.5
  arg @s64 2
  arg @f64 1.5
  $54.0 @s32 = call[arkoi] mask_s64_f64, 2
  $55.0 @s32 = 44
  $56.0 @bool = neq @s32 $54.0, 44
  if $56.0 then L20 else L21
L21:
  goto L22
L22:
  $58.0 @s64 = 0
  $59.0 @f64 = 0
  arg @f64 0
  $61.0 @f64 = call[arkoi] nan_f64, 1
  arg @s64 0
  arg @f64 $61.0
  $64.0 @s32 = call[arkoi] mask_s64_f64, 2
  $65.0 @s32 = 32
  $66.0 @bool = neq @s32 $64.0, 32
  if $66.0 then L23 else L24
L24:
  goto L25
L25:
  $68.0 @f64 = 9007199254740992
  $69.0 @s64 = 9007199254740993
  arg @f64 9007199254740992
  arg @s64 9007199254740993
  $72.0 @s32 = call[arkoi] mask_f64_s64, 2
  $73.0 @s32 = 35
  $74.0 @bool = neq @s32 $72.0, 35
  if $74.0 then L26 else L27
L27:
  goto L28
L28:
  $76.0 @f64 = 9223372036854775808
  $77.0 @s64 = 9223372036854775807
  arg @f64 9223372036854775808
  arg @s64 9223372036854775807
  $80.0 @s32 = call[arkoi] mask_f64_s64, 2
  $81.0 @s32 = 44
  $82.0 @bool = neq @s32 $80.0, 44
  if $82.0 then L29 else L30
L30:
  goto L31
L31:
  $84.0 @f64 = 0
  arg @f64 0
  $86.0 @f64 = call[arkoi] nan_f64, 1
  $87.0 @s64 = 0
  arg @f64 $86.0
  arg @s64 0
  $90.0 @s32 = call[arkoi] mask_f64_s64, 2
  $91.0 @s32 = 32
  $92.0 @bool = neq @s32 $90.0, 32
  if $92.0 then L32 else L33
L33:
  goto L34
L34:
  $94.0 @u64 = 18446744073709551615
  $95.0 @f64 = 18446744073709551616
  arg @u64 18446744073709551615
  arg @f64 18446744073709551616
  $98.0 @s32 = call[arkoi] mask_u64_f64, 2
  $99.0 @s32 = 35
  $100.0 @bool = neq @s32 $98.0, 35
  if $100.0 then L35 else L36
L36:
  goto L37
L37:
  $102.0 @u64 = 18446744073709549568
  $103.0 @f64 = 18446744073709549568
  arg @u64 18446744073709549568
  arg @f64 18446744073709549568
  $106.0 @s32 = call[arkoi] mask_u64_f64, 2
  $107.0 @s32 = 26
  $108.0 @bool = neq @s32 $106.0, 26
  if $108.0 then L38 else L39
L39:
  goto L40
L40:
  $110.0 @u64 = 9007199254740993
  $111.0 @f64 = 9007199254740992
  arg @u64 9007199254740993
  arg @f64 9007199254740992
  $114.0 @s32 = call[arkoi] mask_u64_f64, 2
  $115.0 @s32 = 44
  $116.0 @bool = neq @s32 $114.0, 44
  if $116.0 then L41 else L42
L42:
  goto L43
L43:
  $118.0 @u64 = 0
  $119.0 @f64 = -0.5
  arg @u64 0
  arg @f64 -0.5
  $122.0 @s32 = call[arkoi] mask_u64_f64, 2
  $123.0 @s32 = 44
  $124.0 @bool = neq @s32 $122.0, 44
  if $124.0 then L44 else L45
L45:
  goto L46
L46:
  $126.0 @s64 = 16777217
  $127.0 @f32 = 16777216
  arg @s64 16777217
  arg @f32 16777216
  $130.0 @s32 = call[arkoi] mask_s64_f32, 2
  $131.0 @s32 = 44
  $132.0 @bool = neq @s32 $130.0, 44
  if $132.0 then L47 else L48
L48:
  goto L49
L49:
  $134.0 @s64 = 9223372036854775807
  $135.0 @f32 = 9.223372e+18
  arg @s64 9223372036854775807
  arg @f32 9.223372e+18
  $138.0 @s32 = call[arkoi] mask_s64_f32, 2
  $139.0 @s32 = 35
  $140.0 @bool = neq @s32 $138.0, 35
  if $140.0 then L50 else L51
L51:
  $142.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.17 @s32 = phi [ L2: $01.18, L8: $01.15, L11: $01.14, L51: $01.0, L14: $01.13, L50: $01.1, L35: $01.6, L47: $01.2, L44: $01.3, L20: $01.11, L38: $01.5, L32: $01.7, L5: $01.16, L29: $01.8, L23: $01.10, L26: $01.9, L41: $01.4, L17: $01.12 ]
  $143.0 @s32 = $01.17
  ret $143.0
L50:
  $141.0 @s32 = 17
  $01.1 @s32 = 17
  goto L1
L47:
  $133.0 @s32 = 16
  $01.2 @s32 = 16
  goto L1
L44:
  $125.0 @s32 = 15
  $01.3 @s32 = 15
  goto L1
L41:
  $117.0 @s32 = 14
  $01.4 @s32 = 14
  goto L1
L38:
  $109.0 @s32 = 13
  $01.5 @s32 = 13
  goto L1
L35:
  $101.0 @s32 = 12
  $01.6 @s32 = 12
  goto L1
L32:
  $93.0 @s32 = 11
  $01.7 @s32 = 11
  goto L1
L29:
  $83.0 @s32 = 10
  $01.8 @s32 = 10
  goto L1
L26:
  $75.0 @s32 = 9
  $01.9 @s32 = 9
  goto L1
L23:
  $67.0 @s32 = 8
  $01.10 @s32 = 8
  goto L1
L20:
  $57.0 @s32 = 7
  $01.11 @s32 = 7
  goto L1
L17:
  $49.0 @s32 = 6
  $01.12 @s32 = 6
  goto L1
L14:
  $41.0 @s32 = 5
  $01.13 @s32 = 5
  goto L1
L11:
  $33.0 @s32 = 4
  $01.14 @s32 = 4
  goto L1
L8:
  $25.0 @s32 = 3
  $01.15 @s32 = 3
  goto L1
L5:
  $17.0 @s32 = 2
  $01.16 @s32 = 2
  goto L1
L2:
  $09.0 @s32 = 1
  $01.18 @s32 = 1
  goto L1

fun[arkoi] nan_f64($zero.0 @f64) @f64:
L53:
  $02.0 @f64 = $zero.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = div @f64 $03.0, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] mask_s64_f64($a.0 @s64, $b.0 @f64) @s32:
L55:
  $02.0 @s64 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s64 = $02.0
  $07.0 @f64 = $03.0
  $09.0 @f64 = cast @s64 $06.0
  $10.0 @bool = equ @f64 $09.0, $07.0
  if $10.0 then L62 else L61
L61:
  $11.0 @bool = lth @f64 $09.0, $07.0
  $08.0 @bool = $11.0
  goto L60
L60:
  $08.1 @bool = phi [ L63: $08.3, L64: $08.2, L61: $08.0 ]
  $15.0 @bool = $08.1
  if $15.0 then L57 else L58
L58:
  goto L59
L59:
  $04.1 @s32 = phi [ L66: $04.12, L58: $04.0 ]
  $20.0 @s64 = $02.0
  $21.0 @f64 = $03.0
  $23.0 @f64 = cast @s64 $20.0
  $24.0 @bool = equ @f64 $23.0, $21.0
  if $24.0 then L72 else L71
L71:
  $25.0 @bool = loe @f64 $23.0, $21.0
  $22.0 @bool = $25.0
  goto L70
L70:
  $22.1 @bool = phi [ L73: $22.3, L74: $22.2, L71: $22.0 ]
  $29.0 @bool = $22.1
  if $29.0 then L67 else L68
L68:
  goto L69
L69:
  $04.2 @s32 = phi [ L76: $04.11, L68: $04.1 ]
  $34.0 @s64 = $02.0
  $35.0 @f64 = $03.0
  $37.0 @f64 = cast @s64 $34.0
  $38.0 @bool = equ @f64 $37.0, $35.0
  if $38.0 then L82 else L81
L81:
  $39.0 @bool = gth @f64 $37.0, $35.0
  $36.0 @bool = $39.0
  goto L80
L80:
  $36.1 @bool = phi [ L83: $36.3, L84: $36.2, L81: $36.0 ]
  $43.0 @bool = $36.1
  if $43.0 then L77 else L78
L78:
  goto L79
L79:
  $04.3 @s32 = phi [ L86: $04.10, L78: $04.2 ]
  $48.0 @s64 = $02.0
  $49.0 @f64 = $03.0
  $51.0 @f64 = cast @s64 $48.0
  $52.0 @bool = equ @f64 $51.0, $49.0
  if $52.0 then L92 else L91
L91:
  $53.0 @bool = goe @f64 $51.0, $49.0
  $50.0 @bool = $53.0
  goto L90
L90:
  $50.1 @bool = phi [ L93: $50.3, L94: $50.2, L91: $50.0 ]
  $57.0 @bool = $50.1
  if $57.0 then L87 else L88
L88:
  goto L89
L89:
  $04.4 @s32 = phi [ L96: $04.9, L88: $04.3 ]
  $62.0 @s64 = $02.0
  $63.0 @f64 = $03.0
  $65.0 @f64 = cast @s64 $62.0
  $66.0 @bool = equ @f64 $65.0, $63.0
  if $66.0 then L102 else L101
L101:
  $67.0 @bool = equ @f64 $65.0, $63.0
  $64.0 @bool = $67.0
  goto L100
L100:
  $64.1 @bool = phi [ L104: $64.2, L103: $64.3, L101: $64.0 ]
  $71.0 @bool = $64.1
  if $71.0 then L97 else L98
L98:
  goto L99
L99:
  $04.5 @s32 = phi [ L106: $04.8, L98: $04.4 ]
  $76.0 @s64 = $02.0
  $77.0 @f64 = $03.0
  $79.0 @f64 = cast @s64 $76.0
  $80.0 @bool = equ @f64 $79.0, $77.0
  if $80.0 then L112 else L111
L111:
  $81.0 @bool = neq @f64 $79.0, $77.0
  $78.0 @bool = $81.0
  goto L110
L110:
  $78.1 @bool = phi [ L113: $78.3, L114: $78.2, L111: $78.0 ]
  $85.0 @bool = $78.1
  if $85.0 then L107 else L108
L108:
  goto L109
L109:
  $04.6 @s32 = phi [ L116: $04.7, L108: $04.5 ]
  $90.0 @s32 = $04.6
  $01.0 @s32 = $90.0
  $91.0 @s32 = $01.0
  ret $91.0
L107:
  $86.0 @s32 = $04.5
  $87.0 @s32 = 32
  $88.0 @s32 = add @s32 $86.0, 32
  $89.0 @bool = status overflow $88.0
  if $89.0 then L115 else L116
L116:
  $04.7 @s32 = $88.0
  goto L109
L115:
  stop "The sum doesn't fit into @s32"
L112:
  $82.0 @bool = equ @f64 $77.0, 9223372036854775808
  if $82.0 then L113 else L114
L114:
  $83.0 @s64 = cast @f64 $77.0
  $84.0 @bool = neq @s64 $76.0, $83.0
  $78.2 @bool = $84.0
  goto L110
L113:
  $78.3 @bool = 1
  goto L110
L97:
  $72.0 @s32 = $04.4
  $73.0 @s32 = 16
  $74.0 @s32 = add @s32 $72.0, 16
  $75.0 @bool = status overflow $74.0
  if $75.0 then L105 else L106
L106:
  $04.8 @s32 = $74.0
  goto L99
L105:
  stop "The sum doesn't fit into @s32"
L102:
  $68.0 @bool = equ @f64 $63.0, 9223372036854775808
  if $68.0 then L103 else L104
L104:
  $69.0 @s64 = cast @f64 $63.0
  $70.0 @bool = equ @s64 $62.0, $69.0
  $64.2 @bool = $70.0
  goto L100
L103:
  $64.3 @bool = 0
  goto L100
L87:
  $58.0 @s32 = $04.3
  $59.0 @s32 = 8
  $60.0 @s32 = add @s32 $58.0, 8
  $61.0 @bool = status overflow $60.0
  if $61.0 then L95 else L96
L96:
  $04.9 @s32 = $60.0
  goto L89
L95:
  stop "The sum doesn't fit into @s32"
L92:
  $54.0 @bool = equ @f64 $49.0, 9223372036854775808
  if $54.0 then L93 else L94
L94:
  $55.0 @s64 = cast @f64 $49.0
  $56.0 @bool = goe @s64 $48.0, $55.0
  $50.2 @bool = $56.0
  goto L90
L93:
  $50.3 @bool = 0
  goto L90
L77:
  $44.0 @s32 = $04.2
  $45.0 @s32 = 4
  $46.0 @s32 = add @s32 $44.0, 4
  $47.0 @bool = status overflow $46.0
  if $47.0 then L85 else L86
L86:
  $04.10 @s32 = $46.0
  goto L79
L85:
  stop "The sum doesn't fit into @s32"
L82:
  $40.0 @bool = equ @f64 $35.0, 9223372036854775808
  if $40.0 then L83 else L84
L84:
  $41.0 @s64 = cast @f64 $35.0
  $42.0 @bool = gth @s64 $34.0, $41.0
  $36.2 @bool = $42.0
  goto L80
L83:
  $36.3 @bool = 0
  goto L80
L67:
  $30.0 @s32 = $04.1
  $31.0 @s32 = 2
  $32.0 @s32 = add @s32 $30.0, 2
  $33.0 @bool = status overflow $32.0
  if $33.0 then L75 else L76
L76:
  $04.11 @s32 = $32.0
  goto L69
L75:
  stop "The sum doesn't fit into @s32"
L72:
  $26.0 @bool = equ @f64 $21.0, 9223372036854775808
  if $26.0 then L73 else L74
L74:
  $27.0 @s64 = cast @f64 $21.0
  $28.0 @bool = loe @s64 $20.0, $27.0
  $22.2 @bool = $28.0
  goto L70
L73:
  $22.3 @bool = 1
  goto L70
L57:
  $16.0 @s32 = 0
  $17.0 @s32 = 1
  $18.0 @s32 = add @s32 0, 1
  $19.0 @bool = status overflow $18.0
  if $19.0 then L65 else L66
L66:
  $04.12 @s32 = $18.0
  goto L59
L65:
  stop "The sum doesn't fit into @s32"
L62:
  $12.0 @bool = equ @f64 $07.0, 9223372036854775808
  if $12.0 then L63 else L64
L64:
  $13.0 @s64 = cast @f64 $07.0
  $14.0 @bool = lth @s64 $06.0, $13.0
  $08.2 @bool = $14.0
  goto L60
L63:
  $08.3 @bool = 1
  goto L60

fun[arkoi] mask_f64_s64($a.0 @f64, $b.0 @s64) @s32:
L117:
  $02.0 @f64 = $a.0
  $03.0 @s64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @f64 = $02.0
  $07.0 @s64 = $03.0
  $09.0 @f64 = cast @s64 $07.0
  $10.0 @bool = equ @f64 $09.0, $06.0
  if $10.0 then L124 else L123
L123:
  $11.0 @bool = gth @f64 $09.0, $06.0
  $08.0 @bool = $11.0
  goto L122
L122:
  $08.1 @bool = phi [ L125: $08.3, L126: $08.2, L123: $08.0 ]
  $15.0 @bool = $08.1
  if $15.0 then L119 else L120
L120:
  goto L121
L121:
  $04.1 @s32 = phi [ L128: $04.12, L120: $04.0 ]
  $20.0 @f64 = $02.0
  $21.0 @s64 = $03.0
  $23.0 @f64 = cast @s64 $21.0
  $24.0 @bool = equ @f64 $23.0, $20.0
  if $24.0 then L134 else L133
L133:
  $25.0 @bool = goe @f64 $23.0, $20.0
  $22.0 @bool = $25.0
  goto L132
L132:
  $22.1 @bool = phi [ L136: $22.2, L135: $22.3, L133: $22.0 ]
  $29.0 @bool = $22.1
  if $29.0 then L129 else L130
L130:
  goto L131
L131:
  $04.2 @s32 = phi [ L138: $04.11, L130: $04.1 ]
  $34.0 @f64 = $02.0
  $35.0 @s64 = $03.0
  $37.0 @f64 = cast @s64 $35.0
  $38.0 @bool = equ @f64 $37.0, $34.0
  if $38.0 then L144 else L143
L143:
  $39.0 @bool = lth @f64 $37.0, $34.0
  $36.0 @bool = $39.0
  goto L142
L142:
  $36.1 @bool = phi [ L145: $36.3, L146: $36.2, L143: $36.0 ]
  $43.0 @bool = $36.1
  if $43.0 then L139 else L140
L140:
  goto L141
L141:
  $04.3 @s32 = phi [ L148: $04.10, L140: $04.2 ]
  $48.0 @f64 = $02.0
  $49.0 @s64 = $03.0
  $51.0 @f64 = cast @s64 $49.0
  $52.0 @bool = equ @f64 $51.0, $48.0
  if $52.0 then L154 else L153
L153:
  $53.0 @bool = loe @f64 $51.0, $48.0
  $50.0 @bool = $53.0
  goto L152
L152:
  $50.1 @bool = phi [ L155: $50.3, L156: $50.2, L153: $50.0 ]
  $57.0 @bool = $50.1
  if $57.0 then L149 else L150
L150:
  goto L151
L151:
  $04.4 @s32 = phi [ L158: $04.9, L150: $04.3 ]
  $62.0 @f64 = $02.0
  $63.0 @s64 = $03.0
  $65.0 @f64 = cast @s64 $63.0
  $66.0 @bool = equ @f64 $65.0, $62.0
  if $66.0 then L164 else L163
L163:
  $67.0 @bool = equ @f64 $65.0, $62.0
  $64.0 @bool = $67.0
  goto L162
L162:
  $64.1 @bool = phi [ L165: $64.3, L166: $64.2, L163: $64.0 ]
  $71.0 @bool = $64.1
  if $71.0 then L159 else L160
L160:
  goto L161
L161:
  $04.5 @s32 = phi [ L168: $04.8, L160: $04.4 ]
  $76.0 @f64 = $02.0
  $77.0 @s64 = $03.0
  $79.0 @f64 = cast @s64 $77.0
  $80.0 @bool = equ @f64 $79.0, $76.0
  if $80.0 then L174 else L173
L173:
  $81.0 @bool = neq @f64 $79.0, $76.0
  $78.0 @bool = $81.0
  goto L172
L172:
  $78.1 @bool = phi [ L175: $78.3, L176: $78.2, L173: $78.0 ]
  $85.0 @bool = $78.1
  if $85.0 then L169 else L170
L170:
  goto L171
L171:
  $04.6 @s32 = phi [ L178: $04.7, L170: $04.5 ]
  $90.0 @s32 = $04.6
  $01.0 @s32 = $90.0
  $91.0 @s32 = $01.0
  ret $91.0
L169:
  $86.0 @s32 = $04.5
  $87.0 @s32 = 32
  $88.0 @s32 = add @s32 $86.0, 32
  $89.0 @bool = status overflow $88.0
  if $89.0 then L177 else L178
L178:
  $04.7 @s32 = $88.0
  goto L171
L177:
  stop "The sum doesn't fit into @s32"
L174:
  $82.0 @bool = equ @f64 $76.0, 9223372036854775808
  if $82.0 then L175 else L176
L176:
  $83.0 @s64 = cast @f64 $76.0
  $84.0 @bool = neq @s64 $77.0, $83.0
  $78.2 @bool = $84.0
  goto L172
L175:
  $78.3 @bool = 1
  goto L172
L159:
  $72.0 @s32 = $04.4
  $73.0 @s32 = 16
  $74.0 @s32 = add @s32 $72.0, 16
  $75.0 @bool = status overflow $74.0
  if $75.0 then L167 else L168
L168:
  $04.8 @s32 = $74.0
  goto L161
L167:
  stop "The sum doesn't fit into @s32"
L164:
  $68.0 @bool = equ @f64 $62.0, 9223372036854775808
  if $68.0 then L165 else L166
L166:
  $69.0 @s64 = cast @f64 $62.0
  $70.0 @bool = equ @s64 $63.0, $69.0
  $64.2 @bool = $70.0
  goto L162
L165:
  $64.3 @bool = 0
  goto L162
L149:
  $58.0 @s32 = $04.3
  $59.0 @s32 = 8
  $60.0 @s32 = add @s32 $58.0, 8
  $61.0 @bool = status overflow $60.0
  if $61.0 then L157 else L158
L158:
  $04.9 @s32 = $60.0
  goto L151
L157:
  stop "The sum doesn't fit into @s32"
L154:
  $54.0 @bool = equ @f64 $48.0, 9223372036854775808
  if $54.0 then L155 else L156
L156:
  $55.0 @s64 = cast @f64 $48.0
  $56.0 @bool = loe @s64 $49.0, $55.0
  $50.2 @bool = $56.0
  goto L152
L155:
  $50.3 @bool = 1
  goto L152
L139:
  $44.0 @s32 = $04.2
  $45.0 @s32 = 4
  $46.0 @s32 = add @s32 $44.0, 4
  $47.0 @bool = status overflow $46.0
  if $47.0 then L147 else L148
L148:
  $04.10 @s32 = $46.0
  goto L141
L147:
  stop "The sum doesn't fit into @s32"
L144:
  $40.0 @bool = equ @f64 $34.0, 9223372036854775808
  if $40.0 then L145 else L146
L146:
  $41.0 @s64 = cast @f64 $34.0
  $42.0 @bool = lth @s64 $35.0, $41.0
  $36.2 @bool = $42.0
  goto L142
L145:
  $36.3 @bool = 1
  goto L142
L129:
  $30.0 @s32 = $04.1
  $31.0 @s32 = 2
  $32.0 @s32 = add @s32 $30.0, 2
  $33.0 @bool = status overflow $32.0
  if $33.0 then L137 else L138
L138:
  $04.11 @s32 = $32.0
  goto L131
L137:
  stop "The sum doesn't fit into @s32"
L134:
  $26.0 @bool = equ @f64 $20.0, 9223372036854775808
  if $26.0 then L135 else L136
L136:
  $27.0 @s64 = cast @f64 $20.0
  $28.0 @bool = goe @s64 $21.0, $27.0
  $22.2 @bool = $28.0
  goto L132
L135:
  $22.3 @bool = 0
  goto L132
L119:
  $16.0 @s32 = 0
  $17.0 @s32 = 1
  $18.0 @s32 = add @s32 0, 1
  $19.0 @bool = status overflow $18.0
  if $19.0 then L127 else L128
L128:
  $04.12 @s32 = $18.0
  goto L121
L127:
  stop "The sum doesn't fit into @s32"
L124:
  $12.0 @bool = equ @f64 $06.0, 9223372036854775808
  if $12.0 then L125 else L126
L126:
  $13.0 @s64 = cast @f64 $06.0
  $14.0 @bool = gth @s64 $07.0, $13.0
  $08.2 @bool = $14.0
  goto L122
L125:
  $08.3 @bool = 0
  goto L122

fun[arkoi] mask_u64_f64($a.0 @u64, $b.0 @f64) @s32:
L179:
  $02.0 @u64 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @u64 = $02.0
  $07.0 @f64 = $03.0
  $09.0 @f64 = cast @u64 $06.0
  $10.0 @bool = equ @f64 $09.0, $07.0
  if $10.0 then L186 else L185
L185:
  $11.0 @bool = lth @f64 $09.0, $07.0
  $08.0 @bool = $11.0
  goto L184
L184:
  $08.1 @bool = phi [ L187: $08.3, L188: $08.2, L185: $08.0 ]
  $15.0 @bool = $08.1
  if $15.0 then L181 else L182
L182:
  goto L183
L183:
  $04.1 @s32 = phi [ L190: $04.12, L182: $04.0 ]
  $20.0 @u64 = $02.0
  $21.0 @f64 = $03.0
  $23.0 @f64 = cast @u64 $20.0
  $24.0 @bool = equ @f64 $23.0, $21.0
  if $24.0 then L196 else L195
L195:
  $25.0 @bool = loe @f64 $23.0, $21.0
  $22.0 @bool = $25.0
  goto L194
L194:
  $22.1 @bool = phi [ L197: $22.3, L198: $22.2, L195: $22.0 ]
  $29.0 @bool = $22.1
  if $29.0 then L191 else L192
L192:
  goto L193
L193:
  $04.2 @s32 = phi [ L200: $04.11, L192: $04.1 ]
  $34.0 @u64 = $02.0
  $35.0 @f64 = $03.0
  $37.0 @f64 = cast @u64 $34.0
  $38.0 @bool = equ @f64 $37.0, $35.0
  if $38.0 then L206 else L205
L205:
  $39.0 @bool = gth @f64 $37.0, $35.0
  $36.0 @bool = $39.0
  goto L204
L204:
  $36.1 @bool = phi [ L207: $36.3, L208: $36.2, L205: $36.0 ]
  $43.0 @bool = $36.1
  if $43.0 then L201 else L202
L202:
  goto L203
L203:
  $04.3 @s32 = phi [ L210: $04.10, L202: $04.2 ]
  $48.0 @u64 = $02.0
  $49.0 @f64 = $03.0
  $51.0 @f64 = cast @u64 $48.0
  $52.0 @bool = equ @f64 $51.0, $49.0
  if $52.0 then L216 else L215
L215:
  $53.0 @bool = goe @f64 $51.0, $49.0
  $50.0 @bool = $53.0
  goto L214
L214:
  $50.1 @bool = phi [ L217: $50.3, L218: $50.2, L215: $50.0 ]
  $57.0 @bool = $50.1
  if $57.0 then L211 else L212
L212:
  goto L213
L213:
  $04.4 @s32 = phi [ L220: $04.9, L212: $04.3 ]
  $62.0 @u64 = $02.0
  $63.0 @f64 = $03.0
  $65.0 @f64 = cast @u64 $62.0
  $66.0 @bool = equ @f64 $65.0, $63.0
  if $66.0 then L226 else L225
L225:
  $67.0 @bool = equ @f64 $65.0, $63.0
  $64.0 @bool = $67.0
  goto L224
L224:
  $64.1 @bool = phi [ L227: $64.3, L228: $64.2, L225: $64.0 ]
  $71.0 @bool = $64.1
  if $71.0 then L221 else L222
L222:
  goto L223
L223:
  $04.5 @s32 = phi [ L230: $04.8, L222: $04.4 ]
  $76.0 @u64 = $02.0
  $77.0 @f64 = $03.0
  $79.0 @f64 = cast @u64 $76.0
  $80.0 @bool = equ @f64 $79.0, $77.0
  if $80.0 then L236 else L235
L235:
  $81.0 @bool = neq @f64 $79.0, $77.0
  $78.0 @bool = $81.0
  goto L234
L234:
  $78.1 @bool = phi [ L237: $78.3, L238: $78.2, L235: $78.0 ]
  $85.0 @bool = $78.1
  if $85.0 then L231 else L232
L232:
  goto L233
L233:
  $04.6 @s32 = phi [ L240: $04.7, L232: $04.5 ]
  $90.0 @s32 = $04.6
  $01.0 @s32 = $90.0
  $91.0 @s32 = $01.0
  ret $91.0
L231:
  $86.0 @s32 = $04.5
  $87.0 @s32 = 32
  $88.0 @s32 = add @s32 $86.0, 32
  $89.0 @bool = status overflow $88.0
  if $89.0 then L239 else L240
L240:
  $04.7 @s32 = $88.0
  goto L233
L239:
  stop "The sum doesn't fit into @s32"
L236:
  $82.0 @bool = equ @f64 $77.0, 18446744073709551616
  if $82.0 then L237 else L238
L238:
  $83.0 @u64 = cast @f64 $77.0
  $84.0 @bool = neq @u64 $76.0, $83.0
  $78.2 @bool = $84.0
  goto L234
L237:
  $78.3 @bool = 1
  goto L234
L221:
  $72.0 @s32 = $04.4
  $73.0 @s32 = 16
  $74.0 @s32 = add @s32 $72.0, 16
  $75.0 @bool = status overflow $74.0
  if $75.0 then L229 else L230
L230:
  $04.8 @s32 = $74.0
  goto L223
L229:
  stop "The sum doesn't fit into @s32"
L226:
  $68.0 @bool = equ @f64 $63.0, 18446744073709551616
  if $68.0 then L227 else L228
L228:
  $69.0 @u64 = cast @f64 $63.0
  $70.0 @bool = equ @u64 $62.0, $69.0
  $64.2 @bool = $70.0
  goto L224
L227:
  $64.3 @bool = 0
  goto L224
L211:
  $58.0 @s32 = $04.3
  $59.0 @s32 = 8
  $60.0 @s32 = add @s32 $58.0, 8
  $61.0 @bool = status overflow $60.0
  if $61.0 then L219 else L220
L220:
  $04.9 @s32 = $60.0
  goto L213
L219:
  stop "The sum doesn't fit into @s32"
L216:
  $54.0 @bool = equ @f64 $49.0, 18446744073709551616
  if $54.0 then L217 else L218
L218:
  $55.0 @u64 = cast @f64 $49.0
  $56.0 @bool = goe @u64 $48.0, $55.0
  $50.2 @bool = $56.0
  goto L214
L217:
  $50.3 @bool = 0
  goto L214
L201:
  $44.0 @s32 = $04.2
  $45.0 @s32 = 4
  $46.0 @s32 = add @s32 $44.0, 4
  $47.0 @bool = status overflow $46.0
  if $47.0 then L209 else L210
L210:
  $04.10 @s32 = $46.0
  goto L203
L209:
  stop "The sum doesn't fit into @s32"
L206:
  $40.0 @bool = equ @f64 $35.0, 18446744073709551616
  if $40.0 then L207 else L208
L208:
  $41.0 @u64 = cast @f64 $35.0
  $42.0 @bool = gth @u64 $34.0, $41.0
  $36.2 @bool = $42.0
  goto L204
L207:
  $36.3 @bool = 0
  goto L204
L191:
  $30.0 @s32 = $04.1
  $31.0 @s32 = 2
  $32.0 @s32 = add @s32 $30.0, 2
  $33.0 @bool = status overflow $32.0
  if $33.0 then L199 else L200
L200:
  $04.11 @s32 = $32.0
  goto L193
L199:
  stop "The sum doesn't fit into @s32"
L196:
  $26.0 @bool = equ @f64 $21.0, 18446744073709551616
  if $26.0 then L197 else L198
L198:
  $27.0 @u64 = cast @f64 $21.0
  $28.0 @bool = loe @u64 $20.0, $27.0
  $22.2 @bool = $28.0
  goto L194
L197:
  $22.3 @bool = 1
  goto L194
L181:
  $16.0 @s32 = 0
  $17.0 @s32 = 1
  $18.0 @s32 = add @s32 0, 1
  $19.0 @bool = status overflow $18.0
  if $19.0 then L189 else L190
L190:
  $04.12 @s32 = $18.0
  goto L183
L189:
  stop "The sum doesn't fit into @s32"
L186:
  $12.0 @bool = equ @f64 $07.0, 18446744073709551616
  if $12.0 then L187 else L188
L188:
  $13.0 @u64 = cast @f64 $07.0
  $14.0 @bool = lth @u64 $06.0, $13.0
  $08.2 @bool = $14.0
  goto L184
L187:
  $08.3 @bool = 1
  goto L184

fun[arkoi] mask_s64_f32($a.0 @s64, $b.0 @f32) @s32:
L241:
  $02.0 @s64 = $a.0
  $03.0 @f32 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @s64 = $02.0
  $07.0 @f32 = $03.0
  $08.0 @f64 = cast @f32 $07.0
  $10.0 @f64 = cast @s64 $06.0
  $11.0 @bool = equ @f64 $10.0, $08.0
  if $11.0 then L248 else L247
L247:
  $12.0 @bool = lth @f64 $10.0, $08.0
  $09.0 @bool = $12.0
  goto L246
L246:
  $09.1 @bool = phi [ L249: $09.3, L250: $09.2, L247: $09.0 ]
  $16.0 @bool = $09.1
  if $16.0 then L243 else L244
L244:
  goto L245
L245:
  $04.1 @s32 = phi [ L252: $04.12, L244: $04.0 ]
  $21.0 @s64 = $02.0
  $22.0 @f32 = $03.0
  $23.0 @f64 = cast @f32 $22.0
  $25.0 @f64 = cast @s64 $21.0
  $26.0 @bool = equ @f64 $25.0, $23.0
  if $26.0 then L258 else L257
L257:
  $27.0 @bool = loe @f64 $25.0, $23.0
  $24.0 @bool = $27.0
  goto L256
L256:
  $24.1 @bool = phi [ L259: $24.3, L260: $24.2, L257: $24.0 ]
  $31.0 @bool = $24.1
  if $31.0 then L253 else L254
L254:
  goto L255
L255:
  $04.2 @s32 = phi [ L262: $04.11, L254: $04.1 ]
  $36.0 @s64 = $02.0
  $37.0 @f32 = $03.0
  $38.0 @f64 = cast @f32 $37.0
  $40.0 @f64 = cast @s64 $36.0
  $41.0 @bool = equ @f64 $40.0, $38.0
  if $41.0 then L268 else L267
L267:
  $42.0 @bool = gth @f64 $40.0, $38.0
  $39.0 @bool = $42.0
  goto L266
L266:
  $39.1 @bool = phi [ L269: $39.3, L270: $39.2, L267: $39.0 ]
  $46.0 @bool = $39.1
  if $46.0 then L263 else L264
L264:
  goto L265
L265:
  $04.3 @s32 = phi [ L272: $04.10, L264: $04.2 ]
  $51.0 @s64 = $02.0
  $52.0 @f32 = $03.0
  $53.0 @f64 = cast @f32 $52.0
  $55.0 @f64 = cast @s64 $51.0
  $56.0 @bool = equ @f64 $55.0, $53.0
  if $56.0 then L278 else L277
L277:
  $57.0 @bool = goe @f64 $55.0, $53.0
  $54.0 @bool = $57.0
  goto L276
L276:
  $54.1 @bool = phi [ L279: $54.3, L280: $54.2, L277: $54.0 ]
  $61.0 @bool = $54.1
  if $61.0 then L273 else L274
L274:
  goto L275
L275:
  $04.4 @s32 = phi [ L282: $04.9, L274: $04.3 ]
  $66.0 @s64 = $02.0
  $67.0 @f32 = $03.0
  $68.0 @f64 = cast @f32 $67.0
  $70.0 @f64 = cast @s64 $66.0
  $71.0 @bool = equ @f64 $70.0, $68.0
  if $71.0 then L288 else L287
L287:
  $72.0 @bool = equ @f64 $70.0, $68.0
  $69.0 @bool = $72.0
  goto L286
L286:
  $69.1 @bool = phi [ L289: $69.3, L290: $69.2, L287: $69.0 ]
  $76.0 @bool = $69.1
  if $76.0 then L283 else L284
L284:
  goto L285
L285:
  $04.5 @s32 = phi [ L292: $04.8, L284: $04.4 ]
  $81.0 @s64 = $02.0
  $82.0 @f32 = $03.0
  $83.0 @f64 = cast @f32 $82.0
  $85.0 @f64 = cast @s64 $81.0
  $86.0 @bool = equ @f64 $85.0, $83.0
  if $86.0 then L298 else L297
L297:
  $87.0 @bool = neq @f64 $85.0, $83.0
  $84.0 @bool = $87.0
  goto L296
L296:
  $84.1 @bool = phi [ L299: $84.3, L300: $84.2, L297: $84.0 ]
  $91.0 @bool = $84.1
  if $91.0 then L293 else L294
L294:
  goto L295
L295:
  $04.6 @s32 = phi [ L302: $04.7, L294: $04.5 ]
  $96.0 @s32 = $04.6
  $01.0 @s32 = $96.0
  $97.0 @s32 = $01.0
  ret $97.0
L293:
  $92.0 @s32 = $04.5
  $93.0 @s32 = 32
  $94.0 @s32 = add @s32 $92.0, 32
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
  $90.0 @bool = neq @s64 $81.0, $89.0
  $84.2 @bool = $90.0
  goto L296
L299:
  $84.3 @bool = 1
  goto L296
L283:
  $77.0 @s32 = $04.4
  $78.0 @s32 = 16
  $79.0 @s32 = add @s32 $77.0, 16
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
  $75.0 @bool = equ @s64 $66.0, $74.0
  $69.2 @bool = $75.0
  goto L286
L289:
  $69.3 @bool = 0
  goto L286
L273:
  $62.0 @s32 = $04.3
  $63.0 @s32 = 8
  $64.0 @s32 = add @s32 $62.0, 8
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
  $60.0 @bool = goe @s64 $51.0, $59.0
  $54.2 @bool = $60.0
  goto L276
L279:
  $54.3 @bool = 0
  goto L276
L263:
  $47.0 @s32 = $04.2
  $48.0 @s32 = 4
  $49.0 @s32 = add @s32 $47.0, 4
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
  $45.0 @bool = gth @s64 $36.0, $44.0
  $39.2 @bool = $45.0
  goto L266
L269:
  $39.3 @bool = 0
  goto L266
L253:
  $32.0 @s32 = $04.1
  $33.0 @s32 = 2
  $34.0 @s32 = add @s32 $32.0, 2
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
  $30.0 @bool = loe @s64 $21.0, $29.0
  $24.2 @bool = $30.0
  goto L256
L259:
  $24.3 @bool = 1
  goto L256
L243:
  $17.0 @s32 = 0
  $18.0 @s32 = 1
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
  $15.0 @bool = lth @s64 $06.0, $14.0
  $09.2 @bool = $15.0
  goto L246
L249:
  $09.3 @bool = 1
  goto L246

