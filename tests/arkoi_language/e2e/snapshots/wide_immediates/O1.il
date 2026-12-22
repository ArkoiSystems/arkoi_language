fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] stored_on_stack, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] used_in_instructions, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.2 @s32 = phi [ L6: $01.0, L2: $01.3, L5: $01.1 ]
  ret $01.2
L5:
  $09.0 @s32 = call[arkoi] used_in_instructions, 0
  $01.1 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] stored_on_stack, 0
  $01.3 @s32 = $05.0
  goto L1

fun[arkoi] stored_on_stack() @s32:
L8:
  $02.0 @s64 = 5000000001
  $08.0 @s64 = 5000000004
  $18.0 @u64 = 4294967295
  $22.0 @s64 = add @s64 5000000001, 5000000002
  $24.0 @s64 = add @s64 $22.0, 5000000003
  $26.0 @s64 = add @s64 $24.0, 5000000004
  $28.0 @s64 = add @s64 $26.0, -5000000005
  $30.0 @s64 = add @s64 $28.0, -5000000006
  $32.0 @s64 = add @s64 $30.0, -5000000007
  $34.0 @s64 = add @s64 $32.0, -5000000008
  $36.0 @bool = neq @s64 $34.0, -16
  if $36.0 then L10 else L11
L11:
  goto L12
L12:
  $40.0 @s64 = sub @s64 $08.0, $02.0
  $42.0 @bool = neq @s64 $40.0, 3
  if $42.0 then L13 else L14
L14:
  goto L15
L15:
  $46.0 @u64 = add @u64 $18.0, 1
  $48.0 @bool = neq @u64 $46.0, 4294967296
  if $48.0 then L16 else L17
L17:
  $01.0 @s32 = 0
  goto L9
L9:
  $01.3 @s32 = phi [ L17: $01.0, L10: $01.4, L13: $01.2, L16: $01.1 ]
  ret $01.3
L16:
  $01.1 @s32 = 3
  goto L9
L13:
  $01.2 @s32 = 2
  goto L9
L10:
  $01.4 @s32 = 1
  goto L9

fun[arkoi] used_in_instructions() @s32:
L19:
  $02.0 @s64 = 5000000000
  $06.0 @s64 = add @s64 5000000000, 5000000000
  $08.0 @bool = neq @s64 $06.0, 10000000000
  if $08.0 then L21 else L22
L22:
  goto L23
L23:
  $12.0 @s64 = sub @s64 $02.0, 6000000000
  $14.0 @bool = neq @s64 $12.0, -1000000000
  if $14.0 then L24 else L25
L25:
  goto L26
L26:
  $20.0 @s64 = mul @s64 2, 3000000000
  $22.0 @bool = neq @s64 $20.0, 6000000000
  if $22.0 then L27 else L28
L28:
  goto L29
L29:
  $26.0 @bool = gth @s64 $02.0, 5000000000
  if $26.0 then L30 else L31
L31:
  goto L32
L32:
  $30.0 @bool = lth @s64 $02.0, -5000000000
  if $30.0 then L33 else L34
L34:
  goto L35
L35:
  $36.0 @bool = lth @u64 18446744073709551614, 18446744069414584320
  if $36.0 then L36 else L37
L37:
  $01.0 @s32 = 0
  goto L20
L20:
  $01.6 @s32 = phi [ L37: $01.0, L21: $01.7, L24: $01.5, L27: $01.4, L30: $01.3, L36: $01.1, L33: $01.2 ]
  ret $01.6
L36:
  $01.1 @s32 = 9
  goto L20
L33:
  $01.2 @s32 = 8
  goto L20
L30:
  $01.3 @s32 = 7
  goto L20
L27:
  $01.4 @s32 = 6
  goto L20
L24:
  $01.5 @s32 = 5
  goto L20
L21:
  $01.7 @s32 = 4
  goto L20

