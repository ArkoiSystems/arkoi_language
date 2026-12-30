fun[c] main() @s32:
L0:
  $02.0 @s64 = call[arkoi] saved_0_stack_0, 0
  $03.0 @s64 = 21
  $04.0 @bool = neq @s64 $02.0, 21
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s64 = call[arkoi] saved_0_stack_1, 0
  $07.0 @s64 = 28
  $08.0 @bool = neq @s64 $06.0, 28
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s64 = call[arkoi] saved_0_stack_2, 0
  $11.0 @s64 = 36
  $12.0 @bool = neq @s64 $10.0, 36
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s64 = call[arkoi] saved_0_stack_3, 0
  $15.0 @s64 = 45
  $16.0 @bool = neq @s64 $14.0, 45
  if $16.0 then L11 else L12
L12:
  goto L13
L13:
  $18.0 @s64 = 10
  arg @s64 10
  $20.0 @s64 = call[arkoi] saved_1_stack_0, 1
  $21.0 @s64 = 31
  $22.0 @bool = neq @s64 $20.0, 31
  if $22.0 then L14 else L15
L15:
  goto L16
L16:
  $24.0 @s64 = 10
  arg @s64 10
  $26.0 @s64 = call[arkoi] saved_1_stack_1, 1
  $27.0 @s64 = 38
  $28.0 @bool = neq @s64 $26.0, 38
  if $28.0 then L17 else L18
L18:
  goto L19
L19:
  $30.0 @s64 = 10
  arg @s64 10
  $32.0 @s64 = call[arkoi] saved_1_stack_2, 1
  $33.0 @s64 = 46
  $34.0 @bool = neq @s64 $32.0, 46
  if $34.0 then L20 else L21
L21:
  goto L22
L22:
  $36.0 @s64 = 10
  arg @s64 10
  $38.0 @s64 = call[arkoi] saved_1_stack_3, 1
  $39.0 @s64 = 55
  $40.0 @bool = neq @s64 $38.0, 55
  if $40.0 then L23 else L24
L24:
  goto L25
L25:
  $42.0 @s64 = 10
  $43.0 @s64 = 20
  arg @s64 10
  arg @s64 20
  $46.0 @s64 = call[arkoi] saved_2_stack_0, 2
  $47.0 @s64 = 51
  $48.0 @bool = neq @s64 $46.0, 51
  if $48.0 then L26 else L27
L27:
  goto L28
L28:
  $50.0 @s64 = 10
  $51.0 @s64 = 20
  arg @s64 10
  arg @s64 20
  $54.0 @s64 = call[arkoi] saved_2_stack_1, 2
  $55.0 @s64 = 58
  $56.0 @bool = neq @s64 $54.0, 58
  if $56.0 then L29 else L30
L30:
  goto L31
L31:
  $58.0 @s64 = 10
  $59.0 @s64 = 20
  arg @s64 10
  arg @s64 20
  $62.0 @s64 = call[arkoi] saved_2_stack_2, 2
  $63.0 @s64 = 66
  $64.0 @bool = neq @s64 $62.0, 66
  if $64.0 then L32 else L33
L33:
  goto L34
L34:
  $66.0 @s64 = 10
  $67.0 @s64 = 20
  arg @s64 10
  arg @s64 20
  $70.0 @s64 = call[arkoi] saved_2_stack_3, 2
  $71.0 @s64 = 75
  $72.0 @bool = neq @s64 $70.0, 75
  if $72.0 then L35 else L36
L36:
  goto L37
L37:
  $74.0 @s64 = 10
  $75.0 @s64 = 20
  $76.0 @s64 = 30
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $80.0 @s64 = call[arkoi] saved_3_stack_0, 3
  $81.0 @s64 = 81
  $82.0 @bool = neq @s64 $80.0, 81
  if $82.0 then L38 else L39
L39:
  goto L40
L40:
  $84.0 @s64 = 10
  $85.0 @s64 = 20
  $86.0 @s64 = 30
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $90.0 @s64 = call[arkoi] saved_3_stack_1, 3
  $91.0 @s64 = 88
  $92.0 @bool = neq @s64 $90.0, 88
  if $92.0 then L41 else L42
L42:
  goto L43
L43:
  $94.0 @s64 = 10
  $95.0 @s64 = 20
  $96.0 @s64 = 30
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $100.0 @s64 = call[arkoi] saved_3_stack_2, 3
  $101.0 @s64 = 96
  $102.0 @bool = neq @s64 $100.0, 96
  if $102.0 then L44 else L45
