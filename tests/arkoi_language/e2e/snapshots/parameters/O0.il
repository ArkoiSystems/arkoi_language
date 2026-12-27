fun[c] main() @s32:
L0:
  $02.0 @s32 = 40
  arg @s32 40
  $04.0 @s32 = call[arkoi] used_after_call, 1
  $05.0 @s32 = 42
  $06.0 @bool = neq @s32 $04.0, 42
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 30
  $09.0 @s32 = 10
  arg @s32 30
  arg @s32 10
  $12.0 @s32 = call[arkoi] used_after_several_calls, 2
  $13.0 @s32 = 42
  $14.0 @bool = neq @s32 $12.0, 42
  if $14.0 then L5 else L6
L6:
  goto L7
L7:
  $16.0 @s32 = 8
  $17.0 @s32 = 50
  arg @s32 8
  arg @s32 50
  $20.0 @s32 = call[arkoi] reversed, 2
  $21.0 @s32 = 42
  $22.0 @bool = neq @s32 $20.0, 42
  if $22.0 then L8 else L9
L9:
  goto L10
L10:
  $24.0 @s32 = 1
  $25.0 @s32 = 2
  $26.0 @s32 = 3
  arg @s32 1
  arg @s32 2
  arg @s32 3
  $30.0 @s32 = call[arkoi] rotated, 3
  $31.0 @s32 = 231
  $32.0 @bool = neq @s32 $30.0, 231
  if $32.0 then L11 else L12
L12:
  goto L13
L13:
  $34.0 @s32 = 2
  $35.0 @s32 = 3
  arg @s32 2
  arg @s32 3
  $38.0 @s32 = call[arkoi] shifted, 2
  $39.0 @s32 = 123
  $40.0 @bool = neq @s32 $38.0, 123
  if $40.0 then L14 else L15
L15:
  goto L16
L16:
  $42.0 @f64 = 8.5
  $43.0 @f64 = 50.5
  arg @f64 8.5
  arg @f64 50.5
  $46.0 @f64 = call[arkoi] reversed_float, 2
  $47.0 @f64 = 42
  $48.0 @bool = neq @f64 $46.0, 42
  if $48.0 then L17 else L18
L18:
  $50.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.6 @s32 = phi [ L18: $01.0, L2: $01.7, L5: $01.5, L8: $01.4, L14: $01.2, L11: $01.3, L17: $01.1 ]
  $51.0 @s32 = $01.6
  ret $51.0
L17:
  $49.0 @s32 = 6
  $01.1 @s32 = 6
  goto L1
L14:
  $41.0 @s32 = 5
  $01.2 @s32 = 5
  goto L1
L11:
  $33.0 @s32 = 4
  $01.3 @s32 = 4
  goto L1
L8:
  $23.0 @s32 = 3
  $01.4 @s32 = 3
  goto L1
L5:
  $15.0 @s32 = 2
  $01.5 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.7 @s32 = 1
  goto L1

fun[arkoi] used_after_call($a.0 @s32) @s32:
L20:
  $02.0 @s32 = $a.0
  $03.0 @s32 = 2
  arg @s32 2
  $05.0 @s32 = call[arkoi] identity, 1
  $06.0 @s32 = $02.0
  $07.0 @s32 = add @s32 $05.0, $06.0
  $08.0 @bool = status overflow $07.0
  if $08.0 then L22 else L23
L23:
  $01.0 @s32 = $07.0
  $09.0 @s32 = $01.0
  ret $09.0
L22:
  stop "The sum doesn't fit into @s32"

fun[arkoi] used_after_several_calls($a.0 @s32, $b.0 @s32) @s32:
L24:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = 1
  arg @s32 1
  $06.0 @s32 = call[arkoi] identity, 1
  $07.0 @s32 = $02.0
  $08.0 @s32 = add @s32 $06.0, $07.0
  $09.0 @bool = status overflow $08.0
  if $09.0 then L26 else L27
L27:
  $10.0 @s32 = 1
  arg @s32 1
  $12.0 @s32 = call[arkoi] identity, 1
  $13.0 @s32 = add @s32 $08.0, $12.0
  $14.0 @bool = status overflow $13.0
  if $14.0 then L28 else L29
L29:
  $15.0 @s32 = $03.0
  $16.0 @s32 = add @s32 $13.0, $15.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L30 else L31
