local v0 = {};
v0.__index = v0;
local v1 = nil;
local v2 = 0;
v0.new = function(v3) --[[ Line: 12 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v1 (ref), v2 (ref)
    if not v3 then
        v3 = {};
    end;
    if not v3.Model then
        error("no model associated with orbiter");
    end;
    local v4 = {};
    setmetatable(v4, v0);
    v4.Age = 0;
    v4.Dur = v3.Dur;
    v4.Scale = v3.Scale or 1;
    v4.Active = true;
    v4.Root = v3.Root;
    v4.Model = v3.Model;
    v4.LookVectorLast = v4.Model.CFrame.LookVector;
    v4.OnDestroy = v3.OnDestroy;
    v4.OnUpdate = v3.OnUpdate;
    v4.OnExpire = v3.OnExpire;
    v0.InitUpdate();
    local v5 = v1[v3.Root];
    if v5 then
        v4.CycleAge = v5[1].CycleAge;
        table.insert(v5, v4);
        v4:ArrangeSiblings();
    else
        v4.CycleAge = 0;
        v4.AgeCycleOffset = 0;
        v1[v3.Root] = {
            v4
        };
    end;
    v2 = v2 + 1;
    return v4;
end;
v0.ArrangeSiblings = function(v6) --[[ Line: 70 ]] --[[ Name: ArrangeSiblings ]]
    -- upvalues: v1 (ref)
    local v7 = v1[v6.Root];
    if not v7 or #v7 <= 0 then
        return;
    else
        local v8 = 2.356194490192345 / #v7;
        for v9, v10 in ipairs(v7) do
            v10.AgeCycleOffset = (v9 - 1) * v8;
        end;
        return;
    end;
end;
v0.Destroy = function(v11, v12) --[[ Line: 91 ]] --[[ Name: Destroy ]]
    -- upvalues: v2 (ref), v1 (ref)
    if not v11.Active then
        return;
    else
        v2 = v2 - 1;
        if v11.OnDestroy then
            v11:OnDestroy();
        end;
        v11.Model:Destroy();
        if v12 then
            local v13 = v1[v11.Root];
            if v13 and #v13 > 1 then
                local v14 = {};
                for _, v16 in ipairs(v13) do
                    if v16 ~= v11 then
                        table.insert(v14, 0, v16);
                    end;
                end;
                v1[v11.Root] = v14;
                v11:ArrangeSiblings();
                return;
            else
                v1[v11.Root] = nil;
            end;
        end;
        return;
    end;
end;
v0.UpdateCF = function(v17) --[[ Line: 135 ]] --[[ Name: UpdateCF ]]
    local l_CFrame_0 = v17.Root.CFrame;
    local l_Position_0 = l_CFrame_0.Position;
    local v20 = Vector3.new(l_Position_0.X, l_Position_0.Y + 5, l_Position_0.Z);
    local l_LookVector_0 = l_CFrame_0.LookVector;
    l_LookVector_0 = Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z);
    local v22 = CFrame.new(v20, v20 + l_LookVector_0);
    local l_Scale_0 = v17.Scale;
    local v24 = l_Scale_0 / 3;
    local v25 = v17.CycleAge + v17.AgeCycleOffset;
    local v26 = 3 + 2 * v24;
    local v27 = l_Scale_0 * 2 * math.sin(v25 * 5) + v26;
    local v28 = 3 + 2.5 * v24;
    local v29 = l_Scale_0 * v28 * math.sin(v25 * 2.356194490192345);
    local v30 = l_Scale_0 * v28 * math.cos(v25 * 2.356194490192345);
    local v31 = v17.LookVectorLast:Lerp(l_LookVector_0, 0.05);
    v17.LookVectorLast = v31;
    local v32 = CFrame.new(v22.Position, v22.Position + v31):VectorToWorldSpace((Vector3.new(v29, 0, v30)));
    local v33 = v22.Position + Vector3.new(v32.X, v27, v32.Z);
    v22 = CFrame.new(v33, v33 + v31);
    v17.Model.CFrame = v22;
    return v22;
end;
v0.Update = function(v34, v35) --[[ Line: 182 ]] --[[ Name: Update ]]
    if not v34.Active then
        return false;
    else
        local l_Root_0 = v34.Root;
        if not l_Root_0 or not l_Root_0.Parent then
            v34:Destroy(false);
            return false;
        else
            v34.Age = v34.Age + v35;
            v34.CycleAge = v34.CycleAge + v35;
            if v34.Dur and v34.Age >= v34.Dur then
                if v34.OnExpire then
                    v34:OnExpire();
                end;
                v34:Destroy(false);
                return false;
            else
                v34:UpdateCF();
                if v34.OnUpdate then
                    v34:OnUpdate();
                end;
                return true;
            end;
        end;
    end;
end;
v0.InitUpdate = function() --[[ Line: 223 ]] --[[ Name: InitUpdate ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        return false;
    else
        v1 = {};
        local v37 = nil;
        local function v39(v38) --[[ Line: 231 ]] --[[ Name: onRenderStepped ]]
            -- upvalues: v0 (ref), v37 (ref)
            if not v0.UpdateAll(v38) then
                v37:Disconnect();
                v37 = nil;
            end;
        end;
        v37 = game:GetService("RunService").RenderStepped:Connect(v39);
        return;
    end;
end;
v0.UpdateAll = function(v40) --[[ Line: 249 ]] --[[ Name: UpdateAll ]]
    -- upvalues: v1 (ref)
    if not v1 then
        return false;
    else
        local v41 = {};
        local v42 = 0;
        for v43, v44 in pairs(v1) do
            local v45 = {};
            for _, v47 in ipairs(v44) do
                if v47:Update(v40) then
                    table.insert(v45, v47);
                end;
            end;
            if #v45 > 0 then
                if #v45 ~= #v44 then
                    v45[1]:ArrangeSiblings();
                end;
                v41[v43] = v45;
                v42 = v42 + 1;
            end;
        end;
        if v42 > 0 then
            v1 = v41;
            return true;
        else
            v1 = nil;
            return false;
        end;
    end;
end;
return v0;