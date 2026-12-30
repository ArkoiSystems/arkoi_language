fun[c] main() @s32:
L0:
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
  $16.0 @s64 = call[arkoi] seven_integers, 7
  $17.0 @s64 = 7
  $18.0 @bool = neq @s64 $16.0, 7
  if $18.0 then L2 else L3
L3:
  goto L4
L4:
  $20.0 @s32 = 1
  $21.0 @s32 = 2
  $22.0 @s32 = 3
  $23.0 @s32 = 4
  $24.0 @s32 = 5
  $25.0 @s32 = 6
  $26.0 @s32 = 70
  $27.0 @s32 = 8
  arg @s32 1
  arg @s32 2
  arg @s32 3
  arg @s32 4
  arg @s32 5
  arg @s32 6
  arg @s32 70
  arg @s32 8
  $36.0 @s32 = call[arkoi] eight_integers, 8
  $37.0 @s32 = 62
  $38.0 @bool = neq @s32 $36.0, 62
  if $38.0 then L5 else L6
L6:
  goto L7
L7:
  $40.0 @f64 = 1
  $41.0 @f64 = 2
  $42.0 @f64 = 3
  $43.0 @f64 = 4
  $44.0 @f64 = 5
  $45.0 @f64 = 6
  $46.0 @f64 = 7
  $47.0 @f64 = 8
  $48.0 @f64 = 9.5
  arg @f64 1
  arg @f64 2
  arg @f64 3
  arg @f64 4
  arg @f64 5
  arg @f64 6
  arg @f64 7
  arg @f64 8
  arg @f64 9.5
  $58.0 @f64 = call[arkoi] nine_floats, 9
  $59.0 @f64 = 10.5
  $60.0 @bool = neq @f64 $58.0, 10.5
  if $60.0 then L8 else L9
L9:
  goto L10
L10:
  $62.0 @s64 = 1
  $63.0 @f64 = 1.5
  $64.0 @s64 = 2
  $65.0 @f64 = 2.5
  $66.0 @s64 = 3
  $67.0 @f64 = 3.5
  $68.0 @s64 = 4
  $69.0 @f64 = 4.5
  $70.0 @s64 = 5
  $71.0 @f64 = 5.5
  $72.0 @s64 = 6
  $73.0 @f64 = 6.5
  $74.0 @s64 = 70
  $75.0 @f64 = 7.5
  $76.0 @s64 = 8
  $77.0 @f64 = 8.5
  $78.0 @f64 = 90.5
  arg @s64 1
  arg @f64 1.5
  arg @s64 2
  arg @f64 2.5
  arg @s64 3
  arg @f64 3.5
  arg @s64 4
  arg @f64 4.5
  arg @s64 5
  arg @f64 5.5
  arg @s64 6
  arg @f64 6.5
  arg @s64 70
  arg @f64 7.5
  arg @s64 8
  arg @f64 8.5
  arg @f64 90.5
  $96.0 @f64 = call[arkoi] mixed, 17
  $97.0 @f64 = 252.5
  $98.0 @bool = neq @f64 $96.0, 252.5
  if $98.0 then L11 else L12
L12:
  goto L13
L13:
  $100.0 @s32 = 1
  $101.0 @s32 = 2
  $102.0 @s32 = 3
  $103.0 @s32 = 4
  $104.0 @s32 = 5
  $105.0 @s32 = 6
  $106.0 @s8 = -7
  $107.0 @u16 = 300
  $108.0 @bool = 1
  $109.0 @s32 = -70000
  arg @s32 1
  arg @s32 2
  arg @s32 3
  arg @s32 4
  arg @s32 5
  arg @s32 6
  arg @s32 -7
  arg @u32 300
  arg @bool 1
  arg @s32 -70000
  $120.0 @s32 = call[arkoi] small_types, 10
  $121.0 @s32 = -69707
  $122.0 @bool = neq @s32 $120.0, -69707
  if $122.0 then L14 else L15
L15:
  goto L16
