local l_Value_0 = script.Parent.AmuletType.Value;
local v1 = {};
return function(v2) --[[ Line: 7 ]]
    -- upvalues: v1 (copy), l_Value_0 (copy)
    local v3 = require(game.ServerStorage.PlayerStatManager).GetStats(v2);
    if not v3 then
        return false;
    else
        v3.Transient.GenerateSupremeDualPassive = nil;
        local v4 = (v1[v2] or 0) + 1;
        v1[v2] = v4;
        local l_Honey_0 = v3.Honey;
        local function v9() --[[ Line: 34 ]] --[[ Name: resolve ]]
            -- upvalues: v3 (copy), l_Value_0 (ref), v2 (copy)
            local v6 = math.min(require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(v3) / 50, 1);
            local v7 = require(game.ServerStorage.AmuletManager);
            local v8 = require(game.ReplicatedStorage.Amulets).Generate(l_Value_0, v6, true, v3);
            v7.RewardWithOffer(v2, {
                v8
            }, "You created a...");
            v3.Transient.GenerateSupremeDualPassive = nil;
            script.Parent.Star.Sound:Play();
        end;
        if l_Honey_0 >= 490000000000 then
            local v10 = require(game.ReplicatedStorage.Events);
            local v11 = false;
            local v12 = nil;
            local v13 = nil;
            do
                local l_v11_0 = v11;
                local l_status_0, l_result_0 = pcall(function() --[[ Line: 67 ]]
                    -- upvalues: l_v11_0 (ref), v10 (copy), v2 (copy), v1 (ref), v4 (ref), v3 (copy)
                    l_v11_0 = v10.ServerCall("YesNoPromptPopUp", v2, "Spend 500 billion honey to guarantee 2 passive abilities?");
                    if v1[v2] ~= v4 then
                        return;
                    else
                        if l_v11_0 == true then
                            local v15 = {
                                Category = "Honey", 
                                Amount = 490000000000, 
                                Alert = true, 
                                Logged = true
                            };
                            require(game.ServerStorage.PlayerTools).TakeItem(v2, v15);
                            v3.Transient.GenerateSupremeDualPassive = true;
                        end;
                        return;
                    end;
                end);
                v12 = l_status_0;
                v13 = l_result_0;
                while v12 == nil do
                    wait();
                end;
                v9();
            end;
        else
            v9();
        end;
        return;
    end;
end;