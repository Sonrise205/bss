return {
    InitChat = function() --[[ Line: 6 ]] --[[ Name: InitChat ]]
        local l_StarterGui_0 = game:GetService("StarterGui");
        l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true);
        require(game.ReplicatedStorage.Gui.AdminFeedbackListener).Init();
        task.spawn(function() --[[ Line: 18 ]]
            -- upvalues: l_StarterGui_0 (copy)
            while true do
                local l_status_0, l_result_0 = pcall(function() --[[ Line: 21 ]]
                    -- upvalues: l_StarterGui_0 (ref)
                    l_StarterGui_0:SetCore("ChatActive", false);
                end);
                if not l_status_0 then
                    print(l_result_0);
                    wait(0.15);
                else
                    break;
                end;
            end;
            local v3;
            while true do
                v3 = l_StarterGui_0:GetCore("ChatWindowSize");
                if not v3 then
                    wait(0.15);
                else
                    break;
                end;
            end;
            local _ = require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
            local v5 = nil;
            v5 = UDim2.new(1 - v3.X.Scale, 0, 0, 0);
            game.StarterGui:SetCore("ChatWindowPosition", v5);
            l_StarterGui_0:SetCore("ChatActive", true);
        end);
    end
};