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
  ret $12.0

fun[arkoi] nine_floats($a.0 @f64, $b.0 @f64, $c.0 @f64, $d.0 @f64, $e.0 @f64, $f.0 @f64, $g.0 @f64, $h.0 @f64, $i.0 @f64) @f64:
L45:
  $02.0 @f64 = $a.0
  $10.0 @f64 = $i.0
  $13.0 @f64 = add @f64 $02.0, $10.0
  ret $13.0

fun[arkoi] mixed($a.0 @s64, $b.0 @f64, $c.0 @s64, $d.0 @f64, $e.0 @s64, $f.0 @f64, $g.0 @s64, $h.0 @f64, $i.0 @s64, $j.0 @f64, $k.0 @s64, $l.0 @f64, $m.0 @s64, $n.0 @f64, $o.0 @s64, $p.0 @f64, $q.0 @f64) @f64:
L47:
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
  $24.0 @s64 = add @s64 $22.0, $06.0
  $26.0 @s64 = add @s64 $24.0, $08.0
  $28.0 @s64 = add @s64 $26.0, $10.0
  $30.0 @s64 = add @s64 $28.0, $12.0
  $33.0 @s64 = mul @s64 $14.0, 1
  $34.0 @s64 = add @s64 $30.0, $33.0
  $36.0 @s64 = add @s64 $34.0, $16.0
  $40.0 @f64 = add @f64 $03.0, $05.0
  $42.0 @f64 = add @f64 $40.0, $07.0
  $44.0 @f64 = add @f64 $42.0, $09.0
  $46.0 @f64 = add @f64 $44.0, $11.0
  $48.0 @f64 = add @f64 $46.0, $13.0
  $50.0 @f64 = add @f64 $48.0, $15.0
  $52.0 @f64 = add @f64 $50.0, $17.0
  $37.0 @f64 = $52.0
  $55.0 @bool = neq @s64 $36.0, 99
  if $55.0 then L49 else L50
L50:
  $59.0 @f64 = add @f64 $37.0, $18.0
  $61.0 @f64 = add @f64 $59.0, 99
  $63.0 @f64 = add @f64 $61.0, 23
  $01.0 @f64 = $63.0
  goto L48
L48:
  $01.1 @f64 = phi [ L50: $01.0, L49: $01.2 ]
  ret $01.1
L49:
  $01.2 @f64 = 0
  goto L48

fun[arkoi] small_types($a.0 @s32, $b.0 @s32, $c.0 @s32, $d.0 @s32, $e.0 @s32, $f.0 @s32, $g.0 @s8, $h.0 @u16, $i.0 @bool, $j.0 @s32) @s32:
L52:
  $08.0 @s8 = $g.0
  $09.0 @u16 = $h.0
  $10.0 @bool = $i.0
  $11.0 @s32 = $j.0
  $14.0 @s32 = cast @s8 $08.0
  $12.0 @s32 = $14.0
  $17.0 @s32 = cast @u16 $09.0
  $15.0 @s32 = $17.0
  if $10.0 then L54 else L55
L55:
  $01.0 @s32 = 0
  goto L53
L53:
  $01.1 @s32 = phi [ L55: $01.0, L54: $01.2 ]
  ret $01.1
L54:
  $21.0 @s32 = add @s32 $12.0, $15.0
  $23.0 @s32 = add @s32 $21.0, $11.0
  $01.2 @s32 = $23.0
  goto L53

fun[arkoi] single_precision($a.0 @f32, $b.0 @f32, $c.0 @f32, $d.0 @f32, $e.0 @f32, $f.0 @f32, $g.0 @f32, $h.0 @f32, $i.0 @f32, $j.0 @f32) @f32:
L57:
  $10.0 @f32 = $i.0
  $11.0 @f32 = $j.0
  $14.0 @f32 = sub @f32 $10.0, $11.0
  ret $14.0

fun[arkoi] wide_constant($a.0 @u64, $b.0 @u64, $c.0 @u64, $d.0 @u64, $e.0 @u64, $f.0 @u64, $g.0 @u64) @u64:
L59:
  $08.0 @u64 = $g.0
  ret $08.0

fun[arkoi] unused($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L61:
  $02.0 @s64 = $a.0
  ret $02.0

fun[arkoi] nested($a.0 @s64) @s64:
L63:
  $02.0 @s64 = $a.0
  $18.0 @s64 = add @s64 $02.0, 37
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 $18.0
  $26.0 @s64 = call[arkoi] seven_integers, 7
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 $26.0
  $34.0 @s64 = call[arkoi] seven_integers, 7
  $35.0 @s64 = add @s64 $02.0, $34.0
  ret $35.0

fun[arkoi] reversed($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L65:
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
L67:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $09.0 @s64 = $h.0
  $12.0 @s64 = mul @s64 $02.0, 10000000
  $15.0 @s64 = mul @s64 $03.0, 1000000
  $16.0 @s64 = add @s64 $12.0, $15.0
  $19.0 @s64 = mul @s64 $04.0, 100000
  $20.0 @s64 = add @s64 $16.0, $19.0
  $23.0 @s64 = mul @s64 $05.0, 10000
  $24.0 @s64 = add @s64 $20.0, $23.0
  $27.0 @s64 = mul @s64 $06.0, 1000
  $28.0 @s64 = add @s64 $24.0, $27.0
  $31.0 @s64 = mul @s64 $07.0, 100
  $32.0 @s64 = add @s64 $28.0, $31.0
  $35.0 @s64 = mul @s64 $08.0, 10
  $36.0 @s64 = add @s64 $32.0, $35.0
  $38.0 @s64 = add @s64 $36.0, $09.0
  ret $38.0

fun[arkoi] countdown($n.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $step.0 @s64, $sum.0 @s64) @s64:
L69:
  $02.0 @s64 = $n.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $step.0
  $09.0 @s64 = $sum.0
  $12.0 @bool = equ @s64 $02.0, 0
  if $12.0 then L71 else L72
L72:
  $16.0 @s64 = sub @s64 $02.0, $08.0
  $25.0 @s64 = add @s64 $09.0, 10
  arg @s64 $16.0
  arg @s64 $03.0
  arg @s64 $04.0
  arg @s64 $05.0
  arg @s64 $06.0
  arg @s64 $07.0
  arg @s64 $08.0
  arg @s64 $25.0
  $34.0 @s64 = call[arkoi] countdown, 8
  $01.0 @s64 = $34.0
  goto L70
L70:
  $01.1 @s64 = phi [ L72: $01.0, L71: $01.2 ]
  ret $01.1
L71:
  $01.2 @s64 = $09.0
  goto L70

fun[arkoi] across_calls($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L74:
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
  $30.0 @s64 = add @s64 $28.0, $09.0
  ret $30.0

fun[arkoi] overwritten($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64) @s64:
L76:
  $02.0 @s64 = $a.0
  $03.0 @s64 = $b.0
  $04.0 @s64 = $c.0
  $05.0 @s64 = $d.0
  $06.0 @s64 = $e.0
  $07.0 @s64 = $f.0
  $08.0 @s64 = $g.0
  $11.0 @s64 = mul @s64 $08.0, 2
  arg @s64 $02.0
  arg @s64 $03.0
  arg @s64 $04.0
  arg @s64 $05.0
  arg @s64 $06.0
  arg @s64 $07.0
  arg @s64 7
  $27.0 @s64 = call[arkoi] seven_integers, 7
  $28.0 @s64 = add @s64 $11.0, $27.0
  ret $28.0

