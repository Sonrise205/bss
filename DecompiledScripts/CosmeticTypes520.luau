local v0 = {};
local v1 = require(game.ReplicatedStorage.Stickers);
local v33 = {
    Sticker = {
        StickerIDOffset = 0, 
        HasStickerPart = true, 
        MassPeelable = true, 
        NumReal = 0, 
        Icon = "rbxassetid://15449227981", 
        PlayerHasEquipped = function(_, _) --[[ Line: 20 ]] --[[ Name: PlayerHasEquipped ]]

        end
    }, 
    ["Hive Skin"] = {
        StickerIDOffset = v1.ID_OFFSET_HIVE_SKINS, 
        LimitToOne = true, 
        MassPeelable = false, 
        HasStickerPart = false, 
        NumReal = 0, 
        Icon = "rbxassetid://15448476893", 
        OnEquip = function(v4, v5) --[[ Line: 38 ]] --[[ Name: OnEquip ]]
            require(game.ServerStorage.HoneycombManager.HiveModelManager).PlayerEquipSticker(v4, v5);
        end, 
        OnUnequip = function(v6, v7) --[[ Line: 44 ]] --[[ Name: OnUnequip ]]
            print("trying to unequip ", v7:GetTypeName());
            require(game.ServerStorage.HoneycombManager.HiveModelManager).PlayerUnequipSticker(v6, v7);
        end, 
        PlayerHasEquipped = function(v8, v9) --[[ Line: 53 ]] --[[ Name: PlayerHasEquipped ]]
            return v9:GetTypeDef().HiveSkinType == v8.EquippedHive;
        end
    }, 
    Voucher = {
        StickerIDOffset = v1.ID_OFFSET_VOUCHER, 
        HasStickerPart = true, 
        MassPeelable = true, 
        NumReal = 0, 
        Icon = "rbxassetid://17153563625", 
        PlayerHasEquipped = function(_, _) --[[ Line: 72 ]] --[[ Name: PlayerHasEquipped ]]

        end
    }, 
    ["Cub Skin"] = {
        StickerIDOffset = v1.ID_OFFSET_CUB_SKINS, 
        LimitToOne = true, 
        HasStickerPart = true, 
        MassPeelable = false, 
        NumReal = 0, 
        Icon = "rbxassetid://15448473860", 
        OnGive = function(v12, v13) --[[ Line: 89 ]] --[[ Name: OnGive ]]
            local l_CubSkinType_0 = v13:GetTypeDef().CubSkinType;
            if l_CubSkinType_0 == "Black" then
                return;
            else
                local v15 = {
                    Category = "CubBuddy", 
                    Type = l_CubSkinType_0
                };
                require(game.ServerStorage.PlayerTools).GiveItem(v12, v15);
                return;
            end;
        end, 
        OnTake = function(v16, v17) --[[ Line: 106 ]] --[[ Name: OnTake ]]
            local v18 = require(game.ServerStorage.PlayerTools);
            local v19 = v18.GetStats(v16);
            if not v19 then
                return;
            else
                local v20, _, _ = require(game.ReplicatedStorage.Stickers).SearchPlayerStatsForType(v19, v17:GetTypeName(), "Book");
                if v20 then
                    return;
                else
                    local l_CubSkinType_1 = v17:GetTypeDef().CubSkinType;
                    if l_CubSkinType_1 == "Black" then
                        return;
                    else
                        local v24 = {
                            Category = "CubBuddy", 
                            Type = l_CubSkinType_1
                        };
                        v18.TakeItem(v16, v24);
                        return;
                    end;
                end;
            end;
        end, 
        OnEquip = function(v25, v26) --[[ Line: 135 ]] --[[ Name: OnEquip ]]
            print("equipping ", v26:GetTypeName());
            local l_CubSkinType_2 = v26:GetTypeDef().CubSkinType;
            local v28 = {
                Category = "CubBuddy", 
                Type = l_CubSkinType_2
            };
            require(game.ServerStorage.PlayerTools).EquipItem(v25, v28);
        end, 
        OnUnequip = function(v29, v30) --[[ Line: 152 ]] --[[ Name: OnUnequip ]]
            print("unequipping ", v30:GetTypeName());
            local l_CubSkinType_3 = v30:GetTypeDef().CubSkinType;
            local v32 = {
                Category = "CubBuddy", 
                Type = l_CubSkinType_3
            };
            require(game.ServerStorage.PlayerTools).UnequipItem(v29, v32);
        end
    }
};
for v34, v35 in pairs(v33) do
    v35.Name = v34;
end;
v0.Get = function(v36) --[[ Line: 176 ]] --[[ Name: Get ]]
    -- upvalues: v33 (copy)
    return v33[v36];
end;
v0.GetTypes = function() --[[ Line: 180 ]] --[[ Name: GetTypes ]]
    -- upvalues: v33 (copy)
    return v33;
end;
local v37 = nil;
v0.GetStickersOfType = function(v38) --[[ Line: 187 ]] --[[ Name: GetStickersOfType ]]
    -- upvalues: v37 (ref), v33 (copy)
    if not v37 then
        v37 = {};
        for v39, _ in pairs(v33) do
            v37[v39] = {};
        end;
        local v41 = require(game.ReplicatedStorage.Stickers.StickerTypes);
        local v42 = v41.GetTypes();
        for v43, v44 in pairs(v42) do
            table.insert(v37[v44.CosmeticType or "Sticker"], v43);
        end;
        for v45, v46 in pairs(v37) do
            local v47 = 0;
            for _, v49 in ipairs(v46) do
                local v50 = v41.Get(v49);
                if not v50.Test and not v50.System and not v50.HiddenFromIndex then
                    v47 = v47 + 1;
                end;
            end;
            v33[v45].NumReal = v47;
        end;
    end;
    return v37[v38];
end;
v0.GetNumReal = function(v51) --[[ Line: 235 ]] --[[ Name: GetNumReal ]]
    -- upvalues: v0 (copy), v33 (copy)
    v0.GetStickersOfType(v51);
    return v33[v51].NumReal;
end;
return v0;