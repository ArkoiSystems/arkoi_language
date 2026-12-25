fun[c] main() @s32:
L0:
  $02.0 @s32 = 1
  arg @s32 1
  $04.0 @s32 = call[arkoi] with_parameter, 1
  $05.0 @s32 = 55
  $06.0 @bool = neq @s32 $04.0, 55
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 1
  arg @s32 1
  $10.0 @s32 = call[arkoi] with_call_results, 1
  $11.0 @s32 = 45
  $12.0 @bool = neq @s32 $10.0, 45
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @s32 = 1
  $15.0 @s32 = 2
  arg @s32 1
  arg @s32 2
  $18.0 @s32 = call[arkoi] across_calls, 2
  $19.0 @s32 = 43
  $20.0 @bool = neq @s32 $18.0, 43
  if $20.0 then L8 else L9
L9:
  goto L10
L10:
  $22.0 @s32 = 3
  arg @s32 3
  $24.0 @s32 = call[arkoi] in_loop, 1
  $25.0 @s32 = 132
  $26.0 @bool = neq @s32 $24.0, 132
  if $26.0 then L11 else L12
L12:
  goto L13
L13:
  $28.0 @f64 = 1
  arg @f64 1
  $30.0 @f64 = call[arkoi] with_floats, 1
  $31.0 @f64 = 55
  $32.0 @bool = neq @f64 $30.0, 55
  if $32.0 then L14 else L15
L15:
  $34.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.5 @s32 = phi [ L15: $01.0, L2: $01.6, L5: $01.4, L11: $01.2, L8: $01.3, L14: $01.1 ]
  $35.0 @s32 = $01.5
  ret $35.0
L14:
  $33.0 @s32 = 5
  $01.1 @s32 = 5
  goto L1
L11:
  $27.0 @s32 = 4
  $01.2 @s32 = 4
  goto L1
L8:
  $21.0 @s32 = 3
  $01.3 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.4 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.6 @s32 = 1
  goto L1

fun[arkoi] with_parameter($p.0 @s32) @s32:
L17:
  $02.0 @s32 = $p.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = 1
  $06.0 @s32 = add @s32 $04.0, 1
  $07.0 @bool = status overflow $06.0
  if $07.0 then L19 else L20
L20:
  $03.0 @s32 = $06.0
  $09.0 @s32 = $02.0
  $10.0 @s32 = 2
  $11.0 @s32 = add @s32 $09.0, 2
  $12.0 @bool = status overflow $11.0
  if $12.0 then L21 else L22
L22:
  $08.0 @s32 = $11.0
  $14.0 @s32 = $02.0
  $15.0 @s32 = 3
  $16.0 @s32 = add @s32 $14.0, 3
  $17.0 @bool = status overflow $16.0
  if $17.0 then L23 else L24
L24:
  $13.0 @s32 = $16.0
  $19.0 @s32 = $02.0
  $20.0 @s32 = 4
  $21.0 @s32 = add @s32 $19.0, 4
  $22.0 @bool = status overflow $21.0
  if $22.0 then L25 else L26
L26:
  $18.0 @s32 = $21.0
  $24.0 @s32 = $02.0
  $25.0 @s32 = 5
  $26.0 @s32 = add @s32 $24.0, 5
  $27.0 @bool = status overflow $26.0
  if $27.0 then L27 else L28
L28:
  $23.0 @s32 = $26.0
  $29.0 @s32 = $02.0
  $30.0 @s32 = 6
  $31.0 @s32 = add @s32 $29.0, 6
  $32.0 @bool = status overflow $31.0
  if $32.0 then L29 else L30
L30:
  $28.0 @s32 = $31.0
  $34.0 @s32 = $02.0
  $35.0 @s32 = 7
  $36.0 @s32 = add @s32 $34.0, 7
  $37.0 @bool = status overflow $36.0
  if $37.0 then L31 else L32
L32:
  $33.0 @s32 = $36.0
  $39.0 @s32 = $02.0
  $40.0 @s32 = 8
  $41.0 @s32 = add @s32 $39.0, 8
  $42.0 @bool = status overflow $41.0
  if $42.0 then L33 else L34
