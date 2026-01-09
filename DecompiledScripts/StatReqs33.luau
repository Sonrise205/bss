local v0 = {};
local v1 = {};
local v2 = {
    "Check", 
    "Description"
};
local l_script_Children_0 = script:GetChildren();
for _, v5 in ipairs(l_script_Children_0) do
    local v6 = require(v5);
    local l_Name_0 = v5.Name;
    v6.Name = l_Name_0;
    for _, v9 in pairs(v2) do
        if not v6[v9] then
            error("Requirement definition \"" .. l_Name_0 .. " does not have " .. v9);
        end;
    end;
    v1[l_Name_0] = v6;
end;
v0.Get = function(v10) --[[ Line: 28 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v10];
end;
v0.GetTypes = function() --[[ Line: 32 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
local function v11(v12, v13, v14) --[[ Line: 34 ]] --[[ Name: check ]]
    -- upvalues: v11 (copy), v1 (copy)
    local v15 = nil;
    if v13.Any then
        v15 = false;
        for _, v17 in ipairs(v13.Any) do
            v15 = v11(v12, v17);
            if v15 then
                break;
            end;
        end;
    elseif v13.Type then
        local v18 = v1[v13.Type];
        if not v18 then
            if v14 then
                print("there is no req of type " .. tostring(v13.Type));
            end;
            return false;
        else
            v15 = v18.Check(v13, v12);
        end;
    else
        local v19 = nil;
        v19 = if v13.All then v13.All else v13;
        v15 = true;
        for _, v21 in ipairs(v13) do
            if not v11(v12, v21, v14) then
                v15 = false;
                break;
            end;
        end;
    end;
    if v13.Negate then
        v15 = not v15;
    end;
    if not v15 and v13.Or then
        v15 = v11(v12, v13.Or);
    end;
    if v15 and v13.And then
        v15 = v11(v12, v13.And);
    end;
    return v15;
end;
v0.Check = function(v22, v23, v24) --[[ Line: 98 ]] --[[ Name: Check ]]
    -- upvalues: v11 (copy)
    if v22 == nil then
        if v24 then
            print("the stats are nil");
        end;
        return false;
    elseif v23 == nil then
        if v24 then
            print("the req is nil");
        end;
        return false;
    else
        return (v11(v22, v23, v24));
    end;
end;
local function v27(v25) --[[ Line: 136 ]] --[[ Name: desc ]]
    -- upvalues: v1 (copy)
    local v26 = v1[v25.Type];
    if not v26 then
        return "error (invalid requirement type " .. tostring(v25.Type) .. ")";
    elseif v25.HideDescription then
        return nil;
    else
        return v26.Description(v25);
    end;
end;
v0.Description = function(v28) --[[ Line: 144 ]] --[[ Name: Description ]]
    -- upvalues: v27 (copy), v1 (copy)
    if v28 == nil then
        return false;
    elseif v28.Type then
        return v27(v28);
    elseif #v28 == 1 then
        return v27(v28[1]);
    else
        local v29 = 1;
        local v30 = "";
        local v31 = nil;
        v31 = #v28 > 2 and ", " or " ";
        while v29 < #v28 do
            local v32 = v28[v29];
            local v33 = v1[v32.Type];
            local v34 = if not v33 then "error (invalid requirement type " .. tostring(v32.Type) .. ")" else if v32.HideDescription then nil else v33.Description(v32);
            if v34 then
                v30 = v30 .. v34 .. v31;
            end;
            v29 = v29 + 1;
        end;
        local v35 = v28[#v28];
        local v36 = v1[v35.Type];
        local v37 = if not v36 then "error (invalid requirement type " .. tostring(v35.Type) .. ")" else if v35.HideDescription then nil else v36.Description(v35);
        if v37 then
            v30 = v30 .. "and " .. v37;
        end;
        if v30:len() <= 0 then
            return nil;
        else
            return v30;
        end;
    end;
end;
local function v41(v38, v39) --[[ Line: 182 ]] --[[ Name: progressDesc ]]
    -- upvalues: v1 (copy)
    local v40 = v1[v38.Type];
    if not v40 then
        return "error";
    elseif not v40.ProgressDescription then
        return nil;
    else
        return v40.ProgressDescription(v38, v39);
    end;
end;
v0.ProgressDescription = function(v42, v43) --[[ Line: 191 ]] --[[ Name: ProgressDescription ]]
    -- upvalues: v41 (copy)
    if v43 == nil then
        return false;
    elseif v43.Type then
        return v41(v43, v42);
    else
        return v41(v43[1], v42);
    end;
end;
v0.Desc = function(v44) --[[ Line: 203 ]] --[[ Name: Desc ]]
    -- upvalues: v0 (copy)
    return v0.Description(v44);
end;
return v0;