L16:
  $124.0 @f32 = 1
  $125.0 @f32 = 2
  $126.0 @f32 = 3
  $127.0 @f32 = 4
  $128.0 @f32 = 5
  $129.0 @f32 = 6
  $130.0 @f32 = 7
  $131.0 @f32 = 8
  $132.0 @f32 = 9.5
  $133.0 @f32 = 0.5
  arg @f32 1
  arg @f32 2
  arg @f32 3
  arg @f32 4
  arg @f32 5
  arg @f32 6
  arg @f32 7
  arg @f32 8
  arg @f32 9.5
  arg @f32 0.5
  $144.0 @f32 = call[arkoi] single_precision, 10
  $145.0 @f32 = 9
  $146.0 @bool = neq @f32 $144.0, 9
  if $146.0 then L17 else L18
L18:
  goto L19
L19:
  $148.0 @u64 = 1
  $149.0 @u64 = 2
  $150.0 @u64 = 3
  $151.0 @u64 = 4
  $152.0 @u64 = 5
  $153.0 @u64 = 6
  $154.0 @u64 = 9223372036854775807
  arg @u64 1
  arg @u64 2
  arg @u64 3
  arg @u64 4
  arg @u64 5
  arg @u64 6
  arg @u64 9223372036854775807
  $162.0 @u64 = call[arkoi] wide_constant, 7
  $163.0 @u64 = 9223372036854775807
  $164.0 @bool = neq @u64 $162.0, 9223372036854775807
  if $164.0 then L20 else L21
L21:
  goto L22
L22:
  $166.0 @s64 = 1
  $167.0 @s64 = 2
  $168.0 @s64 = 3
  $169.0 @s64 = 4
  $170.0 @s64 = 5
  $171.0 @s64 = 6
  $172.0 @s64 = 7
  $173.0 @s64 = 8
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $182.0 @s64 = call[arkoi] unused, 8
  $183.0 @s64 = 1
  $184.0 @bool = neq @s64 $182.0, 1
  if $184.0 then L23 else L24
L24:
  goto L25
L25:
  $186.0 @s64 = 5
  arg @s64 5
  $188.0 @s64 = call[arkoi] nested, 1
  $189.0 @s64 = 47
  $190.0 @bool = neq @s64 $188.0, 47
  if $190.0 then L26 else L27
L27:
  goto L28
L28:
  $192.0 @s64 = 1
  $193.0 @s64 = 2
  $194.0 @s64 = 3
  $195.0 @s64 = 4
  $196.0 @s64 = 5
  $197.0 @s64 = 6
  $198.0 @s64 = 7
  $199.0 @s64 = 8
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $208.0 @s64 = call[arkoi] reversed, 8
  $209.0 @s64 = 87654321
  $210.0 @bool = neq @s64 $208.0, 87654321
  if $210.0 then L29 else L30
L30:
  goto L31
L31:
  $212.0 @s64 = 5
  $213.0 @s64 = 0
  $214.0 @s64 = 0
  $215.0 @s64 = 0
  $216.0 @s64 = 0
  $217.0 @s64 = 0
  $218.0 @s64 = 1
  $219.0 @s64 = 10
  arg @s64 5
  arg @s64 0
  arg @s64 0
  arg @s64 0
  arg @s64 0
  arg @s64 0
  arg @s64 1
  arg @s64 10
  $228.0 @s64 = call[arkoi] countdown, 8
  $229.0 @s64 = 60
  $230.0 @bool = neq @s64 $228.0, 60
  if $230.0 then L32 else L33
L33:
  goto L34
L34:
  $232.0 @s64 = 1
  $233.0 @s64 = 2
  $234.0 @s64 = 3
  $235.0 @s64 = 4
  $236.0 @s64 = 5
  $237.0 @s64 = 6
  $238.0 @s64 = 100
  $239.0 @s64 = 200
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 100
  arg @s64 200
  $248.0 @s64 = call[arkoi] across_calls, 8
  $249.0 @s64 = 307
  $250.0 @bool = neq @s64 $248.0, 307
  if $250.0 then L35 else L36
L36:
  goto L37
L37:
  $252.0 @s64 = 1
  $253.0 @s64 = 2
  $254.0 @s64 = 3
  $255.0 @s64 = 4
  $256.0 @s64 = 5
  $257.0 @s64 = 6
  $258.0 @s64 = 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $266.0 @s64 = call[arkoi] overwritten, 7
  $267.0 @s64 = 21
  $268.0 @bool = neq @s64 $266.0, 21
  if $268.0 then L38 else L39
