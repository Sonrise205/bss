local function v0(v1) --[[ Line: 1 ]] --[[ Name: deepCopy ]]
    -- upvalues: v0 (copy)
    if type(v1) == "table" then
        local v2 = {};
        for v3, v4 in pairs(v1) do
            v2[v3] = v0(v4);
        end;
        return v2;
    else
        if type(v1) == "userdata" then
            warn("trying to deepcopy userdata", debug.traceback());
        end;
        return v1;
    end;
end;
return v0;