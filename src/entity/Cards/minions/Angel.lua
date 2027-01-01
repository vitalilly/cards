local minion = require 'entity.minion'
local enums = require 'utils.enums'

local angel = minion:extend()

function angel:init(o)
    o = o or {}
    o.title = "Summon Angel"
    o.descriptionText = "A minion with 2 health. Whenever you play a block card, gain 1 additional block."
    o.minionText = "Angel@Whenever you play a block card, gain 1 additional block."
    o.effectText = "A minion is granting 'whenever you play a block card, gain 1 additional block.'"
    minion.init(self,o)

    self.targets = false
    self.health = 2
    self.effectTags = {enums.effectEnum().effect}
end

function angel:play()
    self:minionPlay()
end

function angel:effect(tuple) --Additional block from block cards
    local cardInstance = tuple.Card
    if cardInstance.tag == enums.tagEnum().Defend then
        self.player.currentBlock = self.player.currentBlock + 1
    end
end

function angel:death()
    self:minionDeath()
end

return angel