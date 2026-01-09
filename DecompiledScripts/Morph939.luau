local v0 = require(game.ReplicatedStorage.Morpher);
return {
    ForceEffect = true, 
    Base = function(_) --[[ Line: 8 ]] --[[ Name: Base ]]
        return "None";
    end, 
    Description = function(v2, _) --[[ Line: 10 ]] --[[ Name: Description ]]
        if v2.Op ~= "Set" then
            error("invalid  operator for stat modifier of type morph: " .. v2.Op);
        end;
        return "Morph: " .. v2.Value;
    end, 
    Effect = function(_, _, v6, _, v8) --[[ Line: 25 ]] --[[ Name: Effect ]]
        -- upvalues: v0 (copy)
        if v6 then
            local l_Character_0 = v6.Character;
            if not l_Character_0 then
                return;
            else
                v0.Morph(l_Character_0, v8);
            end;
        end;
    end
};