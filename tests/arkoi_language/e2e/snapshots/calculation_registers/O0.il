fun[c] main() @s32:
L0:
  $02.0 @s32 = 3
  arg @s32 3
  $04.0 @s32 = call[arkoi] reversed_difference, 1
  $05.0 @s32 = 7
  $06.0 @bool = neq @s32 $04.0, 7
  if $06.0 then L2 else L4
L4:
  $08.0 @s32 = 21
  arg @s32 21
  $10.0 @s32 = call[arkoi] doubled, 1
  $11.0 @s32 = 42
  $12.0 @bool = neq @s32 $10.0, 42
  if $12.0 then L5 else L7
L7:
  $14.0 @s32 = 5
  arg @s32 5
  $16.0 @s32 = call[arkoi] tripled, 1
  $17.0 @s32 = 15
  $18.0 @bool = neq @s32 $16.0, 15
  if $18.0 then L8 else L10
L10:
  $20.0 @f64 = 0.5
  arg @f64 0.5
  $22.0 @f64 = call[arkoi] reversed_difference_f64, 1
  $23.0 @f64 = 1
  $24.0 @bool = neq @f64 $22.0, 1
  if $24.0 then L11 else L13
L13:
  $26.0 @f64 = 1.25
  arg @f64 1.25
  $28.0 @f64 = call[arkoi] doubled_f64, 1
  $29.0 @f64 = 2.5
  $30.0 @bool = neq @f64 $28.0, 2.5
  if $30.0 then L14 else L16
L16:
  $32.0 @f64 = 1.5
  arg @f64 1.5
  $34.0 @f64 = call[arkoi] tripled_f64, 1
  $35.0 @f64 = 4.5
  $36.0 @bool = neq @f64 $34.0, 4.5
  if $36.0 then L17 else L19
L19:
  $38.0 @f64 = 4
  arg @f64 4
  $40.0 @f64 = call[arkoi] reversed_quotient_f64, 1
  $41.0 @f64 = 0.25
  $42.0 @bool = neq @f64 $40.0, 0.25
  if $42.0 then L20 else L22
L22:
  $44.0 @u8 = 3
  arg @u32 3
  $46.0 @u8 = call[arkoi] reversed_difference_u8, 1
  $47.0 @u8 = 7
  $48.0 @bool = neq @u8 $46.0, 7
  if $48.0 then L23 else L25
L25:
  $50.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.8 @s32 = phi [ L2: $01.9, L8: $01.6, L14: $01.4, L11: $01.5, L17: $01.3, L20: $01.2, L5: $01.7, L23: $01.1, L25: $01.0 ]
  $51.0 @s32 = $01.8
  ret $51.0
L23:
  $49.0 @s32 = 8
  $01.1 @s32 = 8
  goto L1
L20:
  $43.0 @s32 = 7
  $01.2 @s32 = 7
  goto L1
L17:
  $37.0 @s32 = 6
  $01.3 @s32 = 6
  goto L1
L14:
  $31.0 @s32 = 5
  $01.4 @s32 = 5
  goto L1
L11:
  $25.0 @s32 = 4
  $01.5 @s32 = 4
  goto L1
L8:
  $19.0 @s32 = 3
  $01.6 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.7 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.9 @s32 = 1
  goto L1

fun[arkoi] reversed_difference($x.0 @s32) @s32:
L26:
  $02.0 @s32 = $x.0
  $03.0 @s32 = 10
  $04.0 @s32 = $02.0
  $05.0 @s32 = sub @s32 10, $04.0
  $06.0 @bool = status overflow $05.0
  if $06.0 then L28 else L29
L29:
  $01.0 @s32 = $05.0
  $07.0 @s32 = $01.0
  ret $07.0
L28:
  stop "The difference doesn't fit into @s32"

fun[arkoi] doubled($x.0 @s32) @s32:
L30:
  $02.0 @s32 = $x.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = add @s32 $03.0, $04.0
  $06.0 @bool = status overflow $05.0
  if $06.0 then L32 else L33
L33:
  $01.0 @s32 = $05.0
  $07.0 @s32 = $01.0
  ret $07.0
L32:
  stop "The sum doesn't fit into @s32"

fun[arkoi] tripled($x.0 @s32) @s32:
L34:
  $02.0 @s32 = $x.0
  $03.0 @s32 = 3
  $04.0 @s32 = $02.0
  $05.0 @s32 = mul @s32 3, $04.0
  $06.0 @bool = status overflow $05.0
  if $06.0 then L36 else L37
L37:
  $01.0 @s32 = $05.0
  $07.0 @s32 = $01.0
  ret $07.0
L36:
  stop "The product doesn't fit into @s32"

fun[arkoi] reversed_difference_f64($x.0 @f64) @f64:
L38:
  $02.0 @f64 = $x.0
  $03.0 @f64 = 1.5
  $04.0 @f64 = $02.0
  $05.0 @f64 = sub @f64 1.5, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] doubled_f64($x.0 @f64) @f64:
L40:
  $02.0 @f64 = $x.0
  $03.0 @f64 = $02.0
  $04.0 @f64 = $02.0
  $05.0 @f64 = add @f64 $03.0, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] tripled_f64($x.0 @f64) @f64:
L42:
  $02.0 @f64 = $x.0
  $03.0 @f64 = 3
  $04.0 @f64 = $02.0
  $05.0 @f64 = mul @f64 3, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] reversed_quotient_f64($x.0 @f64) @f64:
L44:
  $02.0 @f64 = $x.0
  $03.0 @f64 = 1
  $04.0 @f64 = $02.0
  $05.0 @f64 = div @f64 1, $04.0
  $01.0 @f64 = $05.0
  $06.0 @f64 = $01.0
  ret $06.0

fun[arkoi] reversed_difference_u8($x.0 @u8) @u8:
L46:
  $02.0 @u8 = $x.0
  $03.0 @u8 = 10
  $04.0 @u8 = $02.0
  $05.0 @u8 = sub @u8 10, $04.0
  $06.0 @bool = status overflow $05.0
  if $06.0 then L48 else L49
L49:
  $01.0 @u8 = $05.0
  $07.0 @u8 = $01.0
  ret $07.0
L48:
  stop "The difference doesn't fit into @u8"

