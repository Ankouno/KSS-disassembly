local u = require("utils")

-- get json file
local jsonUtils = require("json.utils")
local j = jsonUtils.j
local parseJson = jsonUtils.parseJson

-- write all the table data
-- parseJson assumes the key value pair is named "String" and "Value" respectively
-- additional parameters can be added by adding it to the function input
ObjFacing = parseJson(j.ObjFacing)
CopyAbilities = parseJson(j.CopyAbilities)
ObjCategories = parseJson(j.ObjCategories, "ObjTable")
EnemyProjectiles = parseJson(j.EnemyProjectiles)
Enemies = parseJson(j.Enemies)

-- ram
Obj_Category = tonumber(j.RAM.Obj_Category)
Obj_VAR0 = tonumber(j.RAM.VAR0)
Obj_VAR1 = tonumber(j.RAM.VAR1)
Obj_CopyAbilityTable = tonumber(j.RAM.ObjCopyAbilityTable)

-- default values
Obj_Slot = 0x01
Keypress = 0
Keytarget = 1
ToggleKeypress = 0
CurrentView = 0

-- draw all info onto the screen
function drawText(text, color)
	-- text shadow
	emu.drawString(2,9,text,0x7F000000,0xFF000000)
	emu.drawString(1,9,text,0x7F000000,0xFF000000)
	-- white text
	emu.drawString(1,8,text,color,0xAF000000)
end

-- function for input code
function handleInput()

	-- makes it so holding a directional input gradually scrolls through the list
	function handleInputHold()
		Keypress = Keypress + .1
		if Keypress >= Keytarget then
			Keypress = 0
			Keytarget = Keytarget - (Keytarget/10) 
		end
	end

	TempActive = 0xFFFF
	
	-- find next active object
	-- shift left
	if emu.isKeyPressed("Page Up") then
		if Keypress == 0 and Obj_Slot > 0x00 then
			while TempActive == 0xFFFF and Obj_Slot > 0x00 do
				Obj_Slot = Obj_Slot - 0x01
				TempActive = emu.read16( Obj_Category + (Obj_Slot*0x02), Memory )
				if TempActive ~= 0xFFFF then
					break
				end
			end
		end
		handleInputHold()
		
	-- shift right
	elseif emu.isKeyPressed("Page Down") then
		if Keypress == 0 and Obj_Slot < 0x3C then
			while TempActive == 0xFFFF and Obj_Slot < 0x3C do
				Obj_Slot = Obj_Slot + 0x01
				TempActive = emu.read16( Obj_Category + (Obj_Slot*0x02), Memory )
				if TempActive ~= 0xFFFF then
					break
				end			
			end
		end
		handleInputHold()
		
	-- shift to next object slot
	-- shift left
	elseif emu.isKeyPressed(",") then
		if Keypress == 0 and Obj_Slot > 0x00 then
			Obj_Slot = Obj_Slot - 0x01
		end
		handleInputHold()
	-- shift right
	elseif emu.isKeyPressed(".") then
		if Keypress == 0 and Obj_Slot < 0x3C then
			Obj_Slot = Obj_Slot + 0x01
		end
		Keypress = Keypress + .1
		handleInputHold()

	-- press key to toggle different view 
	elseif emu.isKeyPressed("Home") then
		if ToggleKeypress == 0 then
			ToggleKeypress = 1
			CurrentView = CurrentView + 1
			if CurrentView > 1 then
				CurrentView = 0
			end
		end

	-- no keys pressed
	else 
		Keypress = 0
		Keytarget = 1
		ToggleKeypress = 0
	end
end

