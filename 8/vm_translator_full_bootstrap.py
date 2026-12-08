from parser_bootstrap import Parser
from codewriter_bootstrap import CodeWriter
from command import Command
from pathlib import Path
import argparse

arg_parser = argparse.ArgumentParser(
    prog="vm_translator_full_bootstrap.py",
    description="Given a jack language file, assemble it into VM code for the VM translator",
)

arg_parser.add_argument("input_filename")
arg_parser.add_argument("-d", "--debug", action="store_true")  # If set, args.debug is True

args = arg_parser.parse_args()

input_path = Path(args.input_filename)
if input_path.is_dir():
    vm_files = sorted(input_path.glob("*.vm"))
    output_filename = input_path / f"{input_path.name}.asm"
else:
    vm_files = [input_path]
    output_filename = input_path.with_name(f"{input_path.stem}.asm")

codewriter = CodeWriter(output_filename)
if any(f.name == "Sys.vm" for f in vm_files):
    codewriter.write_init()

for vm_file in vm_files:
    parser = Parser(str(vm_file))
    codewriter.set_file_name(vm_file)

    while parser.has_more_commands():
        parser.advance()

        # Get the args for this parsed line
        arg1 = parser.arg1()
        arg2 = parser.arg2()

        match parser.get_command_type():
            case Command.PUSH:
                codewriter.writePushPop(Command.PUSH, segment_name=arg1, segment_idx=arg2)
            case Command.POP:
                codewriter.writePushPop(Command.POP, segment_name=arg1, segment_idx=arg2)
            case Command.ARITHMETIC:
                codewriter.writeArithmetic(arg1)
            case Command.LABEL:
                codewriter.write_label(arg1)
            case Command.GOTO:
                codewriter.write_goto(arg1)
            case Command.IF:
                codewriter.write_if(arg1)
            case Command.FUNCTION:
                codewriter.write_function(arg1, arg2)
            case Command.CALL:
                codewriter.write_call(arg1, arg2)
            case Command.RETURN:
                codewriter.write_return()
            case _:
                # All routines will be added eventually, assume unimplemented is a comment
                codewriter.writeComment(parser.get_current_command())

codewriter.close()
