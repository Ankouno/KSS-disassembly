def hiromToLorom(addr):
    if addr >= 0xC00000:
        addr = ((addr & 0x1F8000) << 1) + (addr & 0x7FFF) + (0x808000 if addr >= 0xE00000 else 0x8000)
    return addr

def loromToPc(addr):
    return (addr & 0x800000) >> 2 | (addr & 0x7F0000) >> 1 | (addr & 0x7FFF)

def pcToHirom(addr):
    return 0xC00000 + addr

def hiromToPc(addr):
    addr = hiromToLorom(addr)
    addr = loromToPc(addr)
    return addr