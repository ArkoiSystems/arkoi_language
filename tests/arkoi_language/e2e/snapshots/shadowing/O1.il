fun[c] main() @s32:
L0:
  arg @s32 5
  $04.0 @s32 = call[arkoi] shadow_parameter, 1
  $06.0 @bool = neq @s32 $04.0, 6
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 5
  $10.0 @s32 = call[arkoi] shadow_in_branch, 1
  $12.0 @bool = neq @s32 $10.0, 115
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s32 3
  $16.0 @s32 = call[arkoi] shadow_in_loop, 1
  $18.0 @bool = neq @s32 $16.0, 33
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s32 2
  $22.0 @f64 = call[arkoi] shadow_with_other_type, 1
  $24.0 @bool = neq @f64 $22.0, 2.5
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s32 1
  $28.0 @s32 = call[arkoi] shadow_twice, 1
  $30.0 @bool = neq @s32 $28.0, 111
  if $30.0 then L14 else L15
L15:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.5 @s32 = phi [ L15: $01.0, L2: $01.6, L5: $01.4, L11: $01.2, L8: $01.3, L14: $01.1 ]
  ret $01.5
L14:
  $01.1 @s32 = 5
  goto L1
L11:
  $01.2 @s32 = 4
  goto L1
L8:
  $01.3 @s32 = 3
  goto L1
L5:
  $01.4 @s32 = 2
  goto L1
L2:
  $01.6 @s32 = 1
  goto L1

fun[arkoi] shadow_parameter($n.0 @s32) @s32:
L17:
  $02.0 @s32 = $n.0
  $06.0 @s32 = add @s32 $02.0, 1
  ret $06.0

fun[arkoi] shadow_in_branch($n.0 @s32) @s32:
L19:
  $02.0 @s32 = $n.0
  $03.0 @s32 = 0
  $07.0 @bool = gth @s32 $02.0, 0
  if $07.0 then L21 else L22
L22:
  goto L23
L23:
  $03.1 @s32 = phi [ L21: $03.2, L22: $03.0 ]
  $18.0 @s32 = add @s32 $03.1, $02.0
  ret $18.0
L21:
  $11.0 @s32 = mul @s32 $02.0, 2
  $14.0 @s32 = add @s32 $11.0, 100
  $03.2 @s32 = $14.0
  goto L23

fun[arkoi] shadow_in_loop($n.0 @s32) @s32:
L24:
  $02.0 @s32 = $n.0
  $03.0 @s32 = 10
  $05.0 @s32 = 0
  goto L26
L26:
  $05.1 @s32 = phi [ L27: $05.2, L24: $05.0 ]
  $02.1 @s32 = phi [ L27: $02.2, L24: $02.0 ]
  $09.0 @bool = gth @s32 $02.1, 0
  if $09.0 then L27 else L28
L28:
  ret $05.1
L27:
  $13.0 @s32 = add @s32 $03.0, 1
  $16.0 @s32 = add @s32 $05.1, $13.0
  $05.2 @s32 = $16.0
  $19.0 @s32 = sub @s32 $02.1, 1
  $02.2 @s32 = $19.0
  goto L26

fun[arkoi] shadow_with_other_type($n.0 @s32) @f64:
L29:
  $02.0 @s32 = $n.0
  $05.0 @f64 = cast @s32 $02.0
  $08.0 @f64 = add @f64 $05.0, 0.5
  ret $08.0

fun[arkoi] shadow_twice($n.0 @s32) @s32:
L31:
  $02.0 @s32 = $n.0
  $06.0 @s32 = add @s32 $02.0, 10
  $11.0 @s32 = add @s32 $06.0, 100
  ret $11.0

