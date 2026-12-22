fun[c] main() @s32:
L0:
  arg @s32 5
  $04.0 @s32 = call[arkoi] return_in_loop, 1
  $06.0 @bool = neq @s32 $04.0, 5
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 20
  $10.0 @s32 = call[arkoi] return_in_loop, 1
  $12.0 @bool = neq @s32 $10.0, 99
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s32 5
  $16.0 @s32 = call[arkoi] return_after_loop_body, 1
  $18.0 @bool = neq @s32 $16.0, 6
  if $18.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s32 0
  $22.0 @s32 = call[arkoi] loop_in_branches, 1
  $24.0 @bool = neq @s32 $22.0, 10
  if $24.0 then L11 else L12
L12:
  goto L13
L13:
  arg @s32 1
  $28.0 @s32 = call[arkoi] loop_in_branches, 1
  $30.0 @bool = neq @s32 $28.0, 20
  if $30.0 then L14 else L15
L15:
  goto L16
L16:
  arg @s32 2
  $34.0 @s32 = call[arkoi] loop_in_branches, 1
  $36.0 @bool = neq @s32 $34.0, 2
  if $36.0 then L17 else L18
L18:
  goto L19
L19:
  arg @s32 10
  $40.0 @s32 = call[arkoi] branch_ends_loop, 1
  $42.0 @bool = neq @s32 $40.0, 5
  if $42.0 then L20 else L21
L21:
  goto L22
L22:
  arg @s32 4
  $46.0 @s32 = call[arkoi] nested_loops, 1
  $48.0 @bool = neq @s32 $46.0, 12
  if $48.0 then L23 else L24
L24:
  goto L25
L25:
  arg @s32 1
  $52.0 @s32 = call[arkoi] unreachable_code, 1
  $54.0 @bool = neq @s32 $52.0, 10
  if $54.0 then L26 else L27
L27:
  goto L28
L28:
  arg @s32 2
  $58.0 @s32 = call[arkoi] unreachable_code, 1
  $60.0 @bool = neq @s32 $58.0, 20
  if $60.0 then L29 else L30
L30:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.10 @s32 = phi [ L8: $01.8, L14: $01.6, L30: $01.0, L11: $01.7, L17: $01.5, L20: $01.4, L2: $01.11, L26: $01.2, L5: $01.9, L23: $01.3, L29: $01.1 ]
  ret $01.10
L29:
  $01.1 @s32 = 10
  goto L1
L26:
  $01.2 @s32 = 9
  goto L1
L23:
  $01.3 @s32 = 8
  goto L1
L20:
  $01.4 @s32 = 7
  goto L1
L17:
  $01.5 @s32 = 6
  goto L1
L14:
  $01.6 @s32 = 5
  goto L1
L11:
  $01.7 @s32 = 4
  goto L1
L8:
  $01.8 @s32 = 3
  goto L1
L5:
  $01.9 @s32 = 2
  goto L1
L2:
  $01.11 @s32 = 1
  goto L1

fun[arkoi] return_in_loop($n.0 @s32) @s32:
L32:
  $02.0 @s32 = $n.0
  goto L34
L34:
  $05.0 @bool = lth @s32 $02.0, 10
  if $05.0 then L35 else L36
L36:
  $01.0 @s32 = 99
  goto L33
L33:
  $01.1 @s32 = phi [ L35: $01.2, L36: $01.0 ]
  ret $01.1
L35:
  $01.2 @s32 = $02.0
  goto L33

fun[arkoi] return_after_loop_body($n.0 @s32) @s32:
L37:
  $02.0 @s32 = $n.0
  goto L39
L39:
  $05.0 @bool = lth @s32 $02.0, 10
  if $05.0 then L40 else L41
L41:
  $01.0 @s32 = 99
  goto L38
L38:
  $01.1 @s32 = phi [ L40: $01.2, L41: $01.0 ]
  ret $01.1
L40:
  $08.0 @s32 = add @s32 $02.0, 1
  $01.2 @s32 = $08.0
  goto L38

