fun[c] main() @s32:
L0:
  arg @s32 5
  $04.0 @s32 = call[arkoi] factorial_recursive, 1
  $06.0 @bool = neq @s32 $04.0, 120
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 5
  $10.0 @s32 = call[arkoi] factorial_while, 1
  $12.0 @bool = neq @s32 $10.0, 120
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s32 10
  $16.0 @s32 = call[arkoi] fibonacci, 1
  $18.0 @bool = neq @s32 $16.0, 55
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s32 1
  $22.0 @s32 = call[arkoi] classify, 1
  $24.0 @bool = neq @s32 $22.0, 10
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s32 2
  $28.0 @s32 = call[arkoi] classify, 1
  $30.0 @bool = neq @s32 $28.0, 20
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s32 3
  $34.0 @s32 = call[arkoi] classify, 1
  $36.0 @bool = neq @s32 $34.0, 30
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  arg @s32 10
  $40.0 @s32 = call[arkoi] sum_of_even, 1
  $42.0 @bool = neq @s32 $40.0, 30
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

fun[arkoi] factorial_recursive($n.0 @s32) @s32:
L23:
  $02.0 @s32 = $n.0
  $05.0 @bool = loe @s32 $02.0, 1
  if $05.0 then L25 else L26
L26:
  goto L27
L27:
  $10.0 @s32 = sub @s32 $02.0, 1
  $11.0 @bool = status overflow $10.0
  if $11.0 then L28 else L29
L29:
  arg @s32 $10.0
  $13.0 @s32 = call[arkoi] factorial_recursive, 1
  $14.0 @s32 = mul @s32 $02.0, $13.0
  goto L24
L24:
  $01.1 @s32 = phi [ L25: $01.2, L29: $14.0 ]
  ret $01.1
L28:
  stop "The difference doesn't fit into @s32"
L25:
  $01.2 @s32 = 1
  goto L24

fun[arkoi] factorial_while($n.0 @s32) @s32:
L30:
  $02.0 @s32 = $n.0
  $03.0 @s32 = 1
  goto L32
L32:
  $03.1 @s32 = phi [ L36: $03.2, L30: $03.0 ]
  $02.1 @s32 = phi [ L36: $02.2, L30: $02.0 ]
  $07.0 @bool = gth @s32 $02.1, 1
  if $07.0 then L33 else L34
L34:
  ret $03.1
L33:
  $10.0 @s32 = mul @s32 $03.1, $02.1
  $03.2 @s32 = $10.0
  $13.0 @s32 = sub @s32 $02.1, 1
  $14.0 @bool = status overflow $13.0
  if $14.0 then L35 else L36
L36:
  $02.2 @s32 = $13.0
  goto L32
L35:
  stop "The difference doesn't fit into @s32"

fun[arkoi] fibonacci($n.0 @s32) @s32:
L37:
  $02.0 @s32 = $n.0
  $05.0 @bool = loe @s32 $02.0, 1
  if $05.0 then L39 else L40
L40:
  goto L41
L41:
  $09.0 @s32 = sub @s32 $02.0, 1
  $10.0 @bool = status overflow $09.0
  if $10.0 then L42 else L43
L43:
  arg @s32 $09.0
  $12.0 @s32 = call[arkoi] fibonacci, 1
  $15.0 @s32 = sub @s32 $02.0, 2
  $16.0 @bool = status overflow $15.0
  if $16.0 then L44 else L45
L45:
  arg @s32 $15.0
  $18.0 @s32 = call[arkoi] fibonacci, 1
  $19.0 @s32 = add @s32 $12.0, $18.0
  $20.0 @bool = status overflow $19.0
  if $20.0 then L46 else L47
L47:
  goto L38
L38:
  $01.1 @s32 = phi [ L39: $01.2, L47: $19.0 ]
  ret $01.1
L46:
  stop "The sum doesn't fit into @s32"
L44:
  stop "The difference doesn't fit into @s32"
L42:
  stop "The difference doesn't fit into @s32"
L39:
  $01.2 @s32 = $02.0
  goto L38

fun[arkoi] classify($n.0 @s32) @s32:
L48:
  $02.0 @s32 = $n.0
  $05.0 @bool = equ @s32 $02.0, 1
  if $05.0 then L50 else L51
L51:
  $09.0 @bool = equ @s32 $02.0, 2
  if $09.0 then L53 else L54
L54:
  $01.0 @s32 = 30
  goto L49
L49:
  $01.2 @s32 = phi [ L50: $01.3, L53: $01.1, L54: $01.0 ]
  ret $01.2
L53:
  $01.1 @s32 = 20
  goto L49
L50:
  $01.3 @s32 = 10
  goto L49

fun[arkoi] sum_of_even($limit.0 @s32) @s32:
L56:
  $02.0 @s32 = $limit.0
  $03.0 @s32 = 0
  $05.0 @s32 = 0
  goto L58
L58:
  $05.1 @s32 = phi [ L69: $05.2, L56: $05.0 ]
  $03.1 @s32 = phi [ L69: $03.2, L56: $03.0 ]
  $09.0 @bool = loe @s32 $05.1, $02.0
  if $09.0 then L59 else L60
L60:
  ret $03.1
L59:
  $13.0 @s32 = div @s32 $05.1, 2
  $15.0 @s32 = mul @s32 $13.0, 2
  $16.0 @s32 = sub @s32 $05.1, $15.0
  $17.0 @bool = status overflow $16.0
  if $17.0 then L64 else L65
L65:
  $19.0 @bool = equ @s32 $16.0, 0
  if $19.0 then L61 else L62
L62:
  goto L63
L63:
  $03.2 @s32 = phi [ L67: $03.3, L62: $03.1 ]
  $26.0 @s32 = add @s32 $05.1, 1
  $27.0 @bool = status overflow $26.0
  if $27.0 then L68 else L69
L69:
  $05.2 @s32 = $26.0
  goto L58
L68:
  stop "The sum doesn't fit into @s32"
L61:
  $22.0 @s32 = add @s32 $03.1, $05.1
  $23.0 @bool = status overflow $22.0
  if $23.0 then L66 else L67
L67:
  $03.3 @s32 = $22.0
  goto L63
L66:
  stop "The sum doesn't fit into @s32"
L64:
  stop "The difference doesn't fit into @s32"

