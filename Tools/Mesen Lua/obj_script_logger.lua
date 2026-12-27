local u = require("utils")

local jsonUtils = require("json.utils")
local j = jsonUtils.j
local parseJson = jsonUtils.parseJson

local objscript_filename = "log_objscriptaddr.txt"

ObjCategories = parseJson(j.ObjCategories, "ObjTable")
EnemyProjectiles = parseJson(j.EnemyProjectiles)
Enemies = parseJson(j.Enemies)

local tableLength = 61
local objscript_tables = {
    {
        addressStart = 0x679E,
        bankStart = 0x6818
    },
    {
        addressStart = 0x633C,
        bankStart = 0x63B6
    }
}

local recordedObjScripts = {}
local objScriptsFound = 0

-- get output file to read for dupes
local readFile = io.open(objscript_filename, "r")

if readFile then
    for line in readFile:lines() do
    	local lineaddr = string.sub(line, 1, 6)
        recordedObjScripts[lineaddr] = true
        objScriptsFound = objScriptsFound + 1
    end
    readFile:close()
end

local file = io.open(objscript_filename, "a")
if objScriptsFound == 0 then
	file:write("address,readmode,objcat,obj\n")
end

if not file then
    error("Could not open output file")
end

Memory = emu.memType.sa1Memory

function addToList()
    for _, tablePair in ipairs(objscript_tables) do
        for i = 0, tableLength - 1 do
        	local objSlot = i * 2
            local addrlow = emu.read16(tablePair.addressStart + (objSlot), Memory)
            local addrhigh = emu.read16(tablePair.bankStart + (objSlot), Memory)
            local dword = (addrhigh * 0x10000) + addrlow
            dword = string.format("%08X\n", dword)
            local address = string.sub(dword, 3, 8)

            -- write only unique dword from the dupes that were read prior
            -- and also keep track of it for the current session
            if not recordedObjScripts[address] then

				local readformat = string.sub(dword, 1, 2)
				local VAR0, VAR0Display, DisplayCat = u.getObjID(objSlot, Memory)
				
				local writeToFile = address .. "," .. readformat .. "," .. DisplayCat .. "," .. VAR0Display
                file:write(writeToFile .. "\n")
                emu.log(writeToFile)
                file:flush()

                recordedObjScripts[address] = true
                objScriptsFound = objScriptsFound + 1
            end
        end
    end
end

function everyFrame()
	addToList()
	u.drawText("ObjScripts: " .. objScriptsFound, 0xFFFFFF)
end

emu.addEventCallback(everyFrame, emu.eventType.endFrame)
