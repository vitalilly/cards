local config = require 'conf'
local Entity = require 'core.entity'
local Hitbox = require 'entity.hitbox'


local hitboxBuffer = 5 --Extra space around the card
local cardWidthHitbox = config.cardWidth + (hitboxBuffer * 2) --Defines how wide the hitbox of a card is
local cardHeightHitbox = config.cardHeight + (hitboxBuffer * 2) --Defines how tall the hitbox of a card is
local minionWidthHitbox = config.minionWidth + (hitboxBuffer * 2) --Defines how wide the hitbox of a minion is
local minionHeightHitbox = config.minionHeight + (hitboxBuffer * 2) --Defines how tall the hitbox of a minion is

local page = Entity:extend()

local rows = 3
local collumns = 5

local border = 20
local wideBorder = 40 --Wider border at the bottom to make room for text description of cards when hovered over
local grid = {}

local function getGrid() --Run this function and store the result statically to reduce computationism
    local workableX = config.gamew - (border*2) --Get the space the cards may be in horiztonally as an int
    local workableY = config.gameh - border - wideBorder --Get the space the cards may be in vertically as an int

    for i = 1, rows, 1 do
        for j = 1, collumns, 1 do
            local x = (j-1)*math.floor(workableX/collumns) + border
            local y = (i-1)*math.floor(workableY/rows) + border
            local coords = {x = x, y = y}
            table.insert(grid,coords) --Building the array as a straight line to make card placement easier as we will just place cards in the order of the array.
        end
    end
end

getGrid() --Run this function to populate the grid array with the coordinates of each card in the page.

function page:init(o)
    o = o or {}
    Entity.init(self,o)

    self.cards = o.cards or {}
    self.minions = o.minions or false --Whether or not this page is for displaying minions
    self.hitboxes = self:createHitboxes() --Create the hitboxes for each card in the page
end

function page:createHitboxes()
    local hitboxes = {}
    local hitbox = {}
    local coords = nil
    for i = 1, #self.cards, 1 do
        if self.minions then
            coords = grid[i + collumns] --The minions are drawn starting at the second row of the grid so we need to offset the index by the number of collumns
            hitbox = Hitbox:new({x = coords.x + 25 - hitboxBuffer, y = coords.y - hitboxBuffer, width = minionWidthHitbox, height = minionHeightHitbox})
        else
            coords = grid[i]
            hitbox = Hitbox:new({x = coords.x - hitboxBuffer, y = coords.y - hitboxBuffer, width = cardWidthHitbox, height = cardHeightHitbox})
        end
        table.insert(hitboxes,hitbox)
    end
    return hitboxes
end

function page.getDimensions()
    return rows,collumns
end

function page:draw()
    for i = 1, #self.cards, 1 do
        local card = self.cards[i]
        local coords = nil
        if self.minions then
            coords = grid[i + collumns]
            card:drawMinion(coords.x + 25,coords.y)        
        else
            coords = grid[i] -- Middle row only
            card:drawAt(coords.x,coords.y)
        end
    end

    self:drawDescription()
end

function page:drawDescription()
    for i, v in ipairs(self.cards) do
        if v.selected then
            if self.minions then
                v.minionText:draw(100)
            else
                v.descriptionObj:draw(100)
            end
            return
        end
    end
end

function page:update(dt)
    local X, Y = love.mouse.getPosition()
    local mouseX,mouseY = push:toGame(X,Y)

    for i, v in ipairs(self.cards) do
        local hitbox = self.hitboxes[i]
        v.selected = hitbox:rectangle(mouseX,mouseY)
    end
end

return page


