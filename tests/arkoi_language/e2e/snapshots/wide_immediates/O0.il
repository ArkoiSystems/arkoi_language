fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] stored_on_stack, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] used_in_instructions, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  $10.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.2 @s32 = phi [ L6: $01.0, L2: $01.3, L5: $01.1 ]
  $11.0 @s32 = $01.2
  ret $11.0
L5:
  $09.0 @s32 = call[arkoi] used_in_instructions, 0
  $01.1 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] stored_on_stack, 0
  $01.3 @s32 = $05.0
  goto L1

fun[arkoi] stored_on_stack() @s32:
L8:
  $03.0 @s64 = 5000000001
  $02.0 @s64 = 5000000001
  $05.0 @s64 = 5000000002
  $04.0 @s64 = 5000000002
  $07.0 @s64 = 5000000003
  $06.0 @s64 = 5000000003
  $09.0 @s64 = 5000000004
  $08.0 @s64 = 5000000004
  $11.0 @s64 = -5000000005
  $10.0 @s64 = -5000000005
  $13.0 @s64 = -5000000006
  $12.0 @s64 = -5000000006
  $15.0 @s64 = -5000000007
  $14.0 @s64 = -5000000007
  $17.0 @s64 = -5000000008
  $16.0 @s64 = -5000000008
  $19.0 @u64 = 4294967295
  $18.0 @u64 = 4294967295
  $20.0 @s64 = 5000000001
  $21.0 @s64 = 5000000002
  $22.0 @s64 = add @s64 5000000001, 5000000002
  $23.0 @bool = status overflow $22.0
  if $23.0 then L13 else L14
L14:
  $24.0 @s64 = 5000000003
  $25.0 @s64 = add @s64 $22.0, 5000000003
  $26.0 @bool = status overflow $25.0
  if $26.0 then L15 else L16
L16:
  $27.0 @s64 = 5000000004
  $28.0 @s64 = add @s64 $25.0, 5000000004
  $29.0 @bool = status overflow $28.0
  if $29.0 then L17 else L18
L18:
  $30.0 @s64 = -5000000005
  $31.0 @s64 = add @s64 $28.0, -5000000005
  $32.0 @bool = status overflow $31.0
  if $32.0 then L19 else L20
L20:
  $33.0 @s64 = -5000000006
  $34.0 @s64 = add @s64 $31.0, -5000000006
  $35.0 @bool = status overflow $34.0
  if $35.0 then L21 else L22
L22:
  $36.0 @s64 = -5000000007
  $37.0 @s64 = add @s64 $34.0, -5000000007
  $38.0 @bool = status overflow $37.0
  if $38.0 then L23 else L24
L24:
  $39.0 @s64 = -5000000008
  $40.0 @s64 = add @s64 $37.0, -5000000008
  $41.0 @bool = status overflow $40.0
  if $41.0 then L25 else L26
L26:
  $42.0 @s64 = -16
  $43.0 @bool = neq @s64 $40.0, -16
  if $43.0 then L10 else L11
L11:
  goto L12
L12:
  $45.0 @s64 = 5000000004
  $46.0 @s64 = 5000000001
  $47.0 @s64 = sub @s64 5000000004, 5000000001
  $48.0 @bool = status overflow $47.0
  if $48.0 then L30 else L31
L31:
  $49.0 @s64 = 3
  $50.0 @bool = neq @s64 $47.0, 3
  if $50.0 then L27 else L28
L28:
  goto L29
L29:
  $52.0 @u64 = 4294967295
  $53.0 @u64 = 1
  $54.0 @u64 = add @u64 4294967295, 1
  $55.0 @bool = status overflow $54.0
  if $55.0 then L35 else L36
L36:
  $56.0 @u64 = 4294967296
  $57.0 @bool = neq @u64 $54.0, 4294967296
  if $57.0 then L32 else L33
L33:
  $59.0 @s32 = 0
  $01.0 @s32 = 0
  goto L9
L9:
  $01.3 @s32 = phi [ L33: $01.0, L10: $01.4, L27: $01.2, L32: $01.1 ]
  $60.0 @s32 = $01.3
  ret $60.0
