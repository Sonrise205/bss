return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local l_Buff_0 = v0.Buff;
        local v2 = require(game.ReplicatedStorage.Buffs).Get(l_Buff_0);
        if not v2 then
            return "error: no buff of type " .. tostring(l_Buff_0);
        else
            local l_Stacks_0 = v0.Stacks;
            if l_Stacks_0 and l_Stacks_0 > 1 then
                return "Obtain " .. require(game.ReplicatedStorage.NumberCommas)(l_Stacks_0) .. " of " .. v2.Name;
            else
                return "Obtain " .. v2.Name;
            end;
        end;
    end, 
    Check = function(v4, v5) --[[ Line: 29 ]] --[[ Name: Check ]]
        local l_Buff_1 = v4.Buff;
        local l_Stacks_1 = v4.Stacks;
        local v8 = require(game.ReplicatedStorage.StatModifiers).GetStacksBySource(function() --[[ Line: 34 ]]
            -- upvalues: v5 (copy)
            return v5;
        end, l_Buff_1);
        if not v8 or v8 <= 0 then
            return false;
        elseif l_Stacks_1 and v8 < l_Stacks_1 then
            return false;
        else
            return true;
        end;
    end
};