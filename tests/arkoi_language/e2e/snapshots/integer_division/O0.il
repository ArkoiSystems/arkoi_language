fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] signed_division, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] unsigned_division, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] wide_division, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] live_values, 0
  $15.0 @s32 = 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  goto L13
L13:
  $18.0 @s32 = call[arkoi] nested_division, 0
  $19.0 @s32 = 0
  $20.0 @bool = neq @s32 $18.0, 0
  if $20.0 then L14 else L15
L15:
  $22.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.5 @s32 = phi [ L15: $01.0, L2: $01.6, L5: $01.4, L11: $01.2, L8: $01.3, L14: $01.1 ]
  $23.0 @s32 = $01.5
  ret $23.0
L14:
  $21.0 @s32 = call[arkoi] nested_division, 0
  $01.1 @s32 = $21.0
  goto L1
L11:
  $17.0 @s32 = call[arkoi] live_values, 0
  $01.2 @s32 = $17.0
  goto L1
L8:
  $13.0 @s32 = call[arkoi] wide_division, 0
  $01.3 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] unsigned_division, 0
  $01.4 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] signed_division, 0
  $01.6 @s32 = $05.0
  goto L1

fun[arkoi] signed_division() @s32:
L17:
  $03.0 @s32 = -7
  $02.0 @s32 = -7
  $04.0 @s32 = -7
  $05.0 @s32 = 2
  $06.0 @s32 = div @s32 -7, 2
  $07.0 @s32 = -3
  $08.0 @bool = neq @s32 $06.0, -3
  if $08.0 then L19 else L20
L20:
  goto L21
L21:
  $10.0 @s32 = 7
  $11.0 @s32 = -2
  $12.0 @s32 = div @s32 7, -2
  $13.0 @s32 = -3
  $14.0 @bool = neq @s32 $12.0, -3
  if $14.0 then L22 else L23
L23:
  goto L24
L24:
  $16.0 @s32 = -7
  $17.0 @s32 = -7
  $18.0 @s32 = div @s32 -7, -7
  $19.0 @s32 = 1
  $20.0 @bool = neq @s32 $18.0, 1
  if $20.0 then L25 else L26
L26:
  $22.0 @s32 = 0
  $01.0 @s32 = 0
  goto L18
L18:
  $01.3 @s32 = phi [ L26: $01.0, L22: $01.2, L25: $01.1, L19: $01.4 ]
  $23.0 @s32 = $01.3
  ret $23.0
L25:
  $21.0 @s32 = 3
  $01.1 @s32 = 3
  goto L18
L22:
  $15.0 @s32 = 2
  $01.2 @s32 = 2
  goto L18
L19:
  $09.0 @s32 = 1
  $01.4 @s32 = 1
  goto L18

fun[arkoi] unsigned_division() @s32:
L28:
  $03.0 @u32 = 4000000000
  $02.0 @u32 = 4000000000
  $04.0 @u32 = 4000000000
  $05.0 @u32 = 2
  $06.0 @u32 = div @u32 4000000000, 2
  $07.0 @u32 = 2000000000
  $08.0 @bool = neq @u32 $06.0, 2000000000
  if $08.0 then L30 else L31
L31:
  goto L32
L32:
  $10.0 @u32 = 4000000000
  $11.0 @u32 = 4000000000
  $12.0 @u32 = div @u32 4000000000, 4000000000
  $13.0 @u32 = 1
  $14.0 @bool = neq @u32 $12.0, 1
  if $14.0 then L33 else L34
L34:
  $16.0 @s32 = 0
  $01.0 @s32 = 0
  goto L29
L29:
  $01.2 @s32 = phi [ L34: $01.0, L30: $01.3, L33: $01.1 ]
  $17.0 @s32 = $01.2
  ret $17.0
L33:
  $15.0 @s32 = 5
  $01.1 @s32 = 5
  goto L29
L30:
  $09.0 @s32 = 4
  $01.3 @s32 = 4
  goto L29

fun[arkoi] wide_division() @s32:
L36:
  $03.0 @s64 = 5000000000
  $02.0 @s64 = 5000000000
  $04.0 @s64 = 5000000000
  $05.0 @s64 = 1000000000
  $06.0 @s64 = div @s64 5000000000, 1000000000
  $07.0 @s64 = 5
  $08.0 @bool = neq @s64 $06.0, 5
  if $08.0 then L38 else L39
