local l_Value_0 = game.ReplicatedStorage.WindShrineCooldown.Value;
return function(v1) --[[ Line: 5 ]] --[[ Name: init ]]
    -- upvalues: l_Value_0 (copy)
    v1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 1
            }
        }, 
        FinishReqs = {
            {
                Type = "System Cooldown", 
                Tag = "WindShrine", 
                Length = l_Value_0
            }
        }, 
        Start = {
            Say = {
                function() --[[ Line: 20 ]]
                    -- upvalues: l_Value_0 (ref)
                    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    if not v2 then
                        return "You may only donate once per hour.";
                    else
                        local v3 = require(game.ReplicatedStorage.StatTools);
                        local v4 = require(game.ReplicatedStorage.OsTime)() - (v3.GetLastCooldownTime(v2, "WindShrine") or 0);
                        local v5 = l_Value_0 - v4;
                        return "You may only donate once an hour (Come back in " .. require(game.ReplicatedStorage.TimeString)(v5) .. ")";
                    end;
                end
            }
        }
    });
    v1:AddEvent({
        Ongoing = {
            Say = {
                "Would you like to make an offering to the Wind Shrine?", 
                function() --[[ Line: 100 ]]
                    require(game.ReplicatedStorage.Gui.WindShrineGui).Open();
                    return "#Invisible";
                end
            }, 
            OnComplete = function() --[[ Line: 109 ]] --[[ Name: OnComplete ]]
                require(game.ReplicatedStorage.Events).ClientCall("WindShrineTrigger");
            end
        }
    });
    v1:AddEvent({
        Ongoing = {
            Say = {
                "You may only donate once an hour."
            }
        }
    });
    v1:AddEvent({
        Ongoing = {
            Say = {
                "Errors blow all around you?"
            }
        }
    });
end;