L34:
  $38.0 @s32 = $41.0
  $44.0 @s32 = $02.0
  $45.0 @s32 = 9
  $46.0 @s32 = add @s32 $44.0, 9
  $47.0 @bool = status overflow $46.0
  if $47.0 then L35 else L36
L36:
  $43.0 @s32 = $46.0
  $48.0 @s32 = $03.0
  $49.0 @s32 = $08.0
  $50.0 @s32 = add @s32 $48.0, $49.0
  $51.0 @bool = status overflow $50.0
  if $51.0 then L37 else L38
L38:
  $52.0 @s32 = $13.0
  $53.0 @s32 = add @s32 $50.0, $52.0
  $54.0 @bool = status overflow $53.0
  if $54.0 then L39 else L40
L40:
  $55.0 @s32 = $18.0
  $56.0 @s32 = add @s32 $53.0, $55.0
  $57.0 @bool = status overflow $56.0
  if $57.0 then L41 else L42
L42:
  $58.0 @s32 = $23.0
  $59.0 @s32 = add @s32 $56.0, $58.0
  $60.0 @bool = status overflow $59.0
  if $60.0 then L43 else L44
L44:
  $61.0 @s32 = $28.0
  $62.0 @s32 = add @s32 $59.0, $61.0
  $63.0 @bool = status overflow $62.0
  if $63.0 then L45 else L46
L46:
  $64.0 @s32 = $33.0
  $65.0 @s32 = add @s32 $62.0, $64.0
  $66.0 @bool = status overflow $65.0
  if $66.0 then L47 else L48
L48:
  $67.0 @s32 = $38.0
  $68.0 @s32 = add @s32 $65.0, $67.0
  $69.0 @bool = status overflow $68.0
  if $69.0 then L49 else L50
L50:
  $70.0 @s32 = $43.0
  $71.0 @s32 = add @s32 $68.0, $70.0
  $72.0 @bool = status overflow $71.0
  if $72.0 then L51 else L52
L52:
  $73.0 @s32 = $02.0
  $74.0 @s32 = add @s32 $71.0, $73.0
  $75.0 @bool = status overflow $74.0
  if $75.0 then L53 else L54
L54:
  $01.0 @s32 = $74.0
  $76.0 @s32 = $01.0
  ret $76.0
L53:
  stop "The sum doesn't fit into @s32"
L51:
  stop "The sum doesn't fit into @s32"
L49:
  stop "The sum doesn't fit into @s32"
L47:
  stop "The sum doesn't fit into @s32"
L45:
  stop "The sum doesn't fit into @s32"
L43:
  stop "The sum doesn't fit into @s32"
L41:
  stop "The sum doesn't fit into @s32"
L39:
  stop "The sum doesn't fit into @s32"
L37:
  stop "The sum doesn't fit into @s32"
L35:
  stop "The sum doesn't fit into @s32"
L33:
  stop "The sum doesn't fit into @s32"
L31:
  stop "The sum doesn't fit into @s32"
L29:
  stop "The sum doesn't fit into @s32"
L27:
  stop "The sum doesn't fit into @s32"
L25:
  stop "The sum doesn't fit into @s32"
L23:
  stop "The sum doesn't fit into @s32"
L21:
  stop "The sum doesn't fit into @s32"
L19:
  stop "The sum doesn't fit into @s32"

fun[arkoi] with_call_results($p.0 @s32) @s32:
L55:
  $02.0 @s32 = $p.0
  $04.0 @s32 = $02.0
  arg @s32 $04.0
  $06.0 @s32 = call[arkoi] identity, 1
  $03.0 @s32 = $06.0
  $08.0 @s32 = $02.0
  $09.0 @s32 = 1
  $10.0 @s32 = add @s32 $08.0, 1
  $11.0 @bool = status overflow $10.0
  if $11.0 then L57 else L58
L58:
  arg @s32 $10.0
  $13.0 @s32 = call[arkoi] identity, 1
  $07.0 @s32 = $13.0
  $15.0 @s32 = $02.0
  $16.0 @s32 = 2
  $17.0 @s32 = add @s32 $15.0, 2
  $18.0 @bool = status overflow $17.0
  if $18.0 then L59 else L60
