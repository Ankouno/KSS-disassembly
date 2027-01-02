import address_conversion as convert

ROM_PATH = "Kirby Super Star (USA).sfc"

def main():
    #read_file()
    write_pointer_table()
    write_text_data()

def read_file():
    with open(ROM_PATH, "rb") as file:
        start_offset = convert.hiromToPc(0xCB0000)
        num_bytes = 0x7FFF

        file.seek(start_offset)
        data = file.read(num_bytes).hex()
        print(data)

def write_pointer_table():
    with open ("text_disassembler_output.asm", "w", encoding="utf-8") as file:
        file.write("")

    with open(ROM_PATH, "rb") as rom:

        start_offset = convert.hiromToPc(0xCB0F18)
        num_bytes = 0x6A4
        pointer_size = 0x2
        byte_count = 0
        pointer_count = 0

        rom.seek(start_offset)
        with open("text_disassembler_output.asm", "a", encoding = "utf-8") as file:
            while byte_count < num_bytes:
                pointer = rom.read(pointer_size)
                pointer_text = f"TEXT_CB{pointer[::-1].hex()}\t\t\t; {pointer_count:04x}"
                pointer_text = pointer_text.upper()

                text = f"dw {pointer_text}\n"

                pointer_count += 1

                file.write(text)

                byte_count += pointer_size

            file.write("\n")

# map characters to KSS bytes
# this is specifically for the English ROM
BYTE_TO_CHAR = {
    0x20: " ",
    0x2B: ".",
    0x2C: ",",
    0x2D: "'",
    0x2E: ":",
    0x2F: ";",
    0x30: "-",
    0x31: "—",
    0x32: "|",
    0x33: "!",
    0x34: "?",
    0x35: "(",
    0x36: ")",
    0x37: "。",
    0x38: "、",
    0x39: "/",
    0x3A: "…",
    0x3B: "「",
    0x3C: "」",
    0x3D: "『",
    0x3E: "』",
    0x3F: "+",
    0x40: "~",
    0x41: "•",
    0x42: "%",
    0x43: "↑",
    0x44: "↓",
    0x45: "←",
    0x46: "→",
    0x47: "〇",
    0x48: "✖",
    0x49: ">",
    0x4A: "`",
    0x4B: '"',
    0x4C: "&",

    0x81: "い",
    0x82: "う",
    0x83: "お",
    0x84: "さ",
    0x85: "す",
    0x86: "て",
    0x87: "ま",
    0x88: "め",
    0x89: "よ",
    0x8A: "を",
    0x8B: "ん",
    0x8C: "ご",
    0x8D: "で",
    0x8E: "ば",
    0x8F: "び",
    0x90: "っ",
    0x91: "ウ",
    0x92: "サ",
    0x93: "ン",
    0x94: "グ",
    0x95: "ド",
    0x96: "バ",
}

# convert standard ascii to the offsets that KSS uses
# numbers
for i in range(10):
    BYTE_TO_CHAR[0x21 + i] = str(i)
# upper and lowercase letters
for i in range(26):
    BYTE_TO_CHAR[0x4D + i] = chr(65 + i)
    BYTE_TO_CHAR[0x67 + i] = chr(97 + i)

OPCODES = {
    0x00: ("TEXT_End", 0),
    0x01: ("TEXT_Clear", 0),
    0x02: ("TEXT_NewLine", 0),
    0x03: ("TEXT_PositionOffset", 2),
    0x04: ("TEXT_UNK04", 1),
    0x05: ("TEXT_SetCharWidth", 1),
    0x06: ("TEXT_Speed", 2),
    0x07: ("TEXT_TextProgButtons", 2),
    0x08: ("TEXT_SetVisibility", 1),
    0x09: ("TEXT_UNK09", 1),
    0x0A: ("TEXT_UNK0A", 0),
    0x0B: ("TEXT_UNK0B", 0),
    0x0C: ("TEXT_HaltUntilPress", 2),
    0x0D: ("TEXT_Wait", 1),
    0x0E: ("TEXT_RunMacro", 3),
    0x0F: ("TEXT_ReadValue", 3),
    0x10: ("TEXT_WriteDataB", 4),
    0x11: ("TEXT_WriteDataW", 5),
    0x12: ("TEXT_CursorEnable", 0),
    0x13: ("TEXT_CursorDisable", 0),
    0x14: ("TEXT_SecondaryColorEnable", 0),
    0x15: ("TEXT_SecondaryColorDisable", 0),
    0x18: ("TEXT_WriteChar1", 1),
    0x19: ("TEXT_WriteChar2", 1),
    0x1B: ("TEXT_SkipByte", 0),
    0x1D: ("TEXT_ScrollSFX", 1),
    0x1E: ("TEXT_PlaySound1", 1),
    0x1F: ("TEXT_PlaySound2", 1),
}


