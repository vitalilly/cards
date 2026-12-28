local card = require 'entity.card'

local bloodFrenzy = card:extend()

function bloodFrenzy:init(o)
    o = o or {}
    o.descriptionText = "Deal 2 damage to a target player. Gain 2 additional damage until end of turn."
    o.effectText = "All attack cards deal 2 additional damage until end of turn."
    o.EOTText = "Remove this effect."
    card.init(self,o)

    self.title = "Blood Frenzy"
    self.targets = true
    self.tag = self.tagList.Attack
    self.effectTags = {self.effectTagList.effect,self.effectTagList.EOT}
end

function bloodFrenzy:playTarget(target) --Deal 2 damage to target player
    self:damage(2,target)
    self:assignEffectsSelf()
end

function bloodFrenzy:effect(tuple) --Additional damage from attack cards
    local card = tuple.Card
    local target = tuple.Target
    if card.tag == self.tagList.Attack then
        self:damage(target,2) --Deal 2 damage to the target of the attack
    end
end

function bloodFrenzy:EOT()
    self:eliminateEffectsSelf()
end

return bloodFrenzy