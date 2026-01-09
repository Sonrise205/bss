local v0 = {};
local l_Lighting_0 = game:FindFirstChild("Lighting");
local v2 = {};
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = 0;
local _ = function(_, _) --[[ Line: 19 ]] --[[ Name: assignButton ]]
    -- upvalues: v6 (ref)
    if v6 then
        return;
    else
        return;
    end;
end;
v0.BlurCounter = function() --[[ Line: 25 ]] --[[ Name: BlurCounter ]]

end;
v0.Enable = function(v11, v12) --[[ Line: 30 ]] --[[ Name: Enable ]]
    -- upvalues: v2 (copy), v3 (ref), v7 (ref), v4 (ref), v6 (ref), l_Lighting_0 (copy)
    if v11 and v2[v11] then
        return;
    else
        v2[v11] = {
            BlurShadePressCallback = v12
        };
        if v3 then
            return;
        else
            v3 = true;
            v7 = v7 + 1;
            local _ = v7;
            local v14 = nil;
            if not v4 then
                v4 = Instance.new("BlurEffect");
                v14 = true;
            end;
            local l_FirstChild_0 = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("BlurShade", true);
            l_FirstChild_0.Visible = true;
            if not v6 then
                local v16 = false;
                do
                    local l_v16_0 = v16;
                    v6 = l_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 81 ]]
                        -- upvalues: l_v16_0 (ref), v2 (ref)
                        if l_v16_0 then
                            return;
                        else
                            l_v16_0 = true;
                            for _, v19 in pairs(v2) do
                                if v19.BlurShadePressCallback then
                                    v19.BlurShadePressCallback();
                                end;
                            end;
                            wait(0.1);
                            l_v16_0 = false;
                            return;
                        end;
                    end);
                end;
            end;
            v4.Size = 0;
            v4.Enabled = true;
            local v21 = require(game.ReplicatedStorage.NumberTween).new({
                Start = 0, 
                Goal = 1, 
                Dur = 0.08, 
                EasingStyle = Enum.EasingStyle.Quad, 
                EasingDir = Enum.EasingDirection.Out, 
                OnUpdate = function(v20) --[[ Line: 106 ]] --[[ Name: OnUpdate ]]
                    -- upvalues: v3 (ref), v4 (ref), l_FirstChild_0 (copy)
                    if not v3 then
                        return;
                    else
                        v4.Size = v20 * 24;
                        l_FirstChild_0.BackgroundTransparency = 1 - v20 * 0.5;
                        return;
                    end;
                end
            });
            if v14 then
                v4.Parent = l_Lighting_0;
            end;
            v21:Play();
            return;
        end;
    end;
end;
v0.RemoveCloseCallback = function(v22) --[[ Line: 122 ]] --[[ Name: RemoveCloseCallback ]]
    -- upvalues: v5 (ref)
    if not v5 then
        return;
    else
        v5[v22] = nil;
        local v23 = false;
        for _, _ in pairs(v5) do
            v23 = true;
            break;
        end;
        if not v23 then
            v5 = false;
        end;
        return;
    end;
end;
v0.Disable = function(v26) --[[ Line: 136 ]] --[[ Name: Disable ]]
    -- upvalues: v2 (copy), v3 (ref), v0 (copy)
    if v26 then
        local v27 = v2[v26];
        if not v27 then
            return false;
        else
            if v27.BlurShadePressCallback then
                v27.BlurShadePressCallback();
            end;
            v2[v26] = nil;
        end;
    end;
    if not v3 then
        return false;
    else
        for v28, _ in pairs(v2) do
            print("still has tag ", v28);
            return false;
        end;
        v0.DisableAll();
        return;
    end;
end;
v0.DisableAll = function() --[[ Line: 166 ]] --[[ Name: DisableAll ]]
    -- upvalues: v2 (copy), v3 (ref), v6 (ref), v4 (ref)
    for v30, v31 in pairs(v2) do
        if v31.BlurShadePressCallback then
            v31.BlurShadePressCallback();
        end;
        v2[v30] = nil;
    end;
    if not v3 then
        return;
    else
        v3 = false;
        if v6 then
            v6:Disconnect();
            v6 = nil;
        end;
        if not v4 then
            print("no blur effect");
            return;
        else
            local l_FirstChild_1 = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("BlurShade", true);
            local l_Size_0 = v4.Size;
            require(game.ReplicatedStorage.NumberTween).new({
                Start = 0, 
                Goal = 1, 
                Dur = 0.08, 
                EasingStyle = Enum.EasingStyle.Quad, 
                EasingDir = Enum.EasingDirection.Out, 
                OnUpdate = function(v34) --[[ Line: 213 ]] --[[ Name: OnUpdate ]]
                    -- upvalues: v3 (ref), v4 (ref), l_Size_0 (copy), l_FirstChild_1 (copy)
                    if v3 then
                        return;
                    else
                        v4.Size = l_Size_0 - v34 * l_Size_0;
                        l_FirstChild_1.BackgroundTransparency = 0.5 + v34 * 0.5;
                        return;
                    end;
                end, 
                OnComplete = function() --[[ Line: 218 ]] --[[ Name: OnComplete ]]
                    -- upvalues: v3 (ref), v4 (ref), l_FirstChild_1 (copy)
                    if v3 then
                        return;
                    else
                        v4.Enabled = false;
                        l_FirstChild_1.Visible = false;
                        return;
                    end;
                end
            }):Play();
            return;
        end;
    end;
end;
return v0;