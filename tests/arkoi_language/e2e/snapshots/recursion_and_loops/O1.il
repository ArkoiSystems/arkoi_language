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
  $10.0 @s32 = sub @s32 $02.0, 1
  arg @s32 $10.0
  $12.0 @s32 = call[arkoi] factorial_recursive, 1
  $13.0 @s32 = mul @s32 $02.0, $12.0
  $01.0 @s32 = $13.0
  goto L24
L24:
  $01.1 @s32 = phi [ L26: $01.0, L25: $01.2 ]
  ret $01.1
L25:
  $01.2 @s32 = 1
  goto L24

fun[arkoi] factorial_while($n.0 @s32) @s32:
L28:
  $02.0 @s32 = $n.0
  $03.0 @s32 = 1
  goto L30
L30:
  $03.1 @s32 = phi [ L31: $03.2, L28: $03.0 ]
  $02.1 @s32 = phi [ L31: $02.2, L28: $02.0 ]
  $07.0 @bool = gth @s32 $02.1, 1
  if $07.0 then L31 else L32
L32:
  ret $03.1
L31:
  $10.0 @s32 = mul @s32 $03.1, $02.1
  $03.2 @s32 = $10.0
  $13.0 @s32 = sub @s32 $02.1, 1
  $02.2 @s32 = $13.0
  goto L30

fun[arkoi] fibonacci($n.0 @s32) @s32:
L33:
  $02.0 @s32 = $n.0
  $05.0 @bool = loe @s32 $02.0, 1
  if $05.0 then L35 else L36
L36:
  $09.0 @s32 = sub @s32 $02.0, 1
  arg @s32 $09.0
  $11.0 @s32 = call[arkoi] fibonacci, 1
  $14.0 @s32 = sub @s32 $02.0, 2
  arg @s32 $14.0
  $16.0 @s32 = call[arkoi] fibonacci, 1
  $17.0 @s32 = add @s32 $11.0, $16.0
  $01.0 @s32 = $17.0
  goto L34
L34:
  $01.1 @s32 = phi [ L36: $01.0, L35: $01.2 ]
  ret $01.1
L35:
  $01.2 @s32 = $02.0
  goto L34

fun[arkoi] classify($n.0 @s32) @s32:
L38:
  $02.0 @s32 = $n.0
  $05.0 @bool = equ @s32 $02.0, 1
  if $05.0 then L40 else L41
L41:
  $09.0 @bool = equ @s32 $02.0, 2
  if $09.0 then L43 else L44
L44:
  $01.0 @s32 = 30
  goto L39
L39:
  $01.2 @s32 = phi [ L40: $01.3, L43: $01.1, L44: $01.0 ]
  ret $01.2
L43:
  $01.1 @s32 = 20
  goto L39
L40:
  $01.3 @s32 = 10
  goto L39

fun[arkoi] sum_of_even($limit.0 @s32) @s32:
L46:
  $02.0 @s32 = $limit.0
  $03.0 @s32 = 0
  $05.0 @s32 = 0
  goto L48
L48:
  $05.1 @s32 = phi [ L53: $05.2, L46: $05.0 ]
  $03.1 @s32 = phi [ L53: $03.2, L46: $03.0 ]
  $09.0 @bool = loe @s32 $05.1, $02.0
  if $09.0 then L49 else L50
L50:
  ret $03.1
L49:
  $13.0 @s32 = div @s32 $05.1, 2
  $15.0 @s32 = mul @s32 $13.0, 2
  $16.0 @s32 = sub @s32 $05.1, $15.0
  $18.0 @bool = equ @s32 $16.0, 0
  if $18.0 then L51 else L52
L52:
  goto L53
L53:
  $03.2 @s32 = phi [ L51: $03.3, L52: $03.1 ]
  $24.0 @s32 = add @s32 $05.1, 1
  $05.2 @s32 = $24.0
  goto L48
L51:
  $21.0 @s32 = add @s32 $03.1, $05.1
  $03.3 @s32 = $21.0
  goto L53

