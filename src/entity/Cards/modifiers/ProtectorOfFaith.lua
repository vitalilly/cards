local card = require 'entity.card'
local enums = require 'utils.enums'

local ProtectorOfFaith = card:extend()

function ProtectorOfFaith:init(o)
    card.init(self,o)
    o.title = "Protector Of The Faith"
    o.descriptionText = "At the start of each turn all your minions gain 1 health."
    o.SOTText = "All your minions gain 1 health."
    o = o or {}

    self.targets = false
    self.tag = enums.tagEnum().Modifier
    self.effectTags = {enums.effectEnum().SOT}
end

function ProtectorOfFaith:play()
    self:assignEffectsSelf()
end

function ProtectorOfFaith:SOT() --Minions gain health
    for i, v in ipairs(self.player.minions) do
        v.health = v.health + 1
    end
end

return ProtectorOfFaith