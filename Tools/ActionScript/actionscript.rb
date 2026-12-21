require "./memutils.rb"

module ActionScript
  include MemUtils

  # Various ways of reading ROM data
  def byte
    @rom.read(1).ord
  end

  def byte_signed
    @rom.read(1).unpack1('c')
  end

  def word
    @rom.read(2).unpack1('S<')
  end

  def word_signed
    @rom.read(2).unpack1('s<')
  end

  def long
    word + (byte * 0x10000)
  end

  def long_str
    "$#{(long).to_s(16)}"
  end

  def imm8
    "$#{@rom.read(1).ord.to_s(16)}"
  end

  def abs
    "$#{@rom.read(2).unpack1('S<').to_s(16)}"
  end

  def imm16
    "$#{@rom.read(2).unpack1('S<').to_s(16)}"
  end

  # ActionScript OpCodes
  def as_end
    @next_instructions = []
    '%AS_End()'
  end

  def as_halt
    '%AS_Halt()'
  end

  def as_wait
    "%AS_Wait(#{byte})"
  end

  def as_ontickcallback
    "%AS_OnTickCallback(#{@rom.sym.label(long)})"
  end

  def as_endtick
    '%AS_EndTick()'
  end

  def as_loop_imm8
    @indent_offset = 1
    "%AS_Loop_imm8(#{byte})"
  end

  def as_loop_reg
    @indent_offset = 1
    '%AS_Loop_reg()'
  end

  def as_endloop
    @indent_offset = -1
    '%AS_EndLoop()'
  end

  def as_jsl
    "%AS_JSL(#{@rom.sym.label(long)})"
  end

  def as_rtl
    '%AS_RTL()'
  end

  def as_jsr
    "%AS_JSR(#{@rom.sym.label(word2long(word, bank(@addr)))})"
  end

  def as_rts
    '%AS_RTS()'
  end

  def as_jml
    @next_instructions = []
    "%AS_JML(#{@rom.sym.ensure_label(long)})"
  end

  def as_jmp
    @next_instructions = []
    "%AS_JMP(#{@rom.sym.ensure_label(word2long(word, bank(@addr)))})"
  end

  # Template for multis as they use the same formatting
  def handlemulti macroname
    length = @rom.read(1).ord
    addresses = [*0...length].map {
      addr = word
      @next_instructions.push(pcformat(addr))
      @rom.sym.ensure_label(addr)
      @rom.sym.label(word2long(addr, bank(@addr)))
    }
    "#{macroname}(#{addresses.join(",\n" + indent(@indent+1))})"
  end

  def as_multijsr
    handlemulti "%AS_MultiJSR"
  end

  def as_multijmp
    @next_instructions = []
    handlemulti "%AS_MultiJMP"
  end 

  def as_jeq
    "%AS_JEQ(#{abs})"
  end

  def as_jne
    "%AS_JNE(#{abs})"
  end

  def as_beq
    "%AS_BEQ(#{abs})"
  end

  def as_bne
    "%AS_BNE(#{abs})"
  end

  def as_setspritemap
    "%AS_SetSpriteMap(#{@rom.sym.label(long)})"
  end

  def as_ondraw
    "%AS_OnDraw(#{@rom.sym.label(word)})"
  end

  def as_settickloop
    "%AS_SetTickLoop(#{@rom.sym.label(word)})"
  end

  def as_mov_reg_imm16
    "%AS_MOV_reg_imm16(#{imm16})"
  end

  def as_mov_reg_abs
    "%AS_MOV_reg_abs(#{abs})"
  end

  def as_mov_var_imm16
    "%AS_MOV_var_imm16(#{imm8}, #{imm16})"
  end

  def as_mov_abs_imm8
    "%AS_MOV_abs_imm8(#{abs}, #{imm8})"
  end

  def as_mov_abs_imm16
    "%AS_MOV_abs_imm16(#{abs}, #{imm16})"
  end

  def as_binop_var
    "%AS_BinOp_var(#{imm8}, #{imm8}, #{imm16})"
  end

  def as_binop_abs_imm8
    "%AS_BinOp_abs_imm8(#{abs}, #{imm8}, #{imm8})"
  end

  def as_binop_abs_imm16
    "%AS_BinOp_abs_imm16(#{abs}, #{imm8}, #{imm16})"
  end

  def as_binop_reg
    "%AS_BinOp_reg(#{imm8}, #{imm16})"
  end

  def as_mov_var_reg
    "%AS_MOV_var_reg(#{imm8})"
  end

  def as_mov_reg_var
    "%AS_MOV_reg_var(#{imm8})"
  end

  def as_wait_var
    "%AS_Wait_var(#{imm8})"
  end

  def as_setpose_var
    "%AS_SetPose_var(#{imm8})"
  end

  def as_stopmovement
    '%AS_StopMovement()'
  end

  def as_stopacceleration
    '%AS_StopAcceleration()'
  end

  def as_setpositionx
    "%AS_SetPositionX(#{imm16})"
  end

  def as_setpositiony
    "%AS_SetPositionY(#{imm16})"
  end

  def as_addpositionx
    "%AS_AddPositionX(#{imm16})"
  end

  def as_addpositiony
    "%AS_AddPositionY(#{imm16})"
  end

  def as_setlayerxoffset
    "%AS_SetLayerXOffset(#{imm8},#{imm16})"
  end

  def as_setlayeryoffset
    "%AS_SetLayerYOffset(#{imm8},#{imm16})"
  end

  def as_addlayerxoffset
    "%AS_AddLayerXOffset(#{imm8},#{imm16})"
  end

  def as_addlayeryoffset
    "%AS_AddLayerYOffset(#{imm8},#{imm16})"
  end

  def as_resetbackgroundscroll
    "%AS_ResetBackgroundScroll(#{imm8})"
  end

  def as_setbackgroundxscroll
    "%AS_SetBackgroundXScroll(#{imm8},#{imm16})"
  end

  def as_setbackgroundyscroll
    "%AS_SetBackgroundYScroll(#{imm8},#{imm16})"
  end

  def as_addbackgroundxscroll
    "%AS_AddBackgroundXScroll(#{imm8},#{imm16})"
  end

  def as_addbackgroundyscroll
    "%AS_AddBackgroundYScroll(#{imm8},#{imm16})"
  end

  def as_setzlayer
    "%AS_SetZLayer(#{word})"
  end

  def as_unk34
    "%AS_UNK34(#{imm8})"
  end

  def as_setpose_imm16
    "%AS_SetPose_imm16(#{imm16})"
  end

  def as_undefined
    "%AS_UNDEFINED(##{opcode.ord.to_s(16)})"
  end


  # Extract the wait time that is embedded in the "wait opcodes"
  def wait_in_opcode(opcode)
    "#{(opcode & 0xf).ord.to_s()}"
  end

  def as_setpose_imm8
    "%AS_SetPose_imm8(#{byte_signed}, #{wait_in_opcode(@opcode)})"
  end

  def as_addpose
    "%AS_AddPose(#{byte_signed}, #{wait_in_opcode(@opcode)})"
  end

  def as_incpose
    "%AS_IncPose(#{wait_in_opcode(@opcode)})"
  end

  def as_decpose
    "%AS_DecPose(#{wait_in_opcode(@opcode)})"
  end

  def as_setspeedx
    "%AS_SetSpeedX(#{word_signed}, #{wait_in_opcode(@opcode)})"
  end

  def as_setspeedy
    "%AS_SetSpeedY(#{word_signed}, #{wait_in_opcode(@opcode)})"
  end

  def as_setaccelerationx
    "%AS_SetAccelerationX(#{word_signed}, #{wait_in_opcode(@opcode)})"
  end

  def as_setaccelerationy
    "%AS_SetAccelerationY(#{word_signed}, #{wait_in_opcode(@opcode)})"
  end

  def as_asmcall
    dest = @rom.sym.label(long)

    @next_instructions = []
    $stderr.puts "; WARN: Unknown ASMCALL to #{dest}"

    "%AS_ASMCall(#{dest}, #{wait_in_opcode(@opcode)})"
  end

  def as_presetcall
    "%AS_PresetCall(#{byte}, #{wait_in_opcode(@opcode)})"
  end

  def as_playsfx
    "%AS_PlaySFX(#{imm8}, #{wait_in_opcode(@opcode)})"
  end

  def as_playmusic
    "%AS_PlayMusic(#{imm8}, #{wait_in_opcode(@opcode)})"
  end
end