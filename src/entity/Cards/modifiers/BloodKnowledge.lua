local card = require 'entity.card'

local BloodKnowledge = card:extend()

function BloodKnowledge:init(o)
    card.init(self,o)
    o.descriptionText = "At the start of each turn, draw a card for each player you attacked last turn."
    o.effectText = "Increments when unique players are attacked."
    o.SOTText = "Draw a card for each player you attacked last turn."
    o = o or {}
    
    self.title = "Blood Knowledge"
    self.targets = false
    self.tag = self.tagList.Modifier
    self.effectTags = {self.effectTagList.effect,self.effectTagList.SOT}
    self.playersAttacked = {}
end

function BloodKnowledge:play()
    self:assignEffectsSelf()
end

function BloodKnowledge:effect(tuple) --Add to a list of players attacked
    local card = tuple.Card
    local target = tuple.Target
    if card.tag ~= self.tagList.Attack then
        return--Not an attack dont consider it
    end

    for i, v in ipairs(self.playersAttacked) do
        if target == v then
            return --This target was already attacked so dont consider it
        end
    end
    table.insert(self.playersAttacked,target) --Add this target to the list
end

function BloodKnowledge:SOT() --For each player attacked at the start of the next turn draw that many cards.
    self.player.hand.drawCards(#self.playersAttacked)
    self.playersAttacked = {} --Reset the list
end

return BloodKnowledge