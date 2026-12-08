from command import Command


class Parser:
    def __init__(self, input_filename: str) -> None:
        "Opens the input file/stream and gets ready to parse it."
        self.input_filename: str = input_filename
        self.lines: list[str] = []
        self.current_line_idx: int = -1  # Call advance to begin reading
        self.command_type: Command = Command.NONE
        self.command_arg1: None | str = None
        self.command_arg2: None | str | int = None

        # # Open if file exists
        with open(self.input_filename, "r") as f:
            try:
                _input_asm: list[str] = f.read().splitlines()
            except FileNotFoundError:
                raise FileNotFoundError(f'Cannot find the file "{self.input_filename}"')

        # # Clean input file
        for _dirty_line in _input_asm:  # pyright: ignore[reportPossiblyUnboundVariable]
            # Trim whitespace on edges, keep spaces in between to parse out args
            _clean_line = _dirty_line.strip()
            _no_comments = _clean_line.split("//")[0]  # Keep only chars before "//"
            _split_by_semicolon = _no_comments.split(";")

            if len(_no_comments) > 0:
                "Add only non-empty lines"
                for vm_command in _split_by_semicolon:
                    # Empty string = false
                    if vm_command:
                        self.lines.append(vm_command)

    def _interpretLine(self) -> None:
        line = self.lines[self.current_line_idx]
        tokens = [x for x in line.split(" ")]

        assert len(tokens) > 0, "Parser Error: could not tokenize {line}.\n"
        ## LINE INTERPRETATION GOES HERE: be sure to set all of _ctype, _carg1, and _carg2
        # based on what tokens[0] is (maybe it's 'push', maybe it's 'lt', ...)
        # Read the first token and select among push/pop/arithmetic

        # Arg2 casted as int to make type checking happy and validate const push (segment_idx of constant segment is arg2, or value to push)
        match tokens[0]:
            case "push":
                self.command_type = Command.PUSH
                self.command_arg1 = tokens[1]
                self.command_arg2 = int(tokens[2])
            case "pop":
                self.command_type = Command.POP
                self.command_arg1 = tokens[1]
                self.command_arg2 = int(tokens[2])
            case "label":
                self.command_type = Command.LABEL
                self.command_arg1 = tokens[1]
            case "goto":
                self.command_type = Command.GOTO
                self.command_arg1 = tokens[1]
            case "if-goto":
                self.command_type = Command.IF
                self.command_arg1 = tokens[1]
            case "function":
                self.command_type = Command.FUNCTION
                self.command_arg1 = tokens[1]
                self.command_arg2 = int(tokens[2])
            case "return":
                self.command_type = Command.RETURN
                self.command_arg1 = None
                self.command_arg2 = None
            case "call":
                self.command_type = Command.CALL
                self.command_arg1 = tokens[1]
                self.command_arg2 = int(tokens[2])
            case _:
                self.command_type = Command.ARITHMETIC
                self.command_arg1 = tokens[0]



    def has_more_commands(self) -> bool:
        "Are there more commands in the input?"
        if (self.current_line_idx + 1) < len(self.lines):
            "Check if next index is within bounds of the cleaned `commands` list"
            return True
        else:
            return False

    def advance(self) -> None:
        "Reads the next command from the input, makes it the current command, and parses tokens from that line. Should be called only if hasMoreCommands() is true. Initially there is no current command"
        self.current_line_idx += 1
        self._interpretLine()

    def reset_command_idx(self) -> None:
        self.current_line_idx = -1

    def get_current_command(self) -> str:
        "Get the command at a Parser's current index"

        if self.current_line_idx < 0:
            raise AssertionError("This Parser is uninitialized! Advance to read first command!")

        return self.lines[self.current_line_idx]

    def get_command_type(self) -> Command:
        """
        Returns the type of the current command:
                C_PUSH, C_POP, C_LABEL, C_GOTO, C_IF, C_FUNCTION, C_RETURN, C_CALL
                Arithmetic-logical command: C_ARITHMETIC
        """
        return self.command_type

    def arg1(self) -> None | str:
        """
        Returns the first argument of the current command.
            In Case of C_ARITHMETIC, the command itself (add, sub, etc.) is returned
        Should not be called in the current command is C_RETURN
        """
        return self.command_arg1

    def arg2(self) -> None | str | int:
        """
        return the first and only arg
        Take the word after the command as arg1
        push local 2 -> 2
        """
        return self.command_arg2
