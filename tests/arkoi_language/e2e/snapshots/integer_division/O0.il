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
  $06.0 @bool = equ @s32 2, 0
  if $06.0 then L22 else L23
L23:
  $07.0 @bool = equ @s32 2, -1
  if $07.0 then L26 else L25
L25:
  $09.0 @s32 = div @s32 -7, 2
  $10.0 @s32 = -3
  $11.0 @bool = neq @s32 $09.0, -3
  if $11.0 then L19 else L20
L20:
  goto L21
L21:
  $13.0 @s32 = 7
  $14.0 @s32 = -2
  $15.0 @bool = equ @s32 -2, 0
  if $15.0 then L30 else L31
L31:
  $16.0 @bool = equ @s32 -2, -1
  if $16.0 then L34 else L33
L33:
  $18.0 @s32 = div @s32 7, -2
  $19.0 @s32 = -3
  $20.0 @bool = neq @s32 $18.0, -3
  if $20.0 then L27 else L28
L28:
  goto L29
L29:
  $22.0 @s32 = -7
  $23.0 @s32 = -7
  $24.0 @bool = equ @s32 -7, 0
  if $24.0 then L38 else L39
L39:
  $25.0 @bool = equ @s32 -7, -1
  if $25.0 then L42 else L41
L41:
  $27.0 @s32 = div @s32 -7, -7
  $28.0 @s32 = 1
  $29.0 @bool = neq @s32 $27.0, 1
  if $29.0 then L35 else L36
L36:
  $31.0 @s32 = 0
  $01.0 @s32 = 0
  goto L18
L18:
  $01.3 @s32 = phi [ L36: $01.0, L19: $01.4, L27: $01.2, L35: $01.1 ]
  $32.0 @s32 = $01.3
  ret $32.0
L35:
  $30.0 @s32 = 3
  $01.1 @s32 = 3
  goto L18
L42:
  $26.0 @bool = equ @s32 -7, -2147483648
  if $26.0 then L40 else L41
L40:
  stop "The quotient doesn't fit into @s32"
L38:
  stop "Division by zero"
L27:
  $21.0 @s32 = 2
  $01.2 @s32 = 2
  goto L18
L34:
  $17.0 @bool = equ @s32 7, -2147483648
  if $17.0 then L32 else L33
L32:
  stop "The quotient doesn't fit into @s32"
L30:
  stop "Division by zero"
L19:
  $12.0 @s32 = 1
  $01.4 @s32 = 1
  goto L18
L26:
  $08.0 @bool = equ @s32 -7, -2147483648
  if $08.0 then L24 else L25
L24:
  stop "The quotient doesn't fit into @s32"
L22:
  stop "Division by zero"

fun[arkoi] unsigned_division() @s32:
L43:
  $03.0 @u32 = 4000000000
  $02.0 @u32 = 4000000000
  $04.0 @u32 = 4000000000
  $05.0 @u32 = 2
  $06.0 @bool = equ @u32 2, 0
  if $06.0 then L48 else L49
L49:
  $07.0 @u32 = div @u32 4000000000, 2
  $08.0 @u32 = 2000000000
  $09.0 @bool = neq @u32 $07.0, 2000000000
  if $09.0 then L45 else L46
L46:
  goto L47
L47:
  $11.0 @u32 = 4000000000
  $12.0 @u32 = 4000000000
  $13.0 @bool = equ @u32 4000000000, 0
  if $13.0 then L53 else L54
L54:
  $14.0 @u32 = div @u32 4000000000, 4000000000
  $15.0 @u32 = 1
  $16.0 @bool = neq @u32 $14.0, 1
  if $16.0 then L50 else L51
L51:
  $18.0 @s32 = 0
  $01.0 @s32 = 0
  goto L44
L44:
  $01.2 @s32 = phi [ L51: $01.0, L45: $01.3, L50: $01.1 ]
  $19.0 @s32 = $01.2
  ret $19.0
L50:
  $17.0 @s32 = 5
  $01.1 @s32 = 5
  goto L44
L53:
  stop "Division by zero"
L45:
  $10.0 @s32 = 4
  $01.3 @s32 = 4
  goto L44
L48:
  stop "Division by zero"

fun[arkoi] wide_division() @s32:
L55:
  $03.0 @s64 = 5000000000
  $02.0 @s64 = 5000000000
  $04.0 @s64 = 5000000000
  $05.0 @s64 = 1000000000
  $06.0 @bool = equ @s64 1000000000, 0
  if $06.0 then L60 else L61
L61:
  $07.0 @bool = equ @s64 1000000000, -1
  if $07.0 then L64 else L63
L63:
  $09.0 @s64 = div @s64 5000000000, 1000000000
  $10.0 @s64 = 5
  $11.0 @bool = neq @s64 $09.0, 5
  if $11.0 then L57 else L58
L58:
  goto L59
L59:
  $14.0 @s64 = -9000000000
  $13.0 @s64 = -9000000000
  $15.0 @s64 = -9000000000
  $16.0 @s64 = 5000000000
  $17.0 @bool = equ @s64 5000000000, 0
  if $17.0 then L68 else L69
L69:
  $18.0 @bool = equ @s64 5000000000, -1
  if $18.0 then L72 else L71
L71:
  $20.0 @s64 = div @s64 -9000000000, 5000000000
  $21.0 @s64 = -1
  $22.0 @bool = neq @s64 $20.0, -1
  if $22.0 then L65 else L66