L32:
  $58.0 @s32 = 3
  $01.1 @s32 = 3
  goto L9
L35:
  stop "The sum doesn't fit into @u64"
L27:
  $51.0 @s32 = 2
  $01.2 @s32 = 2
  goto L9
L30:
  stop "The difference doesn't fit into @s64"
L10:
  $44.0 @s32 = 1
  $01.4 @s32 = 1
  goto L9
L25:
  stop "The sum doesn't fit into @s64"
L23:
  stop "The sum doesn't fit into @s64"
L21:
  stop "The sum doesn't fit into @s64"
L19:
  stop "The sum doesn't fit into @s64"
L17:
  stop "The sum doesn't fit into @s64"
L15:
  stop "The sum doesn't fit into @s64"
L13:
  stop "The sum doesn't fit into @s64"

fun[arkoi] used_in_instructions() @s32:
L37:
  $03.0 @s64 = 5000000000
  $02.0 @s64 = 5000000000
  $04.0 @s64 = 5000000000
  $05.0 @s64 = 5000000000
  $06.0 @s64 = add @s64 5000000000, 5000000000
  $07.0 @bool = status overflow $06.0
  if $07.0 then L42 else L43
L43:
  $08.0 @s64 = 10000000000
  $09.0 @bool = neq @s64 $06.0, 10000000000
  if $09.0 then L39 else L40
L40:
  goto L41
L41:
  $11.0 @s64 = 5000000000
  $12.0 @s64 = 6000000000
  $13.0 @s64 = sub @s64 5000000000, 6000000000
  $14.0 @bool = status overflow $13.0
  if $14.0 then L47 else L48
L48:
  $15.0 @s64 = -1000000000
  $16.0 @bool = neq @s64 $13.0, -1000000000
  if $16.0 then L44 else L45
L45:
  goto L46
L46:
  $19.0 @s64 = 2
  $18.0 @s64 = 2
  $20.0 @s64 = 2
  $21.0 @s64 = 3000000000
  $22.0 @s64 = mul @s64 2, 3000000000
  $23.0 @bool = status overflow $22.0
  if $23.0 then L52 else L53
L53:
  $24.0 @s64 = 6000000000
  $25.0 @bool = neq @s64 $22.0, 6000000000
  if $25.0 then L49 else L50
L50:
  goto L51
L51:
  $27.0 @s64 = 5000000000
  $28.0 @s64 = 5000000000
  $29.0 @bool = gth @s64 5000000000, 5000000000
  if $29.0 then L54 else L55
L55:
  goto L56
L56:
  $31.0 @s64 = 5000000000
  $32.0 @s64 = -5000000000
  $33.0 @bool = lth @s64 5000000000, -5000000000
  if $33.0 then L57 else L58
L58:
  goto L59
L59:
  $36.0 @u64 = 18446744073709551614
  $35.0 @u64 = 18446744073709551614
  $37.0 @u64 = 18446744073709551614
  $38.0 @u64 = 18446744069414584320
  $39.0 @bool = lth @u64 18446744073709551614, 18446744069414584320
  if $39.0 then L60 else L61
L61:
  $41.0 @s32 = 0
  $01.0 @s32 = 0
  goto L38
L38:
  $01.6 @s32 = phi [ L61: $01.0, L39: $01.7, L44: $01.5, L49: $01.4, L54: $01.3, L57: $01.2, L60: $01.1 ]
  $42.0 @s32 = $01.6
  ret $42.0
L60:
  $40.0 @s32 = 9
  $01.1 @s32 = 9
  goto L38
L57:
  $34.0 @s32 = 8
  $01.2 @s32 = 8
  goto L38
L54:
  $30.0 @s32 = 7
  $01.3 @s32 = 7
  goto L38
L49:
  $26.0 @s32 = 6
  $01.4 @s32 = 6
  goto L38
L52:
  stop "The product doesn't fit into @s64"
L44:
  $17.0 @s32 = 5
  $01.5 @s32 = 5
  goto L38
L47:
  stop "The difference doesn't fit into @s64"
L39:
  $10.0 @s32 = 4
  $01.7 @s32 = 4
  goto L38
L42:
  stop "The sum doesn't fit into @s64"

