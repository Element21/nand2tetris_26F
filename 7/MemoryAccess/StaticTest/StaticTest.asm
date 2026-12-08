@111
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@333
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@888
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@StaticTest.8
M=D // Put constant value into static location
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@StaticTest.3
M=D // Put constant value into static location
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@StaticTest.1
M=D // Put constant value into static location
@StaticTest.3
D=M
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@StaticTest.1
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
@StaticTest.8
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
D=M+D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot

(END)
@END
0;JMP
