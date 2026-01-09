return {
    Validate = function(v0) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return v0.Type == "Festive Gift";
    end, 
    Sound = function(_) --[[ Line: 14 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, v3) --[[ Line: 25 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            local _ = v3.Player;
            local l_Lvl_0 = l_Bee_0.File.Lvl;
            local v7 = require(game.ReplicatedStorage.GameEffects);
            local v8 = require(game.ServerStorage.PlayerTools);
            local v9 = v8.GetPlayers();
            local v10 = require(game.ReplicatedStorage.BeeStats).HasTrait(l_Bee_0.File, "Gifted");
            v8.AlertAll("\240\159\142\129 Festive Gifts from " .. v3.Player.DisplayName .. "! \240\159\142\129", "Festive", true, false);
            for _, v12 in ipairs(v9) do
                local v13 = {
                    Type = "FestiveGift", 
                    Level = l_Lvl_0, 
                    Gifted = v10, 
                    ForOwner = v12 == v3.Player
                };
                v7.PlayerRun(v12, v13);
            end;
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 64 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 70 ]] --[[ Name: Visuals ]]
        local v16 = require(game.ReplicatedStorage.Buffs).Get("Festive Blessing");
        return Color3.fromRGB(100, 3, 1), v16.Icon, Color3.fromRGB(255, 255, 255), true;
    end
};