// Box.asm - nand2tetris Capstone, Part C (K = 13)
//
// This program draws a black box on the screen while a key is held down.
// As soon as the key is released, the box goes away again.
//
// For K = 13 the box works out like this:
//   It starts at row 13 (top row)and is 20 rows tall(height), so it covers rows 13 to 32.
//   Width is 16 * ((13 mod 4) + 1) = 32 pixels from the left edge,
//   which is 2 screen words per row since one word holds 16 pixels.
//
// Each screen row is 32 words long, so row 13 starts at
// 16384 + 32*13 = 16800.

(LOOP)
    // Look at the keyboard. KBD is 0 if nothing is being pressed.
    @KBD
    D=M
    @BLACK
    D;JNE           // something is pressed, so go and draw black

    @color
    M=0             // nothing pressed, so we will draw white (erase)
    @DRAW
    0;JMP

(BLACK)
    @color
    M=-1            // -1 is all 1s in binary, so every pixel is black

(DRAW)
    @16800          // where the first row of the box begins
    D=A
    @addr
    M=D

    @20             // we need to draw 20 rows in total
    D=A
    @rows
    M=D

(ROW)
    // Put the color into the 2 words that make up this row of the box
    @color
    D=M
    @addr
    A=M
    M=D             // left word (first 16 pixels)
    A=A+1
    M=D             // next word (pixels 16 to 31)

    // Jump down to the next row by adding 32 to addr
    @32
    D=A
    @addr
    M=D+M

    // That row is done, so take one off the counter.
    // If there are still rows left, go back and do the next one.
    @rows
    MD=M-1
    @ROW
    D;JGT

    @LOOP
    0;JMP           // all rows done, go back and check the keyboard again
