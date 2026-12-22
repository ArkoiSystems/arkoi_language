fun[c] main() @s32:
L0:
  $02.0 @s64 = call[arkoi] saved_0_stack_0, 0
  $04.0 @bool = neq @s64 $02.0, 21
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s64 = call[arkoi] saved_0_stack_1, 0
  $08.0 @bool = neq @s64 $06.0, 28
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s64 = call[arkoi] saved_0_stack_2, 0
  $12.0 @bool = neq @s64 $10.0, 36
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s64 = call[arkoi] saved_0_stack_3, 0
  $16.0 @bool = neq @s64 $14.0, 45
  if $16.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s64 10
  $20.0 @s64 = call[arkoi] saved_1_stack_0, 1
  $22.0 @bool = neq @s64 $20.0, 31
  if $22.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s64 10
  $26.0 @s64 = call[arkoi] saved_1_stack_1, 1
  $28.0 @bool = neq @s64 $26.0, 38
  if $28.0 then L17 else L18
L18:
  goto L19
L19:
  arg @s64 10
  $32.0 @s64 = call[arkoi] saved_1_stack_2, 1
  $34.0 @bool = neq @s64 $32.0, 46
  if $34.0 then L20 else L21
L21:
  goto L22
L22:
  arg @s64 10
  $38.0 @s64 = call[arkoi] saved_1_stack_3, 1
  $40.0 @bool = neq @s64 $38.0, 55
  if $40.0 then L23 else L24
L24:
  goto L25
L25:
  arg @s64 10
  arg @s64 20
  $46.0 @s64 = call[arkoi] saved_2_stack_0, 2
  $48.0 @bool = neq @s64 $46.0, 51
  if $48.0 then L26 else L27
L27:
  goto L28
L28:
  arg @s64 10
  arg @s64 20
  $54.0 @s64 = call[arkoi] saved_2_stack_1, 2
  $56.0 @bool = neq @s64 $54.0, 58
  if $56.0 then L29 else L30
L30:
  goto L31
L31:
  arg @s64 10
  arg @s64 20
  $62.0 @s64 = call[arkoi] saved_2_stack_2, 2
  $64.0 @bool = neq @s64 $62.0, 66
  if $64.0 then L32 else L33
L33:
  goto L34
L34:
  arg @s64 10
  arg @s64 20
  $70.0 @s64 = call[arkoi] saved_2_stack_3, 2
  $72.0 @bool = neq @s64 $70.0, 75
  if $72.0 then L35 else L36
L36:
  goto L37
L37:
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $80.0 @s64 = call[arkoi] saved_3_stack_0, 3
  $82.0 @bool = neq @s64 $80.0, 81
  if $82.0 then L38 else L39
L39:
  goto L40
L40:
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $90.0 @s64 = call[arkoi] saved_3_stack_1, 3
  $92.0 @bool = neq @s64 $90.0, 88
  if $92.0 then L41 else L42
L42:
  goto L43
L43:
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $100.0 @s64 = call[arkoi] saved_3_stack_2, 3
  $102.0 @bool = neq @s64 $100.0, 96
  if $102.0 then L44 else L45
L45:
  goto L46
L46:
  arg @s64 10
  arg @s64 20
  arg @s64 30
  $110.0 @s64 = call[arkoi] saved_3_stack_3, 3
  $112.0 @bool = neq @s64 $110.0, 105
  if $112.0 then L47 else L48
L48:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.16 @s32 = phi [ L2: $01.17, L48: $01.0, L8: $01.14, L11: $01.13, L35: $01.5, L47: $01.1, L44: $01.2, L20: $01.10, L38: $01.4, L32: $01.6, L5: $01.15, L29: $01.7, L23: $01.9, L26: $01.8, L41: $01.3, L17: $01.11, L14: $01.12 ]
  ret $01.16
L47:
  $01.1 @s32 = 16
  goto L1
L44:
  $01.2 @s32 = 15
  goto L1
L41:
  $01.3 @s32 = 14
  goto L1
L38:
  $01.4 @s32 = 13
  goto L1
L35:
  $01.5 @s32 = 12
  goto L1
L32:
  $01.6 @s32 = 11
  goto L1
L29:
  $01.7 @s32 = 10
  goto L1
L26:
  $01.8 @s32 = 9
  goto L1
L23:
  $01.9 @s32 = 8
  goto L1
L20:
  $01.10 @s32 = 7
  goto L1
L17:
  $01.11 @s32 = 6
  goto L1
L14:
  $01.12 @s32 = 5
  goto L1
L11:
  $01.13 @s32 = 4
  goto L1
L8:
  $01.14 @s32 = 3
  goto L1
L5:
  $01.15 @s32 = 2
  goto L1
L2:
  $01.17 @s32 = 1
  goto L1

fun[arkoi] saved_0_stack_0() @s64:
L50:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $14.0 @s64 = call[arkoi] six, 6
  ret $14.0

fun[arkoi] saved_0_stack_1() @s64:
L52:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $16.0 @s64 = call[arkoi] seven, 7
  ret $16.0

fun[arkoi] saved_0_stack_2() @s64:
L54:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $18.0 @s64 = call[arkoi] eight, 8
  ret $18.0

fun[arkoi] saved_0_stack_3() @s64:
L56:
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
  ret $20.0

fun[arkoi] saved_1_stack_0($a.0 @s64) @s64:
L58:
  $02.0 @s64 = $a.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $15.0 @s64 = call[arkoi] six, 6
  $17.0 @s64 = add @s64 $15.0, $02.0
  ret $17.0