L60:
  arg @s32 $17.0
  $20.0 @s32 = call[arkoi] identity, 1
  $14.0 @s32 = $20.0
  $22.0 @s32 = $02.0
  $23.0 @s32 = 3
  $24.0 @s32 = add @s32 $22.0, 3
  $25.0 @bool = status overflow $24.0
  if $25.0 then L61 else L62
L62:
  arg @s32 $24.0
  $27.0 @s32 = call[arkoi] identity, 1
  $21.0 @s32 = $27.0
  $29.0 @s32 = $02.0
  $30.0 @s32 = 4
  $31.0 @s32 = add @s32 $29.0, 4
  $32.0 @bool = status overflow $31.0
  if $32.0 then L63 else L64
L64:
  arg @s32 $31.0
  $34.0 @s32 = call[arkoi] identity, 1
  $28.0 @s32 = $34.0
  $36.0 @s32 = $02.0
  $37.0 @s32 = 5
  $38.0 @s32 = add @s32 $36.0, 5
  $39.0 @bool = status overflow $38.0
  if $39.0 then L65 else L66
L66:
  arg @s32 $38.0
  $41.0 @s32 = call[arkoi] identity, 1
  $35.0 @s32 = $41.0
  $43.0 @s32 = $02.0
  $44.0 @s32 = 6
  $45.0 @s32 = add @s32 $43.0, 6
  $46.0 @bool = status overflow $45.0
  if $46.0 then L67 else L68
L68:
  arg @s32 $45.0
  $48.0 @s32 = call[arkoi] identity, 1
  $42.0 @s32 = $48.0
  $50.0 @s32 = $02.0
  $51.0 @s32 = 7
  $52.0 @s32 = add @s32 $50.0, 7
  $53.0 @bool = status overflow $52.0
  if $53.0 then L69 else L70
L70:
  arg @s32 $52.0
  $55.0 @s32 = call[arkoi] identity, 1
  $49.0 @s32 = $55.0
  $57.0 @s32 = $02.0
  $58.0 @s32 = 8
  $59.0 @s32 = add @s32 $57.0, 8
  $60.0 @bool = status overflow $59.0
  if $60.0 then L71 else L72
L72:
  arg @s32 $59.0
  $62.0 @s32 = call[arkoi] identity, 1
  $56.0 @s32 = $62.0
  $63.0 @s32 = $03.0
  $64.0 @s32 = $07.0
  $65.0 @s32 = add @s32 $63.0, $64.0
  $66.0 @bool = status overflow $65.0
  if $66.0 then L73 else L74
L74:
  $67.0 @s32 = $14.0
  $68.0 @s32 = add @s32 $65.0, $67.0
  $69.0 @bool = status overflow $68.0
  if $69.0 then L75 else L76
L76:
  $70.0 @s32 = $21.0
  $71.0 @s32 = add @s32 $68.0, $70.0
  $72.0 @bool = status overflow $71.0
  if $72.0 then L77 else L78
L78:
  $73.0 @s32 = $28.0
  $74.0 @s32 = add @s32 $71.0, $73.0
  $75.0 @bool = status overflow $74.0
  if $75.0 then L79 else L80
L80:
  $76.0 @s32 = $35.0
  $77.0 @s32 = add @s32 $74.0, $76.0
  $78.0 @bool = status overflow $77.0
  if $78.0 then L81 else L82
L82:
  $79.0 @s32 = $42.0
  $80.0 @s32 = add @s32 $77.0, $79.0
  $81.0 @bool = status overflow $80.0
  if $81.0 then L83 else L84
L84:
  $82.0 @s32 = $49.0
  $83.0 @s32 = add @s32 $80.0, $82.0
  $84.0 @bool = status overflow $83.0
  if $84.0 then L85 else L86
L86:
  $85.0 @s32 = $56.0
  $86.0 @s32 = add @s32 $83.0, $85.0
  $87.0 @bool = status overflow $86.0
  if $87.0 then L87 else L88
