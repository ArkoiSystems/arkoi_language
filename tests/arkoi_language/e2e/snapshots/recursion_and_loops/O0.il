fun[c] main() @s32:
L0:
  $02.0 @s32 = 5
  arg @s32 5
  $04.0 @s32 = call[arkoi] factorial_recursive, 1
  $05.0 @s32 = 120
  $06.0 @bool = neq @s32 $04.0, 120
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  $08.0 @s32 = 5
  arg @s32 5
  $10.0 @s32 = call[arkoi] factorial_while, 1
  $11.0 @s32 = 120
  $12.0 @bool = neq @s32 $10.0, 120
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  $14.0 @s32 = 10
  arg @s32 10
  $16.0 @s32 = call[arkoi] fibonacci, 1
  $17.0 @s32 = 55
  $18.0 @bool = neq @s32 $16.0, 55
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  $20.0 @s32 = 1
  arg @s32 1
  $22.0 @s32 = call[arkoi] classify, 1
  $23.0 @s32 = 10
  $24.0 @bool = neq @s32 $22.0, 10
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  $26.0 @s32 = 2
  arg @s32 2
  $28.0 @s32 = call[arkoi] classify, 1
  $29.0 @s32 = 20
  $30.0 @bool = neq @s32 $28.0, 20
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  $32.0 @s32 = 3
  arg @s32 3
  $34.0 @s32 = call[arkoi] classify, 1
  $35.0 @s32 = 30
  $36.0 @bool = neq @s32 $34.0, 30
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  $38.0 @s32 = 10
  arg @s32 10
  $40.0 @s32 = call[arkoi] sum_of_even, 1
  $41.0 @s32 = 30
  $42.0 @bool = neq @s32 $40.0, 30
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

fun[arkoi] factorial_recursive($n.0 @s32) @s32:
L23:
  $02.0 @s32 = $n.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = 1
  $05.0 @bool = loe @s32 $03.0, 1
  if $05.0 then L25 else L26
L26:
  goto L27
L27:
  $07.0 @s32 = $02.0
  $08.0 @s32 = $02.0
  $09.0 @s32 = 1
  $10.0 @s32 = sub @s32 $08.0, 1
  $11.0 @bool = status overflow $10.0
  if $11.0 then L28 else L29
L29:
  arg @s32 $10.0
  $13.0 @s32 = call[arkoi] factorial_recursive, 1
  $14.0 @s32 = mul @s32 $07.0, $13.0
  $15.0 @bool = status overflow $14.0
  if $15.0 then L30 else L31
L31:
  $01.0 @s32 = $14.0
  goto L24
L24:
  $01.1 @s32 = phi [ L25: $01.2, L31: $01.0 ]
  $16.0 @s32 = $01.1
  ret $16.0
L30:
  stop "The product doesn't fit into @s32"
L28:
  stop "The difference doesn't fit into @s32"
L25:
  $06.0 @s32 = 1
  $01.2 @s32 = 1
  goto L24

fun[arkoi] factorial_while($n.0 @s32) @s32:
L32:
  $02.0 @s32 = $n.0
  $04.0 @s32 = $02.0
  $03.0 @s32 = $04.0
  $06.0 @s32 = 1
  $05.0 @s32 = 1
  goto L34
L34:
  $05.1 @s32 = phi [ L40: $05.2, L32: $05.0 ]
  $03.1 @s32 = phi [ L40: $03.2, L32: $03.0 ]
  $07.0 @s32 = $03.1
  $08.0 @s32 = 1
  $09.0 @bool = gth @s32 $07.0, 1
  if $09.0 then L35 else L36
L36:
  $18.0 @s32 = $05.1
  $01.0 @s32 = $18.0
  $19.0 @s32 = $01.0
  ret $19.0
L35:
  $10.0 @s32 = $05.1
  $11.0 @s32 = $03.1
  $12.0 @s32 = mul @s32 $10.0, $11.0
  $13.0 @bool = status overflow $12.0
  if $13.0 then L37 else L38
L38:
  $05.2 @s32 = $12.0
  $14.0 @s32 = $03.1
  $15.0 @s32 = 1
  $16.0 @s32 = sub @s32 $14.0, 1
  $17.0 @bool = status overflow $16.0
  if $17.0 then L39 else L40
L40:
  $03.2 @s32 = $16.0
  goto L34
L39:
  stop "The difference doesn't fit into @s32"
L37:
  stop "The product doesn't fit into @s32"

fun[arkoi] fibonacci($n.0 @s32) @s32:
L41:
  $02.0 @s32 = $n.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = 1
  $05.0 @bool = loe @s32 $03.0, 1
  if $05.0 then L43 else L44
L44:
  goto L45
L45:
  $07.0 @s32 = $02.0
  $08.0 @s32 = 1
  $09.0 @s32 = sub @s32 $07.0, 1
  $10.0 @bool = status overflow $09.0
  if $10.0 then L46 else L47