L39:
  $270.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.13 @s32 = phi [ L39: $01.0, L2: $01.14, L32: $01.3, L23: $01.6, L29: $01.4, L5: $01.12, L38: $01.1, L35: $01.2, L26: $01.5, L20: $01.7, L17: $01.8, L11: $01.10, L14: $01.9, L8: $01.11 ]
  $271.0 @s32 = $01.13
  ret $271.0
L38:
  $269.0 @s32 = 13
  $01.1 @s32 = 13
  goto L1
L35:
  $251.0 @s32 = 12
  $01.2 @s32 = 12
  goto L1
L32:
  $231.0 @s32 = 11
  $01.3 @s32 = 11
  goto L1
L29:
  $211.0 @s32 = 10
  $01.4 @s32 = 10
  goto L1
L26:
  $191.0 @s32 = 9
  $01.5 @s32 = 9
  goto L1
L23:
  $185.0 @s32 = 8
  $01.6 @s32 = 8
  goto L1
L20:
  $165.0 @s32 = 7
  $01.7 @s32 = 7
  goto L1
L17:
  $147.0 @s32 = 6
  $01.8 @s32 = 6
  goto L1
L14:
  $123.0 @s32 = 5
  $01.9 @s32 = 5
  goto L1
L11:
  $99.0 @s32 = 4
  $01.10 @s32 = 4
  goto L1
L8:
  $61.0 @s32 = 3
  $01.11 @s32 = 3
  goto L1
L5:
  $39.0 @s32 = 2
  $01.12 @s32 = 2
  goto L1
L2:
  $19.0 @s32 = 1
  $01.14 @s32 = 1
  goto L1

fun[arkoi] seven_integers($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64) @s64:
L41:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $08.0
  $01.0 @s64 = $09.0
  $10.0 @s64 = $01.0
  ret $10.0

fun[arkoi] eight_integers($a.0 @s32, $b.0 @s32, $c.0 @s32, $d.0 @s32, $e.0 @s32, $f.0 @s32, $g.0 @s32, $h.0 @s32) @s32:
L43:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $c.0
  $05.0 @s32 = $d.0
  $06.0 @s32 = $e.0
  $07.0 @s32 = $f.0
  $08.0 @s32 = $g.0
  $09.0 @s32 = $h.0
  $10.0 @s32 = $08.0
  $11.0 @s32 = $09.0
  $12.0 @s32 = sub @s32 $10.0, $11.0
  $13.0 @bool = status overflow $12.0
  if $13.0 then L45 else L46
L46:
  $01.0 @s32 = $12.0
  $14.0 @s32 = $01.0
  ret $14.0
L45:
  stop "The difference doesn't fit into @s32"

fun[arkoi] nine_floats($a.0 @f64, $b.0 @f64, $c.0 @f64, $d.0 @f64, $e.0 @f64, $f.0 @f64, $g.0 @f64, $h.0 @f64, $i.0 @f64) @f64:
L47:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @f64 = $c.0
  $05.0 @f64 = $d.0
  $06.0 @f64 = $e.0
  $07.0 @f64 = $f.0
  $08.0 @f64 = $g.0
  $09.0 @f64 = $h.0
  $10.0 @f64 = $i.0
  $11.0 @f64 = $02.0
  $12.0 @f64 = $10.0
  $13.0 @f64 = add @f64 $11.0, $12.0
  $01.0 @f64 = $13.0
  $14.0 @f64 = $01.0
  ret $14.0

fun[arkoi] mixed($a.0 @s64, $b.0 @f64, $c.0 @s64, $d.0 @f64, $e.0 @s64, $f.0 @f64, $g.0 @s64, $h.0 @f64, $i.0 @s64, $j.0 @f64, $k.0 @s64, $l.0 @f64, $m.0 @s64, $n.0 @f64, $o.0 @s64, $p.0 @f64, $q.0 @f64) @f64:
L49:
  $02.0 @s64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @f64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @f64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @f64 = $h.0
  $10.0 @s64 = $i.0
  $11.0 @f64 = $j.0
  $12.0 @s64 = $k.0
  $13.0 @f64 = $l.0
  $14.0 @s64 = $m.0
  $15.0 @f64 = $n.0
  $16.0 @s64 = $o.0
  $17.0 @f64 = $p.0
  $18.0 @f64 = $q.0
  $20.0 @s64 = $02.0
  $21.0 @s64 = $04.0
  $22.0 @s64 = add @s64 $20.0, $21.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L51 else L52