L88:
  $01.0 @s32 = $86.0
  $88.0 @s32 = $01.0
  ret $88.0
L87:
  stop "The sum doesn't fit into @s32"
L85:
  stop "The sum doesn't fit into @s32"
L83:
  stop "The sum doesn't fit into @s32"
L81:
  stop "The sum doesn't fit into @s32"
L79:
  stop "The sum doesn't fit into @s32"
L77:
  stop "The sum doesn't fit into @s32"
L75:
  stop "The sum doesn't fit into @s32"
L73:
  stop "The sum doesn't fit into @s32"
L71:
  stop "The sum doesn't fit into @s32"
L69:
  stop "The sum doesn't fit into @s32"
L67:
  stop "The sum doesn't fit into @s32"
L65:
  stop "The sum doesn't fit into @s32"
L63:
  stop "The sum doesn't fit into @s32"
L61:
  stop "The sum doesn't fit into @s32"
L59:
  stop "The sum doesn't fit into @s32"
L57:
  stop "The sum doesn't fit into @s32"

fun[arkoi] across_calls($p.0 @s32, $q.0 @s32) @s32:
L89:
  $02.0 @s32 = $p.0
  $03.0 @s32 = $q.0
  $05.0 @s32 = $02.0
  $06.0 @s32 = 1
  $07.0 @s32 = add @s32 $05.0, 1
  $08.0 @bool = status overflow $07.0
  if $08.0 then L91 else L92
L92:
  $04.0 @s32 = $07.0
  $10.0 @s32 = $02.0
  $11.0 @s32 = 2
  $12.0 @s32 = add @s32 $10.0, 2
  $13.0 @bool = status overflow $12.0
  if $13.0 then L93 else L94
L94:
  $09.0 @s32 = $12.0
  $15.0 @s32 = $02.0
  $16.0 @s32 = 3
  $17.0 @s32 = add @s32 $15.0, 3
  $18.0 @bool = status overflow $17.0
  if $18.0 then L95 else L96
L96:
  $14.0 @s32 = $17.0
  $20.0 @s32 = $02.0
  $21.0 @s32 = 4
  $22.0 @s32 = add @s32 $20.0, 4
  $23.0 @bool = status overflow $22.0
  if $23.0 then L97 else L98
L98:
  $19.0 @s32 = $22.0
  $25.0 @s32 = $02.0
  $26.0 @s32 = 5
  $27.0 @s32 = add @s32 $25.0, 5
  $28.0 @bool = status overflow $27.0
  if $28.0 then L99 else L100
L100:
  $24.0 @s32 = $27.0
  $30.0 @s32 = $02.0
  $31.0 @s32 = 6
  $32.0 @s32 = add @s32 $30.0, 6
  $33.0 @bool = status overflow $32.0
  if $33.0 then L101 else L102
L102:
  $29.0 @s32 = $32.0
  $35.0 @s32 = $02.0
  $36.0 @s32 = 7
  $37.0 @s32 = add @s32 $35.0, 7
  $38.0 @bool = status overflow $37.0
  if $38.0 then L103 else L104
L104:
  $34.0 @s32 = $37.0
  $40.0 @s32 = $03.0
  arg @s32 $40.0
  $42.0 @s32 = call[arkoi] identity, 1
  $43.0 @s32 = $04.0
  arg @s32 $43.0
  $45.0 @s32 = call[arkoi] identity, 1
  $46.0 @s32 = add @s32 $42.0, $45.0
  $47.0 @bool = status overflow $46.0
  if $47.0 then L105 else L106
L106:
  $39.0 @s32 = $46.0
  $48.0 @s32 = $39.0
  $49.0 @s32 = $04.0
  $50.0 @s32 = add @s32 $48.0, $49.0
  $51.0 @bool = status overflow $50.0
  if $51.0 then L107 else L108
L108:
  $52.0 @s32 = $09.0
  $53.0 @s32 = add @s32 $50.0, $52.0
  $54.0 @bool = status overflow $53.0
  if $54.0 then L109 else L110
L110:
  $55.0 @s32 = $14.0
  $56.0 @s32 = add @s32 $53.0, $55.0
  $57.0 @bool = status overflow $56.0
  if $57.0 then L111 else L112
