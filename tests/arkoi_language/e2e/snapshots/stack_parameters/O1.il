fun[c] main() @s32:
L0:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $16.0 @s64 = call[arkoi] seven_integers, 7
  $18.0 @bool = neq @s64 $16.0, 7
  if $18.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 1
  arg @s32 2
  arg @s32 3
  arg @s32 4
  arg @s32 5
  arg @s32 6
  arg @s32 70
  arg @s32 8
  $36.0 @s32 = call[arkoi] eight_integers, 8
  $38.0 @bool = neq @s32 $36.0, 62
  if $38.0 then L5 else L6
L6:
  goto L7
L7:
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
  $60.0 @bool = neq @f64 $58.0, 10.5
  if $60.0 then L8 else L9
L9:
  goto L10
L10:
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
  $98.0 @bool = neq @f64 $96.0, 252.5
  if $98.0 then L11 else L12
L12:
  goto L13
L13:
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
  $122.0 @bool = neq @s32 $120.0, -69707
  if $122.0 then L14 else L15
L15:
  goto L16
L16:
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
  $146.0 @bool = neq @f32 $144.0, 9
  if $146.0 then L17 else L18
L18:
  goto L19
L19:
  arg @u64 1
  arg @u64 2
  arg @u64 3
  arg @u64 4
  arg @u64 5
  arg @u64 6
  arg @u64 9223372036854775807
  $162.0 @u64 = call[arkoi] wide_constant, 7
  $164.0 @bool = neq @u64 $162.0, 9223372036854775807
  if $164.0 then L20 else L21
L21:
  goto L22
L22:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $182.0 @s64 = call[arkoi] unused, 8
  $184.0 @bool = neq @s64 $182.0, 1
  if $184.0 then L23 else L24
L24:
  goto L25
L25:
  arg @s64 5
  $188.0 @s64 = call[arkoi] nested, 1
  $190.0 @bool = neq @s64 $188.0, 47
  if $190.0 then L26 else L27
L27:
  goto L28
L28:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  arg @s64 8
  $208.0 @s64 = call[arkoi] reversed, 8
  $210.0 @bool = neq @s64 $208.0, 87654321
  if $210.0 then L29 else L30
L30:
  goto L31
L31:
  arg @s64 5
  arg @s64 0
  arg @s64 0
  arg @s64 0
  arg @s64 0
  arg @s64 0
  arg @s64 1
  arg @s64 10
  $228.0 @s64 = call[arkoi] countdown, 8
  $230.0 @bool = neq @s64 $228.0, 60
  if $230.0 then L32 else L33
L33:
  goto L34
L34:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 100
  arg @s64 200
  $248.0 @s64 = call[arkoi] across_calls, 8
  $250.0 @bool = neq @s64 $248.0, 307
  if $250.0 then L35 else L36
L36:
  goto L37
L37:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 7
  $266.0 @s64 = call[arkoi] overwritten, 7
  $268.0 @bool = neq @s64 $266.0, 21
  if $268.0 then L38 else L39
L39:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.13 @s32 = phi [ L39: $01.0, L2: $01.14, L32: $01.3, L23: $01.6, L29: $01.4, L5: $01.12, L38: $01.1, L35: $01.2, L26: $01.5, L20: $01.7, L17: $01.8, L11: $01.10, L14: $01.9, L8: $01.11 ]
  ret $01.13
L38:
  $01.1 @s32 = 13
  goto L1
L35:
  $01.2 @s32 = 12
  goto L1
L32:
  $01.3 @s32 = 11
  goto L1
L29:
  $01.4 @s32 = 10
  goto L1
L26:
  $01.5 @s32 = 9
  goto L1
L23:
  $01.6 @s32 = 8
  goto L1
L20:
  $01.7 @s32 = 7
  goto L1
L17:
  $01.8 @s32 = 6
  goto L1
L14:
  $01.9 @s32 = 5
  goto L1
L11:
  $01.10 @s32 = 4
  goto L1
L8:
  $01.11 @s32 = 3
  goto L1
L5:
  $01.12 @s32 = 2
  goto L1
L2:
  $01.14 @s32 = 1
  goto L1

fun[arkoi] seven_integers($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64) @s64:
L41:
  $08.0 @s64 = $g.0
  ret $08.0

fun[arkoi] eight_integers($a.0 @s32, $b.0 @s32, $c.0 @s32, $d.0 @s32, $e.0 @s32, $f.0 @s32, $g.0 @s32, $h.0 @s32) @s32:
L43:
  $08.0 @s32 = $g.0
  $09.0 @s32 = $h.0
  $12.0 @s32 = sub @s32 $08.0, $09.0
  $13.0 @bool = status overflow $12.0
  if $13.0 then L45 else L46
