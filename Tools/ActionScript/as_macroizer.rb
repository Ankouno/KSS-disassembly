require './actionscript.rb'


class Sym < File
  def labels
    return @labels if @labels

    rewind

    labels = {}
    current_section = nil

    each_line do |line|
      section_name = line.match(/\[(.*)\]/)
      if section_name
        current_section = section_name[1]
      elsif current_section == "labels"
        parts = line.split(" ")
        if parts.length == 2
          labels[parts[0].downcase] = parts[1]
        end
      end
    end

    @labels = labels
    labels
  end

  def addr2key addr
    str = addr.to_s(16).rjust(6,"0")
    str[0..1] + ':' + str[2..5]
  end

  def ensure_label long
    labels[addr2key(long)] ||= "CODE_#{long.to_s(16).upcase}"
  end

  def label addr
    labels[addr2key(addr)]
  end
end

class Instruction
  include ActionScript
  attr_accessor :rom, :addr, :indent_offset

  def initialize(rom, addr, indent)
    @rom = rom
    @addr = addr
    @indent = indent
    @next_instructions = [:auto]

    @macro = macroize_instruction
    @size = rom.pos - addr

    @indent_offset = 0
  end

  def indent(spaces)
    ('  ' * spaces)
  end

  def next_instructions
    @next_instructions.map { |i|
      if i == :auto
        @addr + @size
      else
        i
      end
    }
  end

  def to_s
    str = ''

    label = @rom.sym.label(kssformat(@addr))
    if label
      str += "#{label}:\n"
    end
    str += indent(@indent) + @macro
    str
  end

  def macroize_instruction
    @rom.seek(addr)
    @opcode = @rom.read(1).ord
    @macro = case @opcode
      when 0x00 then as_end
      when 0x01 then as_halt
      when 0x02 then as_wait
      when 0x03 then as_ontickcallback
      when 0x04 then as_endtick
      when 0x05 then as_loop_imm8
      when 0x06 then as_loop_reg
      when 0x07 then as_endloop
      when 0x08 then as_jsl
      when 0x09 then as_rtl
      when 0x0A then as_jsr
      when 0x0B then as_multijsr
      when 0x0C then as_rts
      when 0x0D then as_jml
      when 0x0E then as_jmp
      when 0x0F then as_multijmp

      when 0x10 then as_jeq
      when 0x11 then as_jne
      when 0x12 then as_beq
      when 0x13 then as_bne
      when 0x14 then as_setspritemap
      when 0x15 then as_ondraw
      when 0x16 then as_settickloop
      when 0x17 then as_mov_reg_imm16
      when 0x18 then as_mov_reg_abs
      when 0x19 then as_mov_var_imm16
      when 0x1A then as_mov_abs_imm8
      when 0x1B then as_mov_abs_imm16
      when 0x1C then as_binop_var
      when 0x1D then as_binop_abs_imm8
      when 0x1E then as_binop_abs_imm16
      when 0x1F then as_binop_reg

      when 0x20 then as_mov_var_reg
      when 0x21 then as_mov_reg_var
      when 0x22 then as_wait_var
      when 0x23 then as_setpose_var
      when 0x24 then as_stopmovement
      when 0x25 then as_stopacceleration
      when 0x26 then as_setpositionx
      when 0x27 then as_setpositiony
      when 0x28 then as_addpositionx
      when 0x29 then as_addpositiony
      when 0x2A then as_setlayerxoffset
      when 0x2B then as_setlayeryoffset
      when 0x2C then as_addlayerxoffset
      when 0x2D then as_addlayeryoffset
      when 0x2E then as_resetbackgroundscroll
      when 0x2F then as_setbackgroundxscroll

      when 0x30 then as_setbackgroundyscroll
      when 0x31 then as_addbackgroundxscroll
      when 0x32 then as_addbackgroundyscroll
      when 0x33 then as_setzlayer
      when 0x34 then as_unk34
      when 0x35 then as_setpose_imm16
      when 0x36..0x3F then as_undefined

      when 0x40..0x4F then as_setpose_imm8
      when 0x50..0x5F then as_addpose
      when 0x60..0x6F then as_incpose
      when 0x70..0x7F then as_decpose
      when 0x80..0x8F then as_setspeedx
      when 0x90..0x9F then as_setspeedy
      when 0xA0..0xAF then as_setaccelerationx
      when 0xB0..0xBF then as_setaccelerationy
      when 0xC0..0xCF then as_asmcall
      when 0xD0..0xDF then as_presetcall
      when 0xE0..0xEF then as_playsfx
      when 0xF0..0xFF then as_playmusic
    end
  end
end

class Rom < File
  include MemUtils
  attr_accessor :sym
  def initialize(path, mode = 'r', permissions = 0666, **options)
    @sym = options[:sym]
    super(path, mode, permissions, **options)
  end

  # main macro loop
  def macroize(addr)
    indent = 1
    to_macroize = [pcformat(addr)]
    instructions = {}
    while to_macroize.length > 0
      addr = to_macroize.pop
      next if instructions[addr]

      instruction = Instruction.new(self, addr, indent)
      instructions[addr] = instruction
      to_macroize.push(*instruction.next_instructions)

      indent += instruction.indent_offset
    end

    instructions.keys.sort.map { |key|
      instructions[key].to_s
    }.join("\n")

    # # old code
    # # output.push(opcode.macro) while $macroizing
    # # output.map! { |l| l.split("\n") }.flatten!

    # # this was originally in macroize. consider calculating all line indentations when the output is being compiled
    # indent($current_indent) + macro + " ;$#{kssformat(line).to_s(16).rjust(6,"0").upcase}\t|"


    # # Move this comment logic to when the entire file is completed
    # # find where comments should go
    # largest_comment_index = output
    #   .map { |l| l.index(';') || l.length+1 }.max

    # # move comments to there if a line has a comment
    # output.map { |line|
    #   parts = line.split(';')
    #   if parts.length > 1
    #     parts[0].ljust(largest_comment_index) + ';' + parts[1]
    #   else
    #     parts[0]
    #   end
    # }.join("\n")
  end
end

sym = Sym.open("out.sym", "r")
rom = Rom.open(ARGV[0], 'rb', sym:)

# loop?
puts rom.macroize(ARGV[1].to_i(16))
