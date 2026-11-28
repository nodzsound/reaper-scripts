-- @noindex
local scriptPath = ({reaper.get_action_context()})[2]:match('^.+[\\//]')
package.path = string.format('%s?.lua;%s../?.lua', scriptPath, scriptPath)
local ReaApi = require('lib.nodz-ReaApi')
local Json = require('lib.json')
local memoryFile = scriptPath.."memory\\".."memory.txt"

function run()
    local mem = io.open(memoryFile,"r")
    if not mem then
        reaper.ShowMessageBox("ERROR: Could not read from memory", "ERROR: Paste Item Properties Failed", 0)
        return
    end

    local importData = mem:read("*a")
    mem:close()


    local ok, data = pcall(Json.decode, importData)
    if not ok then
        reaper.ShowMessageBox( "ERROR: Memory content is not valid. Copy item data before pasting them.",
        "ERROR: Paste Item Properties Failed", 0)
        return
    end

    reaper.Undo_BeginBlock()
    local selectedItems = ReaApi.getSelectedMediaItems()
    local subCounter = 0

    for i, item in pairs(selectedItems) do
        local activeTakeIdx = reaper.GetMediaItemInfo_Value(item, 'I_CURTAKE')
        local take = reaper.GetMediaItemTake(item, activeTakeIdx)
        local propSource = data[i -(#data * subCounter)]

        reaper.SetMediaItemInfo_Value(item, 'D_FADEINLEN', propSource['D_FADEINLEN'])
        reaper.SetMediaItemInfo_Value(item, 'D_FADEINDIR', propSource['D_FADEINDIR'])
        reaper.SetMediaItemInfo_Value(item, 'D_FADEINLEN_AUTO', propSource['D_FADEINLEN_AUTO'])
        reaper.SetMediaItemInfo_Value(item, 'D_FADEINSHAPE', propSource['D_FADEINSHAPE'])

        if i % #data == 0 then 
            subCounter = subCounter + 1
        end
    end
    reaper.UpdateArrange()
    reaper.Undo_EndBlock("nodz: Paste Item Properties - FADE IN", 0)
end

-- Script Routine...................................................
run()

