fun[c] main() @s32:
L0:
  $02.0 @s32 = 5
  arg @s32 5
  $04.0 @s32 = call[arkoi] shadow_parameter, 1
  $05.0 @s32 = 6
  $06.0 @bool = neq @s32 $04.0, 6
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 5
  arg @s32 5
  $10.0 @s32 = call[arkoi] shadow_in_branch, 1
  $11.0 @s32 = 115
  $12.0 @bool = neq @s32 $10.0, 115
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @s32 = 3
  arg @s32 3
  $16.0 @s32 = call[arkoi] shadow_in_loop, 1
  $17.0 @s32 = 33
  $18.0 @bool = neq @s32 $16.0, 33
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  $20.0 @s32 = 2
  arg @s32 2
  $22.0 @f64 = call[arkoi] shadow_with_other_type, 1
  $23.0 @f64 = 2.5
  $24.0 @bool = neq @f64 $22.0, 2.5
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  $26.0 @s32 = 1
  arg @s32 1
  $28.0 @s32 = call[arkoi] shadow_twice, 1
  $29.0 @s32 = 111
  $30.0 @bool = neq @s32 $28.0, 111
  if $30.0 then L14 else L15
L15:
  $32.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.5 @s32 = phi [ L15: $01.0, L2: $01.6, L5: $01.4, L11: $01.2, L8: $01.3, L14: $01.1 ]
  $33.0 @s32 = $01.5
  ret $33.0
L14:
  $31.0 @s32 = 5
  $01.1 @s32 = 5
  goto L1
L11:
  $25.0 @s32 = 4
  $01.2 @s32 = 4
  goto L1
L8:
  $19.0 @s32 = 3
  $01.3 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.4 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.6 @s32 = 1
  goto L1

fun[arkoi] shadow_parameter($n.0 @s32) @s32:
L17:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = 1
  $06.0 @s32 = add @s32 $04.0, 1
  $07.0 @bool = status overflow $06.0
  if $07.0 then L19 else L20
L20:
  $03.0 @s32 = $06.0
  $08.0 @s32 = $03.0
  $01.0 @s32 = $08.0
  $09.0 @s32 = $01.0
  ret $09.0
L19:
  stop "The sum doesn't fit into @s32"

fun[arkoi] shadow_in_branch($n.0 @s32) @s32:
L21:
  $02.0 @s32 = $n.0
  $04.0 @s32 = 0
  $03.0 @s32 = 0
  $05.0 @s32 = $02.0
  $06.0 @s32 = 0
  $07.0 @bool = gth @s32 $05.0, 0
  if $07.0 then L23 else L24
L24:
  goto L25
L25:
  $03.1 @s32 = phi [ L29: $03.2, L24: $03.0 ]
  $18.0 @s32 = $03.1
  $19.0 @s32 = $02.0
  $20.0 @s32 = add @s32 $18.0, $19.0
  $21.0 @bool = status overflow $20.0
  if $21.0 then L30 else L31
L31:
  $01.0 @s32 = $20.0
  $22.0 @s32 = $01.0
  ret $22.0
L30:
  stop "The sum doesn't fit into @s32"
L23:
  $09.0 @s32 = $02.0
  $10.0 @s32 = 2
  $11.0 @s32 = mul @s32 $09.0, 2
  $12.0 @bool = status overflow $11.0
  if $12.0 then L26 else L27
L27:
  $08.0 @s32 = $11.0
  $13.0 @s32 = $08.0
  $14.0 @s32 = 100
  $15.0 @s32 = add @s32 $13.0, 100
  $16.0 @bool = status overflow $15.0
  if $16.0 then L28 else L29
L29:
  $08.1 @s32 = $15.0
  $17.0 @s32 = $08.1
  $03.2 @s32 = $17.0
  goto L25
L28:
  stop "The sum doesn't fit into @s32"
L26:
  stop "The product doesn't fit into @s32"

fun[arkoi] shadow_in_loop($n.0 @s32) @s32:
L32:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $03.0 @s32 = $04.0
  $06.0 @s32 = 10
  $05.0 @s32 = 10
  $08.0 @s32 = 0
  $07.0 @s32 = 0
  goto L34
L34:
  $07.1 @s32 = phi [ L42: $07.2, L32: $07.0 ]
  $03.1 @s32 = phi [ L42: $03.2, L32: $03.0 ]
  $09.0 @s32 = $03.1
  $10.0 @s32 = 0
  $11.0 @bool = gth @s32 $09.0, 0
  if $11.0 then L35 else L36
L36:
  $25.0 @s32 = $07.1
  $01.0 @s32 = $25.0
  $26.0 @s32 = $01.0
  ret $26.0
L35:
  $13.0 @s32 = 10
  $14.0 @s32 = 1
  $15.0 @s32 = add @s32 10, 1
  $16.0 @bool = status overflow $15.0
  if $16.0 then L37 else L38
L38:
  $12.0 @s32 = $15.0
  $17.0 @s32 = $07.1
  $18.0 @s32 = $12.0
  $19.0 @s32 = add @s32 $17.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L39 else L40
L40:
  $07.2 @s32 = $19.0
  $21.0 @s32 = $03.1
  $22.0 @s32 = 1
  $23.0 @s32 = sub @s32 $21.0, 1
  $24.0 @bool = status overflow $23.0
  if $24.0 then L41 else L42
L42:
  $03.2 @s32 = $23.0
  goto L34
L41:
  stop "The difference doesn't fit into @s32"
L39:
  stop "The sum doesn't fit into @s32"
L37:
  stop "The sum doesn't fit into @s32"

fun[arkoi] shadow_with_other_type($n.0 @s32) @f64:
L43:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $05.0 @f64 = cast @s32 $04.0
  $03.0 @f64 = $05.0
  $06.0 @f64 = $03.0
  $07.0 @f64 = 0.5
  $08.0 @f64 = add @f64 $06.0, 0.5
  $01.0 @f64 = $08.0
  $09.0 @f64 = $01.0
  ret $09.0

fun[arkoi] shadow_twice($n.0 @s32) @s32:
L45:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $05.0 @s32 = 10
  $06.0 @s32 = add @s32 $04.0, 10
  $07.0 @bool = status overflow $06.0
  if $07.0 then L47 else L48
L48:
  $03.0 @s32 = $06.0
  $08.0 @bool = 1
  goto L49
L49:
  $10.0 @s32 = $03.0
  $11.0 @s32 = 100
  $12.0 @s32 = add @s32 $10.0, 100
  $13.0 @bool = status overflow $12.0
  if $13.0 then L52 else L53
L53:
  $09.0 @s32 = $12.0
  $14.0 @s32 = $09.0
  $01.0 @s32 = $14.0
  $15.0 @s32 = $01.0
  ret $15.0
L52:
  stop "The sum doesn't fit into @s32"
L47:
  stop "The sum doesn't fit into @s32"

