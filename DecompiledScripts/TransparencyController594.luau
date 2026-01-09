local function _(v0, v1, v2) --[[ Line: 5 ]] --[[ Name: clamp ]]
    return v1 < v2 and v1 or v2 < v0 and v0 or v2;
end;
local l_floor_0 = math.floor;
local function _(v5, v6) --[[ Line: 11 ]] --[[ Name: Round ]]
    -- upvalues: l_floor_0 (copy)
    local v7 = 10 ^ v6;
    return l_floor_0(v5 * v7 + 0.5) / v7;
end;
return function() --[[ Line: 16 ]] --[[ Name: CreateTransparencyController ]]
    -- upvalues: l_floor_0 (copy)
    local v9 = {};
    local v10 = tick();
    local v11 = false;
    local v12 = false;
    local v13 = nil;
    local v14 = nil;
    local v15 = nil;
    local v16 = {};
    local v17 = {};
    local v18 = {};
    local function v19(v20) --[[ Line: 30 ]] --[[ Name: HasToolAncestor ]]
        -- upvalues: v19 (copy)
        if v20.Parent == nil then
            return false;
        else
            return v20.Parent:IsA("Tool") or v19(v20.Parent);
        end;
    end;
    local function _(v21) --[[ Line: 35 ]] --[[ Name: IsValidPartToModify ]]
        -- upvalues: v19 (copy)
        if v21:IsA("BasePart") or v21:IsA("Decal") then
            return not (v21.Parent ~= nil and (v21.Parent:IsA("Tool") or v19(v21.Parent)));
        else
            return false;
        end;
    end;
    local function v23(v24) --[[ Line: 42 ]] --[[ Name: CachePartsRecursive ]]
        -- upvalues: v19 (copy), v18 (ref), v11 (ref), v23 (copy)
        if v24 then
            if if not not v24:IsA("BasePart") or v24:IsA("Decal") then not (v24.Parent ~= nil and (v24.Parent:IsA("Tool") or v19(v24.Parent))) else false then
                v18[v24] = true;
                v11 = true;
            end;
            for _, v26 in pairs(v24:GetChildren()) do
                v23(v26);
            end;
        end;
    end;
    local function v33() --[[ Line: 54 ]] --[[ Name: TeardownTransparency ]]
        -- upvalues: v18 (ref), v11 (ref), v13 (ref), v14 (ref), v15 (ref), v16 (copy), v17 (copy)
        for v27, _ in pairs(v18) do
            v27.LocalTransparencyModifier = 0;
        end;
        v18 = {};
        v11 = true;
        v13 = nil;
        if v14 then
            v14:disconnect();
            v14 = nil;
        end;
        if v15 then
            v15:disconnect();
            v15 = nil;
        end;
        for v29, v30 in pairs(v16) do
            v30:disconnect();
            v16[v29] = nil;
        end;
        for v31, v32 in pairs(v17) do
            v32:disconnect();
            v17[v31] = nil;
        end;
    end;
    local function v39(v34) --[[ Line: 80 ]] --[[ Name: SetupTransparency ]]
        -- upvalues: v33 (copy), v14 (ref), v19 (copy), v18 (ref), v11 (ref), v16 (copy), v17 (copy), v15 (ref), v23 (copy)
        v33();
        if v14 then
            v14:disconnect();
        end;
        v14 = v34.DescendantAdded:connect(function(v35) --[[ Line: 84 ]]
            -- upvalues: v19 (ref), v18 (ref), v11 (ref), v16 (ref), v17 (ref), v34 (copy)
            if if not not v35:IsA("BasePart") or v35:IsA("Decal") then not (v35.Parent ~= nil and (v35.Parent:IsA("Tool") or v19(v35.Parent))) else false then
                v18[v35] = true;
                v11 = true;
                return;
            else
                if v35:IsA("Tool") then
                    if v16[v35] then
                        v16[v35]:disconnect();
                    end;
                    v16[v35] = v35.DescendantAdded:connect(function(v36) --[[ Line: 92 ]]
                        -- upvalues: v18 (ref)
                        v18[v36] = nil;
                        if v36:IsA("BasePart") or v36:IsA("Decal") then
                            v36.LocalTransparencyModifier = 0;
                        end;
                    end);
                    if v17[v35] then
                        v17[v35]:disconnect();
                    end;
                    v17[v35] = v35.DescendantRemoving:connect(function(v37) --[[ Line: 100 ]]
                        -- upvalues: v34 (ref), v19 (ref), v18 (ref), v11 (ref)
                        wait();
                        if v34 and v37 and v37:IsDescendantOf(v34) and if not not v37:IsA("BasePart") or v37:IsA("Decal") then not (v37.Parent ~= nil and (v37.Parent:IsA("Tool") or v19(v37.Parent))) else false then
                            v18[v37] = true;
                            v11 = true;
                        end;
                    end);
                end;
                return;
            end;
        end);
        if v15 then
            v15:disconnect();
        end;
        v15 = v34.DescendantRemoving:connect(function(v38) --[[ Line: 112 ]]
            -- upvalues: v18 (ref)
            if v18[v38] then
                v18[v38] = nil;
                v38.LocalTransparencyModifier = 0;
            end;
        end);
        v23(v34);
    end;
    v9.SetEnabled = function(v40, v41) --[[ Line: 123 ]] --[[ Name: SetEnabled ]]
        -- upvalues: v12 (ref)
        if v12 ~= v41 then
            v12 = v41;
            v40:Update();
        end;
    end;
    v9.SetSubject = function(_, v43) --[[ Line: 130 ]] --[[ Name: SetSubject ]]
        -- upvalues: v39 (copy), v33 (copy)
        local v44 = nil;
        if v43 and v43:IsA("Humanoid") then
            v44 = v43.Parent;
        end;
        if v43 and v43:IsA("VehicleSeat") and v43.Occupant then
            v44 = v43.Occupant.Parent;
        end;
        if v44 then
            v39(v44);
            return;
        else
            v33();
            return;
        end;
    end;
    v9.Update = function(_) --[[ Line: 145 ]] --[[ Name: Update ]]
        -- upvalues: v12 (ref), v13 (ref), v10 (ref), v11 (ref), l_floor_0 (ref), v18 (ref)
        local v46 = false;
        local v47 = tick();
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        if l_CurrentCamera_0 then
            local v49 = 0;
            if not v12 then
                v46 = true;
            else
                v49 = (7 - (l_CurrentCamera_0.Focus.p - l_CurrentCamera_0.CoordinateFrame.p).magnitude) / 5;
                if v49 < 0.5 then
                    v49 = 0;
                end;
                if v13 then
                    local v50 = v49 - v13;
                    if not v46 and v49 < 1 and v13 < 0.95 then
                        local v51 = 2.8 * (v47 - v10);
                        local v52 = -v51;
                        local l_v50_0 = v50;
                        v50 = v51 < l_v50_0 and v51 or l_v50_0 < v52 and v52 or l_v50_0;
                    end;
                    v49 = v13 + v50;
                else
                    v11 = true;
                end;
                local v54 = l_floor_0(v49 * 100 + 0.5) / 100;
                v49 = v54 > 1 and 1 or v54 < 0 and 0 or v54;
            end;
            if v11 or v13 ~= v49 then
                for v55, _ in pairs(v18) do
                    v55.LocalTransparencyModifier = v49;
                end;
                v11 = false;
                v13 = v49;
            end;
        end;
        v10 = v47;
    end;
    return v9;
end;