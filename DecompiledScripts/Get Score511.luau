local _ = require(game.ReplicatedStorage.MonsterTypes);
local _ = {};
local v2 = require(game.ReplicatedStorage.ChallengeTools);
return {
    Validate = function(v3) --[[ Line: 11 ]] --[[ Name: Validate ]]
        if not v3.Challenge then
            return false, "no challenge specified for score task";
        elseif not v3.Amount then
            return false, "no score specified for score task";
        else
            return true;
        end;
    end, 
    UnitName = function(v4) --[[ Line: 21 ]] --[[ Name: UnitName ]]
        return v4.Challenge .. " Points";
    end, 
    Description = function(v5) --[[ Line: 27 ]] --[[ Name: Description ]]
        -- upvalues: v2 (copy)
        if v5.Description then
            return v5.Description;
        else
            local l_Amount_0 = v5.Amount;
            local l_Challenge_0 = v5.Challenge;
            l_Challenge_0 = v2.ChallengeTagToDisplayName(l_Challenge_0);
            return "Get a Score of " .. require(game.ReplicatedStorage.NumberCommas)(l_Amount_0) .. " in the " .. l_Challenge_0 .. " Challenge.";
        end;
    end, 
    GetStat = function(v8, v9, v10) --[[ Line: 48 ]] --[[ Name: GetStat ]]
        -- upvalues: v2 (copy)
        if v10 then
            return 0;
        else
            local l_Challenges_0 = v9.Challenges;
            if not l_Challenges_0 then
                return 0;
            else
                local l_Challenge_1 = v8.Challenge;
                local v13 = l_Challenges_0[l_Challenge_1];
                if not v13 then
                    return 0;
                else
                    local v14 = v2.ChallengeTagToAliases(l_Challenge_1);
                    if v14 then
                        for _, v16 in ipairs(v14) do
                            local v17 = l_Challenges_0[v16];
                            if v17 and v13 < v17 then
                                v13 = v17;
                            end;
                        end;
                    end;
                    return v13;
                end;
            end;
        end;
    end, 
    Fulfill = function(v18, v19) --[[ Line: 75 ]] --[[ Name: Fulfill ]]
        local v20 = require(game.ServerStorage.PlayerStatManager).GetStats(v19);
        if not v20 then
            return;
        else
            local l_Challenges_1 = v20.Challenges;
            if not l_Challenges_1 then
                l_Challenges_1 = {};
                v20.Challenges = l_Challenges_1;
            end;
            if not l_Challenges_1[v18.Challenge] then
                l_Challenges_1[v18.Challenge] = 0;
            end;
            l_Challenges_1[v18.Challenge] = math.max(v18.Amount, l_Challenges_1[v18.Challenge]);
            return;
        end;
    end
};