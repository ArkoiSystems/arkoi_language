fun[c] main() @s32:
L0:
  $02.0 @f64 = 1
  $03.0 @f64 = 2
  arg @f64 1
  arg @f64 2
  $06.0 @s32 = call[arkoi] branches_f64, 2
  $07.0 @s32 = 35
  $08.0 @bool = neq @s32 $06.0, 35
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  $10.0 @f64 = 2
  $11.0 @f64 = 2
  arg @f64 2
  arg @f64 2
  $14.0 @s32 = call[arkoi] branches_f64, 2
  $15.0 @s32 = 26
  $16.0 @bool = neq @s32 $14.0, 26
  if $16.0 then L5 else L6
L6:
  goto L7
L7:
  $18.0 @f64 = 2
  $19.0 @f64 = 1
  arg @f64 2
  arg @f64 1
  $22.0 @s32 = call[arkoi] branches_f64, 2
  $23.0 @s32 = 44
  $24.0 @bool = neq @s32 $22.0, 44
  if $24.0 then L8 else L9
L9:
  goto L10
L10:
  $26.0 @f64 = 0
  $27.0 @f64 = -0
  arg @f64 0
  arg @f64 -0
  $30.0 @s32 = call[arkoi] branches_f64, 2
  $31.0 @s32 = 26
  $32.0 @bool = neq @s32 $30.0, 26
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  $34.0 @f64 = 0
  arg @f64 0
  $36.0 @f64 = call[arkoi] nan_f64, 1
  $37.0 @f64 = 1
  arg @f64 $36.0
  arg @f64 1
  $40.0 @s32 = call[arkoi] branches_f64, 2
  $41.0 @s32 = 32
  $42.0 @bool = neq @s32 $40.0, 32
  if $42.0 then L14 else L15
L15:
  goto L16
L16:
  $44.0 @f64 = 1
  $45.0 @f64 = 0
  arg @f64 0
  $47.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 1
  arg @f64 $47.0
  $50.0 @s32 = call[arkoi] branches_f64, 2
  $51.0 @s32 = 32
  $52.0 @bool = neq @s32 $50.0, 32
  if $52.0 then L17 else L18
L18:
  goto L19
L19:
  $54.0 @f64 = 0
  arg @f64 0
  $56.0 @f64 = call[arkoi] nan_f64, 1
  $57.0 @f64 = 0
  arg @f64 0
  $59.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $56.0
  arg @f64 $59.0
  $62.0 @s32 = call[arkoi] branches_f64, 2
  $63.0 @s32 = 32
  $64.0 @bool = neq @s32 $62.0, 32
  if $64.0 then L20 else L21
L21:
  goto L22
L22:
  $66.0 @f64 = 1
  $67.0 @f64 = 2
  arg @f64 1
  arg @f64 2
  $70.0 @s32 = call[arkoi] values_f64, 2
  $71.0 @s32 = 35
  $72.0 @bool = neq @s32 $70.0, 35
  if $72.0 then L23 else L24
L24:
  goto L25
L25:
  $74.0 @f64 = 2
  $75.0 @f64 = 2
  arg @f64 2
  arg @f64 2
  $78.0 @s32 = call[arkoi] values_f64, 2
  $79.0 @s32 = 26
  $80.0 @bool = neq @s32 $78.0, 26
  if $80.0 then L26 else L27
L27:
  goto L28
L28:
  $82.0 @f64 = 2
  $83.0 @f64 = 1
  arg @f64 2
  arg @f64 1
  $86.0 @s32 = call[arkoi] values_f64, 2
  $87.0 @s32 = 44
  $88.0 @bool = neq @s32 $86.0, 44
  if $88.0 then L29 else L30
L30:
  goto L31
L31:
  $90.0 @f64 = 0
  $91.0 @f64 = -0
  arg @f64 0
  arg @f64 -0
  $94.0 @s32 = call[arkoi] values_f64, 2
  $95.0 @s32 = 26
  $96.0 @bool = neq @s32 $94.0, 26
  if $96.0 then L32 else L33
L33:
  goto L34
L34:
  $98.0 @f64 = 0
  arg @f64 0
  $100.0 @f64 = call[arkoi] nan_f64, 1
  $101.0 @f64 = 1
  arg @f64 $100.0
  arg @f64 1
  $104.0 @s32 = call[arkoi] values_f64, 2
  $105.0 @s32 = 32
  $106.0 @bool = neq @s32 $104.0, 32
  if $106.0 then L35 else L36
