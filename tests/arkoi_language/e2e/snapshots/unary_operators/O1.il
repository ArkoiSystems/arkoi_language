fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] integers, 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] floats, 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] precedence, 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @s32 = call[arkoi] plus, 0
  $16.0 @bool = neq @s32 $14.0, 0
  if $16.0 then L11 else L12
L12:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.4 @s32 = phi [ L12: $01.0, L2: $01.5, L5: $01.3, L8: $01.2, L11: $01.1 ]
  ret $01.4
L11:
  $17.0 @s32 = call[arkoi] plus, 0
  $01.1 @s32 = $17.0
  goto L1
L8:
  $13.0 @s32 = call[arkoi] precedence, 0
  $01.2 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] floats, 0
  $01.3 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] integers, 0
  $01.5 @s32 = $05.0
  goto L1

fun[arkoi] integers() @s32:
L14:
  $02.0 @s32 = 5
  $05.0 @s32 = sub @s32 0, 5
  $07.0 @bool = neq @s32 $05.0, -5
  if $07.0 then L16 else L17
L17:
  goto L18
L18:
  $10.0 @s32 = sub @s32 0, $02.0
  $11.0 @s32 = sub @s32 0, $10.0
  $13.0 @bool = neq @s32 $11.0, 5
  if $13.0 then L19 else L20
L20:
  goto L21
L21:
  $18.0 @s64 = sub @s64 0, -9000000000
  $20.0 @bool = neq @s64 $18.0, 9000000000
  if $20.0 then L22 else L23
L23:
  goto L24
L24:
  $26.0 @s32 = sub @s32 0, 200
  $28.0 @bool = neq @s32 $26.0, -200
  if $28.0 then L25 else L26
L26:
  goto L27
L27:
  $32.0 @s32 = sub @s32 0, 1
  $34.0 @bool = neq @s32 $32.0, -1
  if $34.0 then L28 else L29
L29:
  goto L30
L30:
  $39.0 @u32 = sub @u32 0, 1
  $41.0 @bool = neq @u32 $39.0, 4294967295
  if $41.0 then L31 else L32
L32:
  $01.0 @s32 = 0
  goto L15
L15:
  $01.6 @s32 = phi [ L32: $01.0, L16: $01.7, L19: $01.5, L22: $01.4, L25: $01.3, L28: $01.2, L31: $01.1 ]
  ret $01.6
L31:
  $01.1 @s32 = 6
  goto L15
L28:
  $01.2 @s32 = 5
  goto L15
L25:
  $01.3 @s32 = 4
  goto L15
L22:
  $01.4 @s32 = 3
  goto L15
L19:
  $01.5 @s32 = 2
  goto L15
L16:
  $01.7 @s32 = 1
  goto L15

fun[arkoi] floats() @s32:
L34:
  $05.0 @f64 = sub @f64 -0, 1.5
  $07.0 @bool = neq @f64 $05.0, -1.5
  if $07.0 then L36 else L37
L37:
  goto L38
L38:
  $12.0 @f32 = sub @f32 -0, 0.25
  $14.0 @bool = neq @f32 $12.0, -0.25
  if $14.0 then L39 else L40
L40:
  goto L41
L41:
  $20.0 @f64 = sub @f64 -0, 0
  $21.0 @f64 = div @f64 1, $20.0
  $23.0 @bool = gth @f64 $21.0, 0
  if $23.0 then L42 else L43
L43:
  $01.0 @s32 = 0
  goto L35
L35:
  $01.3 @s32 = phi [ L36: $01.4, L39: $01.2, L43: $01.0, L42: $01.1 ]
  ret $01.3
L42:
  $01.1 @s32 = 9
  goto L35
L39:
  $01.2 @s32 = 8
  goto L35
L36:
  $01.4 @s32 = 7
  goto L35

fun[arkoi] precedence() @s32:
L45:
  $02.0 @s32 = 3
  $05.0 @s32 = sub @s32 0, 3
  $07.0 @s32 = mul @s32 $05.0, 2
  $09.0 @bool = neq @s32 $07.0, -6
  if $09.0 then L47 else L48
L48:
  goto L49
L49:
  $13.0 @s32 = sub @s32 0, $02.0
  $14.0 @s32 = mul @s32 2, $13.0
  $16.0 @bool = neq @s32 $14.0, -6
  if $16.0 then L50 else L51
L51:
  goto L52
L52:
  $20.0 @s32 = add @s32 $02.0, 1
  $21.0 @s32 = sub @s32 0, $20.0
  $23.0 @bool = neq @s32 $21.0, -4
  if $23.0 then L53 else L54
L54:
  goto L55
L55:
  $27.0 @s32 = sub @s32 0, $02.0
  $28.0 @s32 = sub @s32 10, $27.0
  $30.0 @bool = neq @s32 $28.0, 13
  if $30.0 then L56 else L57
L57:
  goto L58
L58:
  $34.0 @s32 = sub @s32 0, 5
  $37.0 @bool = neq @s32 $34.0, -5
  if $37.0 then L59 else L60
L60:
  $01.0 @s32 = 0
  goto L46
L46:
  $01.5 @s32 = phi [ L60: $01.0, L50: $01.4, L47: $01.6, L53: $01.3, L56: $01.2, L59: $01.1 ]
  ret $01.5
L59:
  $01.1 @s32 = 14
  goto L46
L56:
  $01.2 @s32 = 13
  goto L46
L53:
  $01.3 @s32 = 12
  goto L46
L50:
  $01.4 @s32 = 11
  goto L46
L47:
  $01.6 @s32 = 10
  goto L46

fun[arkoi] plus() @s32:
L62:
  $02.0 @s32 = -5
  $06.0 @bool = neq @s32 -5, -5
  if $06.0 then L64 else L65
L65:
  goto L66
L66:
  $13.0 @s32 = add @s32 200, 100
  $15.0 @bool = neq @s32 $13.0, 300
  if $15.0 then L67 else L68
L68:
  goto L69
L69:
  $21.0 @bool = neq @f64 -1.5, -1.5
  if $21.0 then L70 else L71
L71:
  goto L72
L72:
  $24.0 @s32 = sub @s32 0, $02.0
  $26.0 @bool = neq @s32 $24.0, 5
  if $26.0 then L73 else L74
L74:
  goto L75
L75:
  $32.0 @bool = neq @s32 5, 5
  if $32.0 then L76 else L77
L77:
  $01.0 @s32 = 0
  goto L63
L63:
  $01.5 @s32 = phi [ L77: $01.0, L64: $01.6, L67: $01.4, L70: $01.3, L73: $01.2, L76: $01.1 ]
  ret $01.5
L76:
  $01.1 @s32 = 19
  goto L63
L73:
  $01.2 @s32 = 18
  goto L63
L70:
  $01.3 @s32 = 17
  goto L63
L67:
  $01.4 @s32 = 16
  goto L63
L64:
  $01.6 @s32 = 15
  goto L63

