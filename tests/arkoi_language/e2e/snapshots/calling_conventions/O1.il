fun[c] main() @s32:
L0:
  arg @s32 40
  arg @s32 2
  $06.0 @s32 = call[c] add, 2
  $08.0 @bool = neq @s32 $06.0, 42
  if $08.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 21
  $12.0 @s32 = call[arkoi] twice, 1
  $14.0 @bool = neq @s32 $12.0, 42
  if $14.0 then L5 else L6
L6:
  goto L7
L7:
  arg @f64 1.5
  $18.0 @f64 = call[c] rax, 1
  $20.0 @bool = neq @f64 $18.0, 3
  if $20.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s32 5
  $24.0 @s32 = call[c] mod, 1
  $26.0 @bool = neq @s32 $24.0, 42
  if $26.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s64 1
  arg @s64 2
  arg @s64 3
  arg @s64 4
  arg @s64 5
  arg @s64 6
  arg @s64 70
  arg @s64 8
  $44.0 @s64 = call[c] stack_arguments, 8
  $46.0 @bool = neq @s64 $44.0, 99
  if $46.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s32 5
  $50.0 @s32 = call[c] countdown, 1
  $52.0 @bool = neq @s32 $50.0, 15
  if $52.0 then L17 else L18
L18:
  goto L19
L19:
  $54.0 @s32 = call[c] L1, 0
  $56.0 @bool = neq @s32 $54.0, 7
  if $56.0 then L20 else L21
L21:
  goto L22
L22:
  $58.0 @f64 = call[c] float0, 0
  $60.0 @bool = neq @f64 $58.0, 0.5
  if $60.0 then L23 else L24
L24:
  goto L25
L25:
  arg @s64 9
  $64.0 @s64 = call[c] int0, 1
  $66.0 @bool = neq @s64 $64.0, 3
  if $66.0 then L26 else L27
L27:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.9 @s32 = phi [ L27: $01.0, L8: $01.7, L14: $01.5, L11: $01.6, L17: $01.4, L20: $01.3, L5: $01.8, L23: $01.2, L2: $01.10, L26: $01.1 ]
  ret $01.9
L26:
  $01.1 @s32 = 9
  goto L1
L23:
  $01.2 @s32 = 8
  goto L1
L20:
  $01.3 @s32 = 7
  goto L1
L17:
  $01.4 @s32 = 6
  goto L1
L14:
  $01.5 @s32 = 5
  goto L1
L11:
  $01.6 @s32 = 4
  goto L1
L8:
  $01.7 @s32 = 3
  goto L1
L5:
  $01.8 @s32 = 2
  goto L1
L2:
  $01.10 @s32 = 1
  goto L1

fun[c] add($a.0 @s32, $b.0 @s32) @s32:
L29:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  arg @s32 $02.0
  $06.0 @s32 = call[arkoi] twice, 1
  $08.0 @s32 = sub @s32 $06.0, $02.0
  $10.0 @s32 = add @s32 $08.0, $03.0
  ret $10.0

fun[arkoi] twice($a.0 @s32) @s32:
L31:
  $02.0 @s32 = $a.0
  $05.0 @s32 = mul @s32 $02.0, 2
  ret $05.0

fun[c] rax($x.0 @f64) @f64:
L33:
  $02.0 @f64 = $x.0
  $05.0 @f64 = mul @f64 $02.0, 2
  ret $05.0

fun[c] mod($x.0 @s32) @s32:
L35:
  $02.0 @s32 = $x.0
  arg @s32 $02.0
  arg @s32 37
  $07.0 @s32 = call[c] add, 2
  ret $07.0

fun[c] stack_arguments($a.0 @s64, $b.0 @s64, $c.0 @s64, $d.0 @s64, $e.0 @s64, $f.0 @s64, $g.0 @s64, $h.0 @s64) @s64:
L37:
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

fun[c] countdown($n.0 @s32) @s32:
L39:
  $02.0 @s32 = $n.0
  $05.0 @bool = equ @s32 $02.0, 0
  if $05.0 then L41 else L42
L42:
  $10.0 @s32 = sub @s32 $02.0, 1
  arg @s32 $10.0
  $12.0 @s32 = call[arkoi] arkoi_countdown, 1
  $13.0 @s32 = add @s32 $02.0, $12.0
  $01.0 @s32 = $13.0
  goto L40
L40:
  $01.1 @s32 = phi [ L42: $01.0, L41: $01.2 ]
  ret $01.1
L41:
  $01.2 @s32 = 0
  goto L40

fun[arkoi] arkoi_countdown($n.0 @s32) @s32:
L44:
  $02.0 @s32 = $n.0
  $05.0 @bool = equ @s32 $02.0, 0
  if $05.0 then L46 else L47
L47:
  $10.0 @s32 = sub @s32 $02.0, 1
  arg @s32 $10.0
  $12.0 @s32 = call[c] countdown, 1
  $13.0 @s32 = add @s32 $02.0, $12.0
  $01.0 @s32 = $13.0
  goto L45
L45:
  $01.1 @s32 = phi [ L47: $01.0, L46: $01.2 ]
  ret $01.1
L46:
  $01.2 @s32 = 0
  goto L45

fun[c] L1() @s32:
L49:
  ret 7

fun[c] float0() @f64:
L51:
  ret 0.5

fun[c] int0($x.0 @s64) @s64:
L53:
  $02.0 @s64 = $x.0
  $05.0 @s64 = div @s64 $02.0, 3
  ret $05.0

