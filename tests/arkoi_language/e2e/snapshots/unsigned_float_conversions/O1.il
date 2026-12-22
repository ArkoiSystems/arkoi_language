fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] u32_to_float, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] u64_to_float, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] float_to_u32, 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] float_to_u64, 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.4 @s32 = phi [ L12: $01.0, L2: $01.5, L5: $01.3, L8: $01.2, L11: $01.1 ]
  ret $01.4
L11:
  $17.0 @s32 = call[arkoi] float_to_u64, 0
  $01.1 @s32 = $17.0
  goto L1
L8:
  $13.0 @s32 = call[arkoi] float_to_u32, 0
  $01.2 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] u64_to_float, 0
  $01.3 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] u32_to_float, 0
  $01.5 @s32 = $05.0
  goto L1

fun[arkoi] u32_to_float() @s32:
L14:
  $02.0 @u32 = 4000000000
  $09.0 @bool = neq @f64 4e+09, 4e+09
  if $09.0 then L16 else L17
L17:
  goto L18
L18:
  $13.0 @f32 = cast @u32 $02.0
  $16.0 @bool = neq @f32 $13.0, 4e+09
  if $16.0 then L19 else L20
L20:
  goto L21
L21:
  $25.0 @bool = neq @f64 4294967295, 4294967295
  if $25.0 then L22 else L23
L23:
  $01.0 @s32 = 0
  goto L15
L15:
  $01.3 @s32 = phi [ L23: $01.0, L16: $01.4, L19: $01.2, L22: $01.1 ]
  ret $01.3
L22:
  $01.1 @s32 = 3
  goto L15
L19:
  $01.2 @s32 = 2
  goto L15
L16:
  $01.4 @s32 = 1
  goto L15

fun[arkoi] u64_to_float() @s32:
L25:
  $09.0 @bool = neq @f64 5, 5
  if $09.0 then L27 else L28
L28:
  goto L29
L29:
  $11.0 @u64 = 18446744073709551615
  $18.0 @bool = neq @f64 18446744073709551616, 18446744073709551616
  if $18.0 then L30 else L31
L31:
  goto L32
L32:
  $22.0 @f32 = cast @u64 $11.0
  $25.0 @bool = neq @f32 $22.0, 1.8446744e+19
  if $25.0 then L33 else L34
L34:
  goto L35
L35:
  $34.0 @bool = neq @f64 9223372036854777856, 9223372036854777856
  if $34.0 then L36 else L37
L37:
  goto L38
L38:
  $43.0 @bool = neq @f32 9.223373e+18, 9.223373e+18
  if $43.0 then L39 else L40
L40:
  $01.0 @s32 = 0
  goto L26
L26:
  $01.5 @s32 = phi [ L40: $01.0, L30: $01.4, L33: $01.3, L36: $01.2, L27: $01.6, L39: $01.1 ]
  ret $01.5
L39:
  $01.1 @s32 = 8
  goto L26
L36:
  $01.2 @s32 = 7
  goto L26
L33:
  $01.3 @s32 = 6
  goto L26
L30:
  $01.4 @s32 = 5
  goto L26
L27:
  $01.6 @s32 = 4
  goto L26

fun[arkoi] float_to_u32() @s32:
L42:
  $09.0 @bool = neq @u32 4000000000, 4000000000
  if $09.0 then L44 else L45
L45:
  goto L46
L46:
  $18.0 @bool = neq @u32 4000000000, 4000000000
  if $18.0 then L47 else L48
L48:
  $01.0 @s32 = 0
  goto L43
L43:
  $01.2 @s32 = phi [ L48: $01.0, L44: $01.3, L47: $01.1 ]
  ret $01.2
L47:
  $01.1 @s32 = 10
  goto L43
L44:
  $01.3 @s32 = 9
  goto L43

fun[arkoi] float_to_u64() @s32:
L50:
  $09.0 @bool = neq @u64 5, 5
  if $09.0 then L52 else L53
L53:
  goto L54
L54:
  $18.0 @bool = neq @u64 9223372036854775808, 9223372036854775808
  if $18.0 then L55 else L56
L56:
  goto L57
L57:
  $27.0 @bool = neq @u64 18446744073709549568, 18446744073709549568
  if $27.0 then L58 else L59
L59:
  goto L60
L60:
  $36.0 @bool = neq @u64 13835058055282163712, 13835058055282163712
  if $36.0 then L61 else L62
L62:
  $01.0 @s32 = 0
  goto L51
L51:
  $01.4 @s32 = phi [ L62: $01.0, L52: $01.5, L55: $01.3, L58: $01.2, L61: $01.1 ]
  ret $01.4
L61:
  $01.1 @s32 = 14
  goto L51
L58:
  $01.2 @s32 = 13
  goto L51
L55:
  $01.3 @s32 = 12
  goto L51
L52:
  $01.5 @s32 = 11
  goto L51