L45:
  goto L46
L46:
  $104.0 @s64 = 10
  $105.0 @s64 = 20
  $106.0 @s64 = 30
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $110.0 @s64 = call[arkoi] saved_3_stack_3, 3
  $111.0 @s64 = 105
  $112.0 @bool = neq @s64 $110.0, 105
  if $112.0 then L47 else L48
L48:
  $114.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.16 @s32 = phi [ L2: $01.17, L48: $01.0, L8: $01.14, L11: $01.13, L35: $01.5, L47: $01.1, L44: $01.2, L20: $01.10, L38: $01.4, L32: $01.6, L5: $01.15, L29: $01.7, L23: $01.9, L26: $01.8, L41: $01.3, L17: $01.11, L14: $01.12 ]
  $115.0 @s32 = $01.16
  ret $115.0
L47:
  $113.0 @s32 = 16
  $01.1 @s32 = 16
  goto L1
L44:
  $103.0 @s32 = 15
  $01.2 @s32 = 15
  goto L1
L41:
  $93.0 @s32 = 14
  $01.3 @s32 = 14
  goto L1
L38:
  $83.0 @s32 = 13
  $01.4 @s32 = 13
  goto L1
L35:
  $73.0 @s32 = 12
  $01.5 @s32 = 12
  goto L1
L32:
  $65.0 @s32 = 11
  $01.6 @s32 = 11
  goto L1
L29:
  $57.0 @s32 = 10
  $01.7 @s32 = 10
  goto L1
L26:
  $49.0 @s32 = 9
  $01.8 @s32 = 9
  goto L1
L23:
  $41.0 @s32 = 8
  $01.9 @s32 = 8
  goto L1
L20:
  $35.0 @s32 = 7
  $01.10 @s32 = 7
  goto L1
L17:
  $29.0 @s32 = 6
  $01.11 @s32 = 6
  goto L1
L14:
  $23.0 @s32 = 5
  $01.12 @s32 = 5
  goto L1
L11:
  $17.0 @s32 = 4
  $01.13 @s32 = 4
  goto L1
L8:
  $13.0 @s32 = 3
  $01.14 @s32 = 3
  goto L1
L5:
  $09.0 @s32 = 2
  $01.15 @s32 = 2
  goto L1
L2:
  $05.0 @s32 = 1
  $01.17 @s32 = 1
  goto L1

fun[arkoi] saved_0_stack_0() @s64:
L50:
  $02.0 @s64 = 1
  $03.0 @s64 = 2
  $04.0 @s64 = 3
  $05.0 @s64 = 4
  $06.0 @s64 = 5
  $07.0 @s64 = 6
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $14.0 @s64 = call[arkoi] six, 6
  $01.0 @s64 = $14.0
  $15.0 @s64 = $01.0
  ret $15.0

fun[arkoi] saved_0_stack_1() @s64:
L52:
  $02.0 @s64 = 1
  $03.0 @s64 = 2
  $04.0 @s64 = 3
  $05.0 @s64 = 4
  $06.0 @s64 = 5
  $07.0 @s64 = 6
  $08.0 @s64 = 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $16.0 @s64 = call[arkoi] seven, 7
  $01.0 @s64 = $16.0
  $17.0 @s64 = $01.0
  ret $17.0

fun[arkoi] saved_0_stack_2() @s64:
L54:
  $02.0 @s64 = 1
  $03.0 @s64 = 2
  $04.0 @s64 = 3
  $05.0 @s64 = 4
  $06.0 @s64 = 5
  $07.0 @s64 = 6
  $08.0 @s64 = 7
  $09.0 @s64 = 8
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $18.0 @s64 = call[arkoi] eight, 8
  $01.0 @s64 = $18.0
  $19.0 @s64 = $01.0
  ret $19.0

fun[arkoi] saved_0_stack_3() @s64:
L56:
  $02.0 @s64 = 1
  $03.0 @s64 = 2
  $04.0 @s64 = 3
  $05.0 @s64 = 4
  $06.0 @s64 = 5
  $07.0 @s64 = 6
  $08.0 @s64 = 7
  $09.0 @s64 = 8
  $10.0 @s64 = 9
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  arg @s64 9
  $20.0 @s64 = call[arkoi] nine, 9
  $01.0 @s64 = $20.0
  $21.0 @s64 = $01.0
  ret $21.0

