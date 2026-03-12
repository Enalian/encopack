local function str_split(str, size)
    local result = {}
    for i = 1, #str, size do table.insert(result, str:sub(i, i + size - 1)) end
    return result
end

local function dec2bin(num)
    local result = ""
    repeat
        local halved = num / 2
        local int, frac = math.modf(halved)
        num = int
        result = math.ceil(frac) .. result
    until num == 0
    return result
end

local function padRight(str, length, char)
    while #str % length ~= 0 do str = str .. char end
    return str
end

local base32 = {}
local base32Alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"

function base32.encode(str)
    local binary = str:gsub(".", function(char) return string.format("%08u", dec2bin(char:byte())) end)
    binary = str_split(binary, 5)
    local last = table.remove(binary)
    table.insert(binary, padRight(last, 5, "0"))

    local encoded = {}
    for i = 1, #binary do
        local num = tonumber(binary[i], 2)
        table.insert(encoded, base32Alphabet:sub(num + 1, num + 1))
    end

    return padRight(table.concat(encoded), 8, "=")
end

function base32.decode(str)
    local binary = str:gsub(".", function (char)
        if char == "=" then return "" end
        local pos = string.find(base32Alphabet, char)
        pos = pos - 1
        return string.format("%05u", dec2bin(pos))
    end)

    local bytes = str_split(binary, 8)
    local decoded = {}
    for _, byte in pairs(bytes) do table.insert(decoded, string.char(tonumber(byte, 2))) end
    return table.concat(decoded)
end

return base32