L52:
  $24.0 @s64 = $06.0
  $25.0 @s64 = add @s64 $22.0, $24.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L53 else L54
L54:
  $27.0 @s64 = $08.0
  $28.0 @s64 = add @s64 $25.0, $27.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L55 else L56
L56:
  $30.0 @s64 = $10.0
  $31.0 @s64 = add @s64 $28.0, $30.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L57 else L58
L58:
  $33.0 @s64 = $12.0
  $34.0 @s64 = add @s64 $31.0, $33.0
  $35.0 @bool = status overflow $34.0
  if $35.0 then L59 else L60
L60:
  $36.0 @s64 = $14.0
  $37.0 @s64 = 1
  $38.0 @s64 = mul @s64 $36.0, 1
  $39.0 @bool = status overflow $38.0
  if $39.0 then L61 else L62
L62:
  $40.0 @s64 = add @s64 $34.0, $38.0
  $41.0 @bool = status overflow $40.0
  if $41.0 then L63 else L64
L64:
  $42.0 @s64 = $16.0
  $43.0 @s64 = add @s64 $40.0, $42.0
  $44.0 @bool = status overflow $43.0
  if $44.0 then L65 else L66
L66:
  $19.0 @s64 = $43.0
  $46.0 @f64 = $03.0
  $47.0 @f64 = $05.0
  $48.0 @f64 = add @f64 $46.0, $47.0
  $49.0 @f64 = $07.0
  $50.0 @f64 = add @f64 $48.0, $49.0
  $51.0 @f64 = $09.0
  $52.0 @f64 = add @f64 $50.0, $51.0
  $53.0 @f64 = $11.0
  $54.0 @f64 = add @f64 $52.0, $53.0
  $55.0 @f64 = $13.0
  $56.0 @f64 = add @f64 $54.0, $55.0
  $57.0 @f64 = $15.0
  $58.0 @f64 = add @f64 $56.0, $57.0
  $59.0 @f64 = $17.0
  $60.0 @f64 = add @f64 $58.0, $59.0
  $45.0 @f64 = $60.0
  $61.0 @s64 = $19.0
  $62.0 @s64 = 99
  $63.0 @bool = neq @s64 $61.0, 99
  if $63.0 then L67 else L68
L68:
  $65.0 @f64 = $45.0
  $66.0 @f64 = $18.0
  $67.0 @f64 = add @f64 $65.0, $66.0
  $68.0 @f64 = 99
  $69.0 @f64 = add @f64 $67.0, 99
  $70.0 @f64 = 23
  $71.0 @f64 = add @f64 $69.0, 23
  $01.0 @f64 = $71.0
  goto L50
L50:
  $01.1 @f64 = phi [ L68: $01.0, L67: $01.2 ]
  $72.0 @f64 = $01.1
  ret $72.0
L67:
  $64.0 @f64 = 0
  $01.2 @f64 = 0
  goto L50
L65:
  stop "The sum doesn't fit into @s64"
L63:
  stop "The sum doesn't fit into @s64"
L61:
  stop "The product doesn't fit into @s64"
L59:
  stop "The sum doesn't fit into @s64"
L57:
  stop "The sum doesn't fit into @s64"
L55:
  stop "The sum doesn't fit into @s64"
L53:
  stop "The sum doesn't fit into @s64"
L51:
  stop "The sum doesn't fit into @s64"

fun[arkoi] small_types($a.0 @s32, $b.0 @s32, $c.0 @s32, $d.0 @s32, $e.0 @s32, $f.0 @s32, $g.0 @s8, $h.0 @u16, $i.0 @bool, $j.0 @s32) @s32:
L70:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $c.0
  $05.0 @s32 = $d.0
  $06.0 @s32 = $e.0
  $07.0 @s32 = $f.0
  $08.0 @s8 = $g.0
  $09.0 @u16 = $h.0
  $10.0 @bool = $i.0
  $11.0 @s32 = $j.0
  $13.0 @s8 = $08.0
  $14.0 @s32 = cast @s8 $13.0
  $12.0 @s32 = $14.0
  $16.0 @u16 = $09.0
  $17.0 @s32 = cast @u16 $16.0
  $15.0 @s32 = $17.0
  $18.0 @bool = $10.0
  if $18.0 then L72 else L73
