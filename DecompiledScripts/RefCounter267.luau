local v0 = {};
v0.__index = v0;
v0.new = function(v1, v2, v3) --[[ Line: 5 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v4 = {
        Count = 0, 
        Trigger = v1 or 1, 
        OnActions = {}, 
        OffActions = {}
    };
    setmetatable(v4, v0);
    if v2 then
        v4:AddOnAction(v2);
    end;
    if v3 then
        v4:AddOffAction(v3);
    end;
    return v4;
end;
v0.AddOnAction = function(v5, v6, v7) --[[ Line: 27 ]] --[[ Name: AddOnAction ]]
    if not v7 then
        v7 = v6;
    end;
    v5.OnActions[v6] = v7;
end;
v0.AddOffAction = function(v8, v9, v10) --[[ Line: 35 ]] --[[ Name: AddOffAction ]]
    if not v10 then
        v10 = v9;
    end;
    v8.OffActions[v9] = v10;
end;
v0.RemoveOnAction = function(v11, v12) --[[ Line: 43 ]] --[[ Name: RemoveOnAction ]]
    v11.OnActions[v12] = nil;
end;
v0.RemoveOffAction = function(v13, v14) --[[ Line: 47 ]] --[[ Name: RemoveOffAction ]]
    v13.OffActions[v14] = nil;
end;
v0.Inc = function(v15, v16) --[[ Line: 51 ]] --[[ Name: Inc ]]
    local l_Count_0 = v15.Count;
    local v18 = v15.Trigger <= l_Count_0;
    l_Count_0 = l_Count_0 + (v16 or 1);
    local v19 = v15.Trigger <= l_Count_0;
    v15.Count = l_Count_0;
    if v18 ~= v19 then
        local v20 = if v19 then v15.OnActions else v15.OffActions;
        for _, v22 in pairs(v20) do
            v22(l_Count_0);
        end;
    end;
    return l_Count_0;
end;
v0.Dec = function(v23, v24) --[[ Line: 83 ]] --[[ Name: Dec ]]
    if not v24 then
        v24 = 1;
    end;
    return v23:Inc(-v24);
end;
return v0;