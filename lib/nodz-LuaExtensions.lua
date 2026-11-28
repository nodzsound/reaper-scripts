-- @noindex

-- This package contains functions that extend lua by helper functions known from other script languages
-- and programming languages.
local pkg = {}

function pkg.ArrayContains(arr, val)
    for _, v in ipairs(arr) do
        if v == val then return true end
    end
    return false
end
return pkg