fun[arkoi] saved_1_stack_1($a.0 @s64) @s64:
L60:
  $02.0 @s64 = $a.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $17.0 @s64 = call[arkoi] seven, 7
  $19.0 @s64 = add @s64 $17.0, $02.0
  ret $19.0

fun[arkoi] saved_1_stack_2($a.0 @s64) @s64:
L62:
  $02.0 @s64 = $a.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $19.0 @s64 = call[arkoi] eight, 8
  $21.0 @s64 = add @s64 $19.0, $02.0
  ret $21.0

fun[arkoi] saved_1_stack_3($a.0 @s64) @s64:
L64:
  $02.0 @s64 = $a.0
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
  $23.0 @s64 = add @s64 $21.0, $02.0
  ret $23.0

fun[arkoi] saved_2_stack_0($a.0 @s64, $b.0 @s64) @s64:
L66:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $16.0 @s64 = call[arkoi] six, 6
  $18.0 @s64 = add @s64 $16.0, $02.0
  $20.0 @s64 = add @s64 $18.0, $03.0
  ret $20.0

fun[arkoi] saved_2_stack_1($a.0 @s64, $b.0 @s64) @s64:
L68:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $18.0 @s64 = call[arkoi] seven, 7
  $20.0 @s64 = add @s64 $18.0, $02.0
  $22.0 @s64 = add @s64 $20.0, $03.0
  ret $22.0

fun[arkoi] saved_2_stack_2($a.0 @s64, $b.0 @s64) @s64:
L70:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $20.0 @s64 = call[arkoi] eight, 8
  $22.0 @s64 = add @s64 $20.0, $02.0
  $24.0 @s64 = add @s64 $22.0, $03.0
  ret $24.0

fun[arkoi] saved_2_stack_3($a.0 @s64, $b.0 @s64) @s64:
L72:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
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
  $24.0 @s64 = add @s64 $22.0, $02.0
  $26.0 @s64 = add @s64 $24.0, $03.0
  ret $26.0

fun[arkoi] saved_3_stack_0($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L74:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  $17.0 @s64 = call[arkoi] six, 6
  $19.0 @s64 = add @s64 $17.0, $02.0
  $21.0 @s64 = add @s64 $19.0, $03.0
  $23.0 @s64 = add @s64 $21.0, $04.0
  ret $23.0

fun[arkoi] saved_3_stack_1($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L76:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $19.0 @s64 = call[arkoi] seven, 7
  $21.0 @s64 = add @s64 $19.0, $02.0
  $23.0 @s64 = add @s64 $21.0, $03.0
  $25.0 @s64 = add @s64 $23.0, $04.0
  ret $25.0

fun[arkoi] saved_3_stack_2($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L78:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $21.0 @s64 = call[arkoi] eight, 8
  $23.0 @s64 = add @s64 $21.0, $02.0
  $25.0 @s64 = add @s64 $23.0, $03.0
  $27.0 @s64 = add @s64 $25.0, $04.0
  ret $27.0

fun[arkoi] saved_3_stack_3($a.0 @s64, $b.0 @s64, $c.0 @s64) @s64:
L80:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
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
  $25.0 @s64 = add @s64 $23.0, $02.0
  $27.0 @s64 = add @s64 $25.0, $03.0
  $29.0 @s64 = add @s64 $27.0, $04.0
  ret $29.0

fun[arkoi] six($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64) @s64:
L82:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $10.0 @s64 = add @s64 $02.0, $03.0
  $12.0 @s64 = add @s64 $10.0, $04.0
  $14.0 @s64 = add @s64 $12.0, $05.0
  $16.0 @s64 = add @s64 $14.0, $06.0
  $18.0 @s64 = add @s64 $16.0, $07.0
  ret $18.0

fun[arkoi] seven($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64) @s64:
L84:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $11.0 @s64 = add @s64 $02.0, $03.0
  $13.0 @s64 = add @s64 $11.0, $04.0
  $15.0 @s64 = add @s64 $13.0, $05.0
  $17.0 @s64 = add @s64 $15.0, $06.0
  $19.0 @s64 = add @s64 $17.0, $07.0
  $21.0 @s64 = add @s64 $19.0, $08.0
  ret $21.0

fun[arkoi] eight($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L86:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $12.0 @s64 = add @s64 $02.0, $03.0
  $14.0 @s64 = add @s64 $12.0, $04.0
  $16.0 @s64 = add @s64 $14.0, $05.0
  $18.0 @s64 = add @s64 $16.0, $06.0
  $20.0 @s64 = add @s64 $18.0, $07.0
  $22.0 @s64 = add @s64 $20.0, $08.0
  $24.0 @s64 = add @s64 $22.0, $09.0
  ret $24.0

fun[arkoi] nine($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64, $i.0 @s64) @s64:
L88:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $10.0 @s64 = $i.0
  $13.0 @s64 = add @s64 $02.0, $03.0
  $15.0 @s64 = add @s64 $13.0, $04.0
  $17.0 @s64 = add @s64 $15.0, $05.0
  $19.0 @s64 = add @s64 $17.0, $06.0
  $21.0 @s64 = add @s64 $19.0, $07.0
  $23.0 @s64 = add @s64 $21.0, $08.0
  $25.0 @s64 = add @s64 $23.0, $09.0
  $27.0 @s64 = add @s64 $25.0, $10.0
  ret $27.0

