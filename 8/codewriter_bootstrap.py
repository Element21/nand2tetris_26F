from command import Command
from pathlib import Path


class CodeWriter:
    def __init__(self, output_filename) -> None:
        self.output_filename = output_filename
        try:
            self.output_file_obj = open(output_filename, "wt")
        except FileNotFoundError:
            raise FileNotFoundError("Cannot locate output file")

        self.current_vm_filename: str = Path(output_filename).stem
        self.current_function: str = ""
        self.call_count: int = 0

        self.arithmetic_all = ["add", "sub", "neg", "eq", "gt", "lt", "and", "or", "not"]
        self.arithmetic_comp = ["eq", "gt", "lt"]
        self.arithmetic_unary = ["neg", "not"]
        self.arithmetic_binary = ["add", "sub", "and", "or"]

        # Some segments have memory location stored as the value of a set memory location
        self.indirect_segments = ["local", "argument", "this", "that"]
        self.direct_segments = ["temp", "pointer"]

        # You'll have to keep track of comparison counts for the logic ops lt, gt, eq
        self.comp_counts = {"lt": 0, "eq": 0, "gt": 0}

        self.segment_name_to_indirect_var = {"local": "LCL", "argument": "ARG", "this": "THIS", "that": "THAT"}
        self.indirect_segment_name_to_base_ram = {"temp": 5, "pointer": 3}

    def push_d(self) -> list[str]:
        push_d_asm = [
            "@SP",
            "M=M+1 // Stack pointer at next free stack",
            "A=M-1 // Go to stack spot under top",
            "M=D // Put D into that spot",
        ]

        return push_d_asm

    def pop_d(self) -> list[str]:
        pop_d_asm = [
            "@SP",
            "AM=M-1 // Decrement stack pointer by one as it is one address above the current position",
            "D=M",
        ]

        return pop_d_asm

    def write_push_from_segment_asm(self, segment: str, segment_idx: int) -> None:
        """
        Assembly to push to the stack from a segments memory block

        Returns None if an invalid command or segment, otherwise return the assembly to push to a segment
        """

        if segment in self.indirect_segments:
            """
            Indirect push

            address = value of segmentPointer + i
            address into R13
            take thing from address stored in R13 and put it into top of stack, stack pointer is at the next free spot
            """

            pop_indirect_asm_template = [
                "@{segment_idx}",
                "D=A",
                "@{segment}",
                "A=D+M  // Next segment address is dereferenced base segment + segment_idx",
                "D=M // M (value of addr of free segment spot) into D",
            ] + self.push_d()

            pop_indirect_asm_template_formatted = [command.format(segment_idx=segment_idx, segment=self.segment_name_to_indirect_var[segment]) for command in pop_indirect_asm_template]
            self.output_file_obj.write("\n".join(pop_indirect_asm_template_formatted) + "\n")

        elif segment in self.direct_segments:
            """
            Direct push

            Let assembler map our string var segment.segment_idx to ram address
            Put value from that addr into top of stack, stack pointer is at the next free spot
            """

            push_direct_asm_template = [
                "@{segment_idx}",
                "D=A",
                "@{base_segment_ram_addr}",
                "A=A+D // Next segment address is base address + segment_idx",
                "D=M // Value of next segment addr into D",
            ] + self.push_d()

            push_direct_asm_template_formatted = [command.format(segment_idx=segment_idx, base_segment_ram_addr=self.indirect_segment_name_to_base_ram[segment]) for command in push_direct_asm_template]
            self.output_file_obj.write("\n".join(push_direct_asm_template_formatted) + "\n")

        elif segment == "static":
            """
            Static push, let the assembler get the address for filename.segment_idx,
            push into stack
            """

            push_static_asm_template = ["@{filename}.{segment_idx}", "D=M",] + self.push_d()

            push_static_asm_template_formatted = [command.format(filename=self.current_vm_filename, segment_idx=segment_idx) for command in push_static_asm_template]
            self.output_file_obj.write("\n".join(push_static_asm_template_formatted) + "\n")

        elif segment == "constant":
            """
            Constant push, Have ALU generate a number than put it into stack
            """

            push_constant_asm_template = [
                "@{segment_idx}",
                "D=A",
            ] + self.push_d()

            push_constant_asm_template_formatted = [command.format(segment_idx=segment_idx) for command in push_constant_asm_template]
            self.output_file_obj.write("\n".join(push_constant_asm_template_formatted) + "\n")

    def write_pop_to_segment_asm(self, segment: str, segment_idx: int) -> None:
        """
        Assembly to pop from the stack to a segments memory block

        Returns None if an invalid command or segment, otherwise return the assembly to pop from a segment
        """

        if segment in self.indirect_segments:
            """
            Indirect pop

            address = value of segmentPointer + i
            put address into R13
            """

            pop_indirect_asm_template = (
                [
                    "@{segment_idx}",
                    "D=A",
                    "@{segment}",
                    "D=D+M  // Next segment address is dereferenced base segment + segment_idx",
                    "// D into R13",
                    "@R13",
                    "M=D",
                ]
                + self.pop_d()
                + [
                    "@R13 // Put D into address at R13 (address of next spot in segment)",  # Concat dereference with pop_d
                    "A=M",
                    "M=D",
                ]
            )

            pop_indirect_asm_template_formatted = [command.format(segment_idx=segment_idx, segment=self.segment_name_to_indirect_var[segment]) for command in pop_indirect_asm_template]
            self.output_file_obj.write("\n".join(pop_indirect_asm_template_formatted) + "\n")

        elif segment in self.direct_segments:
            """
            Direct pop

            address = base address + i
            put address into R13
            """

            pop_direct_asm_template = (
                [
                    "@{segment_idx}",
                    "D=A",
                    "@{base_segment_ram_addr}",
                    "D=A+D // Next segment address is base address + segment_idx",
                    "// D into R13",
                    "@R13",
                    "M=D",
                ]
                + self.pop_d()
                + [
                    "// D into R13 (address of next spot in segment)",
                    "@R13",
                    "A=M",
                    "M=D",
                ]
            )

            pop_direct_asm_template_formatted = [command.format(segment_idx=segment_idx, base_segment_ram_addr=self.indirect_segment_name_to_base_ram[segment]) for command in pop_direct_asm_template]
            self.output_file_obj.write("\n".join(pop_direct_asm_template_formatted) + "\n")

        elif segment == "static":
            """
            Static pop, let the assembler get the address for filename.segment_idx,
            push into stack
            """

            push_static_asm_template = self.pop_d() + [
                "@{filename}.{segment_idx}",
                "M=D // Put constant value into static location",
            ]

            push_static_asm_template_formatted = [command.format(filename=Path(self.output_filename).stem, segment_idx=segment_idx) for command in push_static_asm_template]
            self.output_file_obj.write("\n".join(push_static_asm_template_formatted) + "\n")

    def get_two_asm(self):
        """
        Pops the stack once, leaving D and M with y and x respectively (D=y, M=x),
        while sp points to (y or) the new stack top. This is the common first step for all binary ops.
        """

        get_two_asm_template = self.pop_d() + [  # Pop d puts y (top of stack) in D AND sets up M?
            "@SP",
            "AM=M-1",  # Decremnt stackpointer and write back to SP; M is x; D still contains y
        ]

        return get_two_asm_template

    def get_one_asm(self):
        """
        Like get_two_asm, leaving M with x but without decrementing the stack pointer. common first step
        for not/neg
        """

        get_one_asm_template = self.pop_d() + [  # Pop d puts y (top of stack) in D AND sets up M?
            "@SP",
            "A=M-1",  # M is x; D still contains y
        ]

        return get_one_asm_template

    def close(self):
        "finish output asm with an infinite loop and closes the file obj"
        self.output_file_obj.write("\n(END)\n@END\n0;JMP\n")
        self.output_file_obj.close()

    def writeComment(self, comment):
        self.output_file_obj.write(f"\n//{comment}\n")

    def writeArithmetic(self, command: str) -> None:
        assert command in self.arithmetic_all, f"CodeWriter writeArithmetic: unknown command {command}"

        if command in self.arithmetic_binary:
            # pop two elements off, do the math, push the result?
            # I used a function gettwo for part of this. Write all in asm.

            match command:
                case "add":
                    binary_arithmetic_asm = (
                        self.get_two_asm()
                        + [  # M = x, D = y (top of stack)
                            "D=M+D",
                        ]
                        + self.push_d()
                    )
                case "sub":
                    binary_arithmetic_asm = self.get_two_asm() + [  # M = x, D = y (top of stack)
                        "D=M-D", # x-y
                    ] + self.push_d()
                case "and":
                    binary_arithmetic_asm = self.get_two_asm() + [  # M = x, D = y (top of stack)
                        "D=M&D", # x-y
                    ] + self.push_d()
                case "or":
                    binary_arithmetic_asm = self.get_two_asm() + [  # M = x, D = y (top of stack)
                        "D=D|M", # Can only do D|M
                    ] + self.push_d()
                case _:
                    binary_arithmetic_asm = []

            self.output_file_obj.write("\n".join(binary_arithmetic_asm) + "\n")

        elif command in self.arithmetic_unary:
            # pop just one element, do the unary op and push the result. Write that all in asm.
            match command:
                case "neg":
                    unary_arithmetic_asm = (
                        self.get_one_asm()
                        + [
                            "D=-D",
                        ]
                        + self.push_d()
                    )
                case "not":
                    unary_arithmetic_asm = self.get_one_asm() + [
                        "D=!D",
                    ] + self.push_d()
                case _:
                    unary_arithmetic_asm = []

            self.output_file_obj.write("\n".join(unary_arithmetic_asm) + "\n")

        else:  # comparison command. by elimination, must be in arithmetic_comp
            # This is an even bigger string.
            count = self.comp_counts[command]
            self.comp_counts[command] += 1

            match command:
                case "eq":
                    arithmetic_comp_asm = (
                        self.get_two_asm()
                        + [  # M = x, D = y (top of stack)
                            "D=M-D",
                            f"@IS_EQ_{count}",
                            "D;JEQ",
                            "D=0 // Not eq",
                            f"@END_EQ_{count}",
                            "0;JMP",
                            f"(IS_EQ_{count})",
                            "D=-1",  # All 1 in twos comp
                            f"(END_EQ_{count})",
                        ]
                        + self.push_d()
                    )
                case "gt":
                    arithmetic_comp_asm = self.get_two_asm() + [  # M = x, D = y (top of stack)
                        "D=M-D",
                        f"@IS_GT_{count}",
                        "D;JGT",
                        "D=0 // Less than",
                        f"@END_GT_{count}",
                        "0;JMP",

                        f"(IS_GT_{count})",
                        "D=-1",  # All 1 in twos comp
                        f"(END_GT_{count})",
                    ] + self.push_d()
                case "lt":
                    arithmetic_comp_asm = self.get_two_asm() + [  # M = x, D = y (top of stack)
                        "D=M-D",
                        f"@IS_LT_{count}",
                        "D;JLT",
                        "D=0 // greater than",
                        f"@END_LT_{count}",
                        "0;JMP",

                        f"(IS_LT_{count})",
                        "D=-1",  # All 1 in twos comp
                        f"(END_LT_{count})",
                    ] + self.push_d()
                case _:
                    arithmetic_comp_asm = []

            self.output_file_obj.write("\n".join(arithmetic_comp_asm) + "\n")

    def writePushPop(self, command_keyword: Command, segment_name: str, segment_idx: int) -> None:
        "Given a parsed line from the parser, use all of these helper functions to write the correct asm"
        match command_keyword:
            case Command.PUSH:
                self.write_push_from_segment_asm(segment_name, segment_idx)
            case Command.POP:
                self.write_pop_to_segment_asm(segment_name, segment_idx)
            case _:
                raise RuntimeError(f"Why did you call writePushPop with a {command_keyword} command! See writeArithmetic()")

    def _format_label(self, label: str) -> str:
        "Two label types: function scoped or global"
        # each function gets its own variables
        if self.current_function:
            return f"{self.current_function}${label}"
        return label

    def set_file_name(self, filename) -> None:
        self.current_vm_filename = Path(filename).stem
        self.current_function = ""

    def write_init(self) -> None:
        init_asm = [
            "// Bootstrap code",
            "@256",
            "D=A",
            "@SP",
            "M=D",
        ]
        self.output_file_obj.write("\n".join(init_asm) + "\n")
        self.write_call("Sys.init", 0)

    def write_label(self, label: str) -> None:
        label_asm_template = [f"({self._format_label(label)})"]

        self.output_file_obj.write("\n".join(label_asm_template) + "\n")

    def write_goto(self, label: str) -> None:
        label_asm_template = [
            f"@{self._format_label(label)}",
            "0;JMP",
        ]

        self.output_file_obj.write("\n".join(label_asm_template) + "\n")

    def write_if(self, label: str) -> None:
        if_asm_template = self.pop_d() + [
            f"@{self._format_label(label)}",
            "D;JNE",
        ]

        self.output_file_obj.write("\n".join(if_asm_template) + "\n")

    def write_function(self, function_name: str, n_args: int) -> None:
        self.current_function = function_name

        # Write function name as global label
        self.output_file_obj.write(f"({function_name})\n")

        # Each arg (local var to this function) gets initialized as 0
        for _ in range(n_args):
            self.write_push_from_segment_asm("constant", 0)

    def write_call(self, function_name: str, n_args: int) -> None:
        """
        Save caller's stack frame, reposition ARG and LCL for the callee,
        jump to the function and write the return address label
        """
        ret_label = f"{self.current_function or function_name}$ret.{self.call_count}"
        self.call_count += 1

        call_asm_template = (
            [
                "// Push return address onto stack",
                "@{ret_label}",
                "D=A // Return label ROM address into D",
            ]
            + self.push_d()
        )

        # Save caller's LCL, ARG, THIS, THAT onto the stack
        save_segment_template = [
            "// Save caller's {segment}",
            "@{segment}",
            "D=M // Current {segment} pointer into D",
        ] + self.push_d()

        for segment in ["LCL", "ARG", "THIS", "THAT"]:
            call_asm_template += [command.format(segment=segment) for command in save_segment_template]

        call_asm_template += [
            # Call pushes caller's return addr and (LCL, ARG, THIS, THAT), so ARG = SP - 5 - n_args
            "@SP",
            "D=M // Current SP into D",
            "@5",
            "D=D-A // SP - 5 (skip saved frame)",
            "@{n_args}",
            "D=D-A // SP - 5 - n_args (point to arg 0)",
            "@ARG",
            "M=D // Set callee's ARG",
            "// Reposition LCL = SP",
            "@SP",
            "D=M // Current SP into D",
            "@LCL",
            "M=D // Set callee's LCL to current SP",
            "// Transfer control to {function_name}",
            "@{function_name}",
            "0;JMP",
            "({ret_label})",
        ]

        call_asm_template_formatted = [
            command.format(ret_label=ret_label, n_args=n_args, function_name=function_name)
            for command in call_asm_template
        ]
        self.output_file_obj.write("\n".join(call_asm_template_formatted) + "\n")

    def write_return(self) -> None:
        """
        Caller's stack frame is below LCL in memory

        LCL - stack frame (current function) base address
        LCL - 1 = stack frame THAT
        LCL - 2 = stack frame THIS
        LCL - 3 = stack frame ARG
        LCL - 4 = stack frame LCL
        LCL - 5 = stack frame return address
        Value of (SP - 1) - function return value 
        """
        return_asm_template = (
            [
                # LCL -> R13 (LCL gets overridden)
                "// Save LCL (endFrame) into R13",
                "@LCL",
                "D=M // Current LCL into D",
                "@R13",
                "M=D // Store pre-function LCL in R13",
                # LCL-5 -> R14 (must save before *ARG = pop() in case n_args == 0)
                "// Save return address *(LCL - 5) into R14",
                "@5",
                "A=D-A // LCL - 5 = return addr",
                "D=M // Save return value into D",
                "@R14",
                "M=D // Store return address in R14",
            ]
            # Pop to D -> *ARG
            + self.pop_d()
            + [
                "// Pop D (return value). Put into *ARG",
                "@ARG",
                "A=M // Dereference ARG",
                "M=D // Store return value at caller's arg 0",
                # SP = ARG + 1
                "@ARG",
                "D=M+1 // Next free stack spot above return value",
                "@SP",
                "M=D // Restore caller's SP",
            ]
        )

        # Restore ["THAT", "THIS", "ARG", "LCL"] from LCL offsets
        restore_segment_template = [
            "// Restore caller's {segment}",
            "@R13",
            "AM=M-1 // Decrement endFrame and go to saved {segment}",
            "D=M // Saved {segment} pointer into D",
            "@{segment}",
            "M=D // Restore {segment}",
        ]

        for segment in ["THAT", "THIS", "ARG", "LCL"]:
            return_asm_template += [command.format(segment=segment) for command in restore_segment_template]

        # goto LCL - 5 (stack frame return addr)
        return_asm_template += [
            "// Jump to saved return address in R14",
            "@R14",
            "A=M // Load return ROM address into A",
            "0;JMP",
        ]

        self.output_file_obj.write("\n".join(return_asm_template) + "\n")
