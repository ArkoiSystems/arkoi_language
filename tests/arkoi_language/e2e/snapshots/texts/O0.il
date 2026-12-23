fun[c] main() @s32:
L0:
  $02.0 @s32 = call[arkoi] mixed_arguments, 0
  $03.0 @s32 = 0
  $04.0 @bool = neq @s32 $02.0, 0
  if $04.0 then L2 else L3
L3:
  goto L4
L4:
  $06.0 @s32 = call[arkoi] returned_texts, 0
  $07.0 @s32 = 0
  $08.0 @bool = neq @s32 $06.0, 0
  if $08.0 then L5 else L6
L6:
  goto L7
L7:
  $10.0 @s32 = call[arkoi] many_texts, 0
  $11.0 @s32 = 0
  $12.0 @bool = neq @s32 $10.0, 0
  if $12.0 then L8 else L9
L9:
  $14.0 @s32 = 0
  $01.0 @s32 = 0
  goto L1
L1:
  $01.3 @s32 = phi [ L9: $01.0, L2: $01.4, L5: $01.2, L8: $01.1 ]
  $15.0 @s32 = $01.3
  ret $15.0
L8:
  $13.0 @s32 = call[arkoi] many_texts, 0
  $01.1 @s32 = $13.0
  goto L1
L5:
  $09.0 @s32 = call[arkoi] returned_texts, 0
  $01.2 @s32 = $09.0
  goto L1
L2:
  $05.0 @s32 = call[arkoi] mixed_arguments, 0
  $01.4 @s32 = $05.0
  goto L1

fun[arkoi] mixed_arguments() @s32:
L11:
  $02.0 @*u8 = "first"
  $03.0 @s32 = 42
  $04.0 @*u8 = "third"
  arg @*u8 $02.0
  arg @s32 42
  arg @*u8 $04.0
  $08.0 @s32 = call[arkoi] second, 3
  $09.0 @s32 = 42
  $10.0 @bool = neq @s32 $08.0, 42
  if $10.0 then L13 else L14
L14:
  goto L15
L15:
  $12.0 @*u8 = "a"
  $13.0 @*u8 = "b"
  $14.0 @*u8 = "c"
  $15.0 @*u8 = "d"
  $16.0 @*u8 = "e"
  $17.0 @*u8 = "f"
  $18.0 @s32 = 42
  $19.0 @*u8 = "h"
  arg @*u8 $12.0
  arg @*u8 $13.0
  arg @*u8 $14.0
  arg @*u8 $15.0
  arg @*u8 $16.0
  arg @*u8 $17.0
  arg @s32 42
  arg @*u8 $19.0
  $28.0 @s32 = call[arkoi] seventh, 8
  $29.0 @s32 = 42
  $30.0 @bool = neq @s32 $28.0, 42
  if $30.0 then L16 else L17
L17:
  goto L18
L18:
  $33.0 @*u8 = "Hello world"
  $32.0 @*u8 = $33.0
  $34.0 @*u8 = $32.0
  $35.0 @s32 = 42
  $36.0 @*u8 = $32.0
  arg @*u8 $34.0
  arg @s32 42
  arg @*u8 $36.0
  $40.0 @s32 = call[arkoi] second, 3
  $41.0 @s32 = 42
  $42.0 @bool = neq @s32 $40.0, 42
  if $42.0 then L19 else L20
L20:
  $44.0 @s32 = 0
  $01.0 @s32 = 0
  goto L12
L12:
  $01.3 @s32 = phi [ L20: $01.0, L13: $01.4, L16: $01.2, L19: $01.1 ]
  $45.0 @s32 = $01.3
  ret $45.0
L19:
  $43.0 @s32 = 3
  $01.1 @s32 = 3
  goto L12
L16:
  $31.0 @s32 = 2
  $01.2 @s32 = 2
  goto L12
L13:
  $11.0 @s32 = 1
  $01.4 @s32 = 1
  goto L12

fun[arkoi] second($first.0 @*u8, $value.0 @s32, $third.0 @*u8) @s32:
L22:
  $02.0 @*u8 = $first.0
  $03.0 @s32 = $value.0
  $04.0 @*u8 = $third.0
  $05.0 @s32 = $03.0
  $01.0 @s32 = $05.0
  $06.0 @s32 = $01.0
  ret $06.0

fun[arkoi] seventh($a.0 @*u8, $b.0 @*u8, $c.0 @*u8, $d.0 @*u8, $e.0 @*u8, $f.0 @*u8, $value.0 @s32, $h.0 @*u8) @s32:
L24:
  $02.0 @*u8 = $a.0
  $03.0 @*u8 = $b.0
  $04.0 @*u8 = $c.0
  $05.0 @*u8 = $d.0
  $06.0 @*u8 = $e.0
  $07.0 @*u8 = $f.0
  $08.0 @s32 = $value.0
  $09.0 @*u8 = $h.0
  $10.0 @s32 = $08.0
  $01.0 @s32 = $10.0
  $11.0 @s32 = $01.0
  ret $11.0

fun[arkoi] returned_texts() @s32:
L26:
  $03.0 @bool = 1
  arg @bool 1
  $05.0 @*u8 = call[arkoi] choose, 1
  $02.0 @*u8 = $05.0
  $06.0 @bool = 0
  arg @bool 0
  $08.0 @*u8 = call[arkoi] choose, 1
  $02.1 @*u8 = $08.0
  $09.0 @bool = 1
  arg @bool 1
  $11.0 @*u8 = call[arkoi] choose, 1
  $12.0 @s32 = 42
  $13.0 @*u8 = $02.1
  arg @*u8 $11.0
  arg @s32 42
  arg @*u8 $13.0
  $17.0 @s32 = call[arkoi] second, 3
  $18.0 @s32 = 42
  $19.0 @bool = neq @s32 $17.0, 42
  if $19.0 then L28 else L29
