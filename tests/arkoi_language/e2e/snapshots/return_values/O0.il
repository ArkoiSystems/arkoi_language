fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] constants, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] parameters, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] live_across_calls, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  $14.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.3 @s32 = phi [ L9: $01.0, L2: $01.4, L5: $01.2, L8: $01.1 ]
  $15.0 @s32 = $01.3
  ret $15.0
L8:
  $13.0 @s32 = call[arkoi] live_across_calls, 0
  $01.1 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] parameters, 0
  $01.2 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] constants, 0
  $01.4 @s32 = $05.0
  goto L1

fun[arkoi] constants() @s32:
L11:
  $02.0 @s32 = call[arkoi] seven, 0
  $03.0 @s32 = 7
  $04.0 @bool = neq @s32 $02.0, 7
  if $04.0 then L13 else L14
L14:
  goto L15
L15:
  $06.0 @s32 = call[arkoi] negative, 0
  $07.0 @s32 = -7
  $08.0 @bool = neq @s32 $06.0, -7
  if $08.0 then L16 else L17
L17:
  goto L18
L18:
  $10.0 @s64 = call[arkoi] wide, 0
  $11.0 @s64 = -5000000000
  $12.0 @bool = neq @s64 $10.0, -5000000000
  if $12.0 then L19 else L20
L20:
  goto L21
L21:
  $14.0 @f64 = call[arkoi] half, 0
  $15.0 @f64 = 0.5
  $16.0 @bool = neq @f64 $14.0, 0.5
  if $16.0 then L22 else L23
L23:
  goto L24
L24:
  $18.0 @f32 = call[arkoi] single_half, 0
  $19.0 @f32 = 0.5
  $20.0 @bool = neq @f32 $18.0, 0.5
  if $20.0 then L25 else L26
L26:
  goto L27
L27:
  $22.0 @bool = call[arkoi] yes, 0
  $23.0 @bool = 0
  $24.0 @bool = equ @bool $22.0, 0
  if $24.0 then L28 else L29
L29:
  $26.0 @s32 = 0
  $01.0 @s32 = 0
  goto L12
L12:
  $01.6 @s32 = phi [ L29: $01.0, L13: $01.7, L16: $01.5, L19: $01.4, L22: $01.3, L25: $01.2, L28: $01.1 ]
  $27.0 @s32 = $01.6
  ret $27.0
L28:
  $25.0 @s32 = 6
  $01.1 @s32 = 6
  goto L12
L25:
  $21.0 @s32 = 5
  $01.2 @s32 = 5
  goto L12
L22:
  $17.0 @s32 = 4
  $01.3 @s32 = 4
  goto L12
L19:
  $13.0 @s32 = 3
  $01.4 @s32 = 3
  goto L12
L16:
  $09.0 @s32 = 2
  $01.5 @s32 = 2
  goto L12
L13:
  $05.0 @s32 = 1
  $01.7 @s32 = 1
  goto L12

fun[arkoi] parameters() @s32:
L31:
  $02.0 @s32 = 42
  $03.0 @s32 = 7
  arg @s32 42
  arg @s32 7
  $06.0 @s32 = call[arkoi] first, 2
  $07.0 @s32 = 42
  $08.0 @bool = neq @s32 $06.0, 42
  if $08.0 then L33 else L34
L34:
  goto L35
L35:
  $10.0 @s32 = 7
  $11.0 @s32 = 42
  arg @s32 7
  arg @s32 42
  $14.0 @s32 = call[arkoi] second, 2
  $15.0 @s32 = 42
  $16.0 @bool = neq @s32 $14.0, 42
  if $16.0 then L36 else L37
L37:
  goto L38
L38:
  $18.0 @f64 = 7.5
  $19.0 @f64 = 42.5
  arg @f64 7.5
  arg @f64 42.5
  $22.0 @f64 = call[arkoi] second_float, 2
  $23.0 @f64 = 42.5
  $24.0 @bool = neq @f64 $22.0, 42.5
  if $24.0 then L39 else L40
