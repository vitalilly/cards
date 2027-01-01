local card = require 'entity.card'
local enums = require 'utils.enums'

local fortify = card:extend()
local assetmanager = require 'core.assetmanager'

function fortify:init(o)
    o = o or {}
    o.title = "Fortify"
    o.descriptionText = "Block for 3."
    card.init(self,o)

    self.targets = false
    self.tag = enums.tagEnum().Defend
    self.image = assetmanager:getCardArt("Fortify")
end

function fortify:play() --Block for 3
    self:block(3)
end

return fortify