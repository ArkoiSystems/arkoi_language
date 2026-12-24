fun[c] main() @s32:
L0:
  arg @u32 1
  $04.0 @s64 = call[arkoi] unsigned_to_signed, 1
  $06.0 @bool = neq @s64 $04.0, 1
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  arg @u32 4294967295
  $10.0 @s64 = call[arkoi] unsigned_to_signed, 1
  $12.0 @bool = neq @s64 $10.0, 4294967295
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @u32 4294967295
  $16.0 @s64 = call[arkoi] unsigned_to_signed, 1
  $18.0 @bool = lth @s64 $16.0, 0
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  arg @u32 4294967295
  $22.0 @u64 = call[arkoi] unsigned_to_unsigned, 1
  $24.0 @bool = neq @u64 $22.0, 4294967295
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s32 -1
  $28.0 @s64 = call[arkoi] signed_to_signed, 1
  $30.0 @bool = neq @s64 $28.0, -1
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s32 2147483647
  $34.0 @u64 = call[arkoi] signed_to_unsigned, 1
  $36.0 @bool = neq @u64 $34.0, 2147483647
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  arg @s32 1
  $40.0 @u64 = call[arkoi] signed_to_unsigned, 1
  $42.0 @bool = neq @u64 $40.0, 1
  if $42.0 then L20 else L21
L21:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.7 @s32 = phi [ L21: $01.0, L2: $01.8, L5: $01.6, L8: $01.5, L14: $01.3, L11: $01.4, L17: $01.2, L20: $01.1 ]
  ret $01.7
L20:
  $01.1 @s32 = 7
  goto L1
L17:
  $01.2 @s32 = 6
  goto L1
L14:
  $01.3 @s32 = 5
  goto L1
L11:
  $01.4 @s32 = 4
  goto L1
L8:
  $01.5 @s32 = 3
  goto L1
L5:
  $01.6 @s32 = 2
  goto L1
L2:
  $01.8 @s32 = 1
  goto L1

fun[arkoi] unsigned_to_signed($value.0 @u32) @s64:
L23:
  $02.0 @u32 = $value.0
  $05.0 @s64 = cast @u32 $02.0
  ret $05.0

fun[arkoi] unsigned_to_unsigned($value.0 @u32) @u64:
L25:
  $02.0 @u32 = $value.0
  $05.0 @u64 = cast @u32 $02.0
  ret $05.0

fun[arkoi] signed_to_signed($value.0 @s32) @s64:
L27:
  $02.0 @s32 = $value.0
  $05.0 @s64 = cast @s32 $02.0
  ret $05.0

fun[arkoi] signed_to_unsigned($value.0 @s32) @u64:
L29:
  $02.0 @s32 = $value.0
  $04.0 @s32 = $02.0
  $05.0 @bool = lth @s32 $02.0, 0
  if $05.0 then L31 else L32
L32:
  $06.0 @u64 = cast @s32 $04.0
  ret $06.0
L31:
  stop "The value doesn't fit into @u64"