L112:
  $58.0 @s32 = $19.0
  $59.0 @s32 = add @s32 $56.0, $58.0
  $60.0 @bool = status overflow $59.0
  if $60.0 then L113 else L114
L114:
  $61.0 @s32 = $24.0
  $62.0 @s32 = add @s32 $59.0, $61.0
  $63.0 @bool = status overflow $62.0
  if $63.0 then L115 else L116
L116:
  $64.0 @s32 = $29.0
  $65.0 @s32 = add @s32 $62.0, $64.0
  $66.0 @bool = status overflow $65.0
  if $66.0 then L117 else L118
L118:
  $67.0 @s32 = $34.0
  $68.0 @s32 = add @s32 $65.0, $67.0
  $69.0 @bool = status overflow $68.0
  if $69.0 then L119 else L120
L120:
  $70.0 @s32 = $02.0
  $71.0 @s32 = add @s32 $68.0, $70.0
  $72.0 @bool = status overflow $71.0
  if $72.0 then L121 else L122
L122:
  $73.0 @s32 = $03.0
  $74.0 @s32 = add @s32 $71.0, $73.0
  $75.0 @bool = status overflow $74.0
  if $75.0 then L123 else L124
L124:
  $76.0 @s32 = $03.0
  arg @s32 $76.0
  $78.0 @s32 = call[arkoi] identity, 1
  $79.0 @s32 = add @s32 $74.0, $78.0
  $80.0 @bool = status overflow $79.0
  if $80.0 then L125 else L126
L126:
  $81.0 @s32 = $02.0
  arg @s32 $81.0
  $83.0 @s32 = call[arkoi] identity, 1
  $84.0 @s32 = sub @s32 $79.0, $83.0
  $85.0 @bool = status overflow $84.0
  if $85.0 then L127 else L128
L128:
  $01.0 @s32 = $84.0
  $86.0 @s32 = $01.0
  ret $86.0
L127:
  stop "The difference doesn't fit into @s32"
L125:
  stop "The sum doesn't fit into @s32"
L123:
  stop "The sum doesn't fit into @s32"
L121:
  stop "The sum doesn't fit into @s32"
L119:
  stop "The sum doesn't fit into @s32"
L117:
  stop "The sum doesn't fit into @s32"
L115:
  stop "The sum doesn't fit into @s32"
L113:
  stop "The sum doesn't fit into @s32"
L111:
  stop "The sum doesn't fit into @s32"
L109:
  stop "The sum doesn't fit into @s32"
L107:
  stop "The sum doesn't fit into @s32"
L105:
  stop "The sum doesn't fit into @s32"
L103:
  stop "The sum doesn't fit into @s32"
L101:
  stop "The sum doesn't fit into @s32"
L99:
  stop "The sum doesn't fit into @s32"
L97:
  stop "The sum doesn't fit into @s32"
L95:
  stop "The sum doesn't fit into @s32"
L93:
  stop "The sum doesn't fit into @s32"
L91:
  stop "The sum doesn't fit into @s32"

fun[arkoi] in_loop($count.0 @s32) @s32:
L129:
  $02.0 @s32 = $count.0
  $04.0 @s32 = 0
  $03.0 @s32 = 0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  goto L131
L131:
  $05.1 @s32 = phi [ L171: $05.2, L129: $05.0 ]
  $03.1 @s32 = phi [ L171: $03.2, L129: $03.0 ]
  $07.0 @s32 = $05.1
  $08.0 @s32 = $02.0
  $09.0 @bool = lth @s32 $07.0, $08.0
  if $09.0 then L132 else L133
L133:
  $87.0 @s32 = $03.1
  $01.0 @s32 = $87.0
  $88.0 @s32 = $01.0
  ret $88.0
L132:
  $11.0 @s32 = $05.1
  $12.0 @s32 = 1
  $13.0 @s32 = add @s32 $11.0, 1
  $14.0 @bool = status overflow $13.0
  if $14.0 then L134 else L135
L135:
  $10.0 @s32 = $13.0
  $16.0 @s32 = $05.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L136 else L137
