local v0 = {};
local v1 = require(game.ReplicatedStorage.Gui.MemoryMatch);
local l_TweenService_0 = game:GetService("TweenService");
local v3 = false;
local v4 = nil;
local v5 = nil;
local l_NumberValue_0 = Instance.new("NumberValue");
l_NumberValue_0.Value = 1;
l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 26 ]]
    -- upvalues: v4 (ref), l_NumberValue_0 (copy)
    if not v4 then
        return;
    else
        local l_Value_0 = l_NumberValue_0.Value;
        if l_Value_0 >= 1 then
            v4.Visible = false;
            return;
        else
            v4.BackgroundTransparency = 0.6 + 0.4 * l_Value_0;
            v4.Visible = true;
            return;
        end;
    end;
end);
local v10 = {
    MemoryMatch = {
        Start = function(v8) --[[ Line: 55 ]]
            -- upvalues: v1 (copy), v4 (ref)
            local v9 = v1.new(v8);
            require(game.ReplicatedStorage.MemoryMatchManager).SetActiveGame(v9);
            v9:Start(v4);
            return v9;
        end
    }
};
v0.Show = function() --[[ Line: 81 ]] --[[ Name: Show ]]
    -- upvalues: v3 (ref), l_TweenService_0 (copy), l_NumberValue_0 (copy)
    if v3 then
        return;
    else
        v3 = true;
        local v11 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        l_TweenService_0:Create(l_NumberValue_0, v11, {
            Value = 0
        }):Play();
        return;
    end;
end;
v0.Hide = function() --[[ Line: 89 ]] --[[ Name: Hide ]]
    -- upvalues: v3 (ref), l_TweenService_0 (copy), l_NumberValue_0 (copy)
    if not v3 then
        return;
    else
        v3 = false;
        local v12 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        l_TweenService_0:Create(l_NumberValue_0, v12, {
            Value = 1
        }):Play();
        return;
    end;
end;
v0.Init = function(v13) --[[ Line: 99 ]] --[[ Name: Init ]]
    -- upvalues: v4 (ref)
    v4 = v13:WaitForChild("MinigameLayer");
    local l_GuiInset_0, _ = game:GetService("GuiService"):GetGuiInset();
    local l_Y_0 = l_GuiInset_0.Y;
    v4.Size = UDim2.new(1, 0, 1, l_Y_0);
    v4.Position = UDim2.new(0, 0, 0, -l_Y_0);
end;
v0.StartGame = function(v17, v18) --[[ Line: 116 ]] --[[ Name: StartGame ]]
    -- upvalues: v5 (ref), v10 (copy), v0 (copy)
    if v5 then
        return nil;
    elseif not v10[v17] then
        return nil;
    else
        v18.OnComplete = function() --[[ Line: 121 ]]
            -- upvalues: v0 (ref)
            v0.EndGame();
        end;
        v0.Show();
        v5 = {
            Type = v17, 
            Params = v18, 
            Game = v10[v17].Start(v18)
        };
        return v5;
    end;
end;
v0.EndGame = function() --[[ Line: 139 ]] --[[ Name: EndGame ]]
    -- upvalues: v5 (ref), v0 (copy)
    if not v5 then
        return;
    else
        v0.Hide();
        v5.Game:Destroy();
        v5 = nil;
        return;
    end;
end;
return v0;