fun[c] main() @s32:
L0:
  $02.0 @f64 = call[arkoi] rax, 0
  $03.0 @f64 = 0.5
  $04.0 @bool = neq @f64 $02.0, 0.5
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @f64 = call[arkoi] xmm0, 0
  $07.0 @f64 = 1.5
  $08.0 @bool = neq @f64 $06.0, 1.5
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @f64 = call[arkoi] offset, 0
  $11.0 @f64 = 2.5
  $12.0 @bool = neq @f64 $10.0, 2.5
  if $12.0 then L8 else L9
L9:
  goto L10
L10:
  $14.0 @f64 = call[arkoi] byte, 0
  $15.0 @f64 = 3.5
  $16.0 @bool = neq @f64 $14.0, 3.5
  if $16.0 then L11 else L12
L12:
  goto L13
L13:
  $18.0 @f64 = call[arkoi] and, 0
  $19.0 @f64 = 4.5
  $20.0 @bool = neq @f64 $18.0, 4.5
  if $20.0 then L14 else L15
L15:
  goto L16
L16:
  $22.0 @f64 = call[arkoi] mod, 0
  $23.0 @f64 = 5.5
  $24.0 @bool = neq @f64 $22.0, 5.5
  if $24.0 then L17 else L18
L18:
  goto L19
L19:
  $26.0 @f64 = call[arkoi] _start, 0
  $27.0 @f64 = 6.5
  $28.0 @bool = neq @f64 $26.0, 6.5
  if $28.0 then L20 else L21
L21:
  goto L22
L22:
  $30.0 @f64 = call[arkoi] L1, 0
  $31.0 @f64 = 7.5
  $32.0 @bool = neq @f64 $30.0, 7.5
  if $32.0 then L23 else L24
L24:
  goto L25
L25:
  $34.0 @f64 = call[arkoi] float0, 0
  $35.0 @f64 = 8.5
  $36.0 @bool = neq @f64 $34.0, 8.5
  if $36.0 then L26 else L27
L27:
  goto L28
L28:
  $38.0 @f64 = call[arkoi] arkoi_rax, 0
  $39.0 @f64 = 9.5
  $40.0 @bool = neq @f64 $38.0, 9.5
  if $40.0 then L29 else L30
L30:
  $42.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.10 @s32 = phi [ L8: $01.8, L14: $01.6, L30: $01.0, L11: $01.7, L17: $01.5, L20: $01.4, L2: $01.11, L26: $01.2, L5: $01.9, L23: $01.3, L29: $01.1 ]
  $43.0 @s32 = $01.10
  ret $43.0
L29:
  $41.0 @s32 = 10
  $01.1 @s32 = 10
  goto L1
L26:
  $37.0 @s32 = 9
  $01.2 @s32 = 9
  goto L1
L23:
  $33.0 @s32 = 8
  $01.3 @s32 = 8
  goto L1
L20:
  $29.0 @s32 = 7
  $01.4 @s32 = 7
  goto L1
L17:
  $25.0 @s32 = 6
  $01.5 @s32 = 6
  goto L1
L14:
  $21.0 @s32 = 5
  $01.6 @s32 = 5
  goto L1
L11:
  $17.0 @s32 = 4
  $01.7 @s32 = 4
  goto L1
L8:
  $13.0 @s32 = 3
  $01.8 @s32 = 3
  goto L1
L5:
  $09.0 @s32 = 2
  $01.9 @s32 = 2
  goto L1
L2:
  $05.0 @s32 = 1
  $01.11 @s32 = 1
  goto L1

fun[arkoi] rax() @f64:
L32:
  $02.0 @f64 = 0.5
  $01.0 @f64 = 0.5
  $03.0 @f64 = 0.5
  ret 0.5

fun[arkoi] xmm0() @f64:
L34:
  $02.0 @f64 = 1.5
  $01.0 @f64 = 1.5
  $03.0 @f64 = 1.5
  ret 1.5

fun[arkoi] offset() @f64:
L36:
  $02.0 @f64 = 2.5
  $01.0 @f64 = 2.5
  $03.0 @f64 = 2.5
  ret 2.5

fun[arkoi] byte() @f64:
L38:
  $02.0 @f64 = 3.5
  $01.0 @f64 = 3.5
  $03.0 @f64 = 3.5
  ret 3.5

fun[arkoi] and() @f64:
L40:
  $02.0 @f64 = 4.5
  $01.0 @f64 = 4.5
  $03.0 @f64 = 4.5
  ret 4.5

fun[arkoi] mod() @f64:
L42:
  $02.0 @f64 = 5.5
  $01.0 @f64 = 5.5
  $03.0 @f64 = 5.5
  ret 5.5

fun[arkoi] _start() @f64:
L44:
  $02.0 @f64 = 6.5
  $01.0 @f64 = 6.5
  $03.0 @f64 = 6.5
  ret 6.5

fun[arkoi] L1() @f64:
L46:
  $02.0 @f64 = 7.5
  $01.0 @f64 = 7.5
  $03.0 @f64 = 7.5
  ret 7.5

fun[arkoi] float0() @f64:
L48:
  $02.0 @f64 = 8.5
  $01.0 @f64 = 8.5
  $03.0 @f64 = 8.5
  ret 8.5

fun[arkoi] arkoi_rax() @f64:
L50:
  $02.0 @f64 = 9.5
  $01.0 @f64 = 9.5
  $03.0 @f64 = 9.5
  ret 9.5

