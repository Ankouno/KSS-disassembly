Obj_Slot = 0x01
Keypress = false

function printInfo()
	
	if emu.isKeyPressed(",") then
		if not Keypress then
			Obj_Slot = Obj_Slot - 1
		end
		Keypress = true
	elseif emu.isKeyPressed(".") then
		if not Keypress then
			Obj_Slot = Obj_Slot + 1
		end
		Keypress = true
	else 
		Keypress = false
	end
	
	Memory = emu.memType.sa1Memory
	ObjProperties = {}

	ObjProperties[1] = { "Slot", string.format("%02X", Obj_Slot ) }
	ObjProperties[2] = { "X", emu.read16( 0x006986 + (Obj_Slot*0x02), Memory ) }
	ObjProperties[3] = { "Y", emu.read16( 0x006A00 + (Obj_Slot*0x02), Memory ) }
	ObjProperties[4] = { "XSpeed", emu.read16( 0x006B6E + (Obj_Slot*0x02), Memory, true ) }
	ObjProperties[5] = { "YSpeed", emu.read16( 0x006BE8 + (Obj_Slot*0x02), Memory, true ) }
	ObjProperties[6] = { "TickLoop", string.format("%02X", emu.read16( 0x0066AA + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[7] = { "Script", string.format("%04X", emu.read16( 0x006818 + (Obj_Slot*0x02), Memory ) ) .. string.format("%04X", emu.read16( 0x00679E + (Obj_Slot*0x02), Memory ) )}
	ObjProperties[8] = { "ScriptTimer", string.format("%02X", emu.read16( 0x006724 + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[9] = { "VAR0", string.format("%02X", emu.read16( 0x006D56 + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[10] = { "Facing", string.format("%02X", emu.read( 0x006DD0 + (Obj_Slot*0x02+0x01), Memory ) ) }
	ObjProperties[11] = { "VAR2", string.format("%02X", emu.read16( 0x006E4A + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[12] = { "VAR3", string.format("%02X", emu.read16( 0x006EC4 + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[13] = { "VAR4", string.format("%02X", emu.read16( 0x006F3E + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[14] = { "VAR5", string.format("%02X", emu.read16( 0x006FB8 + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[15] = { "VAR6", string.format("%02X", emu.read16( 0x007032 + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[16] = { "VAR7", string.format("%02X", emu.read16( 0x0070AC + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[17] = { "VAR8", string.format("%02X", emu.read16( 0x007126 + (Obj_Slot*0x02), Memory ) ) }
	ObjProperties[18] = { "VAR8", string.format("%02X", emu.read16( 0x0071A0 + (Obj_Slot*0x02), Memory ) ) }
	
	Obj_String = ""

	for key,value in ipairs(ObjProperties) do
		Obj_String = Obj_String .. value[1] .. ": " .. value[2] .. "\n"	
	end	
	
	emu.drawString(10,10,Obj_String,0xFFFFFF,0x7F000000)

end

emu.addEventCallback(printInfo, emu.eventType.endFrame);