L29:
  $21.0 @s32 = 0
  $01.0 @s32 = 0
  goto L27
L27:
  $01.1 @s32 = phi [ L29: $01.0, L28: $01.2 ]
  $22.0 @s32 = $01.1
  ret $22.0
L28:
  $20.0 @s32 = 4
  $01.2 @s32 = 4
  goto L27

fun[arkoi] choose($first.0 @bool) @*u8:
L31:
  $02.0 @bool = $first.0
  $03.0 @bool = $02.0
  if $03.0 then L33 else L34
L34:
  $05.0 @*u8 = "Hello world"
  $01.0 @*u8 = $05.0
  goto L32
L32:
  $01.1 @*u8 = phi [ L34: $01.0, L33: $01.2 ]
  $06.0 @*u8 = $01.1
  ret $06.0
L33:
  $04.0 @*u8 = "Grüße, \"Welt\"\t\\"
  $01.2 @*u8 = $04.0
  goto L32

fun[arkoi] many_texts() @s32:
L36:
  $03.0 @*u8 = "a"
  $02.0 @*u8 = $03.0
  $05.0 @*u8 = "b"
  $04.0 @*u8 = $05.0
  $07.0 @*u8 = "c"
  $06.0 @*u8 = $07.0
  $09.0 @*u8 = "d"
  $08.0 @*u8 = $09.0
  $11.0 @*u8 = "e"
  $10.0 @*u8 = $11.0
  $13.0 @*u8 = "f"
  $12.0 @*u8 = $13.0
  $15.0 @*u8 = "g"
  $14.0 @*u8 = $15.0
  $17.0 @*u8 = "h"
  $16.0 @*u8 = $17.0
  $19.0 @*u8 = "i"
  $18.0 @*u8 = $19.0
  $21.0 @*u8 = "j"
  $20.0 @*u8 = $21.0
  $23.0 @*u8 = "k"
  $22.0 @*u8 = $23.0
  $25.0 @*u8 = "l"
  $24.0 @*u8 = $25.0
  $27.0 @*u8 = "m"
  $26.0 @*u8 = $27.0
  $29.0 @*u8 = "n"
  $28.0 @*u8 = $29.0
  $31.0 @*u8 = "o"
  $30.0 @*u8 = $31.0
  $33.0 @*u8 = "p"
  $32.0 @*u8 = $33.0
  $34.0 @*u8 = $02.0
  $35.0 @*u8 = $04.0
  $36.0 @*u8 = $06.0
  $37.0 @*u8 = $08.0
  $38.0 @*u8 = $10.0
  $39.0 @*u8 = $12.0
  $40.0 @s32 = 42
  $41.0 @*u8 = $14.0
  arg @*u8 $34.0
  arg @*u8 $35.0
  arg @*u8 $36.0
  arg @*u8 $37.0
  arg @*u8 $38.0
  arg @*u8 $39.0
  arg @s32 42
  arg @*u8 $41.0
  $50.0 @s32 = call[arkoi] seventh, 8
  $51.0 @s32 = 42
  $52.0 @bool = neq @s32 $50.0, 42
  if $52.0 then L38 else L39
L39:
  goto L40
L40:
  $54.0 @*u8 = $16.0
  $55.0 @*u8 = $18.0
  $56.0 @*u8 = $20.0
  $57.0 @*u8 = $22.0
  $58.0 @*u8 = $24.0
  $59.0 @*u8 = $26.0
  $60.0 @s32 = 42
  $61.0 @*u8 = $28.0
  arg @*u8 $54.0
  arg @*u8 $55.0
  arg @*u8 $56.0
  arg @*u8 $57.0
  arg @*u8 $58.0
  arg @*u8 $59.0
  arg @s32 42
  arg @*u8 $61.0
  $70.0 @s32 = call[arkoi] seventh, 8
  $71.0 @s32 = 42
  $72.0 @bool = neq @s32 $70.0, 42
  if $72.0 then L41 else L42
L42:
  goto L43
L43:
  $74.0 @*u8 = $30.0
  $75.0 @*u8 = $32.0
  $76.0 @*u8 = $02.0
  $77.0 @*u8 = $04.0
  $78.0 @*u8 = $06.0
  $79.0 @*u8 = $08.0
  $80.0 @s32 = 42
  $81.0 @*u8 = $10.0
  arg @*u8 $74.0
  arg @*u8 $75.0
  arg @*u8 $76.0
  arg @*u8 $77.0
  arg @*u8 $78.0
  arg @*u8 $79.0
  arg @s32 42
  arg @*u8 $81.0
  $90.0 @s32 = call[arkoi] seventh, 8
  $91.0 @s32 = 42
  $92.0 @bool = neq @s32 $90.0, 42
  if $92.0 then L44 else L45
L45:
  $94.0 @s32 = 0
  $01.0 @s32 = 0
  goto L37
L37:
  $01.3 @s32 = phi [ L45: $01.0, L38: $01.4, L41: $01.2, L44: $01.1 ]
  $95.0 @s32 = $01.3
  ret $95.0
L44:
  $93.0 @s32 = 7
  $01.1 @s32 = 7
  goto L37
L41:
  $73.0 @s32 = 6
  $01.2 @s32 = 6
  goto L37
L38:
  $53.0 @s32 = 5
  $01.4 @s32 = 5
  goto L37

