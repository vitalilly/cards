local Entity = require 'core.entity'
local label = require 'entity.label'
local conf = require 'conf'

local description = Entity:extend()

local charactersPerLine  = 100
local horizontalDistancing = 20
local middleOfScreen = conf.gamew/2

function description:init(o)
    o = o or {}
    Entity.init(self,o)

    self.text = o.text or "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
    self.labels = self:createLines()
    self.Y = o.Y or 200
    self:setLabelPos()

end

function description:createLines()
    local output = {}
    local aLabel
    local subString = nil
    local currentIndex = 1
    local newLineDex

    local reverseSpaceDex
    local spaceDex

    while true do

        subString = string.sub(self.text,currentIndex, currentIndex + charactersPerLine)
        newLineDex = string.find(subString or self.text,"@") --@ is the new line character

        if newLineDex then --If there is a new line character in the substring then we need to split the string at that point
            subString = string.sub(subString or self.text,1,newLineDex - 1) --subString now ends exactly at the end of the last word that will fit
            currentIndex = currentIndex + newLineDex
            goto NewLine
        end
        --Terminate when theres no more new line characters and finish up the last line
        if #self.text < currentIndex + charactersPerLine then --if the remaining text is less than the number of characters per line then we can just add the rest of the text to the last label and return the output
            subString = string.sub(self.text,currentIndex,#self.text)
            aLabel = label:new({text = subString})
            table.insert(output,aLabel)
            return output
        end

        --Space concious new line.
        reverseSpaceDex = string.find(string.reverse(subString)," ")--Obtain the last space
        spaceDex = string.len(subString) - reverseSpaceDex

        subString = string.sub(subString,1, spaceDex) --subString now ends exactly at the end of the last word that will fit
        currentIndex = currentIndex + spaceDex + 1

        ::NewLine::
        aLabel = label:new({text = subString})
        table.insert(output,aLabel)
    end
end

function description:setLabelPos() -- Make the lines appropriate vertical spacing and center alignment
    local currentYoffSet = self.Y

    for _, v in ipairs(self.labels) do
        v.y = currentYoffSet
        currentYoffSet = currentYoffSet + horizontalDistancing

        v.x = middleOfScreen - (3*string.len(v.text)) - 5
    end
end

function description:draw(offset)
    offset = offset or 0
    for _, v in ipairs(self.labels) do
        v:drawAt(v.x, v.y + offset)
    end
end

return description