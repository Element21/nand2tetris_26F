(SimpleFunction.test)
@0
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
D=A
@LCL
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@1
D=A
@LCL
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@SP
AM=M-1
D=M+D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@SP
A=M-1
D=!D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
D=A
@ARG
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@SP
AM=M-1
D=M+D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@1
D=A
@ARG
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@SP
AM=M-1
D=M-D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save LCL (endFrame) into R13
@LCL
D=M // Current LCL into D
@R13
M=D // Store pre-function LCL in R13
// Save return address *(LCL - 5) into R14
@5
A=D-A // LCL - 5 = return addr
D=M // Save return value into D
@R14
M=D // Store return address in R14
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
// Pop D (return value). Put into *ARG
@ARG
A=M // Dereference ARG
M=D // Store return value at caller's arg 0
@ARG
D=M+1 // Next free stack spot above return value
@SP
M=D // Restore caller's SP
// Restore caller's THAT
@R13
AM=M-1 // Decrement endFrame and go to saved THAT
D=M // Saved THAT pointer into D
@THAT
M=D // Restore THAT
// Restore caller's THIS
@R13
AM=M-1 // Decrement endFrame and go to saved THIS
D=M // Saved THIS pointer into D
@THIS
M=D // Restore THIS
// Restore caller's ARG
@R13
AM=M-1 // Decrement endFrame and go to saved ARG
D=M // Saved ARG pointer into D
@ARG
M=D // Restore ARG
// Restore caller's LCL
@R13
AM=M-1 // Decrement endFrame and go to saved LCL
D=M // Saved LCL pointer into D
@LCL
M=D // Restore LCL
// Jump to saved return address in R14
@R14
A=M // Load return ROM address into A
0;JMP

(END)
@END
0;JMP