L46:
  ret $12.0
L45:
  stop "The difference doesn't fit into @s32"

fun[arkoi] nine_floats($a.0 @f64, $b.0 @f64, $c.0 @f64, $d.0 @f64, $e.0 @f64, $f.0 @f64, $g.0 @f64, $h.0 @f64, $i.0 @f64) @f64:
L47:
  $02.0 @f64 = $a.0
  $10.0 @f64 = $i.0
  $13.0 @f64 = add @f64 $02.0, $10.0
  ret $13.0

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
  $22.0 @s64 = add @s64 $02.0, $04.0
  $23.0 @bool = status overflow $22.0
  if $23.0 then L51 else L52
L52:
  $25.0 @s64 = add @s64 $22.0, $06.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L53 else L54
L54:
  $28.0 @s64 = add @s64 $25.0, $08.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L55 else L56
L56:
  $31.0 @s64 = add @s64 $28.0, $10.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L57 else L58
L58:
  $34.0 @s64 = add @s64 $31.0, $12.0
  $35.0 @bool = status overflow $34.0
  if $35.0 then L59 else L60
L60:
  $38.0 @s64 = mul @s64 $14.0, 1
  $39.0 @bool = status overflow $38.0
  if $39.0 then L61 else L62
L62:
  $40.0 @s64 = add @s64 $34.0, $38.0
  $41.0 @bool = status overflow $40.0
  if $41.0 then L63 else L64
L64:
  $43.0 @s64 = add @s64 $40.0, $16.0
  $44.0 @bool = status overflow $43.0
  if $44.0 then L65 else L66
L66:
  $48.0 @f64 = add @f64 $03.0, $05.0
  $50.0 @f64 = add @f64 $48.0, $07.0
  $52.0 @f64 = add @f64 $50.0, $09.0
  $54.0 @f64 = add @f64 $52.0, $11.0
  $56.0 @f64 = add @f64 $54.0, $13.0
  $58.0 @f64 = add @f64 $56.0, $15.0
  $60.0 @f64 = add @f64 $58.0, $17.0
  $63.0 @bool = neq @s64 $43.0, 99
  if $63.0 then L67 else L68
L68:
  $67.0 @f64 = add @f64 $60.0, $18.0
  $69.0 @f64 = add @f64 $67.0, 99
  $71.0 @f64 = add @f64 $69.0, 23
  goto L50
L50:
  $01.1 @f64 = phi [ L68: $71.0, L67: $01.2 ]
  ret $01.1
L67:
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
  $08.0 @s8 = $g.0
  $09.0 @u16 = $h.0
  $10.0 @bool = $i.0
  $11.0 @s32 = $j.0
  $14.0 @s32 = cast @s8 $08.0
  $17.0 @s32 = cast @u16 $09.0
  if $10.0 then L72 else L73
L73:
  $01.0 @s32 = 0
  goto L71
L71:
  $01.1 @s32 = phi [ L73: $01.0, L78: $01.2 ]
  ret $01.1
L72:
  $21.0 @s32 = add @s32 $14.0, $17.0
  $22.0 @bool = status overflow $21.0
  if $22.0 then L75 else L76
L76:
  $24.0 @s32 = add @s32 $21.0, $11.0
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
  $10.0 @f32 = $i.0
  $11.0 @f32 = $j.0
  $14.0 @f32 = sub @f32 $10.0, $11.0
  ret $14.0

fun[arkoi] wide_constant($a.0 @u64, $b.0 @u64, $c.0 @u64, $d.0 @u64, $e.0 @u64, $f.0 @u64, $g.0 @u64) @u64:
L81:
  $08.0 @u64 = $g.0
  ret $08.0