fun[arkoi] saved_1_stack_0($a.0 @s64) @s64:
L58:
  $02.0 @s64 = $a.0
  $03.0 @s64 = 1
  $04.0 @s64 = 2
  $05.0 @s64 = 3
  $06.0 @s64 = 4
  $07.0 @s64 = 5
  $08.0 @s64 = 6
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $15.0 @s64 = call[arkoi] six, 6
  $16.0 @s64 = $02.0
  $17.0 @s64 = add @s64 $15.0, $16.0
  $18.0 @bool = status overflow $17.0
  if $18.0 then L60 else L61
L61:
  $01.0 @s64 = $17.0
  $19.0 @s64 = $01.0
  ret $19.0
L60:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_1_stack_1($a.0 @s64) @s64:
L62:
  $02.0 @s64 = $a.0
  $03.0 @s64 = 1
  $04.0 @s64 = 2
  $05.0 @s64 = 3
  $06.0 @s64 = 4
  $07.0 @s64 = 5
  $08.0 @s64 = 6
  $09.0 @s64 = 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $17.0 @s64 = call[arkoi] seven, 7
  $18.0 @s64 = $02.0
  $19.0 @s64 = add @s64 $17.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L64 else L65
L65:
  $01.0 @s64 = $19.0
  $21.0 @s64 = $01.0
  ret $21.0
L64:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_1_stack_2($a.0 @s64) @s64:
L66:
  $02.0 @s64 = $a.0
  $03.0 @s64 = 1
  $04.0 @s64 = 2
  $05.0 @s64 = 3
  $06.0 @s64 = 4
  $07.0 @s64 = 5
  $08.0 @s64 = 6
  $09.0 @s64 = 7
  $10.0 @s64 = 8
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $19.0 @s64 = call[arkoi] eight, 8
  $20.0 @s64 = $02.0
  $21.0 @s64 = add @s64 $19.0, $20.0
  $22.0 @bool = status overflow $21.0
  if $22.0 then L68 else L69
L69:
  $01.0 @s64 = $21.0
  $23.0 @s64 = $01.0
  ret $23.0
L68:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_1_stack_3($a.0 @s64) @s64:
L70:
  $02.0 @s64 = $a.0
  $03.0 @s64 = 1
  $04.0 @s64 = 2
  $05.0 @s64 = 3
  $06.0 @s64 = 4
  $07.0 @s64 = 5
  $08.0 @s64 = 6
  $09.0 @s64 = 7
  $10.0 @s64 = 8
  $11.0 @s64 = 9
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  arg @s64 9
  $21.0 @s64 = call[arkoi] nine, 9
  $22.0 @s64 = $02.0
  $23.0 @s64 = add @s64 $21.0, $22.0
  $24.0 @bool = status overflow $23.0
  if $24.0 then L72 else L73
L73:
  $01.0 @s64 = $23.0
  $25.0 @s64 = $01.0
  ret $25.0
L72:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_2_stack_0($a.0 @s64, $b.0 @s64) @s64:
L74:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = 1
  $05.0 @s64 = 2
  $06.0 @s64 = 3
  $07.0 @s64 = 4
  $08.0 @s64 = 5
  $09.0 @s64 = 6
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $16.0 @s64 = call[arkoi] six, 6
  $17.0 @s64 = $02.0
  $18.0 @s64 = add @s64 $16.0, $17.0
  $19.0 @bool = status overflow $18.0
  if $19.0 then L76 else L77
L77:
  $20.0 @s64 = $03.0
  $21.0 @s64 = add @s64 $18.0, $20.0
  $22.0 @bool = status overflow $21.0
  if $22.0 then L78 else L79
L79:
  $01.0 @s64 = $21.0
  $23.0 @s64 = $01.0
  ret $23.0
L78:
  stop "The sum doesn't fit into @s64"
L76:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_2_stack_1($a.0 @s64, $b.0 @s64) @s64:
L80:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = 1
  $05.0 @s64 = 2
  $06.0 @s64 = 3
  $07.0 @s64 = 4
  $08.0 @s64 = 5
  $09.0 @s64 = 6
  $10.0 @s64 = 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $18.0 @s64 = call[arkoi] seven, 7
  $19.0 @s64 = $02.0
  $20.0 @s64 = add @s64 $18.0, $19.0
  $21.0 @bool = status overflow $20.0
  if $21.0 then L82 else L83
