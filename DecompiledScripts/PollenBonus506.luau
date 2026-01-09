local v0 = {};
local v1 = {};
return {
    Base = function(_) --[[ Line: 17 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v3, v4) --[[ Line: 19 ]] --[[ Name: Description ]]
        -- upvalues: v1 (copy), v0 (copy)
        local l_Value_0 = v3.Value;
        local v6 = "";
        if v3.Op == "Add" then
            v6 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v3.Op == "Mul" then
            v6 = v6 .. "x" .. l_Value_0;
        end;
        if v4 and v4.Color then
            v6 = v6 .. " " .. v4.Color .. " Pollen";
        elseif v4 and v4.Zone then
            v6 = v6 .. " " .. v4.Zone .. " Pollen";
        elseif v4 and v4.Tag then
            local v7 = v1[v4.Tag];
            v6 = if v7 then v6 .. " " .. v7 else v6 .. " " .. (v0[v4.Tag] or v4.Tag) .. " Pollen";
        else
            v6 = v6 .. " Pollen";
        end;
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v6, v3));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 88 ]] --[[ Name: Effect ]]

    end
};