L40:
  $26.0 @s32 = 0
  $01.0 @s32 = 0
  goto L32
L32:
  $01.3 @s32 = phi [ L40: $01.0, L33: $01.4, L36: $01.2, L39: $01.1 ]
  $27.0 @s32 = $01.3
  ret $27.0
L39:
  $25.0 @s32 = 9
  $01.1 @s32 = 9
  goto L32
L36:
  $17.0 @s32 = 8
  $01.2 @s32 = 8
  goto L32
L33:
  $09.0 @s32 = 7
  $01.4 @s32 = 7
  goto L32

fun[arkoi] live_across_calls() @s32:
L42:
  $02.0 @s32 = 41
  arg @s32 41
  $04.0 @s32 = call[arkoi] returned_after_call, 1
  $05.0 @s32 = 42
  $06.0 @bool = neq @s32 $04.0, 42
  if $06.0 then L44 else L45
L45:
  $08.0 @s32 = 0
  $01.0 @s32 = 0
  goto L43
L43:
  $01.1 @s32 = phi [ L45: $01.0, L44: $01.2 ]
  $09.0 @s32 = $01.1
  ret $09.0
L44:
  $07.0 @s32 = 10
  $01.2 @s32 = 10
  goto L43

fun[arkoi] seven() @s32:
L47:
  $02.0 @s32 = 7
  $01.0 @s32 = 7
  $03.0 @s32 = 7
  ret 7

fun[arkoi] negative() @s32:
L49:
  $02.0 @s32 = -7
  $01.0 @s32 = -7
  $03.0 @s32 = -7
  ret -7

fun[arkoi] wide() @s64:
L51:
  $02.0 @s64 = -5000000000
  $01.0 @s64 = -5000000000
  $03.0 @s64 = -5000000000
  ret -5000000000

fun[arkoi] half() @f64:
L53:
  $02.0 @f64 = 0.5
  $01.0 @f64 = 0.5
  $03.0 @f64 = 0.5
  ret 0.5

fun[arkoi] single_half() @f32:
L55:
  $02.0 @f32 = 0.5
  $01.0 @f32 = 0.5
  $03.0 @f32 = 0.5
  ret 0.5

fun[arkoi] yes() @bool:
L57:
  $02.0 @bool = 1
  $01.0 @bool = 1
  $03.0 @bool = 1
  ret 1

fun[arkoi] first($a.0 @s32, $b.0 @s32) @s32:
L59:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $02.0
  $01.0 @s32 = $04.0
  $05.0 @s32 = $01.0
  ret $05.0

fun[arkoi] second($a.0 @s32, $b.0 @s32) @s32:
L61:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $03.0
  $01.0 @s32 = $04.0
  $05.0 @s32 = $01.0
  ret $05.0

fun[arkoi] second_float($a.0 @f64, $b.0 @f64) @f64:
L63:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @f64 = $03.0
  $01.0 @f64 = $04.0
  $05.0 @f64 = $01.0
  ret $05.0

fun[arkoi] increment($a.0 @s32) @s32:
L65:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = 1
  $05.0 @s32 = add @s32 $03.0, 1
  $06.0 @bool = status overflow $05.0
  if $06.0 then L67 else L68
L68:
  $01.0 @s32 = $05.0
  $07.0 @s32 = $01.0
  ret $07.0
L67:
  stop "The sum doesn't fit into @s32"

fun[arkoi] returned_after_call($a.0 @s32) @s32:
L69:
  $02.0 @s32 = $a.0
  $04.0 @s32 = $02.0
  arg @s32 $04.0
  $06.0 @s32 = call[arkoi] increment, 1
  $03.0 @s32 = $06.0
  $07.0 @s32 = 100
  arg @s32 100
  $09.0 @s32 = call[arkoi] increment, 1
  $10.0 @s32 = $03.0
  $01.0 @s32 = $10.0
  $11.0 @s32 = $01.0
  ret $11.0