L31:
  $01.0 @s32 = $16.0
  $18.0 @s32 = $01.0
  ret $18.0
L30:
  stop "The sum doesn't fit into @s32"
L28:
  stop "The sum doesn't fit into @s32"
L26:
  stop "The sum doesn't fit into @s32"

fun[arkoi] reversed($a.0 @s32, $b.0 @s32) @s32:
L32:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $03.0
  $05.0 @s32 = $02.0
  arg @s32 $04.0
  arg @s32 $05.0
  $08.0 @s32 = call[arkoi] sub, 2
  $01.0 @s32 = $08.0
  $09.0 @s32 = $01.0
  ret $09.0

fun[arkoi] rotated($a.0 @s32, $b.0 @s32, $c.0 @s32) @s32:
L34:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $c.0
  $05.0 @s32 = $03.0
  $06.0 @s32 = $04.0
  $07.0 @s32 = $02.0
  arg @s32 $05.0
  arg @s32 $06.0
  arg @s32 $07.0
  $11.0 @s32 = call[arkoi] digits, 3
  $01.0 @s32 = $11.0
  $12.0 @s32 = $01.0
  ret $12.0

fun[arkoi] shifted($a.0 @s32, $b.0 @s32) @s32:
L36:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = 1
  $05.0 @s32 = $02.0
  $06.0 @s32 = $03.0
  arg @s32 1
  arg @s32 $05.0
  arg @s32 $06.0
  $10.0 @s32 = call[arkoi] digits, 3
  $01.0 @s32 = $10.0
  $11.0 @s32 = $01.0
  ret $11.0

fun[arkoi] reversed_float($a.0 @f64, $b.0 @f64) @f64:
L38:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @f64 = $03.0
  $05.0 @f64 = $02.0
  arg @f64 $04.0
  arg @f64 $05.0
  $08.0 @f64 = call[arkoi] sub_float, 2
  $01.0 @f64 = $08.0
  $09.0 @f64 = $01.0
  ret $09.0

fun[arkoi] identity($a.0 @s32) @s32:
L40:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $02.0
  $01.0 @s32 = $03.0
  $04.0 @s32 = $01.0
  ret $04.0

fun[arkoi] sub($a.0 @s32, $b.0 @s32) @s32:
L42:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = $03.0
  $06.0 @s32 = sub @s32 $04.0, $05.0
  $07.0 @bool = status overflow $06.0
  if $07.0 then L44 else L45
L45:
  $01.0 @s32 = $06.0
  $08.0 @s32 = $01.0
  ret $08.0
L44:
  stop "The difference doesn't fit into @s32"

fun[arkoi] digits($a.0 @s32, $b.0 @s32, $c.0 @s32) @s32:
L46:
  $02.0 @s32 = $a.0
  $03.0 @s32 = $b.0
  $04.0 @s32 = $c.0
  $05.0 @s32 = $02.0
  $06.0 @s32 = 100
  $07.0 @s32 = mul @s32 $05.0, 100
  $08.0 @bool = status overflow $07.0
  if $08.0 then L48 else L49
L49:
  $09.0 @s32 = $03.0
  $10.0 @s32 = 10
  $11.0 @s32 = mul @s32 $09.0, 10
  $12.0 @bool = status overflow $11.0
  if $12.0 then L50 else L51
L51:
  $13.0 @s32 = add @s32 $07.0, $11.0
  $14.0 @bool = status overflow $13.0
  if $14.0 then L52 else L53
L53:
  $15.0 @s32 = $04.0
  $16.0 @s32 = add @s32 $13.0, $15.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L54 else L55
L55:
  $01.0 @s32 = $16.0
  $18.0 @s32 = $01.0
  ret $18.0
L54:
  stop "The sum doesn't fit into @s32"
L52:
  stop "The sum doesn't fit into @s32"
L50:
  stop "The product doesn't fit into @s32"
L48:
  stop "The product doesn't fit into @s32"

fun[arkoi] sub_float($a.0 @f64, $b.0 @f64) @f64:
L56:
  $02.0 @f64 = $a.0
  $03.0 @f64 = $b.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = $03.0
  $06.0 @f64 = sub @f64 $04.0, $05.0
  $01.0 @f64 = $06.0
  $07.0 @f64 = $01.0
  ret $07.0