L83:
  $22.0 @s64 = $03.0
  $23.0 @s64 = add @s64 $20.0, $22.0
  $24.0 @bool = status overflow $23.0
  if $24.0 then L84 else L85
L85:
  $01.0 @s64 = $23.0
  $25.0 @s64 = $01.0
  ret $25.0
L84:
  stop "The sum doesn't fit into @s64"
L82:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_2_stack_2($a.0 @s64, $b.0 @s64) @s64:
L86:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = 1
  $05.0 @s64 = 2
  $06.0 @s64 = 3
  $07.0 @s64 = 4
  $08.0 @s64 = 5
  $09.0 @s64 = 6
  $10.0 @s64 = 7
  $11.0 @s64 = 8
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $20.0 @s64 = call[arkoi] eight, 8
  $21.0 @s64 = $02.0
  $22.0 @s64 = add @s64 $20.0, $21.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L88 else L89
L89:
  $24.0 @s64 = $03.0
  $25.0 @s64 = add @s64 $22.0, $24.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L90 else L91
L91:
  $01.0 @s64 = $25.0
  $27.0 @s64 = $01.0
  ret $27.0
L90:
  stop "The sum doesn't fit into @s64"
L88:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_2_stack_3($a.0 @s64, $b.0 @s64) @s64:
L92:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = 1
  $05.0 @s64 = 2
  $06.0 @s64 = 3
  $07.0 @s64 = 4
  $08.0 @s64 = 5
  $09.0 @s64 = 6
  $10.0 @s64 = 7
  $11.0 @s64 = 8
  $12.0 @s64 = 9
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  arg @s64 9
  $22.0 @s64 = call[arkoi] nine, 9
  $23.0 @s64 = $02.0
  $24.0 @s64 = add @s64 $22.0, $23.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L94 else L95
L95:
  $26.0 @s64 = $03.0
  $27.0 @s64 = add @s64 $24.0, $26.0
  $28.0 @bool = status overflow $27.0
  if $28.0 then L96 else L97
L97:
  $01.0 @s64 = $27.0
  $29.0 @s64 = $01.0
  ret $29.0
L96:
  stop "The sum doesn't fit into @s64"