L137:
  $15.0 @s32 = $18.0
  $21.0 @s32 = $05.1
  $22.0 @s32 = 3
  $23.0 @s32 = add @s32 $21.0, 3
  $24.0 @bool = status overflow $23.0
  if $24.0 then L138 else L139
L139:
  $20.0 @s32 = $23.0
  $26.0 @s32 = $05.1
  $27.0 @s32 = 4
  $28.0 @s32 = add @s32 $26.0, 4
  $29.0 @bool = status overflow $28.0
  if $29.0 then L140 else L141
L141:
  $25.0 @s32 = $28.0
  $31.0 @s32 = $05.1
  $32.0 @s32 = 5
  $33.0 @s32 = add @s32 $31.0, 5
  $34.0 @bool = status overflow $33.0
  if $34.0 then L142 else L143
L143:
  $30.0 @s32 = $33.0
  $36.0 @s32 = $05.1
  $37.0 @s32 = 6
  $38.0 @s32 = add @s32 $36.0, 6
  $39.0 @bool = status overflow $38.0
  if $39.0 then L144 else L145
L145:
  $35.0 @s32 = $38.0
  $41.0 @s32 = $05.1
  $42.0 @s32 = 7
  $43.0 @s32 = add @s32 $41.0, 7
  $44.0 @bool = status overflow $43.0
  if $44.0 then L146 else L147
L147:
  $40.0 @s32 = $43.0
  $46.0 @s32 = $05.1
  $47.0 @s32 = 8
  $48.0 @s32 = add @s32 $46.0, 8
  $49.0 @bool = status overflow $48.0
  if $49.0 then L148 else L149
L149:
  $45.0 @s32 = $48.0
  $50.0 @s32 = $03.1
  $51.0 @s32 = $10.0
  $52.0 @s32 = add @s32 $50.0, $51.0
  $53.0 @bool = status overflow $52.0
  if $53.0 then L150 else L151
L151:
  $54.0 @s32 = $15.0
  $55.0 @s32 = add @s32 $52.0, $54.0
  $56.0 @bool = status overflow $55.0
  if $56.0 then L152 else L153
L153:
  $57.0 @s32 = $20.0
  $58.0 @s32 = add @s32 $55.0, $57.0
  $59.0 @bool = status overflow $58.0
  if $59.0 then L154 else L155
L155:
  $60.0 @s32 = $25.0
  $61.0 @s32 = add @s32 $58.0, $60.0
  $62.0 @bool = status overflow $61.0
  if $62.0 then L156 else L157
L157:
  $63.0 @s32 = $30.0
  $64.0 @s32 = add @s32 $61.0, $63.0
  $65.0 @bool = status overflow $64.0
  if $65.0 then L158 else L159
L159:
  $66.0 @s32 = $35.0
  $67.0 @s32 = add @s32 $64.0, $66.0
  $68.0 @bool = status overflow $67.0
  if $68.0 then L160 else L161
L161:
  $69.0 @s32 = $40.0
  $70.0 @s32 = add @s32 $67.0, $69.0
  $71.0 @bool = status overflow $70.0
  if $71.0 then L162 else L163
L163:
  $72.0 @s32 = $45.0
  $73.0 @s32 = add @s32 $70.0, $72.0
  $74.0 @bool = status overflow $73.0
  if $74.0 then L164 else L165
L165:
  $75.0 @s32 = $05.1
  $76.0 @s32 = sub @s32 $73.0, $75.0
  $77.0 @bool = status overflow $76.0
  if $77.0 then L166 else L167
L167:
  $78.0 @s32 = $05.1
  arg @s32 $78.0
  $80.0 @s32 = call[arkoi] identity, 1
  $81.0 @s32 = add @s32 $76.0, $80.0
  $82.0 @bool = status overflow $81.0
  if $82.0 then L168 else L169
L169:
  $03.2 @s32 = $81.0
  $83.0 @s32 = $05.1
  $84.0 @s32 = 1
  $85.0 @s32 = add @s32 $83.0, 1
  $86.0 @bool = status overflow $85.0
  if $86.0 then L170 else L171
