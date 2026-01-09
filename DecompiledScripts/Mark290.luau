return {
    Validate = function(v0) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return v0.Type == "Mark";
    end, 
    Sound = function(_) --[[ Line: 14 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, v3) --[[ Line: 25 ]] --[[ Name: Effect ]]
        local v4 = require(game.ServerStorage.FlowerTools):PosToZone(v2.Pos, 10);
        if not v4 then
            if v3 then
                v4 = require(game.ServerStorage.PlayerTools).RecentFlowerZone(v3);
            end;
            if not v4 then
                return;
            end;
        end;
        local v5 = v4.RandomFlower(3, 3);
        local v6 = v2.MarkParams.Radius or 20;
        local v7 = v2.MarkParams.Count or 1;
        local v8 = v2.MarkParams.Dur or 8;
        if v2.MarkParams.DurPerLvl and v2.Bee and v2.Bee.File then
            local l_Lvl_0 = v2.Bee.File.Lvl;
            v8 = (v8 + v2.MarkParams.DurPerLvl * (l_Lvl_0 - 1)) * require(game.ReplicatedStorage.BeeStats).GetMarkDurationMultiplier(v2.Bee.File);
        end;
        v8 = v8 * (require(game.ServerStorage.StatModManager).Get(v3.Player, "MarkDurationMultiplier") or 1);
        require(game.ServerStorage.StationsManager).CreateFlowerSign(v5, v2.MarkParams.Buff, v6, v7, {
            v3.Player
        }, v8);
    end, 
    Description = function(_) --[[ Line: 126 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(v11) --[[ Line: 132 ]] --[[ Name: Visuals ]]
        local v12 = require(game.ReplicatedStorage.Buffs).Get(v11.MarkParams.Buff);
        return Color3.fromRGB(250, 250, 250), v12.Icon, Color3.fromRGB(255, 255, 255);
    end
};