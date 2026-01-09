local v0 = {};
local l_UserInputService_0 = game:GetService("UserInputService");
local v2 = 10 * require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
local v3 = v2 * v2;
local v4 = 0;
local v5 = {};
local v6 = {};
local v7 = {};
local v8 = {};
local v9 = RaycastParams.new();
v9.FilterType = Enum.RaycastFilterType.Include;
v9.FilterDescendantsInstances = v8;
v9.IgnoreWater = true;
local v10 = RaycastParams.new();
v10.RespectCanCollide = true;
v10.CollisionGroup = "Players";
local _ = {};
v0._ClickUpdate = function(_) --[[ Line: 46 ]] --[[ Name: _ClickUpdate ]]

end;
v0._ClickEnd = function(v13) --[[ Line: 50 ]] --[[ Name: _ClickEnd ]]
    -- upvalues: v3 (copy), v0 (copy)
    local l_Input_0 = v13.Input;
    if v13.OnEnds then
        for _, v16 in ipairs(v13.OnEnds) do
            v16(v13);
        end;
    end;
    if time() - v13.StartTime < 0.3 then
        local v17 = l_Input_0.Position - v13.StartPos;
        if v17:Dot(v17) < v3 then
            v0._DoOnPress();
        end;
    end;
end;
v0._PressRaycast = function(_) --[[ Line: 85 ]] --[[ Name: _PressRaycast ]]

end;
v0._DoOnPress = function(v19) --[[ Line: 95 ]] --[[ Name: _DoOnPress ]]
    -- upvalues: v5 (copy)
    for _, v21 in ipairs(v5) do
        if not v21.Parts and v21.Action and v21.Action(v19) then
            print("processed click action ", v21);
            return;
        end;
    end;
end;
local v22 = {};
v22.__index = v22;
v22.OnEnd = function(v23, v24) --[[ Line: 130 ]] --[[ Name: OnEnd ]]
    if not v23.OnEnds then
        v23.OnEnds = {
            v24
        };
        return;
    else
        table.insert(v23.OnEnds, v24);
        return;
    end;
end;
local function v28(v25) --[[ Line: 146 ]] --[[ Name: _isValidClickInputType ]]
    local l_UserInputType_0 = v25.UserInputType;
    if l_UserInputType_0 == Enum.UserInputType.MouseButton1 then
        return true;
    elseif l_UserInputType_0 == Enum.UserInputType.Touch then
        return true;
    elseif l_UserInputType_0.Value >= Enum.UserInputType.Gamepad1.Value and l_UserInputType_0.Value <= Enum.UserInputType.Gamepad8.Value then
        local _ = v25.KeyCode == Enum.KeyCode.ButtonR2;
        return true;
    else
        return false;
    end;
end;
v0._ProcessInputBegan = function(v29, v30) --[[ Line: 171 ]] --[[ Name: _ProcessInputBegan ]]
    -- upvalues: v28 (copy), v22 (copy), v7 (copy), v0 (copy)
    if v30 then
        return;
    elseif not v28(v29) then
        return;
    else
        local v31 = {
            Input = v29, 
            Type = v29.UserInputType, 
            StartPos = v29.Position, 
            StartTime = time()
        };
        setmetatable(v31, v22);
        v31[v29] = v31;
        for _, v33 in ipairs(v7) do
            v33(v31);
        end;
        local v34 = nil;
        v34 = v29.Changed:Connect(function(_) --[[ Line: 203 ]]
            -- upvalues: v29 (copy), v0 (ref), v31 (copy), v34 (ref)
            if v29.UserInputState == Enum.UserInputState.Change then
                v0._ClickUpdate(v31);
                return;
            else
                if v29.UserInputState == Enum.UserInputState.End then
                    v0._ClickEnd(v31);
                    if v34 then
                        v34:Disconnect();
                        v34 = nil;
                    end;
                    v31[v29] = nil;
                end;
                return;
            end;
        end);
        return;
    end;
end;
local v36 = false;
v0.Init = function() --[[ Line: 228 ]] --[[ Name: Init ]]
    -- upvalues: v36 (ref), l_UserInputService_0 (copy), v0 (copy)
    if v36 then
        return;
    else
        v36 = true;
        l_UserInputService_0.InputBegan:Connect(v0._ProcessInputBegan);
        return;
    end;
end;
v0.Init();
v0.AddClickablePart = function(_, _, _) --[[ Line: 245 ]] --[[ Name: AddClickablePart ]]

end;
v0.GetActionByTag = function(v40) --[[ Line: 252 ]] --[[ Name: GetActionByTag ]]
    -- upvalues: v5 (copy)
    for v41, v42 in ipairs(v5) do
        if v42.Tag == v40 then
            return v42, v41;
        end;
    end;
    return nil;
end;
v0.GetActionByID = function(v43) --[[ Line: 261 ]] --[[ Name: GetActionByID ]]
    -- upvalues: v5 (copy)
    for v44, v45 in ipairs(v5) do
        if v45.ID == v43 then
            return v45, v44;
        end;
    end;
    return nil;
end;
v0.AddAction = function(v46) --[[ Line: 273 ]] --[[ Name: AddAction ]]
    -- upvalues: v4 (ref), v7 (copy), v0 (copy), v5 (copy)
    if type(v46) ~= "table" then
        error("invalid click action params");
    end;
    local v47 = v46.Priority or 1;
    local v48 = v4 + 1;
    v4 = v48;
    local v49 = {
        ID = v48, 
        Action = v46.Action or v46.Func, 
        Priority = v47, 
        Tag = v46.Tag, 
        OnStart = v46.OnStart
    };
    if v49.OnStart then
        table.insert(v7, v49.OnStart);
    end;
    if v46.Parts then
        v0.AddParts(v49, v46.Parts);
    end;
    local v50 = #v5 + 1;
    for v51, v52 in ipairs(v5) do
        if v52.Priority < v47 then
            v50 = v51;
            break;
        end;
    end;
    table.insert(v5, v50, v49);
    return v49;
end;
v0.RemoveAction = function(v53) --[[ Line: 325 ]] --[[ Name: RemoveAction ]]
    -- upvalues: v0 (copy), v5 (copy), v7 (copy)
    local v54 = type(v53);
    local v55 = nil;
    if v54 == "string" then
        local _, v57 = v0.GetActionByTag(v53);
        v55 = v57;
    elseif v54 == "number" then
        local _, v59 = v0.GetActionByID(v53);
        v55 = v59;
    else
        for v60, v61 in ipairs(v5) do
            if v61 == v61 then
                v55 = v60;
                break;
            end;
        end;
    end;
    if not v55 then
        return false;
    else
        local v62 = v5[v55];
        if v62.Parts then
            v0.RemoveParts(v62.Parts);
        end;
        if v62.OnStart then
            for v63, v64 in ipairs(v7) do
                if v64 == v62.OnStart then
                    table.remove(v7, v63);
                    break;
                end;
            end;
        end;
        table.remove(v5, v55);
        return true, v55;
    end;
end;
v0.AddParts = function(v65, v66) --[[ Line: 371 ]] --[[ Name: AddParts ]]
    -- upvalues: v6 (copy)
    if not v65.Parts then
        v65.Parts = {};
    end;
    for _, v68 in ipairs(v66) do
        v6[v68] = v65;
    end;
end;
v0.RemoveParts = function(v69) --[[ Line: 386 ]] --[[ Name: RemoveParts ]]
    -- upvalues: v6 (copy)
    for _, v71 in ipairs(v69) do
        v6[v71] = nil;
    end;
end;
return v0;