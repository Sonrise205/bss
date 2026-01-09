return {
    Validate = function(v0) --[[ Line: 7 ]] --[[ Name: Validate ]]
        return v0.Type == "BondToken";
    end, 
    Sound = function(_) --[[ Line: 13 ]] --[[ Name: Sound ]]
        return script.Sound:Clone();
    end, 
    Effect = function(v2, v3) --[[ Line: 20 ]] --[[ Name: Effect ]]
        local l_BeeFile_0 = v2.BeeFile;
        if not l_BeeFile_0 then
            return nil;
        else
            require(game.ServerStorage.BeeStatsManager).AddBond(v3.Player, l_BeeFile_0, 10);
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 41 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(v6) --[[ Line: 47 ]] --[[ Name: Visuals ]]
        local l_BeeFile_1 = v6.BeeFile;
        if not l_BeeFile_1 then
            return nil;
        else
            local _ = l_BeeFile_1.Type;
            local v9 = require(game.ReplicatedStorage.BeeTypes):Get(l_BeeFile_1.Type);
            if not v9 then
                return nil;
            else
                local l_BodyColor_0 = v9.BodyColor;
                local l_FaceColor_0 = v9.FaceColor;
                return l_BodyColor_0, v9.FaceOutline, l_FaceColor_0;
            end;
        end;
    end
};