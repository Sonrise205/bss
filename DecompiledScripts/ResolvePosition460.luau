local function _(v0) --[[ Line: 2 ]] --[[ Name: resolveModelPos ]]
    if not v0.PrimaryPart then
        return nil;
    else
        return v0.PrimaryPart.Position;
    end;
end;
local function _(v2) --[[ Line: 12 ]] --[[ Name: resolvePlayerPos ]]
    local l_Character_0 = v2.Character;
    if not l_Character_0 then
        return nil;
    elseif not l_Character_0.PrimaryPart then
        return nil;
    else
        return l_Character_0.PrimaryPart.Position;
    end;
end;
local function v5(v6) --[[ Line: 24 ]] --[[ Name: resolvePos ]]
    -- upvalues: v5 (copy)
    local v7 = typeof(v6);
    if v7 == "Vector3" then
        return v6;
    elseif v7 == "CFrame" then
        return v6.Position;
    elseif v6:IsA("BasePart") then
        return v6.Position;
    elseif v6:IsA("Model") then
        if not v6.PrimaryPart then
            return nil;
        else
            return v6.PrimaryPart.Position;
        end;
    elseif v6:IsA("Player") then
        local l_Character_1 = v6.Character;
        if not l_Character_1 then
            return nil;
        elseif not l_Character_1.PrimaryPart then
            return nil;
        else
            return l_Character_1.PrimaryPart.Position;
        end;
    elseif v6:IsA("Humanoid") then
        local l_Parent_0 = v6.Parent;
        return v5(l_Parent_0);
    else
        return nil;
    end;
end;
return v5;