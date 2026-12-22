fun[c] main() @s32:
L0:
  arg @s32 1
  $04.0 @s32 = call[arkoi] with_parameter, 1
  $06.0 @bool = neq @s32 $04.0, 55
  if $06.0 then L2 else L3
L3:
  goto L4
L4:
  arg @s32 1
  $10.0 @s32 = call[arkoi] with_call_results, 1
  $12.0 @bool = neq @s32 $10.0, 45
  if $12.0 then L5 else L6
L6:
  goto L7
L7:
  arg @s32 1
  arg @s32 2
  $18.0 @s32 = call[arkoi] across_calls, 2
  $20.0 @bool = neq @s32 $18.0, 43
  if $20.0 then L8 else L9
L9:
  goto L10
L10:
  arg @s32 3
  $24.0 @s32 = call[arkoi] in_loop, 1
  $26.0 @bool = neq @s32 $24.0, 132
  if $26.0 then L11 else L12
L12:
  goto L13
L13:
  arg @f64 1
  $30.0 @f64 = call[arkoi] with_floats, 1
  $32.0 @bool = neq @f64 $30.0, 55
  if $32.0 then L14 else L15
L15:
  $01.0 @s32 = 0
  goto L1
L1:
  $01.5 @s32 = phi [ L15: $01.0, L2: $01.6, L5: $01.4, L11: $01.2, L8: $01.3, L14: $01.1 ]
  ret $01.5
L14:
  $01.1 @s32 = 5
  goto L1
L11:
  $01.2 @s32 = 4
  goto L1
L8:
  $01.3 @s32 = 3
  goto L1
L5:
  $01.4 @s32 = 2
  goto L1
L2:
  $01.6 @s32 = 1
  goto L1

fun[arkoi] with_parameter($p.0 @s32) @s32:
L17:
  $02.0 @s32 = $p.0
  $06.0 @s32 = add @s32 $02.0, 1
  $10.0 @s32 = add @s32 $02.0, 2
  $14.0 @s32 = add @s32 $02.0, 3
  $18.0 @s32 = add @s32 $02.0, 4
  $22.0 @s32 = add @s32 $02.0, 5
  $26.0 @s32 = add @s32 $02.0, 6
  $30.0 @s32 = add @s32 $02.0, 7
  $34.0 @s32 = add @s32 $02.0, 8
  $38.0 @s32 = add @s32 $02.0, 9
  $41.0 @s32 = add @s32 $06.0, $10.0
  $43.0 @s32 = add @s32 $41.0, $14.0
  $45.0 @s32 = add @s32 $43.0, $18.0
  $47.0 @s32 = add @s32 $45.0, $22.0
  $49.0 @s32 = add @s32 $47.0, $26.0
  $51.0 @s32 = add @s32 $49.0, $30.0
  $53.0 @s32 = add @s32 $51.0, $34.0
  $55.0 @s32 = add @s32 $53.0, $38.0
  $57.0 @s32 = add @s32 $55.0, $02.0
  ret $57.0

fun[arkoi] with_call_results($p.0 @s32) @s32:
L19:
  $02.0 @s32 = $p.0
  arg @s32 $02.0
  $06.0 @s32 = call[arkoi] identity, 1
  $10.0 @s32 = add @s32 $02.0, 1
  arg @s32 $10.0
  $12.0 @s32 = call[arkoi] identity, 1
  $16.0 @s32 = add @s32 $02.0, 2
  arg @s32 $16.0
  $18.0 @s32 = call[arkoi] identity, 1
  $22.0 @s32 = add @s32 $02.0, 3
  arg @s32 $22.0
  $24.0 @s32 = call[arkoi] identity, 1
  $28.0 @s32 = add @s32 $02.0, 4
  arg @s32 $28.0
  $30.0 @s32 = call[arkoi] identity, 1
  $34.0 @s32 = add @s32 $02.0, 5
  arg @s32 $34.0
  $36.0 @s32 = call[arkoi] identity, 1
  $40.0 @s32 = add @s32 $02.0, 6
  arg @s32 $40.0
  $42.0 @s32 = call[arkoi] identity, 1
  $46.0 @s32 = add @s32 $02.0, 7
  arg @s32 $46.0
  $48.0 @s32 = call[arkoi] identity, 1
  $52.0 @s32 = add @s32 $02.0, 8
  arg @s32 $52.0
  $54.0 @s32 = call[arkoi] identity, 1
  $57.0 @s32 = add @s32 $06.0, $12.0
  $59.0 @s32 = add @s32 $57.0, $18.0
  $61.0 @s32 = add @s32 $59.0, $24.0
  $63.0 @s32 = add @s32 $61.0, $30.0
  $65.0 @s32 = add @s32 $63.0, $36.0
  $67.0 @s32 = add @s32 $65.0, $42.0
  $69.0 @s32 = add @s32 $67.0, $48.0
  $71.0 @s32 = add @s32 $69.0, $54.0
  ret $71.0

