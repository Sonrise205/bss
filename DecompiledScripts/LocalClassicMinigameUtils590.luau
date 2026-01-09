local v0 = {};
local l_UserInputService_0 = game:GetService("UserInputService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_CurrentCamera_0 = workspace.CurrentCamera;
v0.EquippedTool = nil;
v0.RayLength = 1000;
v0.DowncastGamepad = nil;
v0.FireFunction = nil;
local v4 = nil;
local v5 = nil;
v0.UpdateRayCache = function(v6) --[[ Line: 21 ]] --[[ Name: UpdateRayCache ]]
    -- upvalues: l_LocalPlayer_0 (copy), v4 (ref), v5 (ref), l_CurrentCamera_0 (copy)
    if v6.UserInputType == Enum.UserInputType.MouseButton1 then
        local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
        v4 = l_l_LocalPlayer_0_Mouse_0.UnitRay.Origin;
        v5 = l_l_LocalPlayer_0_Mouse_0.UnitRay.Direction;
        return;
    elseif v6.UserInputType == Enum.UserInputType.Touch then
        local l_Position_0 = v6.Position;
        local v9 = l_CurrentCamera_0:ScreenPointToRay(l_Position_0.X, l_Position_0.Y);
        v4 = v9.Origin;
        v5 = v9.Direction;
        return;
    else
        if v6.UserInputType == Enum.UserInputType.Gamepad1 then
            local l_CurrentCamera_1 = workspace.CurrentCamera;
            v4 = l_CurrentCamera_1.CFrame.Position;
            v5 = l_CurrentCamera_1.CFrame.LookVector;
        end;
        return;
    end;
end;
l_UserInputService_0.InputBegan:Connect(function(v11, v12) --[[ Line: 40 ]]
    -- upvalues: v0 (copy)
    if v12 then
        return;
    else
        if v11.UserInputType == Enum.UserInputType.MouseButton1 or v11.UserInputType == Enum.UserInputType.Touch or v11.UserInputType == Enum.UserInputType.Gamepad1 then
            v0.UpdateRayCache(v11);
            if not v0.EquippedTool or v0.EquippedTool.Parent == nil then
                v0.EquippedTool = nil;
                v0.FireFunction = nil;
                v0.RayLength = 1000;
                return;
            elseif v0.FireFunction then
                local v13 = v0.ToolRaycast(v0.RayLength);
                if v13 then
                    v0.FireFunction(v13.Position);
                end;
            end;
        end;
        return;
    end;
end);
v0.ToolRaycast = function(v14) --[[ Line: 70 ]] --[[ Name: ToolRaycast ]]
    -- upvalues: v4 (ref), v5 (ref)
    if not v4 or not v5 then
        return nil;
    else
        local v15 = RaycastParams.new();
        v15.FilterType = Enum.RaycastFilterType.Include;
        local v16 = {
            workspace.ClassicMinigame, 
            workspace.Monsters
        };
        local l_TrowelBrickFolder_0 = workspace:FindFirstChild("TrowelBrickFolder");
        if l_TrowelBrickFolder_0 then
            table.insert(v16, l_TrowelBrickFolder_0);
        end;
        v15.FilterDescendantsInstances = v16;
        return (workspace:Raycast(v4, v5 * v14, v15));
    end;
end;
return v0;