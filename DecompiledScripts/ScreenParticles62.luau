local v0 = {};
local v1 = nil;
local v2 = nil;
local v3 = nil;
local v4 = nil;
local function _() --[[ Line: 12 ]] --[[ Name: getCamera ]]
    return workspace.Camera;
end;
v0.Init = function() --[[ Line: 23 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref), v0 (copy)
    local l_PlayerGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    v1 = l_PlayerGui_0:WaitForChild("ScreenParticleGui");
    v2 = script.NectarIcon:Clone();
    local v7 = require(game.ReplicatedStorage.ScreenInfo);
    v7.ResizeGui(v2, l_PlayerGui_0);
    local v8, v9 = v7.GetTileSize(v1);
    v3 = v8;
    v4 = v9;
    require(game.ReplicatedStorage.Events).ClientListen("ScreenGuiEvent", function(v10, v11) --[[ Line: 38 ]]
        -- upvalues: v0 (ref)
        if v10 == "N" then
            v0.DrawNectar(v11.T, v11.P, v11.V);
        end;
    end);
end;
v0.DrawSingleNectar = function(v12, v13, v14, v15, _, v17, v18) --[[ Line: 50 ]] --[[ Name: DrawSingleNectar ]]
    -- upvalues: v2 (ref), v1 (ref)
    spawn(function() --[[ Line: 53 ]]
        -- upvalues: v17 (copy), v13 (copy), v14 (copy), v15 (copy), v2 (ref), v12 (copy), v1 (ref), v18 (copy)
        wait(v17);
        local l_Camera_0 = workspace.Camera;
        local v20, v21 = l_Camera_0:WorldToScreenPoint(v13);
        if not v21 then
            return;
        else
            local v22 = Vector3.new(v20.X - v14 * 0.5 + v14 * math.random(), v20.Y - v15 * 0.5 + v15 * math.random(), 0);
            local v23 = UDim2.new(0, 0, 0, 0);
            local v24 = v2:Clone();
            v24.Size = v23;
            v24.Image = v12.Icon;
            v24.ImageColor3 = v12.Color:Lerp(Color3.new(), math.random() * 0.25);
            v24.Position = UDim2.new(0, v22.X, 0, v22.Y);
            v24.Parent = v1;
            local v25 = UDim2.new(v2.Size.X.Scale * 1.1, v2.Size.X.Offset * 1.1, v2.Size.Y.Scale * 1.1, v2.Size.Y.Offset * 1.1);
            if v18 then
                v24:TweenSize(v25, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, false, function() --[[ Line: 92 ]]
                    -- upvalues: l_Camera_0 (copy), v18 (ref), v24 (copy), v23 (copy)
                    local v26, v27 = l_Camera_0:WorldToScreenPoint(v18);
                    local l_Position_0 = v24.Position;
                    if v27 then
                        l_Position_0 = UDim2.new(0, v26.X, 0, v26.Y);
                    end;
                    v24.ImageTransparency = 0.3;
                    v24:TweenSizeAndPosition(v23, l_Position_0, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.35, true, function() --[[ Line: 108 ]]
                        -- upvalues: v24 (ref)
                        v24:Destroy();
                    end);
                end);
                return;
            else
                v24:TweenSize(v25, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, false, function() --[[ Line: 125 ]]
                    -- upvalues: v24 (copy), v23 (copy)
                    v24.ImageTransparency = 0.3;
                    v24:TweenSizeAndPosition(v23, v23, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.35, true, function() --[[ Line: 135 ]]
                        -- upvalues: v24 (ref)
                        v24:Destroy();
                    end);
                end);
                return;
            end;
        end;
    end);
end;
local v29 = require(game.ReplicatedStorage.Utils.SteppedScaler).new({
    {
        30, 
        6, 
        1
    }, 
    {
        600, 
        2, 
        1
    }, 
    {
        3600, 
        4, 
        1
    }, 
    {
        14400, 
        5, 
        0.8
    }, 
    {
        86400, 
        5, 
        0.8
    }, 
    {
        172800, 
        5, 
        0.7
    }
});
v0.DrawNectar = function(v30, v31, v32, v33) --[[ Line: 179 ]] --[[ Name: DrawNectar ]]
    -- upvalues: v29 (copy), v4 (ref), v0 (copy)
    local v34 = require(game.ReplicatedStorage.NectarTypes).GetType(v30);
    if not workspace.Camera then
        return;
    else
        local v35 = math.clamp(v29:Transform(v32), 1, 24);
        local v36 = nil;
        local v37 = nil;
        if v35 <= 1 then
            v36 = 0;
            v37 = 0;
        else
            v36 = math.pow(v35 * v35 * 30, 0.6) + 100 + (v35 - 1) * 6;
            v37 = math.pow(v35 * v35 * 15, 0.6) + 50 + (v35 - 1) * 3;
            v36 = v36 * v4;
            v37 = v37 * v4;
        end;
        local v38 = 0.12 - 0.04 * (v35 / 24);
        for v39 = 1, v35 do
            v0.DrawSingleNectar(v34, v31, v36, v37, v32, (v39 - 1) * v38, v33);
        end;
        return;
    end;
end;
return v0;