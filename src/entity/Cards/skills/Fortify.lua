local card = require 'entity.card'

local fortify = card:extend()
local assetmanager = require 'core.assetmanager'

function fortify:init(o)
    o = o or {}
    o.descriptionText = "Block for 3."
    card.init(self,o)

    self.title = "Fortify"
    self.targets = false
    self.tag = self.tagList.Defend
    self.image = assetmanager:getCardArt("Fortify")
end

function fortify:play() --Block for 3
    self:block(3)
end

return fortify