fun[arkoi] unused($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L83:
  $02.0 @s64 = $a.0
  ret $02.0

fun[arkoi] nested($a.0 @s64) @s64:
L85:
  $02.0 @s64 = $a.0
  $18.0 @s64 = add @s64 $02.0, 37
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
  $36.0 @s64 = add @s64 $02.0, $35.0
  $37.0 @bool = status overflow $36.0
  if $37.0 then L89 else L90
L90:
  ret $36.0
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
  arg @s64 $09.0
  arg @s64 $08.0
  arg @s64 $07.0
  arg @s64 $06.0
  arg @s64 $05.0
  arg @s64 $04.0
  arg @s64 $03.0
  arg @s64 $02.0
  $26.0 @s64 = call[arkoi] in_order, 8
  ret $26.0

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
  $12.0 @s64 = mul @s64 $02.0, 10000000
  $13.0 @bool = status overflow $12.0
  if $13.0 then L95 else L96
L96:
  $16.0 @s64 = mul @s64 $03.0, 1000000
  $17.0 @bool = status overflow $16.0
  if $17.0 then L97 else L98
L98:
  $18.0 @s64 = add @s64 $12.0, $16.0
  $19.0 @bool = status overflow $18.0
  if $19.0 then L99 else L100
L100:
  $22.0 @s64 = mul @s64 $04.0, 100000
  $23.0 @bool = status overflow $22.0
  if $23.0 then L101 else L102
L102:
  $24.0 @s64 = add @s64 $18.0, $22.0
  $25.0 @bool = status overflow $24.0
  if $25.0 then L103 else L104
L104:
  $28.0 @s64 = mul @s64 $05.0, 10000
  $29.0 @bool = status overflow $28.0
  if $29.0 then L105 else L106
L106:
  $30.0 @s64 = add @s64 $24.0, $28.0
  $31.0 @bool = status overflow $30.0
  if $31.0 then L107 else L108
L108:
  $34.0 @s64 = mul @s64 $06.0, 1000
  $35.0 @bool = status overflow $34.0
  if $35.0 then L109 else L110
L110:
  $36.0 @s64 = add @s64 $30.0, $34.0
  $37.0 @bool = status overflow $36.0
  if $37.0 then L111 else L112
L112:
  $40.0 @s64 = mul @s64 $07.0, 100
  $41.0 @bool = status overflow $40.0
  if $41.0 then L113 else L114
L114:
  $42.0 @s64 = add @s64 $36.0, $40.0
  $43.0 @bool = status overflow $42.0
  if $43.0 then L115 else L116
L116:
  $46.0 @s64 = mul @s64 $08.0, 10
  $47.0 @bool = status overflow $46.0
  if $47.0 then L117 else L118
L118:
  $48.0 @s64 = add @s64 $42.0, $46.0
  $49.0 @bool = status overflow $48.0
  if $49.0 then L119 else L120
L120:
  $51.0 @s64 = add @s64 $48.0, $09.0
  $52.0 @bool = status overflow $51.0
  if $52.0 then L121 else L122
L122:
  ret $51.0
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
  $12.0 @bool = equ @s64 $02.0, 0
  if $12.0 then L125 else L126
L126:
  goto L127
L127:
  $16.0 @s64 = sub @s64 $02.0, $08.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L128 else L129
L129:
  $26.0 @s64 = add @s64 $09.0, 10
  $27.0 @bool = status overflow $26.0
  if $27.0 then L130 else L131
L131:
  arg @s64 $16.0
  arg @s64 $03.0
  arg @s64 $04.0
  arg @s64 $05.0
  arg @s64 $06.0
  arg @s64 $07.0
  arg @s64 $08.0
  arg @s64 $26.0
  $36.0 @s64 = call[arkoi] countdown, 8
  goto L124
L124:
  $01.1 @s64 = phi [ L125: $01.2, L131: $36.0 ]
  ret $01.1
L130:
  stop "The sum doesn't fit into @s64"
L128:
  stop "The difference doesn't fit into @s64"
L125:
  $01.2 @s64 = $09.0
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
  arg @s64 $02.0
  arg @s64 $03.0
  arg @s64 $04.0
  arg @s64 $05.0
  arg @s64 $06.0
  arg @s64 $07.0
  arg @s64 7
  $25.0 @s64 = call[arkoi] seven_integers, 7
  $28.0 @s64 = add @s64 $25.0, $08.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L134 else L135
L135:
  $31.0 @s64 = add @s64 $28.0, $09.0
  $32.0 @bool = status overflow $31.0
  if $32.0 then L136 else L137
L137:
  ret $31.0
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
  $11.0 @s64 = mul @s64 $08.0, 2
  $12.0 @bool = status overflow $11.0
  if $12.0 then L140 else L141
L141:
  arg @s64 $02.0
  arg @s64 $03.0
  arg @s64 $04.0
  arg @s64 $05.0
  arg @s64 $06.0
  arg @s64 $07.0
  arg @s64 7
  $28.0 @s64 = call[arkoi] seven_integers, 7
  $29.0 @s64 = add @s64 $11.0, $28.0
  $30.0 @bool = status overflow $29.0
  if $30.0 then L142 else L143
L143:
  ret $29.0
L142:
  stop "The sum doesn't fit into @s64"
L140:
  stop "The product doesn't fit into @s64"