L36:
  goto L37
L37:
  $108.0 @f64 = 1
  $109.0 @f64 = 0
  arg @f64 0
  $111.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 1
  arg @f64 $111.0
  $114.0 @s32 = call[arkoi] values_f64, 2
  $115.0 @s32 = 32
  $116.0 @bool = neq @s32 $114.0, 32
  if $116.0 then L38 else L39
L39:
  goto L40
L40:
  $118.0 @f64 = 0
  arg @f64 0
  $120.0 @f64 = call[arkoi] nan_f64, 1
  $121.0 @f64 = 0
  arg @f64 0
  $123.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $120.0
  arg @f64 $123.0
  $126.0 @s32 = call[arkoi] values_f64, 2
  $127.0 @s32 = 32
  $128.0 @bool = neq @s32 $126.0, 32
  if $128.0 then L41 else L42
L42:
  goto L43
L43:
  $130.0 @f32 = 1
  $131.0 @f32 = 2
  arg @f32 1
  arg @f32 2
  $134.0 @s32 = call[arkoi] branches_f32, 2
  $135.0 @s32 = 35
  $136.0 @bool = neq @s32 $134.0, 35
  if $136.0 then L44 else L45
L45:
  goto L46
L46:
  $138.0 @f32 = 2
  $139.0 @f32 = 2
  arg @f32 2
  arg @f32 2
  $142.0 @s32 = call[arkoi] branches_f32, 2
  $143.0 @s32 = 26
  $144.0 @bool = neq @s32 $142.0, 26
  if $144.0 then L47 else L48
L48:
  goto L49
L49:
  $146.0 @f32 = 2
  $147.0 @f32 = 1
  arg @f32 2
  arg @f32 1
  $150.0 @s32 = call[arkoi] branches_f32, 2
  $151.0 @s32 = 44
  $152.0 @bool = neq @s32 $150.0, 44
  if $152.0 then L50 else L51
L51:
  goto L52
L52:
  $154.0 @f32 = 0
  $155.0 @f32 = -0
  arg @f32 0
  arg @f32 -0
  $158.0 @s32 = call[arkoi] branches_f32, 2
  $159.0 @s32 = 26
  $160.0 @bool = neq @s32 $158.0, 26
  if $160.0 then L53 else L54
L54:
  goto L55
L55:
  $162.0 @f32 = 0
  arg @f32 0
  $164.0 @f32 = call[arkoi] nan_f32, 1
  $165.0 @f32 = 1
  arg @f32 $164.0
  arg @f32 1
  $168.0 @s32 = call[arkoi] branches_f32, 2
  $169.0 @s32 = 32
  $170.0 @bool = neq @s32 $168.0, 32
  if $170.0 then L56 else L57
L57:
  goto L58
L58:
  $172.0 @f32 = 1
  $173.0 @f32 = 0
  arg @f32 0
  $175.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 1
  arg @f32 $175.0
  $178.0 @s32 = call[arkoi] branches_f32, 2
  $179.0 @s32 = 32
  $180.0 @bool = neq @s32 $178.0, 32
  if $180.0 then L59 else L60
L60:
  goto L61
L61:
  $182.0 @f32 = 0
  arg @f32 0
  $184.0 @f32 = call[arkoi] nan_f32, 1
  $185.0 @f32 = 0
  arg @f32 0
  $187.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 $184.0
  arg @f32 $187.0
  $190.0 @s32 = call[arkoi] branches_f32, 2
  $191.0 @s32 = 32
  $192.0 @bool = neq @s32 $190.0, 32
  if $192.0 then L62 else L63
L63:
  goto L64
L64:
  $194.0 @f32 = 1
  $195.0 @f32 = 2
  arg @f32 1
  arg @f32 2
  $198.0 @s32 = call[arkoi] values_f32, 2
  $199.0 @s32 = 35
  $200.0 @bool = neq @s32 $198.0, 35
  if $200.0 then L65 else L66
L66:
  goto L67
L67:
  $202.0 @f32 = 2
  $203.0 @f32 = 2
  arg @f32 2
  arg @f32 2
  $206.0 @s32 = call[arkoi] values_f32, 2
  $207.0 @s32 = 26
  $208.0 @bool = neq @s32 $206.0, 26
  if $208.0 then L68 else L69
L69:
  goto L70
