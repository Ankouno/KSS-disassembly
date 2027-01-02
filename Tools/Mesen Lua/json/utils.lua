-- get json file path
local scriptPath = debug.getinfo(1, "S").source:sub(2)
local scriptDir = scriptPath:match("(.+[\\/])") 
local jsonFileName = "obj_properties.json"
local jsonPath = scriptDir .. jsonFileName

local jsonfile = io.open(jsonPath, "r")
if not jsonfile then
	emu.log("Could not find object properties json file")
	return
end

-- get the contents of the file
local jsoncontent = jsonfile:read("*a")
jsonfile:close()

-- parse the file through dkjson
local json = require("json.dkjson")
local j, pos, err = json.decode(jsoncontent)
if err then
	emu.log("JSON error: " .. err)
	return
end

-- json table parser
-- assumes the key value pairs are named "String" and "Value" respectively
-- extra params can be included by adding them to the function input
local function parseJson(src, ...)
	local result = {}
	local extraParams = {...}
	
	for i, row in ipairs(src) do
		result[i] = {String = row.String, Value = tonumber(row.Value)}

		for _, param in ipairs(extraParams) do
			result[i][param] = row[param]
		end
	end
	
	return result
end

return {
	j = j,
	parseJson = parseJson
}