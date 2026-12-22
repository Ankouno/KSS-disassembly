
local filename = "script_addr_log.txt"

local tableLength = 61
local tables = {
    {
        addressStart = 0x679E,
        bankStart = 0x6818
    },
    {
        addressStart = 0x633C,
        bankStart = 0x63B6
    }
}

local recordedValues = {}

-- get output file to read for dupes
local readFile = io.open(filename, "r")

if readFile then
    for line in readFile:lines() do
        local value = tonumber(line, 16)
        if value then
            recordedValues[value] = true
        end
    end
    readFile:close()
end

local file = io.open(filename, "a")

if not file then
    error("Could not open output file")
end

function addToList()
    for _, tablePair in ipairs(tables) do
        for i = 0, tableLength - 1 do
            local address = emu.read16(tablePair.addressStart + (i * 2), emu.memType.sa1Memory)
            local bank = emu.read16(tablePair.bankStart + (i * 2), emu.memType.sa1Memory)
            local dword = (bank * 0x10000) + address

            -- write only unique dword from the dupes that were read prior
            -- and also keep track of it for the current session
            if not recordedValues[dword] then

				local value = string.format("%08X\n", dword)
				local addr = string.sub(3)
				local bank = string.sub(-5)
                file:write(writeToFile)
                emu.log(writeToFile)
                file:flush()

                recordedValues[dword] = true
            end
        end
    end
end

function everyFrame()
	addToList()
end

emu.addEventCallback(everyFrame(), emu.eventType.endFrame)