L70:
  $210.0 @f32 = 2
  $211.0 @f32 = 1
  arg @f32 2
  arg @f32 1
  $214.0 @s32 = call[arkoi] values_f32, 2
  $215.0 @s32 = 44
  $216.0 @bool = neq @s32 $214.0, 44
  if $216.0 then L71 else L72
L72:
  goto L73
L73:
  $218.0 @f32 = 0
  $219.0 @f32 = -0
  arg @f32 0
  arg @f32 -0
  $222.0 @s32 = call[arkoi] values_f32, 2
  $223.0 @s32 = 26
  $224.0 @bool = neq @s32 $222.0, 26
  if $224.0 then L74 else L75
L75:
  goto L76
L76:
  $226.0 @f32 = 0
  arg @f32 0
  $228.0 @f32 = call[arkoi] nan_f32, 1
  $229.0 @f32 = 1
  arg @f32 $228.0
  arg @f32 1
  $232.0 @s32 = call[arkoi] values_f32, 2
  $233.0 @s32 = 32
  $234.0 @bool = neq @s32 $232.0, 32
  if $234.0 then L77 else L78
L78:
  goto L79
L79:
  $236.0 @f32 = 1
  $237.0 @f32 = 0
  arg @f32 0
  $239.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 1
  arg @f32 $239.0
  $242.0 @s32 = call[arkoi] values_f32, 2
  $243.0 @s32 = 32
  $244.0 @bool = neq @s32 $242.0, 32
  if $244.0 then L80 else L81
L81:
  goto L82
L82:
  $246.0 @f32 = 0
  arg @f32 0
  $248.0 @f32 = call[arkoi] nan_f32, 1
  $249.0 @f32 = 0
  arg @f32 0
  $251.0 @f32 = call[arkoi] nan_f32, 1
  arg @f32 $248.0
  arg @f32 $251.0
  $254.0 @s32 = call[arkoi] values_f32, 2
  $255.0 @s32 = 32
  $256.0 @bool = neq @s32 $254.0, 32
  if $256.0 then L83 else L84
L84:
  goto L85
L85:
  $258.0 @f64 = 0
  arg @f64 0
  $260.0 @f64 = call[arkoi] nan_f64, 1
  arg @f64 $260.0
  $262.0 @s32 = call[arkoi] loop_with_nan, 1
  $263.0 @s32 = 0
  $264.0 @bool = neq @s32 $262.0, 0
  if $264.0 then L86 else L87
L87:
  $266.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.29 @s32 = phi [ L2: $01.30, L62: $01.9, L68: $01.7, L83: $01.2, L71: $01.6, L77: $01.4, L53: $01.12, L80: $01.3, L8: $01.27, L86: $01.1, L65: $01.8, L50: $01.13, L35: $01.18, L47: $01.14, L44: $01.15, L87: $01.0, L41: $01.16, L17: $01.24, L38: $01.17, L56: $01.11, L32: $01.19, L74: $01.5, L29: $01.20, L5: $01.28, L26: $01.21, L59: $01.10, L23: $01.22, L20: $01.23, L14: $01.25, L11: $01.26 ]
  $267.0 @s32 = $01.29
  ret $267.0
L86:
  $265.0 @s32 = 29
  $01.1 @s32 = 29
  goto L1
L83:
  $257.0 @s32 = 28
  $01.2 @s32 = 28
  goto L1
L80:
  $245.0 @s32 = 27
  $01.3 @s32 = 27
  goto L1
L77:
  $235.0 @s32 = 26
  $01.4 @s32 = 26
  goto L1
L74:
  $225.0 @s32 = 25
  $01.5 @s32 = 25
  goto L1
L71:
  $217.0 @s32 = 24
  $01.6 @s32 = 24
  goto L1
L68:
  $209.0 @s32 = 23
  $01.7 @s32 = 23
  goto L1
L65:
  $201.0 @s32 = 22
  $01.8 @s32 = 22
  goto L1
L62:
  $193.0 @s32 = 21
  $01.9 @s32 = 21
  goto L1
L59:
  $181.0 @s32 = 20
  $01.10 @s32 = 20
  goto L1
L56:
  $171.0 @s32 = 19
  $01.11 @s32 = 19
  goto L1
L53:
  $161.0 @s32 = 18
  $01.12 @s32 = 18
  goto L1
L50:
  $153.0 @s32 = 17
  $01.13 @s32 = 17
  goto L1
L47:
  $145.0 @s32 = 16
  $01.14 @s32 = 16
  goto L1