L94:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_3_stack_0($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L98:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = 1
  $06.0 @s64 = 2
  $07.0 @s64 = 3
  $08.0 @s64 = 4
  $09.0 @s64 = 5
  $10.0 @s64 = 6
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $17.0 @s64 = call[arkoi] six, 6
  $18.0 @s64 = $02.0
  $19.0 @s64 = add @s64 $17.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L100 else L101
L101:
  $21.0 @s64 = $03.0
  $22.0 @s64 = add @s64 $19.0, $21.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L102 else L103
L103:
  $24.0 @s64 = $04.0
  $25.0 @s64 = add @s64 $22.0, $24.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L104 else L105
L105:
  $01.0 @s64 = $25.0
  $27.0 @s64 = $01.0
  ret $27.0
L104:
  stop "The sum doesn't fit into @s64"
L102:
  stop "The sum doesn't fit into @s64"
L100:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_3_stack_1($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L106:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = 1
  $06.0 @s64 = 2
  $07.0 @s64 = 3
  $08.0 @s64 = 4
  $09.0 @s64 = 5
  $10.0 @s64 = 6
  $11.0 @s64 = 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $19.0 @s64 = call[arkoi] seven, 7
  $20.0 @s64 = $02.0
  $21.0 @s64 = add @s64 $19.0, $20.0
  $22.0 @bool = status overflow $21.0
  if $22.0 then L108 else L109
L109:
  $23.0 @s64 = $03.0
  $24.0 @s64 = add @s64 $21.0, $23.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L110 else L111
L111:
  $26.0 @s64 = $04.0
  $27.0 @s64 = add @s64 $24.0, $26.0
  $28.0 @bool = status overflow $27.0
  if $28.0 then L112 else L113
L113:
  $01.0 @s64 = $27.0
  $29.0 @s64 = $01.0
  ret $29.0
L112:
  stop "The sum doesn't fit into @s64"
L110:
  stop "The sum doesn't fit into @s64"
L108:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_3_stack_2($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L114:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = 1
  $06.0 @s64 = 2
  $07.0 @s64 = 3
  $08.0 @s64 = 4
  $09.0 @s64 = 5
  $10.0 @s64 = 6
  $11.0 @s64 = 7
  $12.0 @s64 = 8
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $21.0 @s64 = call[arkoi] eight, 8
  $22.0 @s64 = $02.0
  $23.0 @s64 = add @s64 $21.0, $22.0
  $24.0 @bool = status overflow $23.0
  if $24.0 then L116 else L117
L117:
  $25.0 @s64 = $03.0
  $26.0 @s64 = add @s64 $23.0, $25.0
  $27.0 @bool = status overflow $26.0
  if $27.0 then L118 else L119
L119:
  $28.0 @s64 = $04.0
  $29.0 @s64 = add @s64 $26.0, $28.0
  $30.0 @bool = status overflow $29.0
  if $30.0 then L120 else L121
L121:
  $01.0 @s64 = $29.0
  $31.0 @s64 = $01.0
  ret $31.0
L120:
  stop "The sum doesn't fit into @s64"
L118:
  stop "The sum doesn't fit into @s64"
L116:
  stop "The sum doesn't fit into @s64"

fun[arkoi] saved_3_stack_3($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L122:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = 1
  $06.0 @s64 = 2
  $07.0 @s64 = 3
  $08.0 @s64 = 4
  $09.0 @s64 = 5
  $10.0 @s64 = 6
  $11.0 @s64 = 7
  $12.0 @s64 = 8
  $13.0 @s64 = 9
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  arg @s64 9
  $23.0 @s64 = call[arkoi] nine, 9
  $24.0 @s64 = $02.0
  $25.0 @s64 = add @s64 $23.0, $24.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L124 else L125
L125:
  $27.0 @s64 = $03.0
  $28.0 @s64 = add @s64 $25.0, $27.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L126 else L127
L127:
  $30.0 @s64 = $04.0
  $31.0 @s64 = add @s64 $28.0, $30.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L128 else L129
L129:
  $01.0 @s64 = $31.0
  $33.0 @s64 = $01.0
  ret $33.0
L128:
  stop "The sum doesn't fit into @s64"
L126:
  stop "The sum doesn't fit into @s64"
L124:
  stop "The sum doesn't fit into @s64"

fun[arkoi] six($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64) @s64:
L130:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $02.0
  $09.0 @s64 = $03.0
  $10.0 @s64 = add @s64 $08.0, $09.0
  $11.0 @bool = status overflow $10.0
  if $11.0 then L132 else L133
L133:
  $12.0 @s64 = $04.0
  $13.0 @s64 = add @s64 $10.0, $12.0
  $14.0 @bool = status overflow $13.0
  if $14.0 then L134 else L135
L135:
  $15.0 @s64 = $05.0
  $16.0 @s64 = add @s64 $13.0, $15.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L136 else L137
L137:
  $18.0 @s64 = $06.0
  $19.0 @s64 = add @s64 $16.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L138 else L139
L139:
  $21.0 @s64 = $07.0
  $22.0 @s64 = add @s64 $19.0, $21.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L140 else L141
L141:
  $01.0 @s64 = $22.0
  $24.0 @s64 = $01.0
  ret $24.0
L140:
  stop "The sum doesn't fit into @s64"
L138:
  stop "The sum doesn't fit into @s64"
L136:
  stop "The sum doesn't fit into @s64"
L134:
  stop "The sum doesn't fit into @s64"
L132:
  stop "The sum doesn't fit into @s64"

fun[arkoi] seven($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64) @s64:
L142:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $02.0
  $10.0 @s64 = $03.0
  $11.0 @s64 = add @s64 $09.0, $10.0
  $12.0 @bool = status overflow $11.0
  if $12.0 then L144 else L145
L145:
  $13.0 @s64 = $04.0
  $14.0 @s64 = add @s64 $11.0, $13.0
  $15.0 @bool = status overflow $14.0
  if $15.0 then L146 else L147
L147:
  $16.0 @s64 = $05.0
  $17.0 @s64 = add @s64 $14.0, $16.0
  $18.0 @bool = status overflow $17.0
  if $18.0 then L148 else L149
L149:
  $19.0 @s64 = $06.0
  $20.0 @s64 = add @s64 $17.0, $19.0
  $21.0 @bool = status overflow $20.0
  if $21.0 then L150 else L151
L151:
  $22.0 @s64 = $07.0
  $23.0 @s64 = add @s64 $20.0, $22.0
  $24.0 @bool = status overflow $23.0
  if $24.0 then L152 else L153
L153:
  $25.0 @s64 = $08.0
  $26.0 @s64 = add @s64 $23.0, $25.0
  $27.0 @bool = status overflow $26.0
  if $27.0 then L154 else L155
L155:
  $01.0 @s64 = $26.0
  $28.0 @s64 = $01.0
  ret $28.0
L154:
  stop "The sum doesn't fit into @s64"
L152:
  stop "The sum doesn't fit into @s64"
L150:
  stop "The sum doesn't fit into @s64"
L148:
  stop "The sum doesn't fit into @s64"
L146:
  stop "The sum doesn't fit into @s64"
L144:
  stop "The sum doesn't fit into @s64"

fun[arkoi] eight($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L156:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $10.0 @s64 = $02.0
  $11.0 @s64 = $03.0
  $12.0 @s64 = add @s64 $10.0, $11.0
  $13.0 @bool = status overflow $12.0
  if $13.0 then L158 else L159
L159:
  $14.0 @s64 = $04.0
  $15.0 @s64 = add @s64 $12.0, $14.0
  $16.0 @bool = status overflow $15.0
  if $16.0 then L160 else L161
L161:
  $17.0 @s64 = $05.0
  $18.0 @s64 = add @s64 $15.0, $17.0
  $19.0 @bool = status overflow $18.0
  if $19.0 then L162 else L163
L163:
  $20.0 @s64 = $06.0
  $21.0 @s64 = add @s64 $18.0, $20.0
  $22.0 @bool = status overflow $21.0
  if $22.0 then L164 else L165
L165:
  $23.0 @s64 = $07.0
  $24.0 @s64 = add @s64 $21.0, $23.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L166 else L167
L167:
  $26.0 @s64 = $08.0
  $27.0 @s64 = add @s64 $24.0, $26.0
  $28.0 @bool = status overflow $27.0
  if $28.0 then L168 else L169
L169:
  $29.0 @s64 = $09.0
  $30.0 @s64 = add @s64 $27.0, $29.0
  $31.0 @bool = status overflow $30.0
  if $31.0 then L170 else L171
L171:
  $01.0 @s64 = $30.0
  $32.0 @s64 = $01.0
  ret $32.0
L170:
  stop "The sum doesn't fit into @s64"
L168:
  stop "The sum doesn't fit into @s64"
L166:
  stop "The sum doesn't fit into @s64"
L164:
  stop "The sum doesn't fit into @s64"
L162:
  stop "The sum doesn't fit into @s64"
L160:
  stop "The sum doesn't fit into @s64"
L158:
  stop "The sum doesn't fit into @s64"

fun[arkoi] nine($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64, $i.0 @s64) @s64:
L172:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $10.0 @s64 = $i.0
  $11.0 @s64 = $02.0
  $12.0 @s64 = $03.0
  $13.0 @s64 = add @s64 $11.0, $12.0
  $14.0 @bool = status overflow $13.0
  if $14.0 then L174 else L175
L175:
  $15.0 @s64 = $04.0
  $16.0 @s64 = add @s64 $13.0, $15.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L176 else L177
L177:
  $18.0 @s64 = $05.0
  $19.0 @s64 = add @s64 $16.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L178 else L179
L179:
  $21.0 @s64 = $06.0
  $22.0 @s64 = add @s64 $19.0, $21.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L180 else L181
L181:
  $24.0 @s64 = $07.0
  $25.0 @s64 = add @s64 $22.0, $24.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L182 else L183
L183:
  $27.0 @s64 = $08.0
  $28.0 @s64 = add @s64 $25.0, $27.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L184 else L185
L185:
  $30.0 @s64 = $09.0
  $31.0 @s64 = add @s64 $28.0, $30.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L186 else L187
L187:
  $33.0 @s64 = $10.0
  $34.0 @s64 = add @s64 $31.0, $33.0
  $35.0 @bool = status overflow $34.0
  if $35.0 then L188 else L189
L189:
  $01.0 @s64 = $34.0
  $36.0 @s64 = $01.0
  ret $36.0
L188:
  stop "The sum doesn't fit into @s64"
L186:
  stop "The sum doesn't fit into @s64"
L184:
  stop "The sum doesn't fit into @s64"
L182:
  stop "The sum doesn't fit into @s64"
L180:
  stop "The sum doesn't fit into @s64"
L178:
  stop "The sum doesn't fit into @s64"
L176:
  stop "The sum doesn't fit into @s64"
L174:
  stop "The sum doesn't fit into @s64"

