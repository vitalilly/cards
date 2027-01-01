local minion = require 'entity.minion'
local enums = require 'utils.enums'

local crusader = minion:extend()

function crusader:init(o)
    o = o or {}
    o.title = "Summon Crusader"
    o.descriptionText = "A minion with 3 health. Whenever you play an attack card, gain 1 additional damage."
    o.effectText = "A minion is granting 'whenever you play an attack card, gain 1 additional damage.'"
    o.minionText = "Crusader@Whenever you play an attack card, gain 1 additional damage."
    minion.init(self,o)

    self.targets = false
    self.health = 3

    self.effectTags = {enums.effectEnum().effect}
end

function crusader:play()
    self:minionPlay()
end

function crusader:effect(tuple) --Additional attack
    local cardInstance = tuple.Card
    local target = tuple.Target
    if cardInstance.tag == enums.tagEnum().Attack then
        self:damage(target,1) --Deal 1 damage to the target of the attack
    end
end

function crusader:death()
    self:minionDeath()
end

return crusader