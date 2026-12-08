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
(Sys.init)
@4000
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
D=A
@3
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
@5000
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@1
D=A
@3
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
@0
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Sys.main
@Sys.main
0;JMP
(Sys.init$ret.1)
@1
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
(Sys.init$LOOP)
@Sys.init$LOOP
0;JMP
(Sys.main)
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
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@4001
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
D=A
@3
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
@5001
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@1
D=A
@3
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
@200
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@1
D=A
@LCL
D=D+M  // Next segment address is dereferenced base segment + segment_idx
// D into R13
@R13
M=D
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@R13 // Put D into address at R13 (address of next spot in segment)
A=M
M=D
@40
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@2
D=A
@LCL
D=D+M  // Next segment address is dereferenced base segment + segment_idx
// D into R13
@R13
M=D
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@R13 // Put D into address at R13 (address of next spot in segment)
A=M
M=D
@6
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@3
D=A
@LCL
D=D+M  // Next segment address is dereferenced base segment + segment_idx
// D into R13
@R13
M=D
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@R13 // Put D into address at R13 (address of next spot in segment)
A=M
M=D
@123
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
// Push return address onto stack
@Sys.main$ret.2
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
@1
D=D-A // SP - 5 - n_args (point to arg 0)
@ARG
M=D // Set callee's ARG
// Reposition LCL = SP
@SP
D=M // Current SP into D
@LCL
M=D // Set callee's LCL to current SP
// Transfer control to Sys.add12
@Sys.add12
0;JMP
(Sys.main$ret.2)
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
@2
D=A
@LCL
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@3
D=A
@LCL
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@4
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
AM=M-1
D=M+D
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
(Sys.add12)
@4002
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
D=A
@3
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
@5002
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@1
D=A
@3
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
@0
D=A
@ARG
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@12
D=A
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