L73:
  $26.0 @s32 = 0
  $01.0 @s32 = 0
  goto L71
L71:
  $01.1 @s32 = phi [ L73: $01.0, L78: $01.2 ]
  $27.0 @s32 = $01.1
  ret $27.0
L72:
  $19.0 @s32 = $12.0
  $20.0 @s32 = $15.0
  $21.0 @s32 = add @s32 $19.0, $20.0
  $22.0 @bool = status overflow $21.0
  if $22.0 then L75 else L76
L76:
  $23.0 @s32 = $11.0
  $24.0 @s32 = add @s32 $21.0, $23.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L77 else L78
L78:
  $01.2 @s32 = $24.0
  goto L71
L77:
  stop "The sum doesn't fit into @s32"
L75:
  stop "The sum doesn't fit into @s32"

fun[arkoi] single_precision($a.0 @f32, $b.0 @f32, $c.0 @f32, $d.0 @f32, $e.0 @f32, $f.0 @f32, $g.0 @f32, $h.0 @f32, $i.0 @f32, $j.0 @f32) @f32:
L79:
  $02.0 @f32 = $a.0
  $03.0 @f32 = $b.0
  $04.0 @f32 = $c.0
  $05.0 @f32 = $d.0
  $06.0 @f32 = $e.0
  $07.0 @f32 = $f.0
  $08.0 @f32 = $g.0
  $09.0 @f32 = $h.0
  $10.0 @f32 = $i.0
  $11.0 @f32 = $j.0
  $12.0 @f32 = $10.0
  $13.0 @f32 = $11.0
  $14.0 @f32 = sub @f32 $12.0, $13.0
  $01.0 @f32 = $14.0
  $15.0 @f32 = $01.0
  ret $15.0

fun[arkoi] wide_constant($a.0 @u64, $b.0 @u64, $c.0 @u64, $d.0 @u64, $e.0 @u64, $f.0 @u64, $g.0 @u64) @u64:
L81:
  $02.0 @u64 = $a.0
  $03.0 @u64 = $b.0
  $04.0 @u64 = $c.0
  $05.0 @u64 = $d.0
  $06.0 @u64 = $e.0
  $07.0 @u64 = $f.0
  $08.0 @u64 = $g.0
  $09.0 @u64 = $08.0
  $01.0 @u64 = $09.0
  $10.0 @u64 = $01.0
  ret $10.0

