@10
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@0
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
@21
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@22
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@2
D=A
@ARG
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
@1
D=A
@ARG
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
@36
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@6
D=A
@THIS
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
@42
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@45
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@5
D=A
@THAT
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
@2
D=A
@THAT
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
@510
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@6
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
@5
D=A
@THAT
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
@6
D=A
@THIS
A=D+M  // Next segment address is dereferenced base segment + segment_idx
D=M // M (value of addr of free segment spot) into D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@6
D=A
@THIS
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
D=M-D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@6
D=A
@5
A=A+D // Next segment address is base address + segment_idx
D=M // Value of next segment addr into D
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

(END)
@END
0;JMP
