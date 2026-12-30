fun[c] main() @s32:
L0:
  $03.0 @s32 = 41
  $02.0 @s32 = 41
  $04.0 @s32 = 41
  $05.0 @s32 = 1
  $06.0 @s32 = add @s32 41, 1
  $07.0 @bool = status overflow $06.0
  if $07.0 then L5 else L6
L6:
  $08.0 @s32 = 42
  $09.0 @bool = neq @s32 $06.0, 42
  if $09.0 then L2 else L3
L3:
  goto L4
L4:
  $11.0 @s32 = 41
  $12.0 @s32 = 1
  $13.0 @s32 = sub @s32 41, 1
  $14.0 @bool = status overflow $13.0
  if $14.0 then L10 else L11
L11:
  $15.0 @s32 = 40
  $16.0 @bool = neq @s32 $13.0, 40
  if $16.0 then L7 else L8
L8:
  goto L9
L9:
  $18.0 @s32 = 41
  $19.0 @s32 = -1
  $20.0 @s32 = sub @s32 41, -1
  $21.0 @bool = status overflow $20.0
  if $21.0 then L15 else L16
L16:
  $22.0 @s32 = 42
  $23.0 @bool = neq @s32 $20.0, 42
  if $23.0 then L12 else L13
L13:
  goto L14
L14:
  $25.0 @s32 = -1
  $26.0 @s32 = 1
  $27.0 @s32 = add @s32 -1, 1
  $28.0 @bool = status overflow $27.0
  if $28.0 then L20 else L21
L21:
  $29.0 @s32 = 0
  $30.0 @bool = neq @s32 $27.0, 0
  if $30.0 then L17 else L18
L18:
  goto L19
L19:
  $32.0 @u8 = 101
  $33.0 @s32 = cast @u8 101
  $34.0 @s32 = 101
  $35.0 @bool = neq @s32 $33.0, 101
  if $35.0 then L22 else L23
L23:
  goto L24
L24:
  $37.0 @u8 = 46
  $38.0 @s32 = cast @u8 46
  $39.0 @s32 = 46
  $40.0 @bool = neq @s32 $38.0, 46
  if $40.0 then L25 else L26
L26:
  goto L27
L27:
  $42.0 @u8 = 69
  $43.0 @s32 = cast @u8 69
  $44.0 @s32 = 69
  $45.0 @bool = neq @s32 $43.0, 69
  if $45.0 then L28 else L29
L29:
  goto L30
L30:
  $48.0 @u32 = 0
  $47.0 @u32 = 0
  $49.0 @u32 = 0
  $50.0 @u32 = 0
  $51.0 @bool = neq @u32 0, 0
  if $51.0 then L31 else L32
L32:
  goto L33
L33:
  $53.0 @s32 = 255
  $54.0 @s32 = 10
  $55.0 @s32 = add @s32 255, 10
  $56.0 @bool = status overflow $55.0
  if $56.0 then L37 else L38
L38:
  $57.0 @s32 = 15
  $58.0 @s32 = add @s32 $55.0, 15
  $59.0 @bool = status overflow $58.0
  if $59.0 then L39 else L40
L40:
  $60.0 @s32 = 1000
  $61.0 @s32 = 720
  $62.0 @s32 = sub @s32 1000, 720
  $63.0 @bool = status overflow $62.0
  if $63.0 then L41 else L42
L42:
  $64.0 @bool = neq @s32 $58.0, $62.0
  if $64.0 then L34 else L35
L35:
  goto L36
L36:
  $66.0 @u8 = 5
  $67.0 @u8 = cast @u8 5
  $68.0 @u8 = 1
  $69.0 @u8 = sub @u8 $67.0, 1
  $70.0 @bool = status overflow $69.0
  if $70.0 then L46 else L47
L47:
  $71.0 @u8 = 4
  $72.0 @bool = neq @u8 $69.0, 4
  if $72.0 then L43 else L44