fun[arkoi] across_calls($p.0 @s32, $q.0 @s32) @s32:
L21:
  $02.0 @s32 = $p.0
  $03.0 @s32 = $q.0
  $07.0 @s32 = add @s32 $02.0, 1
  $11.0 @s32 = add @s32 $02.0, 2
  $15.0 @s32 = add @s32 $02.0, 3
  $19.0 @s32 = add @s32 $02.0, 4
  $23.0 @s32 = add @s32 $02.0, 5
  $27.0 @s32 = add @s32 $02.0, 6
  $31.0 @s32 = add @s32 $02.0, 7
  arg @s32 $03.0
  $35.0 @s32 = call[arkoi] identity, 1
  arg @s32 $07.0
  $38.0 @s32 = call[arkoi] identity, 1
  $39.0 @s32 = add @s32 $35.0, $38.0
  $42.0 @s32 = add @s32 $39.0, $07.0
  $44.0 @s32 = add @s32 $42.0, $11.0
  $46.0 @s32 = add @s32 $44.0, $15.0
  $48.0 @s32 = add @s32 $46.0, $19.0
  $50.0 @s32 = add @s32 $48.0, $23.0
  $52.0 @s32 = add @s32 $50.0, $27.0
  $54.0 @s32 = add @s32 $52.0, $31.0
  $56.0 @s32 = add @s32 $54.0, $02.0
  $58.0 @s32 = add @s32 $56.0, $03.0
  arg @s32 $03.0
  $61.0 @s32 = call[arkoi] identity, 1
  $62.0 @s32 = add @s32 $58.0, $61.0
  arg @s32 $02.0
  $65.0 @s32 = call[arkoi] identity, 1
  $66.0 @s32 = sub @s32 $62.0, $65.0
  ret $66.0

fun[arkoi] in_loop($count.0 @s32) @s32:
L23:
  $02.0 @s32 = $count.0
  $03.0 @s32 = 0
  $05.0 @s32 = 0
  goto L25
L25:
  $05.1 @s32 = phi [ L26: $05.2, L23: $05.0 ]
  $03.1 @s32 = phi [ L26: $03.2, L23: $03.0 ]
  $09.0 @bool = lth @s32 $05.1, $02.0
  if $09.0 then L26 else L27
L27:
  ret $03.1
L26:
  $13.0 @s32 = add @s32 $05.1, 1
  $17.0 @s32 = add @s32 $05.1, 2
  $21.0 @s32 = add @s32 $05.1, 3
  $25.0 @s32 = add @s32 $05.1, 4
  $29.0 @s32 = add @s32 $05.1, 5
  $33.0 @s32 = add @s32 $05.1, 6
  $37.0 @s32 = add @s32 $05.1, 7
  $41.0 @s32 = add @s32 $05.1, 8
  $44.0 @s32 = add @s32 $03.1, $13.0
  $46.0 @s32 = add @s32 $44.0, $17.0
  $48.0 @s32 = add @s32 $46.0, $21.0
  $50.0 @s32 = add @s32 $48.0, $25.0
  $52.0 @s32 = add @s32 $50.0, $29.0
  $54.0 @s32 = add @s32 $52.0, $33.0
  $56.0 @s32 = add @s32 $54.0, $37.0
  $58.0 @s32 = add @s32 $56.0, $41.0
  $60.0 @s32 = sub @s32 $58.0, $05.1
  arg @s32 $05.1
  $63.0 @s32 = call[arkoi] identity, 1
  $64.0 @s32 = add @s32 $60.0, $63.0
  $03.2 @s32 = $64.0
  $67.0 @s32 = add @s32 $05.1, 1
  $05.2 @s32 = $67.0
  goto L25

fun[arkoi] with_floats($p.0 @f64) @f64:
L28:
  $02.0 @f64 = $p.0
  $06.0 @f64 = add @f64 $02.0, 1
  $10.0 @f64 = add @f64 $02.0, 2
  $14.0 @f64 = add @f64 $02.0, 3
  $18.0 @f64 = add @f64 $02.0, 4
  $22.0 @f64 = add @f64 $02.0, 5
  $26.0 @f64 = add @f64 $02.0, 6
  $30.0 @f64 = add @f64 $02.0, 7
  $34.0 @f64 = add @f64 $02.0, 8
  $38.0 @f64 = add @f64 $02.0, 9
  $41.0 @f64 = add @f64 $06.0, $10.0
  $43.0 @f64 = add @f64 $41.0, $14.0
  $45.0 @f64 = add @f64 $43.0, $18.0
  $47.0 @f64 = add @f64 $45.0, $22.0
  $49.0 @f64 = add @f64 $47.0, $26.0
  $51.0 @f64 = add @f64 $49.0, $30.0
  $53.0 @f64 = add @f64 $51.0, $34.0
  $55.0 @f64 = add @f64 $53.0, $38.0
  $57.0 @f64 = add @f64 $55.0, $02.0
  ret $57.0

fun[arkoi] identity($p.0 @s32) @s32:
L30:
  $02.0 @s32 = $p.0
  ret $02.0

