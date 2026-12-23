fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] widened_sign, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] widened_unsigned, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] truncated, 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] written, 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.4 @s32 = phi [ L12: $01.0, L2: $01.5, L5: $01.3, L8: $01.2, L11: $01.1 ]
  ret $01.4
L11:
  $17.0 @s32 = call[arkoi] written, 0
  $01.1 @s32 = $17.0
  goto L1
L8:
  $13.0 @s32 = call[arkoi] truncated, 0
  $01.2 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] widened_unsigned, 0
  $01.3 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] widened_sign, 0
  $01.5 @s32 = $05.0
  goto L1

fun[arkoi] widened_sign() @s32:
L14:
  $07.0 @s32 = -1
  $10.0 @s64 = -1
  $17.0 @bool = neq @s32 -1, -1
  if $17.0 then L16 else L17
L17:
  goto L18
L18:
  $21.0 @bool = neq @s32 $07.0, -1
  if $21.0 then L19 else L20
L20:
  goto L21
L21:
  $25.0 @bool = neq @s64 $10.0, -1
  if $25.0 then L22 else L23
L23:
  goto L24
L24:
  $29.0 @bool = goe @s64 $10.0, 0
  if $29.0 then L25 else L26
L26:
  goto L27
L27:
  $33.0 @f64 = cast @s32 $07.0
  $36.0 @bool = neq @f64 $33.0, -1
  if $36.0 then L28 else L29
L29:
  $01.0 @s32 = 0
  goto L15
L15:
  $01.5 @s32 = phi [ L29: $01.0, L16: $01.6, L19: $01.4, L22: $01.3, L25: $01.2, L28: $01.1 ]
  ret $01.5
L28:
  $01.1 @s32 = 5
  goto L15
L25:
  $01.2 @s32 = 4
  goto L15
L22:
  $01.3 @s32 = 3
  goto L15
L19:
  $01.4 @s32 = 2
  goto L15
L16:
  $01.6 @s32 = 1
  goto L15

fun[arkoi] widened_unsigned() @s32:
L31:
  $09.0 @bool = neq @s32 200, 200
  if $09.0 then L33 else L34
L34:
  goto L35
L35:
  $18.0 @bool = neq @u64 4000000000, 4000000000
  if $18.0 then L36 else L37
L37:
  goto L38
L38:
  $27.0 @bool = neq @u64 18446744073709551615, 18446744073709551615
  if $27.0 then L39 else L40
L40:
  $01.0 @s32 = 0
  goto L32
L32:
  $01.3 @s32 = phi [ L40: $01.0, L33: $01.4, L36: $01.2, L39: $01.1 ]
  ret $01.3
L39:
  $01.1 @s32 = 8
  goto L32
L36:
  $01.2 @s32 = 7
  goto L32
L33:
  $01.4 @s32 = 6
  goto L32

fun[arkoi] truncated() @s32:
L42:
  $02.0 @s32 = 456
  $11.0 @bool = neq @s32 200, 200
  if $11.0 then L44 else L45
L45:
  goto L46
L46:
  $15.0 @s8 = cast @s32 $02.0
  $18.0 @s64 = cast @s8 $15.0
  $21.0 @bool = neq @s64 $18.0, -56
  if $21.0 then L47 else L48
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

fun[arkoi] written() @s32:
L50:
  $02.0 @f64 = 2.9
  $07.0 @bool = neq @s32 2, 2
  if $07.0 then L52 else L53
L53:
  goto L54
L54:
  $09.0 @s32 = 200
  $16.0 @bool = neq @s32 200, 200
  if $16.0 then L55 else L56
L56:
  goto L57
L57:
  $19.0 @u8 = cast @s32 $09.0
  $20.0 @s32 = cast @u8 $19.0
  $22.0 @s32 = add @s32 $20.0, 1
  $24.0 @bool = neq @s32 $22.0, 201
  if $24.0 then L58 else L59
L59:
  goto L60
L60:
  $27.0 @s32 = cast @f64 $02.0
  $28.0 @f64 = cast @s32 $27.0
  $30.0 @f64 = div @f64 $28.0, 4
  $32.0 @bool = neq @f64 $30.0, 0.5
  if $32.0 then L61 else L62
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