L39:
  goto L40
L40:
  $11.0 @s64 = -9000000000
  $10.0 @s64 = -9000000000
  $12.0 @s64 = -9000000000
  $13.0 @s64 = 5000000000
  $14.0 @s64 = div @s64 -9000000000, 5000000000
  $15.0 @s64 = -1
  $16.0 @bool = neq @s64 $14.0, -1
  if $16.0 then L41 else L42
L42:
  goto L43
L43:
  $19.0 @u64 = 18446744073709551615
  $18.0 @u64 = 18446744073709551615
  $20.0 @u64 = 18446744073709551615
  $21.0 @u64 = 4294967295
  $22.0 @u64 = div @u64 18446744073709551615, 4294967295
  $23.0 @u64 = 4294967297
  $24.0 @bool = neq @u64 $22.0, 4294967297
  if $24.0 then L44 else L45
L45:
  $26.0 @s32 = 0
  $01.0 @s32 = 0
  goto L37
L37:
  $01.3 @s32 = phi [ L45: $01.0, L38: $01.4, L41: $01.2, L44: $01.1 ]
  $27.0 @s32 = $01.3
  ret $27.0
L44:
  $25.0 @s32 = 8
  $01.1 @s32 = 8
  goto L37
L41:
  $17.0 @s32 = 7
  $01.2 @s32 = 7
  goto L37
L38:
  $09.0 @s32 = 6
  $01.4 @s32 = 6
  goto L37

fun[arkoi] live_values() @s32:
L47:
  $03.0 @s32 = 1
  $02.0 @s32 = 1
  $05.0 @s32 = 2
  $04.0 @s32 = 2
  $07.0 @s32 = 3
  $06.0 @s32 = 3
  $09.0 @s32 = 600
  $08.0 @s32 = 600
  $11.0 @s32 = 600
  $12.0 @s32 = 3
  $13.0 @s32 = div @s32 600, 3
  $10.0 @s32 = $13.0
  $14.0 @s32 = 1
  $15.0 @s32 = 2
  $16.0 @s32 = add @s32 1, 2
  $17.0 @bool = status overflow $16.0
  if $17.0 then L52 else L53
L53:
  $18.0 @s32 = 3
  $19.0 @s32 = add @s32 $16.0, 3
  $20.0 @bool = status overflow $19.0
  if $20.0 then L54 else L55
L55:
  $21.0 @s32 = 600
  $22.0 @s32 = add @s32 $19.0, 600
  $23.0 @bool = status overflow $22.0
  if $23.0 then L56 else L57
L57:
  $24.0 @s32 = $10.0
  $25.0 @s32 = add @s32 $22.0, $24.0
  $26.0 @bool = status overflow $25.0
  if $26.0 then L58 else L59
L59:
  $27.0 @s32 = 806
  $28.0 @bool = neq @s32 $25.0, 806
  if $28.0 then L49 else L50
L50:
  $30.0 @s32 = 0
  $01.0 @s32 = 0
  goto L48
L48:
  $01.1 @s32 = phi [ L50: $01.0, L49: $01.2 ]
  $31.0 @s32 = $01.1
  ret $31.0
L49:
  $29.0 @s32 = 9
  $01.2 @s32 = 9
  goto L48
L58:
  stop "The sum doesn't fit into @s32"
L56:
  stop "The sum doesn't fit into @s32"
L54:
  stop "The sum doesn't fit into @s32"
L52:
  stop "The sum doesn't fit into @s32"

fun[arkoi] nested_division() @s32:
L60:
  $02.0 @s32 = 100
  $03.0 @s32 = 20
  $04.0 @s32 = 3
  $05.0 @s32 = div @s32 20, 3
  $06.0 @s32 = div @s32 100, $05.0
  $07.0 @s32 = 16
  $08.0 @bool = neq @s32 $06.0, 16
  if $08.0 then L62 else L63
L63:
  $10.0 @s32 = 0
  $01.0 @s32 = 0
  goto L61
L61:
  $01.1 @s32 = phi [ L63: $01.0, L62: $01.2 ]
  $11.0 @s32 = $01.1
  ret $11.0
L62:
  $09.0 @s32 = 10
  $01.2 @s32 = 10
  goto L61

