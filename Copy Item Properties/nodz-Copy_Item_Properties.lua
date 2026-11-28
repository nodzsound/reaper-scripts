-- @noindex
local scriptPath = ({reaper.get_action_context()})[2]:match('^.+[\\//]')
package.path = string.format('%s?.lua;%s../?.lua', scriptPath, scriptPath)
local ReaApi = require('lib.nodz-ReaApi')
local Json = require('lib.json')
local memoryFile = scriptPath.."memory\\".."memory.txt"


function run()
    local exportInfoFlags = {
        'D_LENGTH', 'D_PITCH', 'D_PLAYRATE', 'D_FADEINLEN', 'D_FADEINDIR', 'D_FADEINLEN_AUTO', 'D_FADEINSHAPE',
        'D_FADEOUTLEN', 'D_FADEOUTDIR', 'D_FADEOUTLEN_AUTO', 'D_FADEOUTSHAPE'}

    local exportData = {}
    local selectedItems, numItems = ReaApi.getSelectedMediaItems()

    if numItems == 0 then
        return
    end

    for itemIdx, item in pairs(selectedItems) do 
        local activeTakeIdx = reaper.GetMediaItemInfo_Value(item, 'I_CURTAKE')
        local take = reaper.GetMediaItemTake(item, activeTakeIdx)
        exportData[itemIdx] = ReaApi.getItemProperties(item, take, exportInfoFlags)
    end

    local mem = io.open(memoryFile, "w")
    if mem then 
        mem:write(Json.encode(exportData))
        mem:close()
    else
        reaper.ShowConsoleMsg("ERROR: Could not write to memory")
    end
end

-- Script Routine...................................................
run()

