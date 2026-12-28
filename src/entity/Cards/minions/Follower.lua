local minion = require 'entity.minion'

local follower = minion:extend()

function follower:init(o)
    o = o or {}
    o.descriptionText = "Summon a minion with 1 health. Play an additional card each turn after this one."
    o.minionText = "Gain +1 card play at the start of each turn."
    o.SOTText = "A minion is granting 'Gain +1 card play' at the start of each turn."
    minion.init(self,o)

    self.title = "Summon Follower"
    self.targets = false
    self.tag = self.tagList.Minion
    self.health = 1

    self.effectTags = {}
    table.insert(self.effectTags,self.effectTagList.SOT)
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