fun[arkoi] loop_in_branches($n.0 @s32) @s32:
L42:
  $02.0 @s32 = $n.0
  $03.0 @s32 = $02.0
  $07.0 @bool = equ @s32 $02.0, 0
  if $07.0 then L44 else L45
L45:
  $16.0 @bool = equ @s32 $02.0, 1
  if $16.0 then L50 else L51
L51:
  goto L52
L52:
  $03.1 @s32 = phi [ L55: $03.2, L51: $03.0 ]
  goto L46
L46:
  $03.4 @s32 = phi [ L49: $03.5, L52: $03.1 ]
  ret $03.4
L50:
  goto L53
L53:
  $03.2 @s32 = phi [ L54: $03.3, L50: $03.0 ]
  $19.0 @bool = lth @s32 $03.2, 20
  if $19.0 then L54 else L55
L55:
  goto L52
L54:
  $22.0 @s32 = add @s32 $03.2, 1
  $03.3 @s32 = $22.0
  goto L53
L44:
  goto L47
L47:
  $03.5 @s32 = phi [ L48: $03.6, L44: $03.0 ]
  $10.0 @bool = lth @s32 $03.5, 10
  if $10.0 then L48 else L49
L49:
  goto L46
L48:
  $13.0 @s32 = add @s32 $03.5, 1
  $03.6 @s32 = $13.0
  goto L47

fun[arkoi] branch_ends_loop($limit.0 @s32) @s32:
L56:
  $02.0 @s32 = $limit.0
  $03.0 @s32 = 0
  $05.0 @s32 = 0
  goto L58
L58:
  $05.1 @s32 = phi [ L63: $05.2, L56: $05.0 ]
  $03.1 @s32 = phi [ L63: $03.2, L56: $03.0 ]
  $09.0 @bool = lth @s32 $05.1, $02.0
  if $09.0 then L59 else L60
L60:
  ret $03.1
L59:
  $12.0 @s32 = add @s32 $05.1, 1
  $05.2 @s32 = $12.0
  $15.0 @s32 = div @s32 $12.0, 2
  $17.0 @s32 = mul @s32 $15.0, 2
  $19.0 @bool = equ @s32 $17.0, $12.0
  if $19.0 then L61 else L62
L62:
  goto L63
L63:
  $03.2 @s32 = phi [ L61: $03.3, L62: $03.1 ]
  goto L58
L61:
  $22.0 @s32 = add @s32 $03.1, 1
  $03.3 @s32 = $22.0
  goto L63

fun[arkoi] nested_loops($n.0 @s32) @s32:
L64:
  $02.0 @s32 = $n.0
  $03.0 @s32 = 0
  $05.0 @s32 = 0
  goto L66
L66:
  $05.1 @s32 = phi [ L71: $05.2, L64: $05.0 ]
  $03.1 @s32 = phi [ L71: $03.2, L64: $03.0 ]
  $09.0 @bool = lth @s32 $05.1, $02.0
  if $09.0 then L67 else L68
L68:
  ret $03.1
L67:
  $12.0 @s32 = add @s32 $05.1, 1
  $05.2 @s32 = $12.0
  $13.0 @s32 = 0
  goto L69
L69:
  $13.1 @s32 = phi [ L70: $13.2, L67: $13.0 ]
  $03.2 @s32 = phi [ L70: $03.3, L67: $03.1 ]
  $17.0 @bool = lth @s32 $13.1, 3
  if $17.0 then L70 else L71
L71:
  goto L66
L70:
  $20.0 @s32 = add @s32 $13.1, 1
  $13.2 @s32 = $20.0
  $23.0 @s32 = add @s32 $03.2, 1
  $03.3 @s32 = $23.0
  goto L69

fun[arkoi] unreachable_code($n.0 @s32) @s32:
L72:
  $02.0 @s32 = $n.0
  $05.0 @bool = equ @s32 $02.0, 1
  if $05.0 then L74 else L75
L75:
  $01.0 @s32 = 20
  goto L73
L73:
  $01.1 @s32 = phi [ L74: $01.2, L75: $01.0 ]
  ret $01.1
L74:
  $01.2 @s32 = 10
  goto L73

