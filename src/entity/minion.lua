local Card = require 'entity.card'
local assetmanager = require 'core.assetmanager'
local label = require 'entity.label'
local description = require 'entity.description'

local maxMinions = 5
local minion = Card:extend()

function minion:init(o) --Intitialise an instance of the card class
    o = o or {} --Give a blank table if no object is given
    Card.init(self,o)

    self.health = o.health or 0
    self.minionArt = o.minionArt or assetmanager.minionArt["Placeholder"]
    self.image = o.image or assetmanager:getCardArt("MinionPlaceholder") --TODO Redundant should be removed but helps to have different placeholder art for now

    self.label = label:new({text = self.health})

    self.minionText = description:new({text = o.descriptionText or "No Description Available"})

    table.insert(self.effectTags,self.effectTagList.None) --Default to no effect
end



function minion.contains(table,elements)
    for i = 1, #table, 1 do
        if table[i] == elements then
            return true
        end
    end
    return false
end

function minion:play()
    print(self.title .. " this card should have a play implementation")
end

function minion:minionPlay()
    if #self.player.minions >= maxMinions then
        --Feedback that the max number of minions has been achieved so the card has been wasted
        return
    end
    table.insert(self.player.minions,self)
    self:assignEffectsSelf()
end

function minion:TakeTheHit(damage)
    self.health = self.health - damage --TODO Display some animation of the minion taking damage with feedback for exactly how much it was

    if self.health == 0 then
        self:death()
    end

    if self.health <= 0 then
        return 0 --Represents that all the damage has been taken
    else  --Damage is less than 0
        self:death()
        return -self.health --Thinking this will return the positive version of the health so we know how much damage needs to go to the next minion
    end
end

function minion:minionDeath()
    self:removeFrom(self.player.minions)
    self:eliminateEffectsSelf()
end

function minion:drawMinion(x,y)
    love.graphics.draw(self.minionArt,x,y)
    self.label.text = self.health
    self.label:drawAt(x + 21,y + 50)
end

return minion
