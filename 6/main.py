#!/usr/bin/env python3

import argparse

from symbol_table import SymbolTable
from parser import Parser
from command import Command
from binary_encoder import BinaryEncoder

arg_parser = argparse.ArgumentParser(
    prog="Hack Assembler",
    description="Given a hack assembly file, assemble it into machine code for the hack CPU to execute",
)

arg_parser.add_argument("input_filename")
arg_parser.add_argument("output_filename")
arg_parser.add_argument("-d", "--debug", action="store_true")  # If set, args.debug is True

args = arg_parser.parse_args()

# # Pass 1: Assign addresses to labels
asm_symbol_table = SymbolTable()
asm_parser = Parser(args.input_filename)

rom_address = 0


while asm_parser.has_more_commands():
    asm_parser.advance()  # Must advace BEFORE reading a command

    # Check if current line is an L_COMMAND, if so, it must be a label
    if asm_parser.get_command_type() == Command.L_COMMAND:
        "L command: Labels don't take up space in output machine code, dont inc ROM counter"

        extracted_label_name = asm_parser.symbol()

        # Label name -> next instruction in ROM
        # ROM ADDRESS   INSTRUCTION     MEANING
        # 0             @i              Next line rom_address = 1
        # 1             (LOOP)          LOOP maps to ROM address 1 (don't inc rom counter)
        # 1             D=M             Next line rom_address = 2
        # 2
        # OR
        # Label name -> next instruction in ROM
        # ROM ADDRESS   INSTRUCTION     MEANING
        # 0             (LOOP)          LOOP maps to ROM address 0 (don't inc rom counter)
        # 0             @i              Next line rom_address = 1
        # 1             D=M             Next line rom_address = 2
        # 2

        # Add label to symbol table
        asm_symbol_table.addEntry(extracted_label_name, rom_address)

        if args.debug:
            print(f"L COMMAND: {asm_parser.get_current_command()}  LABEL NAME: {extracted_label_name}\n")
    else:
        "A or C command"
        rom_address += 1  # Takes up one line in output machine code


# # Pass 2: Extract variables and encode final instruction
asm_parser.reset_command_idx()  # Go back to first command

current_ram_address = 16  # Free memory starts at address 16
output_file_commands: list[bytes] = []

while asm_parser.has_more_commands():
    asm_parser.advance()  # Must advace BEFORE reading a command

    command_type = asm_parser.get_command_type()
    if command_type == Command.A_COMMAND:
        """
        A command:
        If numerical: Command for CPU is just address
        If not numerical: extract symbol name and add to symbol table if it isn't already there
        """
        extracted_var_name = asm_parser.symbol()

        if extracted_var_name.isdigit():
            """
            If stuff after @ is numerical, it must be an address, not a variable name
            No need to look it up in symbol table
            """

            address_to_encode = int(extracted_var_name)
        elif asm_symbol_table.contains(extracted_var_name):
            "If we already have that name defined, use its address"
            address_to_encode = asm_symbol_table.get_address(extracted_var_name)

            if args.debug:
                print(f"Var with name '{extracted_var_name}' already defined at address {address_to_encode}! Not redefining")
        else:
            "Else, add a new entry to symbol table mapping that var name to the earliest free RAM address"
            address_to_encode = current_ram_address
            asm_symbol_table.addEntry(extracted_var_name, current_ram_address)

            # Select next free ram address for the next variable
            current_ram_address += 1

        # Encode current command and write line as entry in output file list
        # int to 16 bit binary conversion (pad with leading zeros; b specifies output binary)
        # .encode converts to a bytes object
        encoded_address = f"{address_to_encode:016b}".encode()
        output_file_commands.append(encoded_address)

        if args.debug:
            print(f"A COMMAND: {asm_parser.get_current_command()}\tLABEL NAME: {extracted_var_name}\nRAM address: {address_to_encode}\nbinary RAM address with leading 0 (instruction): {encoded_address}", end="\n\n")

    elif command_type == Command.C_COMMAND:
        # Parse out parts of instruction
        comp = asm_parser.comp()
        dest = asm_parser.dest()
        jump = asm_parser.jump()

        if "M" in comp:
            "ALU input from RAM[address]"
            a_bit = b"1"
        else:
            "ALU input from A register"
            a_bit = b"0"

        # Lookup binary for all parts of the C-command.
        encoder = BinaryEncoder()
        comp_bits = encoder.lookup_comp(comp)
        dest_bits = encoder.lookup_dest(dest)
        jump_bits = encoder.lookup_jump(jump)

        # MSB = 1 = c command
        # 11 – these second two bits are ignored by the CPU and, by convention, are each always set to "1"
        # https://en.wikipedia.org/wiki/Hack_computer#C-instructions
        binary_c_command = b"111" + a_bit + comp_bits + dest_bits + jump_bits

        if args.debug:
            print(f"C Command: {asm_parser.get_current_command()}\tcomp: {comp}\tdest: {dest}\tjump: {jump}")
            print(f"c ins bits: 111\ta bit: {a_bit}\tcomp bits: {comp_bits}\tdest bits: {dest_bits}\tjump bits: {jump_bits}")
            print(f"Final instruction: {binary_c_command}\n\n")

        output_file_commands.append(binary_c_command)

with open(args.output_filename, "wb") as output_file:
    output_file.write(b"\n".join(output_file_commands))
