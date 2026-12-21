module MemUtils
  def bank(addr)
    (kssformat(addr) & 0xFF0000) >> 16
  end

  def lorom2pc(addr)
    ((addr & 0x3F0000) >> 1) | (addr & 0x7FFF)
  end

  def pc2lorom(addr)
    ((addr & 0x3F8000) << 1) | (addr & 0x7FFF) | 0x8000
  end

  def kssformat(addr)
    # KSS has all HiROM banks starting at LoROM bank 0x080000
    # Otherwise it will be LoROM
    if addr < 0x040000  # PC addressing for LoROM 0x080000
      pc2lorom(addr)
    else
      addr + 0xC00000
    end
  end

  def pcformat(addr)
    if addr < 0xC40000
      lorom2pc(addr)
    else
      addr - 0xC00000
    end
  end

  def word2long(addr, bank)
    addr | bank << 16
  end
end