-- Presents a singular object at a time
function drawSingleObject()

	-- get byte offset to read object tables from
	ByteObj_Slot = Obj_Slot*0x02
	
	-- retrieve a bunch of object info
	VAR0, VAR0Display, DisplayCat = u.getObjID(ByteObj_Slot, Memory)
	VAR1 = u.getObjVars(ByteObj_Slot, Memory)
	Copy = u.getObjAbility(ByteObj_Slot, VAR0, Memory)

	Memory = emu.memType.sa1Memory
	ObjProperties = {}
	ObjProperties[1] = { "[" .. string.format("%02X", Obj_Slot ) .. "] ", DisplayCat .. " | " .. "Type: " .. VAR0Display .. " (" .. string.format("%02X", emu.read( Obj_VAR0 + ByteObj_Slot, Memory ) ) .. ")" }
	ObjProperties[2] = { "", "HP: " .. emu.read16( 0x0077CE + ByteObj_Slot, Memory, true ) .. "/" .. emu.read16( 0xD040AA + (VAR0*0x02), Memory, true ) .. " Score: " .. emu.read16( 0xD0418A + (VAR0*0x02), Memory )  .. " Copy: " .. u.capitalizeWords(Copy) }	
	ObjProperties[3] = { "", "X: " .. emu.read16( 0x006986 + ByteObj_Slot, Memory ) .. " Y: " .. emu.read16( 0x006A00 + ByteObj_Slot, Memory )}
	ObjProperties[4] = { "Speed ", "X: " .. emu.read16( 0x006B6E + ByteObj_Slot, Memory, true ) .. " Y: " .. emu.read16( 0x006BE8 + ByteObj_Slot, Memory, true ) }
	ObjProperties[5] = { "SpriteMap: ", string.format("%02X", emu.read16( 0x0065B0 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x006536 + ByteObj_Slot, Memory ) ) }
	ObjProperties[6] = { "Pose: ", string.format("%04X", emu.read16( 0x006436 + ByteObj_Slot, Memory ) ) }
	ObjProperties[7] = { "Z Layer: ", string.format("%02X", emu.read16( 0x0064B6 + ByteObj_Slot, Memory ) ) }
	ObjProperties[8] = { "TickCallback: ", string.format("%02X", emu.read16( 0x0063B6 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x00633C + ByteObj_Slot, Memory ) ) }
	ObjProperties[9] = { "TickLoop: ", string.format("%04X", emu.read16( 0x0066AA + ByteObj_Slot, Memory ) ) }
	ObjProperties[10] = { "Script: ", "(" .. string.format("%02X", emu.read( 0x006818 + ByteObj_Slot + 0x01, Memory ) ) .. ") " .. string.format("%02X", emu.read( 0x006818 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x00679E + ByteObj_Slot, Memory ) )}
	ObjProperties[11] = { "ScriptTimer: ", string.format("%02X", emu.read16( 0x006724 + ByteObj_Slot, Memory ) ) }
	ObjProperties[12] = { "Facing: ", VAR1 }
	ObjProperties[13] = { "V2: ", string.format("%02X", emu.read16( 0x006E4A + ByteObj_Slot, Memory ) ) }
	ObjProperties[14] = { "V3: ", string.format("%02X", emu.read16( 0x006EC4 + ByteObj_Slot, Memory ) ) }
	ObjProperties[15] = { "V4: ", string.format("%02X", emu.read16( 0x006F3E + ByteObj_Slot, Memory ) ) }
	ObjProperties[16] = { "V5: ", string.format("%02X", emu.read16( 0x006FB8 + ByteObj_Slot, Memory ) ) }
	ObjProperties[17] = { "V6: ", string.format("%02X", emu.read16( 0x007032 + ByteObj_Slot, Memory ) ) }
	ObjProperties[18] = { "V7: ", string.format("%02X", emu.read16( 0x0070AC + ByteObj_Slot, Memory ) ) }
	ObjProperties[19] = { "V8: ", string.format("%02X", emu.read16( 0x007126 + ByteObj_Slot, Memory ) ) }
	ObjProperties[20] = { "V9: ", string.format("%02X", emu.read16( 0x0071A0 + ByteObj_Slot, Memory ) ) }
	ObjProperties[21] = { "Table60BC: ", string.format("%02X", emu.read16( 0x0060BC + ByteObj_Slot, Memory ) ) }
	ObjProperties[22] = { "Table613C: ", string.format("%02X", emu.read16( 0x00613C + ByteObj_Slot, Memory ) ) }
	ObjProperties[23] = { "Table61BC: ", string.format("%02X", emu.read16( 0x0061BC + ByteObj_Slot, Memory ) ) }
	ObjProperties[24] = { "Table62BC: ", string.format("%02X", emu.read16( 0x0062BC + ByteObj_Slot, Memory ) ) }
	
	Obj_String = ""
	for _, row in ipairs(ObjProperties) do
		Obj_String = Obj_String .. row[1] .. row[2] .. "\n"
	end
	
	ObjActive = emu.read16( Obj_Category + ByteObj_Slot, Memory )
	TextColor = 0xFFFFFF
	
	if ObjActive == 0xFFFF then
		TextColor = 0x908a99
	end
	
	u.drawText(Obj_String, TextColor, 0)
end

-- Shows all active objects in a list
function drawAllObjects()

	OutputText = ""
	
	-- go through every object slot
	for i = 0x00, 0x3C, 0x01 do
		ByteObj_Slot = i*0x02
		ObjActive = emu.read16( Obj_Category + ByteObj_Slot, Memory )
		-- print object info if it is active
		if ObjActive ~= 0xFFFF then
			VAR0, VAR0Display, DisplayCat = u.getObjID(ByteObj_Slot, Memory)
			VAR1 = u.getObjVars(ByteObj_Slot, Memory)
			Copy = u.getObjAbility(ByteObj_Slot, VAR0, Memory)
		
			OutputText = OutputText .. "[" .. string.format("%02X", i ) .. "] " .. DisplayCat .. " | " .. VAR0Display .. " (" .. string.format("%02X", emu.read( Obj_VAR0 + ByteObj_Slot, Memory ) ) .. ")\n"
		end
	end
	
	u.drawText(OutputText, 0xFFFFFF)
	
end


-- Main loop
function everyFrame()

	-- for shifting between different objects and toggling views
	handleInput()

	-- Draw object info
	if CurrentView == 0 then
		drawSingleObject()
	elseif CurrentView == 1 then
		drawAllObjects()
	end

end

emu.addEventCallback(everyFrame, emu.eventType.endFrame)

