fun[c] main() @s32:
L0:
  $03.0 @s32 = 2147483000
  $02.0 @s32 = 2147483000
  $05.0 @s32 = 2147483000
  $06.0 @s32 = 600
  $07.0 @s32 = add @s32 2147483000, 600
  $08.0 @bool = status overflow $07.0
  if $08.0 then L2 else L3
L3:
  $04.0 @s32 = $07.0
  $09.0 @s32 = $04.0
  $10.0 @s32 = 2147483600
  $11.0 @bool = neq @s32 $09.0, 2147483600
  if $11.0 then L4 else L5
L5:
  goto L6
L6:
  $14.0 @f64 = 16777217
  $13.0 @f64 = 16777217
  $15.0 @f64 = 16777217
  $16.0 @f64 = 16777216
  $17.0 @f64 = sub @f64 16777217, 16777216
  $18.0 @f64 = 1
  $19.0 @bool = neq @f64 $17.0, 1
  if $19.0 then L7 else L8
L8:
  goto L9
L9:
  $22.0 @u64 = 18446744073709551615
  $23.0 @u64 = cast @u64 18446744073709551615
  $21.0 @u64 = $23.0
  $24.0 @u64 = $21.0
  $25.0 @u64 = 18446744073709551615
  $26.0 @bool = neq @u64 $24.0, 18446744073709551615
  if $26.0 then L10 else L11
L11:
  goto L12
L12:
  $29.0 @u8 = 200
  $30.0 @u8 = cast @u8 200
  $31.0 @u8 = 55
  $32.0 @u8 = cast @u8 55
  $33.0 @u8 = add @u8 $30.0, $32.0
  $34.0 @bool = status overflow $33.0
  if $34.0 then L13 else L14
L14:
  $28.0 @u8 = $33.0
  $35.0 @u8 = $28.0
  $36.0 @u8 = 255
  $37.0 @bool = neq @u8 $35.0, 255
  if $37.0 then L15 else L16
L16:
  goto L17
L17:
  $40.0 @u8 = 65
  $39.0 @u8 = 65
  $41.0 @u8 = 65
  $42.0 @u8 = 1
  $43.0 @u8 = add @u8 65, 1
  $44.0 @bool = status overflow $43.0
  if $44.0 then L21 else L22
L22:
  $45.0 @u8 = 66
  $46.0 @bool = neq @u8 $43.0, 66
  if $46.0 then L18 else L19
L19:
  goto L20
L20:
  $49.0 @s32 = $04.0
  $50.0 @s32 = 2147483000
  $51.0 @bool = gth @s32 $49.0, 2147483000
  $48.0 @bool = $51.0
  $52.0 @bool = $48.0
  $53.0 @bool = equ @bool $52.0, 0
  if $53.0 then L23 else L24
L24:
  goto L25
L25:
  $56.0 @*u8 = "auto"
  $55.0 @*u8 = $56.0
  $57.0 @*u8 = $55.0
  arg @*u8 $57.0
  $59.0 @*u8 = call[arkoi] keep, 1
  $61.0 @u16 = 10
  $62.0 @u16 = cast @u16 10
  arg @u16 $62.0
  $64.0 @u16 = call[arkoi] halve, 1
  $60.0 @u16 = $64.0
  $65.0 @u16 = $60.0
  $66.0 @u16 = 5
  $67.0 @bool = neq @u16 $65.0, 5
  if $67.0 then L26 else L27
L27:
  $70.0 @s32 = 0
  $69.0 @s32 = 0
  goto L29
L29:
  $69.1 @s32 = phi [ L27: $69.0, L33: $69.2 ]
  $71.0 @s32 = $69.1
  $72.0 @s32 = 10
  $73.0 @bool = lth @s32 $71.0, 10
  if $73.0 then L30 else L31
L31:
  $78.0 @s32 = $69.1
  $79.0 @s32 = 10
  $80.0 @bool = neq @s32 $78.0, 10
  if $80.0 then L34 else L35
L35:
  $82.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.8 @s32 = phi [ L4: $01.9, L10: $01.6, L15: $01.5, L35: $01.0, L18: $01.4, L26: $01.2, L7: $01.7, L23: $01.3, L34: $01.1 ]
  $83.0 @s32 = $01.8
  ret $83.0
L34:
  $81.0 @s32 = 8
  $01.1 @s32 = 8
  goto L1
L30:
  $74.0 @s32 = $69.1
  $75.0 @s32 = 1
  $76.0 @s32 = add @s32 $74.0, 1
  $77.0 @bool = status overflow $76.0
  if $77.0 then L32 else L33
L33:
  $69.2 @s32 = $76.0
  goto L29
L32:
  stop "The sum doesn't fit into @s32"
L26:
  $68.0 @s32 = 7
  $01.2 @s32 = 7
  goto L1
L23:
  $54.0 @s32 = 6
  $01.3 @s32 = 6
  goto L1
L18:
  $47.0 @s32 = 5
  $01.4 @s32 = 5
  goto L1
L21:
  stop "The sum doesn't fit into @u8"
L15:
  $38.0 @s32 = 4
  $01.5 @s32 = 4
  goto L1
L13:
  stop "The sum doesn't fit into @u8"
L10:
  $27.0 @s32 = 3
  $01.6 @s32 = 3
  goto L1
L7:
  $20.0 @s32 = 2
  $01.7 @s32 = 2
  goto L1
L4:
  $12.0 @s32 = 1
  $01.9 @s32 = 1
  goto L1
L2:
  stop "The sum doesn't fit into @s32"

fun[arkoi] halve($value.0 @u16) @u16:
L37:
  $02.0 @u16 = $value.0
  $03.0 @u16 = $02.0
  $04.0 @u16 = 2
  $05.0 @bool = equ @u16 2, 0
  if $05.0 then L39 else L40
L40:
  $06.0 @u16 = div @u16 $03.0, 2
  $01.0 @u16 = $06.0
  $07.0 @u16 = $01.0
  ret $07.0
L39:
  stop "Division by zero"

fun[arkoi] keep($text.0 @*u8) @*u8:
L41:
  $02.0 @*u8 = $text.0
  $03.0 @*u8 = $02.0
  $01.0 @*u8 = $03.0
  $04.0 @*u8 = $01.0
  ret $04.0

