-- @noindex
-- This package contains helper functions used by other lua libs in this repository. 
local LuaExt = require('lib.nodz-LuaExtensions')

local pkg = {}

-- table itemList, int numItems = pkg.getSelectedItems()
-- Returns all selected items that are in the current project 
-- and the amount of said items. 
function pkg.getSelectedMediaItems()
    local numItems = reaper.CountSelectedMediaItems(0)
	local retTable = {}
	for i = 0, numItems - 1 do
    	retTable[i + 1] = reaper.GetSelectedMediaItem(0, i)
  	end
  	return retTable, numItems
end 

local takeInfoFlags = {'D_PITCH', 'D_PLAYRATE'}

function pkg.getItemProperties(item, itemTake, infoList)
	local itemProperties = {}

	for _, info in ipairs(infoList) do
		if LuaExt.ArrayContains(takeInfoFlags, info) then 
			itemProperties[info] = reaper.GetMediaItemTakeInfo_Value(itemTake, info)
		else
			itemProperties[info] = reaper.GetMediaItemInfo_Value(item, info) 
		end
	end 
	return itemProperties
end



return pkg