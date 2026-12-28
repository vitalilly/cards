local minion = require 'entity.minion'

local monastery = minion:extend()

function monastery:init(o)
    o = o or {}
    o.descriptionText = "Summon a minion with 2 health. Draw an additional card each turn after this one."
    o.minionText = "Draw an additional card at the start of each turn."
    o.SOTText = "A minion is granting 'Draw an additional card'"
    minion.init(self,o)

    self.targets = false
    self.tag = self.tagList.Minion
    self.health = 2

    self.effectTags = {}
    table.insert(self.effectTags,self.effectTagList.SOT)
end

function monastery:play()
    self:minionPlay()
end

function monastery:SOT()
    self.player.hand.drawCards(1)
end

function monastery:death()
    self:minionDeath()
end

return monastery