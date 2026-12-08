// Bootstrap code
@256
D=A
@SP
M=D
// Push return address onto stack
@Sys.init$ret.0
D=A // Return label ROM address into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's LCL
@LCL
D=M // Current LCL pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's ARG
@ARG
D=M // Current ARG pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THIS
@THIS
D=M // Current THIS pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THAT
@THAT
D=M // Current THAT pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
D=M // Current SP into D
@5
D=D-A // SP - 5 (skip saved frame)
@0
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Sys.init
@Sys.init
0;JMP
(Sys.init$ret.0)
(Class1.set)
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
@StaticsTest.0
M=D // Put constant value into static location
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
@StaticsTest.1
M=D // Put constant value into static location
@0
D=A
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
(Class1.get)
@Class1.0
D=M
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@Class1.1
D=M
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
(Class2.set)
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
@StaticsTest.0
M=D // Put constant value into static location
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
@StaticsTest.1
M=D // Put constant value into static location
@0
D=A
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
(Class2.get)
@Class2.0
D=M
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@Class2.1
D=M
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
(Sys.init)
@6
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@8
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Push return address onto stack
@Sys.init$ret.1
D=A // Return label ROM address into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's LCL
@LCL
D=M // Current LCL pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's ARG
@ARG
D=M // Current ARG pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THIS
@THIS
D=M // Current THIS pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THAT
@THAT
D=M // Current THAT pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
D=M // Current SP into D
@5
D=D-A // SP - 5 (skip saved frame)
@2
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Class1.set
@Class1.set
0;JMP
(Sys.init$ret.1)
@0
D=A
@5
D=A+D // Next segment address is base address + segment_idx
// D into R13
@R13
M=D
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
// D into R13 (address of next spot in segment)
@R13
A=M
M=D
@23
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@15
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Push return address onto stack
@Sys.init$ret.2
D=A // Return label ROM address into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's LCL
@LCL
D=M // Current LCL pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's ARG
@ARG
D=M // Current ARG pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THIS
@THIS
D=M // Current THIS pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THAT
@THAT
D=M // Current THAT pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
D=M // Current SP into D
@5
D=D-A // SP - 5 (skip saved frame)
@2
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Class2.set
@Class2.set
0;JMP
(Sys.init$ret.2)
@0
D=A
@5
D=A+D // Next segment address is base address + segment_idx
// D into R13
@R13
M=D
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
// D into R13 (address of next spot in segment)
@R13
A=M
M=D
// Push return address onto stack
@Sys.init$ret.3
D=A // Return label ROM address into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's LCL
@LCL
D=M // Current LCL pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's ARG
@ARG
D=M // Current ARG pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THIS
@THIS
D=M // Current THIS pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THAT
@THAT
D=M // Current THAT pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
D=M // Current SP into D
@5
D=D-A // SP - 5 (skip saved frame)
@0
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Class1.get
@Class1.get
0;JMP
(Sys.init$ret.3)
// Push return address onto stack
@Sys.init$ret.4
D=A // Return label ROM address into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's LCL
@LCL
D=M // Current LCL pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's ARG
@ARG
D=M // Current ARG pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THIS
@THIS
D=M // Current THIS pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Save caller's THAT
@THAT
D=M // Current THAT pointer into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
D=M // Current SP into D
@5
D=D-A // SP - 5 (skip saved frame)
@0
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Class2.get
@Class2.get
0;JMP
(Sys.init$ret.4)
(Sys.init$END)
@Sys.init$END
0;JMP

(END)
@END
0;JMP
