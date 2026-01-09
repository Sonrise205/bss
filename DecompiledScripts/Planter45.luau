local v0 = require(game.ReplicatedStorage.LocalPlanters);
return {
    Search = function(v1) --[[ Line: 6 ]] --[[ Name: Search ]]
        -- upvalues: v0 (copy)
        local l_Character_0 = v1.Character;
        if l_Character_0 == nil then
            return nil;
        elseif l_Character_0.PrimaryPart == nil then
            return nil;
        else
            local l_Position_0 = l_Character_0.PrimaryPart.Position;
            return (v0.CheckForNearbyHarvestablePlanters(l_Position_0));
        end;
    end, 
    ButtonText = function(_, v5) --[[ Line: 18 ]] --[[ Name: ButtonText ]]
        if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
            return "You Can't Collect Planters During Robo Bear Challenge Rounds", "Red", true;
        elseif not v5.Collected then
            local v6 = "Harvest the " .. require(game.ReplicatedStorage.PlanterTypes).Get(v5.Type).DisplayName;
            if v5.GrowthPercent < 1 then
                v6 = v6 .. " (It's still growing)";
            end;
            return v6;
        else
            return nil;
        end;
    end, 
    ButtonEffect = function(_, v8) --[[ Line: 51 ]] --[[ Name: ButtonEffect ]]
        -- upvalues: v0 (copy)
        v0.PromptCollect(v8.ActorID);
    end
};