L44:
  goto L45
L45:
  $74.0 @f64 = 0.1
  $75.0 @f64 = 0.2
  $76.0 @f64 = add @f64 0.1, 0.2
  $77.0 @f64 = 0.3
  $78.0 @bool = equ @f64 $76.0, 0.3
  if $78.0 then L48 else L49
L49:
  goto L50
L50:
  $80.0 @bool = 0
  $81.0 @u8 = 10
  $82.0 @s32 = cast @u8 10
  $83.0 @s32 = 10
  $84.0 @bool = neq @s32 $82.0, 10
  if $84.0 then L54 else L55
L55:
  $85.0 @u8 = 0
  $86.0 @s32 = cast @u8 0
  $87.0 @s32 = 0
  $88.0 @bool = neq @s32 $86.0, 0
  if $88.0 then L54 else L56
L56:
  $80.1 @bool = phi [ L54: $80.2, L55: $80.0 ]
  $89.0 @bool = $80.1
  if $89.0 then L51 else L52
L52:
  goto L53
L53:
  $91.0 @bool = 0
  $92.0 @u8 = 92
  $93.0 @s32 = cast @u8 92
  $94.0 @s32 = 92
  $95.0 @bool = neq @s32 $93.0, 92
  if $95.0 then L60 else L61
L61:
  $96.0 @u8 = 39
  $97.0 @s32 = cast @u8 39
  $98.0 @s32 = 39
  $99.0 @bool = neq @s32 $97.0, 39
  if $99.0 then L60 else L62
L62:
  $91.1 @bool = phi [ L60: $91.2, L61: $91.0 ]
  $100.0 @bool = $91.1
  if $100.0 then L57 else L58
L58:
  $102.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.13 @s32 = phi [ L58: $01.0, L2: $01.14, L17: $01.10, L25: $01.8, L51: $01.2, L48: $01.3, L34: $01.5, L7: $01.12, L43: $01.4, L31: $01.6, L22: $01.9, L57: $01.1, L28: $01.7, L12: $01.11 ]
  $103.0 @s32 = $01.13
  ret $103.0
L57:
  $101.0 @s32 = 13
  $01.1 @s32 = 13
  goto L1
L60:
  $91.2 @bool = 1
  goto L62
L51:
  $90.0 @s32 = 12
  $01.2 @s32 = 12
  goto L1
L54:
  $80.2 @bool = 1
  goto L56
L48:
  $79.0 @s32 = 11
  $01.3 @s32 = 11
  goto L1
L43:
  $73.0 @s32 = 10
  $01.4 @s32 = 10
  goto L1
L46:
  stop "The difference doesn't fit into @u8"
L34:
  $65.0 @s32 = 9
  $01.5 @s32 = 9
  goto L1
L41:
  stop "The difference doesn't fit into @s32"
L39:
  stop "The sum doesn't fit into @s32"
L37:
  stop "The sum doesn't fit into @s32"
L31:
  $52.0 @s32 = 8
  $01.6 @s32 = 8
  goto L1
L28:
  $46.0 @s32 = 7
  $01.7 @s32 = 7
  goto L1
L25:
  $41.0 @s32 = 6
  $01.8 @s32 = 6
  goto L1
L22:
  $36.0 @s32 = 5
  $01.9 @s32 = 5
  goto L1
L17:
  $31.0 @s32 = 4
  $01.10 @s32 = 4
  goto L1
L20:
  stop "The sum doesn't fit into @s32"
L12:
  $24.0 @s32 = 3
  $01.11 @s32 = 3
  goto L1
L15:
  stop "The difference doesn't fit into @s32"
L7:
  $17.0 @s32 = 2
  $01.12 @s32 = 2
  goto L1
L10:
  stop "The difference doesn't fit into @s32"
L2:
  $10.0 @s32 = 1
  $01.14 @s32 = 1
  goto L1
L5:
  stop "The sum doesn't fit into @s32"