L66:
  goto L67
L67:
  $25.0 @u64 = 18446744073709551615
  $24.0 @u64 = 18446744073709551615
  $26.0 @u64 = 18446744073709551615
  $27.0 @u64 = 4294967295
  $28.0 @bool = equ @u64 4294967295, 0
  if $28.0 then L76 else L77
L77:
  $29.0 @u64 = div @u64 18446744073709551615, 4294967295
  $30.0 @u64 = 4294967297
  $31.0 @bool = neq @u64 $29.0, 4294967297
  if $31.0 then L73 else L74
L74:
  $33.0 @s32 = 0
  $01.0 @s32 = 0
  goto L56
L56:
  $01.3 @s32 = phi [ L74: $01.0, L57: $01.4, L65: $01.2, L73: $01.1 ]
  $34.0 @s32 = $01.3
  ret $34.0
L73:
  $32.0 @s32 = 8
  $01.1 @s32 = 8
  goto L56
L76:
  stop "Division by zero"
L65:
  $23.0 @s32 = 7
  $01.2 @s32 = 7
  goto L56
L72:
  $19.0 @bool = equ @s64 -9000000000, -9223372036854775808
  if $19.0 then L70 else L71
L70:
  stop "The quotient doesn't fit into @s64"
L68:
  stop "Division by zero"
L57:
  $12.0 @s32 = 6
  $01.4 @s32 = 6
  goto L56
L64:
  $08.0 @bool = equ @s64 5000000000, -9223372036854775808
  if $08.0 then L62 else L63
L62:
  stop "The quotient doesn't fit into @s64"
L60:
  stop "Division by zero"

fun[arkoi] live_values() @s32:
L78:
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
  $13.0 @bool = equ @s32 3, 0
  if $13.0 then L80 else L81
L81:
  $14.0 @bool = equ @s32 3, -1
  if $14.0 then L84 else L83
L83:
  $16.0 @s32 = div @s32 600, 3
  $10.0 @s32 = $16.0
  $17.0 @s32 = 1
  $18.0 @s32 = 2
  $19.0 @s32 = add @s32 1, 2
  $20.0 @bool = status overflow $19.0
  if $20.0 then L88 else L89
L89:
  $21.0 @s32 = 3
  $22.0 @s32 = add @s32 $19.0, 3
  $23.0 @bool = status overflow $22.0
  if $23.0 then L90 else L91
L91:
  $24.0 @s32 = 600
  $25.0 @s32 = add @s32 $22.0, 600
  $26.0 @bool = status overflow $25.0
  if $26.0 then L92 else L93
L93:
  $27.0 @s32 = $10.0
  $28.0 @s32 = add @s32 $25.0, $27.0
  $29.0 @bool = status overflow $28.0
  if $29.0 then L94 else L95
L95:
  $30.0 @s32 = 806
  $31.0 @bool = neq @s32 $28.0, 806
  if $31.0 then L85 else L86
L86:
  $33.0 @s32 = 0
  $01.0 @s32 = 0
  goto L79
L79:
  $01.1 @s32 = phi [ L86: $01.0, L85: $01.2 ]
  $34.0 @s32 = $01.1
  ret $34.0
L85:
  $32.0 @s32 = 9
  $01.2 @s32 = 9
  goto L79
L94:
  stop "The sum doesn't fit into @s32"
L92:
  stop "The sum doesn't fit into @s32"
L90:
  stop "The sum doesn't fit into @s32"
L88:
  stop "The sum doesn't fit into @s32"
L84:
  $15.0 @bool = equ @s32 600, -2147483648
  if $15.0 then L82 else L83
L82:
  stop "The quotient doesn't fit into @s32"
L80:
  stop "Division by zero"

fun[arkoi] nested_division() @s32:
L96:
  $02.0 @s32 = 100
  $03.0 @s32 = 20
  $04.0 @s32 = 3
  $05.0 @bool = equ @s32 3, 0
  if $05.0 then L101 else L102
L102:
  $06.0 @bool = equ @s32 3, -1
  if $06.0 then L105 else L104
L104:
  $08.0 @s32 = div @s32 20, 3
  $09.0 @bool = equ @s32 $08.0, 0
  if $09.0 then L106 else L107
L107:
  $10.0 @bool = equ @s32 $08.0, -1
  if $10.0 then L110 else L109
L109:
  $12.0 @s32 = div @s32 100, $08.0
  $13.0 @s32 = 16
  $14.0 @bool = neq @s32 $12.0, 16
  if $14.0 then L98 else L99
L99:
  $16.0 @s32 = 0
  $01.0 @s32 = 0
  goto L97
L97:
  $01.1 @s32 = phi [ L99: $01.0, L98: $01.2 ]
  $17.0 @s32 = $01.1
  ret $17.0
L98:
  $15.0 @s32 = 10
  $01.2 @s32 = 10
  goto L97
L110:
  $11.0 @bool = equ @s32 100, -2147483648
  if $11.0 then L108 else L109
L108:
  stop "The quotient doesn't fit into @s32"
L106:
  stop "Division by zero"
L105:
  $07.0 @bool = equ @s32 20, -2147483648
  if $07.0 then L103 else L104
L103:
  stop "The quotient doesn't fit into @s32"
L101:
  stop "Division by zero"

