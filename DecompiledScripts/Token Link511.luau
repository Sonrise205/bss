return {
    Validate = function(v0) --[[ Line: 14 ]] --[[ Name: Validate ]]
        return v0.Type == "Token Link";
    end, 
    Sound = function(_) --[[ Line: 19 ]] --[[ Name: Sound ]]
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = script.Sound.SoundId;
        l_Sound_0.Volume = 1;
        l_Sound_0.PlaybackSpeed = 1.5;
        return l_Sound_0;
    end, 
    Effect = function(v3, v4) --[[ Line: 34 ]] --[[ Name: Effect ]]
        v3.Collected = true;
        local v5 = require(game.ReplicatedStorage.Collectibles);
        local v6 = v5.FetchForTarget(v4.Player);
        local v7 = require(game.ReplicatedStorage.ParticleTools);
        local l_Pos_0 = v3.Pos;
        local v9 = 0;
        for _, v11 in ipairs(v6) do
            if not v11.Unlinkable and not v11.Collected and (not v11.Type or v11.Type ~= "Token Link" and v11.Type ~= "Smile Token") then
                v7:MakeBeam(v11.Pos, l_Pos_0, Color3.fromRGB(255, 255, 255), 0.5);
                v5.Collect(v11, v4.Player);
                v9 = v9 + 1;
            end;
        end;
        if v9 > 0 then
            local v12 = 25;
            if v3.Bee and v3.Bee.File then
                v12 = v12 + 10 * (v3.Bee.File.Lvl - 1);
            end;
            local v13 = {
                Category = "Honey", 
                Amount = v12 * v9, 
                Alert = true, 
                Logged = false, 
                Source = "Token Link"
            };
            require(game.ReplicatedStorage.ItemPackages).Give(v13, v4.Stats, v4.Player);
        end;
    end, 
    Description = function(_) --[[ Line: 90 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 96 ]] --[[ Name: Visuals ]]
        local l_Icon_0 = script.Icon;
        return Color3.fromRGB(255, 255, 255), l_Icon_0.Texture, l_Icon_0.Color3;
    end
};