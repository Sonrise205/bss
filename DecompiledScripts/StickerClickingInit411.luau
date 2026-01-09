local v0 = require(game.ReplicatedStorage.Stickers.StickerPlacer);
local l_Mouse_0 = game:GetService("Players").LocalPlayer:GetMouse();
local l_UserInputService_0 = game:GetService("UserInputService");
if l_UserInputService_0.MouseEnabled then
    l_Mouse_0.Button1Down:Connect(function() --[[ Line: 32 ]]
        -- upvalues: v0 (copy)
        v0.ResolveMouseClick();
    end);
    return;
else
    l_UserInputService_0.TouchTap:Connect(function(v3, v4) --[[ Line: 36 ]]
        -- upvalues: v0 (copy)
        if v4 then
            return;
        else
            local v5 = game.Workspace.CurrentCamera:ScreenPointToRay(v3[1].X, v3[1].Y, 0);
            v0.ResolveMouseClick(v5);
            return;
        end;
    end);
    return;
end;