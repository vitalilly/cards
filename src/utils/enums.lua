local enums = {}

local tagEnum = {None = 0, Attack = 1, Defend = 2, Minion = 3,Modifier = 4}
local effectEnum = {None = 0, SOT = 1 , effect = 2, EOT = 3}
local galleryTypes = {Cards = 1, Minions = 2, SOT = 3, Effect = 4, EOT = 5}

function enums.galleryTypes()
    return galleryTypes
end

function enums.tagEnum()
    return tagEnum
end

function enums.effectEnum()
    return effectEnum
end

return enums