fun[arkoi] unused($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L83:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $10.0 @s64 = $02.0
  $01.0 @s64 = $10.0
  $11.0 @s64 = $01.0
  ret $11.0

fun[arkoi] nested($a.0 @s64) @s64:
L85:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $02.0
  $04.0 @s64 = 1
  $05.0 @s64 = 2
  $06.0 @s64 = 3
  $07.0 @s64 = 4
  $08.0 @s64 = 5
  $09.0 @s64 = 6
  $10.0 @s64 = 1
  $11.0 @s64 = 2
  $12.0 @s64 = 3
  $13.0 @s64 = 4
  $14.0 @s64 = 5
  $15.0 @s64 = 6
  $16.0 @s64 = $02.0
  $17.0 @s64 = 37
  $18.0 @s64 = add @s64 $16.0, 37
  $19.0 @bool = status overflow $18.0
  if $19.0 then L87 else L88
L88:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 $18.0
  $27.0 @s64 = call[arkoi] seven_integers, 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 $27.0
  $35.0 @s64 = call[arkoi] seven_integers, 7
  $36.0 @s64 = add @s64 $03.0, $35.0
  $37.0 @bool = status overflow $36.0
  if $37.0 then L89 else L90
L90:
  $01.0 @s64 = $36.0
  $38.0 @s64 = $01.0
  ret $38.0
L89:
  stop "The sum doesn't fit into @s64"
L87:
  stop "The sum doesn't fit into @s64"

fun[arkoi] reversed($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L91:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $10.0 @s64 = $09.0
  $11.0 @s64 = $08.0
  $12.0 @s64 = $07.0
  $13.0 @s64 = $06.0
  $14.0 @s64 = $05.0
  $15.0 @s64 = $04.0
  $16.0 @s64 = $03.0
  $17.0 @s64 = $02.0
  arg @s64 $10.0
  arg @s64 $11.0
  arg @s64 $12.0
  arg @s64 $13.0
  arg @s64 $14.0
  arg @s64 $15.0
  arg @s64 $16.0
  arg @s64 $17.0
  $26.0 @s64 = call[arkoi] in_order, 8
  $01.0 @s64 = $26.0
  $27.0 @s64 = $01.0
  ret $27.0

fun[arkoi] in_order($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L93:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $10.0 @s64 = $02.0
  $11.0 @s64 = 10000000
  $12.0 @s64 = mul @s64 $10.0, 10000000
  $13.0 @bool = status overflow $12.0
  if $13.0 then L95 else L96
L96:
  $14.0 @s64 = $03.0
  $15.0 @s64 = 1000000
  $16.0 @s64 = mul @s64 $14.0, 1000000
  $17.0 @bool = status overflow $16.0
  if $17.0 then L97 else L98
L98:
  $18.0 @s64 = add @s64 $12.0, $16.0
  $19.0 @bool = status overflow $18.0
  if $19.0 then L99 else L100
L100:
  $20.0 @s64 = $04.0
  $21.0 @s64 = 100000
  $22.0 @s64 = mul @s64 $20.0, 100000
  $23.0 @bool = status overflow $22.0
  if $23.0 then L101 else L102
L102:
  $24.0 @s64 = add @s64 $18.0, $22.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L103 else L104
L104:
  $26.0 @s64 = $05.0
  $27.0 @s64 = 10000
  $28.0 @s64 = mul @s64 $26.0, 10000
  $29.0 @bool = status overflow $28.0
  if $29.0 then L105 else L106
L106:
  $30.0 @s64 = add @s64 $24.0, $28.0
  $31.0 @bool = status overflow $30.0
  if $31.0 then L107 else L108
L108:
  $32.0 @s64 = $06.0
  $33.0 @s64 = 1000
  $34.0 @s64 = mul @s64 $32.0, 1000
  $35.0 @bool = status overflow $34.0
  if $35.0 then L109 else L110
L110:
  $36.0 @s64 = add @s64 $30.0, $34.0
  $37.0 @bool = status overflow $36.0
  if $37.0 then L111 else L112
L112:
  $38.0 @s64 = $07.0
  $39.0 @s64 = 100
  $40.0 @s64 = mul @s64 $38.0, 100
  $41.0 @bool = status overflow $40.0
  if $41.0 then L113 else L114
L114:
  $42.0 @s64 = add @s64 $36.0, $40.0
  $43.0 @bool = status overflow $42.0
  if $43.0 then L115 else L116
L116:
  $44.0 @s64 = $08.0
  $45.0 @s64 = 10
  $46.0 @s64 = mul @s64 $44.0, 10
  $47.0 @bool = status overflow $46.0
  if $47.0 then L117 else L118
L118:
  $48.0 @s64 = add @s64 $42.0, $46.0
  $49.0 @bool = status overflow $48.0
  if $49.0 then L119 else L120
L120:
  $50.0 @s64 = $09.0
  $51.0 @s64 = add @s64 $48.0, $50.0
  $52.0 @bool = status overflow $51.0
  if $52.0 then L121 else L122
L122:
  $01.0 @s64 = $51.0
  $53.0 @s64 = $01.0
  ret $53.0
L121:
  stop "The sum doesn't fit into @s64"
L119:
  stop "The sum doesn't fit into @s64"
L117:
  stop "The product doesn't fit into @s64"
L115:
  stop "The sum doesn't fit into @s64"
L113:
  stop "The product doesn't fit into @s64"
L111:
  stop "The sum doesn't fit into @s64"
L109:
  stop "The product doesn't fit into @s64"
L107:
  stop "The sum doesn't fit into @s64"
L105:
  stop "The product doesn't fit into @s64"
L103:
  stop "The sum doesn't fit into @s64"
L101:
  stop "The product doesn't fit into @s64"
L99:
  stop "The sum doesn't fit into @s64"
L97:
  stop "The product doesn't fit into @s64"
L95:
  stop "The product doesn't fit into @s64"

fun[arkoi] countdown($n.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $step.0 @s64, $sum.0 @s64) @s64:
L123:
  $02.0 @s64 = $n.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $step.0
  $09.0 @s64 = $sum.0
  $10.0 @s64 = $02.0
  $11.0 @s64 = 0
  $12.0 @bool = equ @s64 $10.0, 0
  if $12.0 then L125 else L126
L126:
  goto L127
L127:
  $14.0 @s64 = $02.0
  $15.0 @s64 = $08.0
  $16.0 @s64 = sub @s64 $14.0, $15.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L128 else L129
L129:
  $18.0 @s64 = $03.0
  $19.0 @s64 = $04.0
  $20.0 @s64 = $05.0
  $21.0 @s64 = $06.0
  $22.0 @s64 = $07.0
  $23.0 @s64 = $08.0
  $24.0 @s64 = $09.0
  $25.0 @s64 = 10
  $26.0 @s64 = add @s64 $24.0, 10
  $27.0 @bool = status overflow $26.0
  if $27.0 then L130 else L131
L131:
  arg @s64 $16.0
  arg @s64 $18.0
  arg @s64 $19.0
  arg @s64 $20.0
  arg @s64 $21.0
  arg @s64 $22.0
  arg @s64 $23.0
  arg @s64 $26.0
  $36.0 @s64 = call[arkoi] countdown, 8
  $01.0 @s64 = $36.0
  goto L124
L124:
  $01.1 @s64 = phi [ L125: $01.2, L131: $01.0 ]
  $37.0 @s64 = $01.1
  ret $37.0
L130:
  stop "The sum doesn't fit into @s64"
L128:
  stop "The difference doesn't fit into @s64"
L125:
  $13.0 @s64 = $09.0
  $01.2 @s64 = $13.0
  goto L124

fun[arkoi] across_calls($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L132:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $11.0 @s64 = $02.0
  $12.0 @s64 = $03.0
  $13.0 @s64 = $04.0
  $14.0 @s64 = $05.0
  $15.0 @s64 = $06.0
  $16.0 @s64 = $07.0
  $17.0 @s64 = 7
  arg @s64 $11.0
  arg @s64 $12.0
  arg @s64 $13.0
  arg @s64 $14.0
  arg @s64 $15.0
  arg @s64 $16.0
  arg @s64 7
  $25.0 @s64 = call[arkoi] seven_integers, 7
  $10.0 @s64 = $25.0
  $26.0 @s64 = $10.0
  $27.0 @s64 = $08.0
  $28.0 @s64 = add @s64 $26.0, $27.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L134 else L135
L135:
  $30.0 @s64 = $09.0
  $31.0 @s64 = add @s64 $28.0, $30.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L136 else L137
L137:
  $01.0 @s64 = $31.0
  $33.0 @s64 = $01.0
  ret $33.0
L136:
  stop "The sum doesn't fit into @s64"
L134:
  stop "The sum doesn't fit into @s64"

fun[arkoi] overwritten($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64) @s64:
L138:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $10.0 @s64 = $08.0
  $09.0 @s64 = $10.0
  $11.0 @s64 = $09.0
  $12.0 @s64 = 2
  $13.0 @s64 = mul @s64 $11.0, 2
  $14.0 @bool = status overflow $13.0
  if $14.0 then L140 else L141
L141:
  $09.1 @s64 = $13.0
  $15.0 @s64 = $09.1
  $16.0 @s64 = $02.0
  $17.0 @s64 = $03.0
  $18.0 @s64 = $04.0
  $19.0 @s64 = $05.0
  $20.0 @s64 = $06.0
  $21.0 @s64 = $07.0
  $22.0 @s64 = 7
  arg @s64 $16.0
  arg @s64 $17.0
  arg @s64 $18.0
  arg @s64 $19.0
  arg @s64 $20.0
  arg @s64 $21.0
  arg @s64 7
  $30.0 @s64 = call[arkoi] seven_integers, 7
  $31.0 @s64 = add @s64 $15.0, $30.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L142 else L143
L143:
  $01.0 @s64 = $31.0
  $33.0 @s64 = $01.0
  ret $33.0
L142:
  stop "The sum doesn't fit into @s64"
L140:
  stop "The product doesn't fit into @s64"

