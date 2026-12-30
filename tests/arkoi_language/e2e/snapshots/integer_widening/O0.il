fun[c] main() @s32:
L0:
  $02.0 @u32 = 1
  arg @u32 1
  $04.0 @s64 = call[arkoi] unsigned_to_signed, 1
  $05.0 @s64 = 1
  $06.0 @bool = neq @s64 $04.0, 1
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @u32 = 4294967295
  arg @u32 4294967295
  $10.0 @s64 = call[arkoi] unsigned_to_signed, 1
  $11.0 @s64 = 4294967295
  $12.0 @bool = neq @s64 $10.0, 4294967295
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @u32 = 4294967295
  arg @u32 4294967295
  $16.0 @s64 = call[arkoi] unsigned_to_signed, 1
  $17.0 @s64 = 0
  $18.0 @bool = lth @s64 $16.0, 0
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  $20.0 @u32 = 4294967295
  arg @u32 4294967295
  $22.0 @u64 = call[arkoi] unsigned_to_unsigned, 1
  $23.0 @u64 = 4294967295
  $24.0 @bool = neq @u64 $22.0, 4294967295
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  $26.0 @s32 = -1
  arg @s32 -1
  $28.0 @s64 = call[arkoi] signed_to_signed, 1
  $29.0 @s64 = -1
  $30.0 @bool = neq @s64 $28.0, -1
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  $32.0 @s32 = 2147483647
  arg @s32 2147483647
  $34.0 @u64 = call[arkoi] signed_to_unsigned, 1
  $35.0 @u64 = 2147483647
  $36.0 @bool = neq @u64 $34.0, 2147483647
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  $38.0 @s32 = 1
  arg @s32 1
  $40.0 @u64 = call[arkoi] signed_to_unsigned, 1
  $41.0 @u64 = 1
  $42.0 @bool = neq @u64 $40.0, 1
  if $42.0 then L20 else L21
L21:
  $44.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.7 @s32 = phi [ L21: $01.0, L2: $01.8, L5: $01.6, L8: $01.5, L14: $01.3, L11: $01.4, L17: $01.2, L20: $01.1 ]
  $45.0 @s32 = $01.7
  ret $45.0
L20:
  $43.0 @s32 = 7
  $01.1 @s32 = 7
  goto L1
L17:
  $37.0 @s32 = 6
  $01.2 @s32 = 6
  goto L1
L14:
  $31.0 @s32 = 5
  $01.3 @s32 = 5
  goto L1
L11:
  $25.0 @s32 = 4
  $01.4 @s32 = 4
  goto L1
L8:
  $19.0 @s32 = 3
  $01.5 @s32 = 3
  goto L1
L5:
  $13.0 @s32 = 2
  $01.6 @s32 = 2
  goto L1
L2:
  $07.0 @s32 = 1
  $01.8 @s32 = 1
  goto L1

fun[arkoi] unsigned_to_signed($value.0 @u32) @s64:
L23:
  $02.0 @u32 = $value.0
  $04.0 @u32 = $02.0
  $05.0 @s64 = cast @u32 $04.0
  $03.0 @s64 = $05.0
  $06.0 @s64 = $03.0
  $01.0 @s64 = $06.0
  $07.0 @s64 = $01.0
  ret $07.0

fun[arkoi] unsigned_to_unsigned($value.0 @u32) @u64:
L25:
  $02.0 @u32 = $value.0
  $04.0 @u32 = $02.0
  $05.0 @u64 = cast @u32 $04.0
  $03.0 @u64 = $05.0
  $06.0 @u64 = $03.0
  $01.0 @u64 = $06.0
  $07.0 @u64 = $01.0
  ret $07.0

fun[arkoi] signed_to_signed($value.0 @s32) @s64:
L27:
  $02.0 @s32 = $value.0
  $04.0 @s32 = $02.0
  $05.0 @s64 = cast @s32 $04.0
  $03.0 @s64 = $05.0
  $06.0 @s64 = $03.0
  $01.0 @s64 = $06.0
  $07.0 @s64 = $01.0
  ret $07.0

fun[arkoi] signed_to_unsigned($value.0 @s32) @u64:
L29:
  $02.0 @s32 = $value.0
  $04.0 @s32 = $02.0
  $05.0 @bool = lth @s32 $04.0, 0
  if $05.0 then L31 else L32
L32:
  $06.0 @u64 = cast @s32 $04.0
  $03.0 @u64 = $06.0
  $07.0 @u64 = $03.0
  $01.0 @u64 = $07.0
  $08.0 @u64 = $01.0
  ret $08.0
L31:
  stop "The value doesn't fit into @u64"

