-- Bog standard imports.
-- You don't need to touch these unless you
-- require something else!
local global = _G
local table = global.table
---@diagnostic disable-next-line: undefined-field
local api = global.api

-- The LuaDB table. Forge and ACSE will use this table to inject your content into the game.
local LuaDB = {}

-- Standard Content Pack content hook.
-- Registers tables for database functions!
-- Both InsertToDBs and AddLuaPrefabs are database functions.
-- InsertToDBs is called by ForgeUtils to insert data into the database.
-- AddLuaPrefabs is called by ACSE to add prefabs to the game.
function LuaDB.AddContentToCall(_tContentToCall)
    if not api.acse or api.acse.versionNumber < 0.7 then
        return
    end

    -- We register this files table (LuaDB!) to the content pack's content hook.
    table.insert(_tContentToCall, require("database.Mod_CTRExampleluadatabase"))
end

function LuaDB.Init()
    -- Requires 2.9+ for the new element constants.
    require("forgeutils.moddb").RegisterMod(
        "Mod_CTRExample",
        2,
        9
    )
end

-- We simply require (execute) the builder files
-- to add their content to the game.
function LuaDB.InsertToDBs()
    require("database.example.track")
    require("database.example.trains")
end

-- We use ForgeUtils prefab utility to add our prefabs to the game.
-- You can also use the default ACSE method but this is a bit easier.
function LuaDB.AddLuaPrefabs(_fnAdd)
    local prefabUtil = require("forgeutils.prefabutility")
    prefabUtil.AddAugmentedPrefabs(
        {
            -- Insert the FILENAMES of the prefabs you want to add here.
            -- It will look under your Main folder.

            "Track_CC_Example",
        },
        _fnAdd
    )
end

return LuaDB
