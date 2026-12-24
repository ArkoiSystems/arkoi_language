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
  $09.0 @bool = neq @f64 4e+09, 4e+09
  if $09.0 then L16 else L17
L17:
  goto L18
L18:
  $16.0 @bool = neq @f32 4e+09, 4e+09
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
  $18.0 @bool = neq @f64 18446744073709551616, 18446744073709551616
  if $18.0 then L30 else L31
L31:
  goto L32
L32:
  $25.0 @bool = neq @f32 1.8446744e+19, 1.8446744e+19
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
  $06.0 @bool = lth @f64 4e+09, 4294967296
  if $06.0 then L45 else L44
L44:
  stop "The value doesn't fit into @u32"
L45:
  $07.0 @bool = gth @f64 4e+09, -1
  if $07.0 then L46 else L44
L46:
  $11.0 @bool = neq @u32 4000000000, 4000000000
  if $11.0 then L47 else L48
L48:
  goto L49
L49:
  $17.0 @bool = lth @f32 4e+09, 4294967296
  if $17.0 then L51 else L50
L50:
  stop "The value doesn't fit into @u32"
L51:
  $18.0 @bool = gth @f32 4e+09, -1
  if $18.0 then L52 else L50
L52:
  $22.0 @bool = neq @u32 4000000000, 4000000000
  if $22.0 then L53 else L54
L54:
  $01.0 @s32 = 0
  goto L43
L43:
  $01.2 @s32 = phi [ L54: $01.0, L47: $01.3, L53: $01.1 ]
  ret $01.2
L53:
  $01.1 @s32 = 10
  goto L43
L47:
  $01.3 @s32 = 9
  goto L43

fun[arkoi] float_to_u64() @s32:
L56:
  $06.0 @bool = lth @f64 5.75, 18446744073709551616
  if $06.0 then L59 else L58
L58:
  stop "The value doesn't fit into @u64"
L59:
  $07.0 @bool = gth @f64 5.75, -1
  if $07.0 then L60 else L58
L60:
  $11.0 @bool = neq @u64 5, 5
  if $11.0 then L61 else L62
L62:
  goto L63
L63:
  $17.0 @bool = lth @f64 9223372036854775808, 18446744073709551616
  if $17.0 then L65 else L64
L64:
  stop "The value doesn't fit into @u64"
L65:
  $18.0 @bool = gth @f64 9223372036854775808, -1
  if $18.0 then L66 else L64
L66:
  $22.0 @bool = neq @u64 9223372036854775808, 9223372036854775808
  if $22.0 then L67 else L68
L68:
  goto L69
L69:
  $28.0 @bool = lth @f64 18446744073709549568, 18446744073709551616
  if $28.0 then L71 else L70
L70:
  stop "The value doesn't fit into @u64"
L71:
  $29.0 @bool = gth @f64 18446744073709549568, -1
  if $29.0 then L72 else L70
L72:
  $33.0 @bool = neq @u64 18446744073709549568, 18446744073709549568
  if $33.0 then L73 else L74
L74:
  goto L75
L75:
  $39.0 @bool = lth @f32 1.3835058e+19, 1.8446744e+19
  if $39.0 then L77 else L76
L76:
  stop "The value doesn't fit into @u64"
L77:
  $40.0 @bool = gth @f32 1.3835058e+19, -1
  if $40.0 then L78 else L76
L78:
  $44.0 @bool = neq @u64 13835058055282163712, 13835058055282163712
  if $44.0 then L79 else L80
L80:
  $01.0 @s32 = 0
  goto L57
L57:
  $01.4 @s32 = phi [ L80: $01.0, L61: $01.5, L67: $01.3, L73: $01.2, L79: $01.1 ]
  ret $01.4
L79:
  $01.1 @s32 = 14
  goto L57
L73:
  $01.2 @s32 = 13
  goto L57
L67:
  $01.3 @s32 = 12
  goto L57
L61:
  $01.5 @s32 = 11
  goto L57

