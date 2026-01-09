local v0 = {};
local v1 = {};
local v11 = {
    Spawn = function(v2) --[[ Line: 15 ]]
        -- upvalues: v1 (copy)
        local l_ID_0 = v2.ID;
        local l_Pos_0 = v2.Pos;
        local l_Player_0 = v2.Player;
        local v6 = {
            ID = l_ID_0, 
            Pos = l_Pos_0, 
            Player = l_Player_0
        };
        local v7 = script.Coconut:Clone();
        v7.Position = l_Pos_0;
        v7.Parent = workspace;
        v6.Model = v7;
        v1[l_ID_0] = v6;
    end, 
    Destroy = function(v8) --[[ Line: 36 ]]
        -- upvalues: v1 (copy)
        local l_ID_1 = v8.ID;
        local v10 = v1[l_ID_1];
        if not v10 then
            return;
        else
            v10.Model:Destroy();
            v1[l_ID_1] = nil;
            return;
        end;
    end
};
v0.Run = function(v12) --[[ Line: 52 ]] --[[ Name: Run ]]
    -- upvalues: v11 (copy)
    local v13 = v11[v12.Action];
    if not v13 then
        return;
    else
        return v13(v12);
    end;
end;
return v0;