MACRO_FORMATS = {
    0x00: lambda p: "%TEXT_End()",
    0x01: lambda p: "%TEXT_Clear()",
    0x02: lambda p: "%TEXT_NewLine()",
    0x03: lambda p: f"%TEXT_PositionOffset(${p[0]:02X}, ${p[1]:02X})",
    0x04: lambda p: f"%TEXT_UNK04(${p[0]:02X})",
    0x05: lambda p: f"%TEXT_SetCharWidth(${p[0]:02X})",
    0x06: lambda p: f"%TEXT_Speed(${p[0]:02X}, ${p[1]:02X})",
    0x07: lambda p: (
        f"%TEXT_TextProgButtons(${int.from_bytes(p[:2], 'little'):04X})"
    ),
    0x08: lambda p: f"%TEXT_SetVisibility(${p[0]:02X})",
    0x09: lambda p: f"%TEXT_UNK09(${p[0]:02X})",
    0x0A: lambda p: "%TEXT_UNK0A()",
    0x0B: lambda p: "%TEXT_UNK0B()",
    0x0C: lambda p: f"%TEXT_HaltUntilPress(${p[0]:02X}, ${p[1]:02X})",
    0x0D: lambda p: f"%TEXT_Wait(${p[0]:02X})",
    0x0E: lambda p: (
        f"%TEXT_RunMacro(${int.from_bytes(p[:3], 'little'):06X})"
    ),
    0x0F: lambda p: (
        f"%TEXT_ReadValue(${int.from_bytes(p[:3], 'little'):06X})"
    ),
    0x10: lambda p: (
        f"%TEXT_WriteDataB("
        f"${int.from_bytes(p[:3], 'little'):06X}, "
        f"${p[3]:02X})"
    ),
    0x11: lambda p: (
        f"%TEXT_WriteDataW("
        f"${int.from_bytes(p[:3], 'little'):06X}, "
        f"${int.from_bytes(p[3:5], 'little'):04X})"
    ),
    0x12: lambda p: "%TEXT_CursorEnable()",
    0x13: lambda p: "%TEXT_CursorDisable()",
    0x14: lambda p: "%TEXT_SecondaryColorEnable()",
    0x15: lambda p: "%TEXT_SecondaryColorDisable()",
    0x18: lambda p: f"%TEXT_WriteChar1(${p[0]:02X})",
    0x19: lambda p: f"%TEXT_WriteChar2(${p[0]:02X})",
    0x1B: lambda p: "%TEXT_SkipByte()",
    0x1D: lambda p: f"%TEXT_UNK1D(${p[0]:02X})",
    0x1E: lambda p: f"%TEXT_PlaySound1(${p[0]:02X})",
    0x1F: lambda p: f"%TEXT_PlaySound2(${p[0]:02X})",
}

def format_raw(opcode, params):
    values = [opcode] + list(params)
    return "db " + ",".join(f"${b:02X}" for b in values)



def disassemble_block(rom, start_pc, start_hirom, num_bytes):
    rom.seek(start_pc)
    data = rom.read(num_bytes)

    offset = 0
    lines = []
    text_buffer = []
    text_start_offset = None
    block_starts = {0}
    macro_targets = set()

    def flush_text():
        nonlocal text_start_offset

        if text_buffer:
            text = "".join(text_buffer)
            text = text.replace('"', '""')

            lines.append((text_start_offset, f'db "{text}"'))
            text_buffer.clear()
            text_start_offset = None

    # reading the byte to see what should be done with it
    while offset < len(data):
        command_offset = offset
        opcode = data[offset]
        offset += 1

        # standard character bytes
        if opcode >= 0x20:
            char = BYTE_TO_CHAR.get(opcode)

            if char is not None:
                if not text_buffer:
                    text_start_offset = command_offset

                text_buffer.append(char)
            else:
                flush_text()
                lines.append((command_offset, f"db ${opcode:02X}"))

            continue

        # flush accumulated text before a macro
        flush_text()

        # check if the byte is a valid opcode
        if opcode not in OPCODES:
            lines.append((command_offset, f"db ${opcode:02X}"))
            continue

        name, param_count = OPCODES[opcode]

        # don't mark as a macro if end of data has been reached but there aren't enough params to fill in for it
        if offset + param_count > len(data):
            lines.append((command_offset, f"db ${opcode:02X}"))
            break

        params = data[offset:offset + param_count]
        offset += param_count

        # special case for RunMacro
        if opcode == 0x0E:
            target = int.from_bytes(params[:3], "little")
            macro_targets.add(target)
            line = f"%TEXT_RunMacro(TEXT_{target:06X})"

        # standard macro
        elif opcode in MACRO_FORMATS:
            line = MACRO_FORMATS[opcode](params)

        # if it's not in the list print as a byte
        else:
            line = format_raw(opcode, params)

        lines.append((command_offset, line))

        if opcode == 0x00:
            # start a new message block after TEXT_End opcode
            block_starts.add(offset)

    flush_text()

    # convert relative offsets to HiROM addresses as that is where this is mainly read from
    label_addresses = {
        start_hirom + block_offset
        for block_offset in block_starts
    }
    label_addresses.update(macro_targets)


    output = []
    current_block_has_content = False

    for command_offset, line in lines:
        if command_offset is not None:
            address = start_hirom + command_offset

            if address in label_addresses:
                # Separate each block with a blank line.
                if output and current_block_has_content:
                    output.append("")

                output.append(f"TEXT_{address:06X}:")
                current_block_has_content = False

        output.append(f"\t{line}")
        current_block_has_content = True

    return output


def write_text_data():
    start_hirom = 0xCB15BC
    start_pc = convert.hiromToPc(start_hirom)
    num_bytes = 0x6A43

    with open(ROM_PATH, "rb") as rom:
        lines = disassemble_block(
            rom,
            start_pc,
            start_hirom,
            num_bytes,
        )

    with open("text_disassembler_output.asm", "a", encoding="utf-8") as file:
        for line in lines:
            file.write(line + "\n")


if __name__ == "__main__":
    main()