local function toBinString(s)
    local bytes = {string.byte(s:reverse(),1,-1)}
    local binary = ""

    for _, number in ipairs(bytes) do
        local c = 0

        while number > 0 do
            binary = (number%2)..binary
            number = number - (number%2)
            number = number/2
            c = c+1
        end

        while c < 8 do
            binary = "0"..binary
            c = c+1
        end
    end

    return binary
end

local function toBin(binary)
    local ret = {}

    for i=1,string.len(binary) do
        local char = string.sub(binary,i,i)
        if tonumber(char) == 0 or tonumber(char) == 1 then ret[i] = tonumber(char) end
    end

    return ret
end

local function toBinAndBack(s)
    local bin = toBin(s)
    local r = {}
    for i=1,#bin,8 do
        local n = 0
        for j=0,7 do n = n + (2^(7-j)) * bin[i+j] end
        table.insert(r, n)
    end
    for i=1,#r do r[i] = string.char(r[i]) end
    return table.concat(r)
end

return {
    encode = toBinString,
    decode = toBinAndBack
}