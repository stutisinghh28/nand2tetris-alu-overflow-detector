load ALU.hdl,
output-file ALU.out,
compare-to ALU.cmp,
output-list x%D1.6.1 y%D1.6.1 zx%B1.2.1 nx%B1.2.1 zy%B1.2.1 ny%B1.2.1 f%B1.1.1 no%B1.2.1 out%D1.6.1 zr%B1.2.1 ng%B1.2.1 ov%B1.2.1;

//  Test Case 1: Normal Addition (No Overflow) 

set x 15,
set y 17,
set zx 0,
set nx 0,
set zy 0,
set ny 0,
set f 1,
set no 0,
eval,
output;

// Test Case 2: Positive Overflow 

set x 20000,
set y 20000,
set zx 0,
set nx 0,
set zy 0,
set ny 0,
set f 1,
set no 0,
eval,
output;

//  Test Case 3: Negative Overflow 

set x -20000,
set y -20000,
set zx 0,
set nx 0,
set zy 0,
set ny 0,
set f 1,
set no 0,
eval,
output;

// Test Case 4: Boundary Case (No Overflow) 

set x 16384,
set y 16383,
set zx 0,
set nx 0,
set zy 0,
set ny 0,
set f 1,
set no 0,
eval,
output;

//  Test Case 5: Bitwise AND Mode (No Overflow check) 

set x 20000,
set y 20000,
set zx 0,
set nx 0,
set zy 0,
set ny 0,
set f 0,
set no 0,
eval,
output;

// Test Case 6: Subtraction Case (No Overflow) 

set x 15,
set y 17,
set zx 0,
set nx 1,
set zy 0,
set ny 0,
set f 1,
set no 1,
eval,
output;
