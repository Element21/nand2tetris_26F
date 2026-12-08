@17
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@17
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
D=M-D
@IS_EQ_0
D;JEQ
D=0 // Not eq
@END_EQ_0
0;JMP
(IS_EQ_0)
D=-1
(END_EQ_0)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@17
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@16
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
D=M-D
@IS_EQ_1
D;JEQ
D=0 // Not eq
@END_EQ_1
0;JMP
(IS_EQ_1)
D=-1
(END_EQ_1)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@16
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@17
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
D=M-D
@IS_EQ_2
D;JEQ
D=0 // Not eq
@END_EQ_2
0;JMP
(IS_EQ_2)
D=-1
(END_EQ_2)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@892
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@891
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
D=M-D
@IS_LT_0
D;JLT
D=0 // greater than
@END_LT_0
0;JMP
(IS_LT_0)
D=-1
(END_LT_0)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@891
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@892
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
D=M-D
@IS_LT_1
D;JLT
D=0 // greater than
@END_LT_1
0;JMP
(IS_LT_1)
D=-1
(END_LT_1)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@891
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@891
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
D=M-D
@IS_LT_2
D;JLT
D=0 // greater than
@END_LT_2
0;JMP
(IS_LT_2)
D=-1
(END_LT_2)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@32767
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@32766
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
D=M-D
@IS_GT_0
D;JGT
D=0 // Less than
@END_GT_0
0;JMP
(IS_GT_0)
D=-1
(END_GT_0)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@32766
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@32767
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
D=M-D
@IS_GT_1
D;JGT
D=0 // Less than
@END_GT_1
0;JMP
(IS_GT_1)
D=-1
(END_GT_1)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@32766
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@32766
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
D=M-D
@IS_GT_2
D;JGT
D=0 // Less than
@END_GT_2
0;JMP
(IS_GT_2)
D=-1
(END_GT_2)
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@57
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@31
D=A
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@53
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
@112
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
D=M-D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@SP
A=M-1
D=-D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@SP
AM=M-1 // Decrement stack pointer by one as it is one address above the current position
D=M
@SP
AM=M-1
D=M&D
@SP
M=M+1 // Stack pointer at next free stack
A=M-1 // Go to stack spot under top
M=D // Put D into that spot
@82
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
D=D|M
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

(END)
@END
0;JMP