L47:
  arg @s32 $09.0
  $12.0 @s32 = call[arkoi] fibonacci, 1
  $13.0 @s32 = $02.0
  $14.0 @s32 = 2
  $15.0 @s32 = sub @s32 $13.0, 2
  $16.0 @bool = status overflow $15.0
  if $16.0 then L48 else L49
L49:
  arg @s32 $15.0
  $18.0 @s32 = call[arkoi] fibonacci, 1
  $19.0 @s32 = add @s32 $12.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L50 else L51
L51:
  $01.0 @s32 = $19.0
  goto L42
L42:
  $01.1 @s32 = phi [ L43: $01.2, L51: $01.0 ]
  $21.0 @s32 = $01.1
  ret $21.0
L50:
  stop "The sum doesn't fit into @s32"
L48:
  stop "The difference doesn't fit into @s32"
L46:
  stop "The difference doesn't fit into @s32"
L43:
  $06.0 @s32 = $02.0
  $01.2 @s32 = $06.0
  goto L42

fun[arkoi] classify($n.0 @s32) @s32:
L52:
  $02.0 @s32 = $n.0
  $03.0 @s32 = $02.0
  $04.0 @s32 = 1
  $05.0 @bool = equ @s32 $03.0, 1
  if $05.0 then L54 else L55
L55:
  $07.0 @s32 = $02.0
  $08.0 @s32 = 2
  $09.0 @bool = equ @s32 $07.0, 2
  if $09.0 then L57 else L58
L58:
  $11.0 @s32 = 30
  $01.0 @s32 = 30
  goto L53
L53:
  $01.2 @s32 = phi [ L54: $01.3, L57: $01.1, L58: $01.0 ]
  $12.0 @s32 = $01.2
  ret $12.0
L57:
  $10.0 @s32 = 20
  $01.1 @s32 = 20
  goto L53
L54:
  $06.0 @s32 = 10
  $01.3 @s32 = 10
  goto L53

fun[arkoi] sum_of_even($limit.0 @s32) @s32:
L60:
  $02.0 @s32 = $limit.0
  $04.0 @s32 = 0
  $03.0 @s32 = 0
  $06.0 @s32 = 0
  $05.0 @s32 = 0
  goto L62
L62:
  $05.1 @s32 = phi [ L80: $05.2, L60: $05.0 ]
  $03.1 @s32 = phi [ L80: $03.2, L60: $03.0 ]
  $07.0 @s32 = $05.1
  $08.0 @s32 = $02.0
  $09.0 @bool = loe @s32 $07.0, $08.0
  if $09.0 then L63 else L64
L64:
  $32.0 @s32 = $03.1
  $01.0 @s32 = $32.0
  $33.0 @s32 = $01.0
  ret $33.0
L63:
  $10.0 @s32 = $05.1
  $11.0 @s32 = $05.1
  $12.0 @s32 = 2
  $13.0 @bool = equ @s32 2, 0
  if $13.0 then L68 else L69
L69:
  $14.0 @bool = equ @s32 2, -1
  if $14.0 then L72 else L71
L71:
  $16.0 @s32 = div @s32 $11.0, 2
  $17.0 @s32 = 2
  $18.0 @s32 = mul @s32 $16.0, 2
  $19.0 @bool = status overflow $18.0
  if $19.0 then L73 else L74
L74:
  $20.0 @s32 = sub @s32 $10.0, $18.0
  $21.0 @bool = status overflow $20.0
  if $21.0 then L75 else L76
L76:
  $22.0 @s32 = 0
  $23.0 @bool = equ @s32 $20.0, 0
  if $23.0 then L65 else L66
L66:
  goto L67
L67:
  $03.2 @s32 = phi [ L78: $03.3, L66: $03.1 ]
  $28.0 @s32 = $05.1
  $29.0 @s32 = 1
  $30.0 @s32 = add @s32 $28.0, 1
  $31.0 @bool = status overflow $30.0
  if $31.0 then L79 else L80
L80:
  $05.2 @s32 = $30.0
  goto L62
L79:
  stop "The sum doesn't fit into @s32"
L65:
  $24.0 @s32 = $03.1
  $25.0 @s32 = $05.1
  $26.0 @s32 = add @s32 $24.0, $25.0
  $27.0 @bool = status overflow $26.0
  if $27.0 then L77 else L78
L78:
  $03.3 @s32 = $26.0
  goto L67
L77:
  stop "The sum doesn't fit into @s32"
L75:
  stop "The difference doesn't fit into @s32"
L73:
  stop "The product doesn't fit into @s32"
L72:
  $15.0 @bool = equ @s32 $11.0, -2147483648
  if $15.0 then L70 else L71
L70:
  stop "The quotient doesn't fit into @s32"
L68:
  stop "Division by zero"

