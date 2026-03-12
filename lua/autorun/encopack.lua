if SERVER then
    AddCSLuaFile("encodings/base16.lua")
    AddCSLuaFile("encodings/base32.lua")
    AddCSLuaFile("encodings/base45.lua")
    AddCSLuaFile("encodings/base58.lua")
    AddCSLuaFile("encodings/base85.lua")
    AddCSLuaFile("encodings/binary.lua")
end

local base16 = include("encodings/base16.lua")
local base32 = include("encodings/base32.lua")
local base45 = include("encodings/base45.lua")
local base58 = include("encodings/base58.lua")
local base85 = include("encodings/base85.lua")
local binary = include("encodings/binary.lua")

if istable(util) then
    util.Base16Decode = base16.decode
    util.Base16Encode = base16.encode
    util.HexDecode = base16.decode
    util.HexEncode = base16.encode

    util.Base32Decode = base32.decode
    util.Base32Encode = base32.encode

    util.Base45Decode = base45.decode
    util.Base45Encode = base45.encode

    util.Base58Decode = base58.decode_base58
    util.Base58Encode = base58.encode_base58

    util.Base85Decode = base85.decode
    util.Base85Encode = base85.encode
    util.Ascii85Decode = base85.decode
    util.Ascii85Encode = base85.encode

    util.BinaryDecode = binary.decode
    util.BinaryEncode = binary.encode
else
    ErrorNoHalt("[EncoPack] Error while inserting new encodings: unknown table 'util'.\n")
end