L44:
  $137.0 @s32 = 15
  $01.15 @s32 = 15
  goto L1
L41:
  $129.0 @s32 = 14
  $01.16 @s32 = 14
  goto L1
L38:
  $117.0 @s32 = 13
  $01.17 @s32 = 13
  goto L1
L35:
  $107.0 @s32 = 12
  $01.18 @s32 = 12
  goto L1
L32:
  $97.0 @s32 = 11
  $01.19 @s32 = 11
  goto L1
L29:
  $89.0 @s32 = 10
  $01.20 @s32 = 10
  goto L1
L26:
  $81.0 @s32 = 9
  $01.21 @s32 = 9
  goto L1
L23:
  $73.0 @s32 = 8
  $01.22 @s32 = 8
  goto L1
L20:
  $65.0 @s32 = 7
  $01.23 @s32 = 7
  goto L1
L17:
  $53.0 @s32 = 6
  $01.24 @s32 = 6
  goto L1
L14:
  $43.0 @s32 = 5
  $01.25 @s32 = 5
  goto L1
L11:
  $33.0 @s32 = 4
  $01.26 @s32 = 4
  goto L1
L8:
  $25.0 @s32 = 3
  $01.27 @s32 = 3
  goto L1
L5:
  $17.0 @s32 = 2
  $01.28 @s32 = 2
  goto L1
L2:
  $09.0 @s32 = 1
  $01.30 @s32 = 1
  goto L1

fun[arkoi] nan_f64($zero.0 @f64) @f64:
L89:
  $02.0 @f64 = $zero.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = div @f64 $03.0, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] branches_f64($a.0 @f64, $b.0 @f64) @s32:
L91:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @f64 = $02.0
  $07.0 @f64 = $03.0
  $08.0 @bool = lth @f64 $06.0, $07.0
  if $08.0 then L93 else L94
L94:
  goto L95
L95:
  $04.1 @s32 = phi [ L97: $04.12, L94: $04.0 ]
  $13.0 @f64 = $02.0
  $14.0 @f64 = $03.0
  $15.0 @bool = loe @f64 $13.0, $14.0
  if $15.0 then L98 else L99
L99:
  goto L100
L100:
  $04.2 @s32 = phi [ L102: $04.11, L99: $04.1 ]
  $20.0 @f64 = $02.0
  $21.0 @f64 = $03.0
  $22.0 @bool = gth @f64 $20.0, $21.0
  if $22.0 then L103 else L104
L104:
  goto L105
L105:
  $04.3 @s32 = phi [ L107: $04.10, L104: $04.2 ]
  $27.0 @f64 = $02.0
  $28.0 @f64 = $03.0
  $29.0 @bool = goe @f64 $27.0, $28.0
  if $29.0 then L108 else L109
L109:
  goto L110
L110:
  $04.4 @s32 = phi [ L112: $04.9, L109: $04.3 ]
  $34.0 @f64 = $02.0
  $35.0 @f64 = $03.0
  $36.0 @bool = equ @f64 $34.0, $35.0
  if $36.0 then L113 else L114
L114:
  goto L115
L115:
  $04.5 @s32 = phi [ L117: $04.8, L114: $04.4 ]
  $41.0 @f64 = $02.0
  $42.0 @f64 = $03.0
  $43.0 @bool = neq @f64 $41.0, $42.0
  if $43.0 then L118 else L119
L119:
  goto L120
