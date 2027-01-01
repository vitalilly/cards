local card = require 'entity.card'
local enums = require 'utils.enums'

local slash = card:extend()
local assetManager = require 'core.assetmanager'

function slash:init(o)
    o = o or {}
    o.title = "Slash"
    o.descriptionText = "Deal 4 damage to a target player."
    card.init(self,o)

    self.targets = true
    self.image = assetManager:getCardArt("Slash")
    self.tag = enums.tagEnum().Attack
end

function slash:playTarget(target) --Deal 4 damage to target player
    self:damage(4,target)
end

return slash