L171:
  $05.2 @s32 = $85.0
  goto L131
L170:
  stop "The sum doesn't fit into @s32"
L168:
  stop "The sum doesn't fit into @s32"
L166:
  stop "The difference doesn't fit into @s32"
L164:
  stop "The sum doesn't fit into @s32"
L162:
  stop "The sum doesn't fit into @s32"
L160:
  stop "The sum doesn't fit into @s32"
L158:
  stop "The sum doesn't fit into @s32"
L156:
  stop "The sum doesn't fit into @s32"
L154:
  stop "The sum doesn't fit into @s32"
L152:
  stop "The sum doesn't fit into @s32"
L150:
  stop "The sum doesn't fit into @s32"
L148:
  stop "The sum doesn't fit into @s32"
L146:
  stop "The sum doesn't fit into @s32"
L144:
  stop "The sum doesn't fit into @s32"
L142:
  stop "The sum doesn't fit into @s32"
L140:
  stop "The sum doesn't fit into @s32"
L138:
  stop "The sum doesn't fit into @s32"
L136:
  stop "The sum doesn't fit into @s32"
L134:
  stop "The sum doesn't fit into @s32"

fun[arkoi] with_floats($p.0 @f64) @f64:
L172:
  $02.0 @f64 = $p.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = 1
  $06.0 @f64 = add @f64 $04.0, 1
  $03.0 @f64 = $06.0
  $08.0 @f64 = $02.0
  $09.0 @f64 = 2
  $10.0 @f64 = add @f64 $08.0, 2
  $07.0 @f64 = $10.0
  $12.0 @f64 = $02.0
  $13.0 @f64 = 3
  $14.0 @f64 = add @f64 $12.0, 3
  $11.0 @f64 = $14.0
  $16.0 @f64 = $02.0
  $17.0 @f64 = 4
  $18.0 @f64 = add @f64 $16.0, 4
  $15.0 @f64 = $18.0
  $20.0 @f64 = $02.0
  $21.0 @f64 = 5
  $22.0 @f64 = add @f64 $20.0, 5
  $19.0 @f64 = $22.0
  $24.0 @f64 = $02.0
  $25.0 @f64 = 6
  $26.0 @f64 = add @f64 $24.0, 6
  $23.0 @f64 = $26.0
  $28.0 @f64 = $02.0
  $29.0 @f64 = 7
  $30.0 @f64 = add @f64 $28.0, 7
  $27.0 @f64 = $30.0
  $32.0 @f64 = $02.0
  $33.0 @f64 = 8
  $34.0 @f64 = add @f64 $32.0, 8
  $31.0 @f64 = $34.0
  $36.0 @f64 = $02.0
  $37.0 @f64 = 9
  $38.0 @f64 = add @f64 $36.0, 9
  $35.0 @f64 = $38.0
  $39.0 @f64 = $03.0
  $40.0 @f64 = $07.0
  $41.0 @f64 = add @f64 $39.0, $40.0
  $42.0 @f64 = $11.0
  $43.0 @f64 = add @f64 $41.0, $42.0
  $44.0 @f64 = $15.0
  $45.0 @f64 = add @f64 $43.0, $44.0
  $46.0 @f64 = $19.0
  $47.0 @f64 = add @f64 $45.0, $46.0
  $48.0 @f64 = $23.0
  $49.0 @f64 = add @f64 $47.0, $48.0
  $50.0 @f64 = $27.0
  $51.0 @f64 = add @f64 $49.0, $50.0
  $52.0 @f64 = $31.0
  $53.0 @f64 = add @f64 $51.0, $52.0
  $54.0 @f64 = $35.0
  $55.0 @f64 = add @f64 $53.0, $54.0
  $56.0 @f64 = $02.0
  $57.0 @f64 = add @f64 $55.0, $56.0
  $01.0 @f64 = $57.0
  $58.0 @f64 = $01.0
  ret $58.0

fun[arkoi] identity($p.0 @s32) @s32:
L174:
  $02.0 @s32 = $p.0
  $03.0 @s32 = $02.0
  $01.0 @s32 = $03.0
  $04.0 @s32 = $01.0
  ret $04.0