L120:
  $04.6 @s32 = phi [ L122: $04.7, L119: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L118:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L121 else L122
L122:
  $04.7 @s32 = $46.0
  goto L120
L121:
  stop "The sum doesn't fit into @s32"
L113:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L116 else L117
L117:
  $04.8 @s32 = $39.0
  goto L115
L116:
  stop "The sum doesn't fit into @s32"
L108:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L111 else L112
L112:
  $04.9 @s32 = $32.0
  goto L110
L111:
  stop "The sum doesn't fit into @s32"
L103:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L106 else L107
L107:
  $04.10 @s32 = $25.0
  goto L105
L106:
  stop "The sum doesn't fit into @s32"
L98:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L101 else L102
L102:
  $04.11 @s32 = $18.0
  goto L100
L101:
  stop "The sum doesn't fit into @s32"
L93:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L96 else L97
L97:
  $04.12 @s32 = $11.0
  goto L95
L96:
  stop "The sum doesn't fit into @s32"

fun[arkoi] values_f64($a.0 @f64, $b.0 @f64) @s32:
L123:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $05.0 @f64 = $02.0
  $06.0 @f64 = $03.0
  $07.0 @bool = lth @f64 $05.0, $06.0
  $04.0 @bool = $07.0
  $09.0 @f64 = $02.0
  $10.0 @f64 = $03.0
  $11.0 @bool = loe @f64 $09.0, $10.0
  $08.0 @bool = $11.0
  $13.0 @f64 = $02.0
  $14.0 @f64 = $03.0
  $15.0 @bool = gth @f64 $13.0, $14.0
  $12.0 @bool = $15.0
  $17.0 @f64 = $02.0
  $18.0 @f64 = $03.0
  $19.0 @bool = goe @f64 $17.0, $18.0
  $16.0 @bool = $19.0
  $21.0 @f64 = $02.0
  $22.0 @f64 = $03.0
  $23.0 @bool = equ @f64 $21.0, $22.0
  $20.0 @bool = $23.0
  $25.0 @f64 = $02.0
  $26.0 @f64 = $03.0
  $27.0 @bool = neq @f64 $25.0, $26.0
  $24.0 @bool = $27.0
  $29.0 @f64 = $02.0
  $30.0 @f64 = $03.0
  $31.0 @bool = lth @f64 $29.0, $30.0
  $28.0 @bool = $31.0
  $33.0 @f64 = $02.0
  $34.0 @f64 = $03.0
  $35.0 @bool = loe @f64 $33.0, $34.0
  $32.0 @bool = $35.0
  $37.0 @f64 = $02.0
  $38.0 @f64 = $03.0
  $39.0 @bool = gth @f64 $37.0, $38.0
  $36.0 @bool = $39.0
  $41.0 @f64 = $02.0
  $42.0 @f64 = $03.0
  $43.0 @bool = goe @f64 $41.0, $42.0
  $40.0 @bool = $43.0
  $45.0 @f64 = $02.0
  $46.0 @f64 = $03.0
  $47.0 @bool = equ @f64 $45.0, $46.0
  $44.0 @bool = $47.0
  $49.0 @f64 = $02.0
  $50.0 @f64 = $03.0
  $51.0 @bool = neq @f64 $49.0, $50.0
  $48.0 @bool = $51.0
  $53.0 @bool = $04.0
  $54.0 @bool = $08.0
  $55.0 @bool = $12.0
  $56.0 @bool = $16.0
  $57.0 @bool = $20.0
  $58.0 @bool = $24.0
  arg @bool $53.0
  arg @bool $54.0
  arg @bool $55.0
  arg @bool $56.0
  arg @bool $57.0
  arg @bool $58.0
  $65.0 @s32 = call[arkoi] combine, 6
  $52.0 @s32 = $65.0
  $67.0 @bool = $28.0
  $68.0 @bool = $32.0
  $69.0 @bool = $36.0
  $70.0 @bool = $40.0
  $71.0 @bool = $44.0
  $72.0 @bool = $48.0
  arg @bool $67.0
  arg @bool $68.0
  arg @bool $69.0
  arg @bool $70.0
  arg @bool $71.0
  arg @bool $72.0
  $79.0 @s32 = call[arkoi] combine, 6
  $66.0 @s32 = $79.0
  $80.0 @s32 = $52.0
  $81.0 @s32 = $66.0
  $82.0 @bool = neq @s32 $80.0, $81.0
  if $82.0 then L125 else L126
L126:
  $84.0 @s32 = $52.0
  $01.0 @s32 = $84.0
  goto L124
L124:
  $01.1 @s32 = phi [ L126: $01.0, L125: $01.2 ]
  $85.0 @s32 = $01.1
  ret $85.0
L125:
  $83.0 @s32 = 0
  $01.2 @s32 = 0
  goto L124

fun[arkoi] nan_f32($zero.0 @f32) @f32:
L128:
  $02.0 @f32 = $zero.0
  $03.0 @f32 = $02.0
  $04.0 @f32 = $02.0
  $05.0 @f32 = div @f32 $03.0, $04.0
  $01.0 @f32 = $05.0
  $06.0 @f32 = $01.0
  ret $06.0

fun[arkoi] branches_f32($a.0 @f32, $b.0 @f32) @s32:
L130:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  $05.0 @s32 = 0
  $04.0 @s32 = 0
  $06.0 @f32 = $02.0
  $07.0 @f32 = $03.0
  $08.0 @bool = lth @f32 $06.0, $07.0
  if $08.0 then L132 else L133
L133:
  goto L134
L134:
  $04.1 @s32 = phi [ L136: $04.12, L133: $04.0 ]
  $13.0 @f32 = $02.0
  $14.0 @f32 = $03.0
  $15.0 @bool = loe @f32 $13.0, $14.0
  if $15.0 then L137 else L138
L138:
  goto L139
L139:
  $04.2 @s32 = phi [ L141: $04.11, L138: $04.1 ]
  $20.0 @f32 = $02.0
  $21.0 @f32 = $03.0
  $22.0 @bool = gth @f32 $20.0, $21.0
  if $22.0 then L142 else L143
L143:
  goto L144
L144:
  $04.3 @s32 = phi [ L146: $04.10, L143: $04.2 ]
  $27.0 @f32 = $02.0
  $28.0 @f32 = $03.0
  $29.0 @bool = goe @f32 $27.0, $28.0
  if $29.0 then L147 else L148
L148:
  goto L149
L149:
  $04.4 @s32 = phi [ L151: $04.9, L148: $04.3 ]
  $34.0 @f32 = $02.0
  $35.0 @f32 = $03.0
  $36.0 @bool = equ @f32 $34.0, $35.0
  if $36.0 then L152 else L153
L153:
  goto L154
L154:
  $04.5 @s32 = phi [ L156: $04.8, L153: $04.4 ]
  $41.0 @f32 = $02.0
  $42.0 @f32 = $03.0
  $43.0 @bool = neq @f32 $41.0, $42.0
  if $43.0 then L157 else L158
L158:
  goto L159
L159:
  $04.6 @s32 = phi [ L161: $04.7, L158: $04.5 ]
  $48.0 @s32 = $04.6
  $01.0 @s32 = $48.0
  $49.0 @s32 = $01.0
  ret $49.0
L157:
  $44.0 @s32 = $04.5
  $45.0 @s32 = 32
  $46.0 @s32 = add @s32 $44.0, 32
  $47.0 @bool = status overflow $46.0
  if $47.0 then L160 else L161
L161:
  $04.7 @s32 = $46.0
  goto L159
L160:
  stop "The sum doesn't fit into @s32"
L152:
  $37.0 @s32 = $04.4
  $38.0 @s32 = 16
  $39.0 @s32 = add @s32 $37.0, 16
  $40.0 @bool = status overflow $39.0
  if $40.0 then L155 else L156
L156:
  $04.8 @s32 = $39.0
  goto L154
L155:
  stop "The sum doesn't fit into @s32"
L147:
  $30.0 @s32 = $04.3
  $31.0 @s32 = 8
  $32.0 @s32 = add @s32 $30.0, 8
  $33.0 @bool = status overflow $32.0
  if $33.0 then L150 else L151
L151:
  $04.9 @s32 = $32.0
  goto L149
L150:
  stop "The sum doesn't fit into @s32"
L142:
  $23.0 @s32 = $04.2
  $24.0 @s32 = 4
  $25.0 @s32 = add @s32 $23.0, 4
  $26.0 @bool = status overflow $25.0
  if $26.0 then L145 else L146
L146:
  $04.10 @s32 = $25.0
  goto L144
L145:
  stop "The sum doesn't fit into @s32"
L137:
  $16.0 @s32 = $04.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L140 else L141
L141:
  $04.11 @s32 = $18.0
  goto L139
L140:
  stop "The sum doesn't fit into @s32"
L132:
  $09.0 @s32 = 0
  $10.0 @s32 = 1
  $11.0 @s32 = add @s32 0, 1
  $12.0 @bool = status overflow $11.0
  if $12.0 then L135 else L136
L136:
  $04.12 @s32 = $11.0
  goto L134
L135:
  stop "The sum doesn't fit into @s32"

fun[arkoi] values_f32($a.0 @f32, $b.0 @f32) @s32:
L162:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  $05.0 @f32 = $02.0
  $06.0 @f32 = $03.0
  $07.0 @bool = lth @f32 $05.0, $06.0
  $04.0 @bool = $07.0
  $09.0 @f32 = $02.0
  $10.0 @f32 = $03.0
  $11.0 @bool = loe @f32 $09.0, $10.0
  $08.0 @bool = $11.0
  $13.0 @f32 = $02.0
  $14.0 @f32 = $03.0
  $15.0 @bool = gth @f32 $13.0, $14.0
  $12.0 @bool = $15.0
  $17.0 @f32 = $02.0
  $18.0 @f32 = $03.0
  $19.0 @bool = goe @f32 $17.0, $18.0
  $16.0 @bool = $19.0
  $21.0 @f32 = $02.0
  $22.0 @f32 = $03.0
  $23.0 @bool = equ @f32 $21.0, $22.0
  $20.0 @bool = $23.0
  $25.0 @f32 = $02.0
  $26.0 @f32 = $03.0
  $27.0 @bool = neq @f32 $25.0, $26.0
  $24.0 @bool = $27.0
  $29.0 @f32 = $02.0
  $30.0 @f32 = $03.0
  $31.0 @bool = lth @f32 $29.0, $30.0
  $28.0 @bool = $31.0
  $33.0 @f32 = $02.0
  $34.0 @f32 = $03.0
  $35.0 @bool = loe @f32 $33.0, $34.0
  $32.0 @bool = $35.0
  $37.0 @f32 = $02.0
  $38.0 @f32 = $03.0
  $39.0 @bool = gth @f32 $37.0, $38.0
  $36.0 @bool = $39.0
  $41.0 @f32 = $02.0
  $42.0 @f32 = $03.0
  $43.0 @bool = goe @f32 $41.0, $42.0
  $40.0 @bool = $43.0
  $45.0 @f32 = $02.0
  $46.0 @f32 = $03.0
  $47.0 @bool = equ @f32 $45.0, $46.0
  $44.0 @bool = $47.0
  $49.0 @f32 = $02.0
  $50.0 @f32 = $03.0
  $51.0 @bool = neq @f32 $49.0, $50.0
  $48.0 @bool = $51.0
  $53.0 @bool = $04.0
  $54.0 @bool = $08.0
  $55.0 @bool = $12.0
  $56.0 @bool = $16.0
  $57.0 @bool = $20.0
  $58.0 @bool = $24.0
  arg @bool $53.0
  arg @bool $54.0
  arg @bool $55.0
  arg @bool $56.0
  arg @bool $57.0
  arg @bool $58.0
  $65.0 @s32 = call[arkoi] combine, 6
  $52.0 @s32 = $65.0
  $67.0 @bool = $28.0
  $68.0 @bool = $32.0
  $69.0 @bool = $36.0
  $70.0 @bool = $40.0
  $71.0 @bool = $44.0
  $72.0 @bool = $48.0
  arg @bool $67.0
  arg @bool $68.0
  arg @bool $69.0
  arg @bool $70.0
  arg @bool $71.0
  arg @bool $72.0
  $79.0 @s32 = call[arkoi] combine, 6
  $66.0 @s32 = $79.0
  $80.0 @s32 = $52.0
  $81.0 @s32 = $66.0
  $82.0 @bool = neq @s32 $80.0, $81.0
  if $82.0 then L164 else L165
L165:
  $84.0 @s32 = $52.0
  $01.0 @s32 = $84.0
  goto L163
L163:
  $01.1 @s32 = phi [ L165: $01.0, L164: $01.2 ]
  $85.0 @s32 = $01.1
  ret $85.0
L164:
  $83.0 @s32 = 0
  $01.2 @s32 = 0
  goto L163

fun[arkoi] combine($less.0 @bool, $less_equal.0 @bool, $greater.0 @bool, $greater_equal.0 @bool, $equal.0 @bool, $not_equal.0 @bool) @s32:
L167:
  $02.0 @bool = $less.0
  $03.0 @bool = $less_equal.0
  $04.0 @bool = $greater.0
  $05.0 @bool = $greater_equal.0
  $06.0 @bool = $equal.0
  $07.0 @bool = $not_equal.0
  $09.0 @s32 = 0
  $08.0 @s32 = 0
  $10.0 @bool = $02.0
  if $10.0 then L169 else L170
L170:
  goto L171
L171:
  $08.1 @s32 = phi [ L173: $08.12, L170: $08.0 ]
  $15.0 @bool = $03.0
  if $15.0 then L174 else L175
L175:
  goto L176
L176:
  $08.2 @s32 = phi [ L178: $08.11, L175: $08.1 ]
  $20.0 @bool = $04.0
  if $20.0 then L179 else L180
L180:
  goto L181
L181:
  $08.3 @s32 = phi [ L183: $08.10, L180: $08.2 ]
  $25.0 @bool = $05.0
  if $25.0 then L184 else L185
L185:
  goto L186
L186:
  $08.4 @s32 = phi [ L188: $08.9, L185: $08.3 ]
  $30.0 @bool = $06.0
  if $30.0 then L189 else L190
L190:
  goto L191
L191:
  $08.5 @s32 = phi [ L193: $08.8, L190: $08.4 ]
  $35.0 @bool = $07.0
  if $35.0 then L194 else L195
L195:
  goto L196
L196:
  $08.6 @s32 = phi [ L198: $08.7, L195: $08.5 ]
  $40.0 @s32 = $08.6
  $01.0 @s32 = $40.0
  $41.0 @s32 = $01.0
  ret $41.0
L194:
  $36.0 @s32 = $08.5
  $37.0 @s32 = 32
  $38.0 @s32 = add @s32 $36.0, 32
  $39.0 @bool = status overflow $38.0
  if $39.0 then L197 else L198
L198:
  $08.7 @s32 = $38.0
  goto L196
L197:
  stop "The sum doesn't fit into @s32"
L189:
  $31.0 @s32 = $08.4
  $32.0 @s32 = 16
  $33.0 @s32 = add @s32 $31.0, 16
  $34.0 @bool = status overflow $33.0
  if $34.0 then L192 else L193
L193:
  $08.8 @s32 = $33.0
  goto L191
L192:
  stop "The sum doesn't fit into @s32"
L184:
  $26.0 @s32 = $08.3
  $27.0 @s32 = 8
  $28.0 @s32 = add @s32 $26.0, 8
  $29.0 @bool = status overflow $28.0
  if $29.0 then L187 else L188
L188:
  $08.9 @s32 = $28.0
  goto L186
L187:
  stop "The sum doesn't fit into @s32"
L179:
  $21.0 @s32 = $08.2
  $22.0 @s32 = 4
  $23.0 @s32 = add @s32 $21.0, 4
  $24.0 @bool = status overflow $23.0
  if $24.0 then L182 else L183
L183:
  $08.10 @s32 = $23.0
  goto L181
L182:
  stop "The sum doesn't fit into @s32"
L174:
  $16.0 @s32 = $08.1
  $17.0 @s32 = 2
  $18.0 @s32 = add @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L177 else L178
L178:
  $08.11 @s32 = $18.0
  goto L176
L177:
  stop "The sum doesn't fit into @s32"
L169:
  $11.0 @s32 = 0
  $12.0 @s32 = 1
  $13.0 @s32 = add @s32 0, 1
  $14.0 @bool = status overflow $13.0
  if $14.0 then L172 else L173
L173:
  $08.12 @s32 = $13.0
  goto L171
L172:
  stop "The sum doesn't fit into @s32"

fun[arkoi] loop_with_nan($value.0 @f64) @s32:
L199:
  $02.0 @f64 = $value.0
  $04.0 @f64 = $02.0
  $03.0 @f64 = $04.0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  goto L201
L201:
  $05.1 @s32 = phi [ L207: $05.2, L199: $05.0 ]
  $03.1 @f64 = phi [ L207: $03.2, L199: $03.0 ]
  $07.0 @f64 = $03.1
  $08.0 @f64 = 10
  $09.0 @bool = lth @f64 $07.0, 10
  if $09.0 then L202 else L203
L203:
  $21.0 @s32 = $05.1
  $01.0 @s32 = $21.0
  goto L200
L200:
  $01.1 @s32 = phi [ L206: $01.2, L203: $01.0 ]
  $22.0 @s32 = $01.1
  ret $22.0
L202:
  $10.0 @s32 = $05.1
  $11.0 @s32 = 1
  $12.0 @s32 = add @s32 $10.0, 1
  $13.0 @bool = status overflow $12.0
  if $13.0 then L204 else L205
L205:
  $05.2 @s32 = $12.0
  $14.0 @f64 = $03.1
  $15.0 @f64 = 1
  $16.0 @f64 = add @f64 $14.0, 1
  $03.2 @f64 = $16.0
  $17.0 @s32 = $05.2
  $18.0 @s32 = 3
  $19.0 @bool = equ @s32 $17.0, 3
  if $19.0 then L206 else L207
L207:
  goto L201
L206:
  $20.0 @s32 = $05.2
  $01.2 @s32 = $20.0
  goto L200
L204:
  stop "The sum doesn't fit into @s32"

