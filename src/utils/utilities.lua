local utilities = {}

function utilities.contains(list,elements)
    for i = 1, #list, 1 do
        if list[i] == elements then
            return true
        end
    end
    return false
end

return utilities