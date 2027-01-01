local minion = require 'entity.minion'
local enums = require 'utils.enums'

local follower = minion:extend()

function follower:init(o)
    o = o or {}
    o.title = "Summon Follower"
    o.descriptionText = "A minion with 1 health. Play an additional card each turn after this one."
    o.minionText = "Follower@Gain +1 card play at the start of each turn."
    o.SOTText = "A minion is granting 'Gain +1 card play' at the start of each turn."
    minion.init(self,o)

    self.targets = false
    self.health = 1

    self.effectTags = {enums.effectEnum().SOT}
end

function follower:play()
    self:minionPlay()
end

function follower:SOT()
    self.player.maxCardsPlayed = self.player.maxCardsPlayed + 1 --TODO maxcards played should always be set down to its appropriate level at the start of each turn
end

function follower:death()
    self:minionDeath()
end

return follower