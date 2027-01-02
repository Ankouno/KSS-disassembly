-- get json file
local jsonUtils = require("json.utils")
local j = jsonUtils.j
local parseJson = jsonUtils.parseJson

-- ram
Obj_Category = tonumber(j.RAM.Obj_Category)
Obj_VAR0 = tonumber(j.RAM.VAR0)
Obj_VAR1 = tonumber(j.RAM.VAR1)
Obj_CopyAbilityTable = tonumber(j.RAM.ObjCopyAbilityTable)

function drawText(text, color)
	-- text shadow
	emu.drawString(2,9,text,0x7F000000,0xFF000000)
	emu.drawString(1,9,text,0x7F000000,0xFF000000)
	-- white text
	emu.drawString(1,8,text,color,0xAF000000)
end

-- make every starting letter capital in a word
function capitalizeWords(str)
    return str:gsub("(%S+)", function(word)
        return word:sub(1, 1):upper() .. word:sub(2):lower()
    end)
end


function getObjID(objbyte, mem)
	-- VAR0 is basically the "Object's ID"
	-- This value consists of two bytes
	local VAR0 = emu.read( Obj_VAR0 + objbyte + 0x01, mem )
	local VAR0Display = string.format("%02X", VAR0)
	
	-- The lower byte of Var0 is the objects "category"
	-- AKA what ActionScript script it starts with
	local CurrentCat = emu.read16( Obj_Category + objbyte, mem )
	-- Display category as bytes by default
	local DisplayCat = string.format("%02X", CurrentCat)

	for _, row in ipairs(ObjCategories) do
		-- match the category byte with the value byte in the json table
		if CurrentCat == row.Value then
			-- write the string to the display instead of the byte
			DisplayCat = capitalizeWords(row.String)

			-- check if object category has a group associated with it
			-- i.e. enemy IDs are directed to the "Enemies" table
			-- Get the string for the category's paired object table, and look it up as a variable name in the script
			local ObjTable = _G[row.ObjTable]
			-- If the table name doesn't exist, skip VAR0 ID categorization
			if ObjTable then
			for _, row in ipairs(ObjTable) do
				if VAR0 == row.Value then
					VAR0Display = capitalizeWords(row.String)
					break 
					end
				end
				break
			end
		end
	end
    return VAR0, VAR0Display, DisplayCat
end

function getObjVars(objbyte, mem)
	local VAR1 = emu.read( Obj_VAR1 + (objbyte+0x01), mem )

	for _, row in ipairs(ObjFacing) do
		if VAR1 == row.Value then
			VAR1 = row.String
			break 
		end
	end
    return VAR1
end

function getObjAbility(objbyte, var0, mem)
	local Copy = emu.read( Obj_CopyAbilityTable + var0, mem )
	local CopyMatch = false
	
	for _, row in ipairs(CopyAbilities) do
		if Copy == row.Value then
			CopyMatch = true
			Copy = row.String
			break 
		end
	end	
	
	if not CopyMatch then
		Copy = string.format("%02X", Copy)
	end
    return Copy
end

return {
    drawText = drawText,
    capitalizeWords = capitalizeWords,
    getObjID = getObjID,
    getObjVars = getObjVars,
    getObjAbility = getObjAbility
}