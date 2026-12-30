fun[c] main() @s32:
L0:
  $07.0 @u8 = add @u8 200, 100
  $10.0 @bool = neq @u8 $07.0, 44
  if $10.0 then L2 else L3
L3:
  goto L4
L4:
  $14.0 @u8 = add @u8 200, 100
  $15.0 @s32 = cast @u8 $14.0
  $17.0 @bool = neq @s32 $15.0, 44
  if $17.0 then L5 else L6
L6:
  goto L7
L7:
  $23.0 @s8 = add @s8 127, 1
  $25.0 @bool = neq @s8 $23.0, -128
  if $25.0 then L8 else L9
L9:
  goto L10
L10:
  $31.0 @u8 = sub @u8 0, 1
  $33.0 @bool = neq @u8 $31.0, 255
  if $33.0 then L11 else L12
L12:
  goto L13
L13:
  $39.0 @u8 = mul @u8 16, 16
  $41.0 @bool = neq @u8 $39.0, 0
  if $41.0 then L14 else L15
L15:
  goto L16
L16:
  $47.0 @s16 = mul @s16 300, 300
  $49.0 @bool = neq @s16 $47.0, 24464
  if $49.0 then L17 else L18
L18:
  goto L19
L19:
  $55.0 @s32 = add @s32 2147483647, 1
  $56.0 @s64 = cast @s32 $55.0
  $58.0 @bool = neq @s64 $56.0, -2147483648
  if $58.0 then L20 else L21
L21:
  goto L22
L22:
  $64.0 @u64 = add @u64 18446744073709551615, 1
  $66.0 @bool = neq @u64 $64.0, 0
  if $66.0 then L23 else L24
L24:
  goto L25
L25:
  $71.0 @s64 = sub @s64 -9223372036854775807, 1
  $72.0 @bool = status overflow $71.0
  if $72.0 then L26 else L27
L27:
  $75.0 @s64 = sub @s64 $71.0, 1
  $77.0 @bool = neq @s64 $75.0, 9223372036854775807
  if $77.0 then L28 else L29
L29:
  goto L30
L30:
  $81.0 @s64 = sub @s64 0, $71.0
  $83.0 @bool = neq @s64 $81.0, $71.0
  if $83.0 then L31 else L32
L32:
  goto L33
L33:
  $88.0 @u8 = mul @u8 16, 16
  $89.0 @u8 = add @u8 $07.0, $88.0
  $91.0 @bool = neq @u8 $89.0, 44
  if $91.0 then L34 else L35
L35:
  goto L36
L36:
  arg @u32 5
  $95.0 @u32 = call[arkoi] hash, 1
  $97.0 @bool = neq @u32 $95.0, 2684124393
  if $97.0 then L37 else L38
L38:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.12 @s32 = phi [ L38: $01.0, L2: $01.13, L8: $01.10, L14: $01.8, L11: $01.9, L17: $01.7, L20: $01.6, L28: $01.4, L31: $01.3, L5: $01.11, L23: $01.5, L34: $01.2, L37: $01.1 ]
  ret $01.12
L37:
  $01.1 @s32 = 12
  goto L1
L34:
  $01.2 @s32 = 11
  goto L1
L31:
  $01.3 @s32 = 10
  goto L1
L28:
  $01.4 @s32 = 9
  goto L1
L26:
  stop "The difference doesn't fit into @s64"
L23:
  $01.5 @s32 = 8
  goto L1
L20:
  $01.6 @s32 = 7
  goto L1
L17:
  $01.7 @s32 = 6
  goto L1
L14:
  $01.8 @s32 = 5
  goto L1
L11:
  $01.9 @s32 = 4
  goto L1
L8:
  $01.10 @s32 = 3
  goto L1
L5:
  $01.11 @s32 = 2
  goto L1
L2:
  $01.13 @s32 = 1
  goto L1

fun[arkoi] hash($count.0 @u32) @u32:
L40:
  $02.0 @u32 = $count.0
  $03.0 @u32 = 2166136261
  $05.0 @u32 = 0
  goto L42
L42:
  $05.1 @u32 = phi [ L46: $05.2, L40: $05.0 ]
  $03.1 @u32 = phi [ L46: $03.2, L40: $03.0 ]
  $09.0 @bool = lth @u32 $05.1, $02.0
  if $09.0 then L43 else L44
L44:
  ret $03.1
L43:
  $12.0 @u32 = mul @u32 $03.1, 16777619
  $14.0 @u32 = add @u32 $12.0, $05.1
  $03.2 @u32 = $14.0
  $17.0 @u32 = add @u32 $05.1, 1
  $18.0 @bool = status overflow $17.0
  if $18.0 then L45 else L46
L46:
  $05.2 @u32 = $17.0
  goto L42
L45:
  stop "The sum doesn't fit into @u32"

