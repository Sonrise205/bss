return {
    Validate = function(v0) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return v0.Type == "Tornado";
    end, 
    Sound = function(_) --[[ Line: 14 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, v3) --[[ Line: 89 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            local l_Player_0 = v3.Player;
            local l_Lvl_0 = l_Bee_0.File.Lvl;
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "rbxassetid://3175779930";
            l_Sound_0.Volume = 2;
            require(game.ServerStorage.SoundTools).Play(l_Sound_0, v2.Pos, 4);
            local v8 = require(game.ServerStorage.StatModManager);
            local v9 = v8.GetStacksBySource(l_Player_0, "Haste");
            if not v9 then
                v9 = 0;
            else
                require(game.ReplicatedStorage.Buffs).RemoveByName("Haste", l_Player_0);
                v8.UpdatePlayer(l_Player_0);
            end;
            local v10 = math.pow((l_Lvl_0 - 1) / 19, 2) * 0.1 + 1;
            local v11 = 10 + v9 * 0.4 + math.pow(v9, 1.4) / 3.2;
            if v9 > 0 then
                v11 = v11 + 2;
            end;
            v11 = math.floor(v11 * v10 + 0.5);
            local v12 = math.floor(3 + l_Lvl_0 / 3 + 0.5);
            local v13 = 7 + 18 * (v9 / 10);
            local v14 = math.pow(l_Lvl_0, 1.5) + 10;
            local v15 = math.pow(l_Lvl_0, 1.5) * 1.75 + 20;
            local v16 = math.pow(v9 / 10, 2);
            local v17 = math.floor(v14 + (v15 - v14) * v16 + 0.5);
            local v18 = require(game.ReplicatedStorage.GameEffects);
            local v19 = {
                Type = "Tornado", 
                Power = v12, 
                Dur = v11, 
                Pos = v2.Pos, 
                Speed = v13, 
                Multiplier = v10, 
                Damage = v17, 
                BeeFile = l_Bee_0.File, 
                DupedAbility = v2.DupedAbility
            };
            v18.PlayerRun(l_Player_0, v19);
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 197 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 203 ]] --[[ Name: Visuals ]]
        local l_Icon_0 = script.Icon;
        return Color3.fromRGB(159, 177, 197), l_Icon_0.Texture, Color3.fromRGB(255, 255, 255), false;
    end
};