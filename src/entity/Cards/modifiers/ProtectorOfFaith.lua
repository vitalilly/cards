local card = require 'entity.card'

local ProtectorOfFaith = card:extend()

function ProtectorOfFaith:init(o)
    card.init(self,o)
    o.descriptionText = "At the start of each turn all your minions gain 1 health."
    o.SOTText = "All your minions gain 1 health."
    o = o or {}
    
    self.title = "Protector Of The Faith"
    self.targets = false
    self.tag = self.tagList.Modifier
    self.effectTags = {self.effectTagList.SOT}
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