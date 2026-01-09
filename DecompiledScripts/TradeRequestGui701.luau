local v0 = {};
local v1 = require(game.ReplicatedStorage.ScreenInfo);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = {};
local v8 = false;
local v9 = {};
local v10 = {};
local _ = {};
local function _(v12) --[[ Line: 27 ]] --[[ Name: playerToRequestButtonName ]]
    local l_DisplayName_0 = v12.DisplayName;
    local l_Name_0 = v12.Name;
    if l_DisplayName_0 ~= l_Name_0 then
        l_DisplayName_0 = l_DisplayName_0 .. " (" .. l_Name_0 .. ")";
    end;
    return l_DisplayName_0;
end;
local function _() --[[ Line: 37 ]] --[[ Name: globalTradeEnabled ]]
    local l_GlobalSettings_0 = game.Workspace:FindFirstChild("GlobalSettings");
    if not l_GlobalSettings_0 then
        return false;
    else
        l_GlobalSettings_0 = l_GlobalSettings_0:FindFirstChild("TradeEnabled");
        if not l_GlobalSettings_0 then
            return false;
        else
            return l_GlobalSettings_0.Value;
        end;
    end;
end;
v0.SentRequestTo = function(v18) --[[ Line: 47 ]] --[[ Name: SentRequestTo ]]
    -- upvalues: v9 (copy)
    return v9[v18];
end;
v0.PlayerIsTrading = function(v19) --[[ Line: 51 ]] --[[ Name: PlayerIsTrading ]]
    local l_TradeConfig_0 = v19:FindFirstChild("TradeConfig");
    if not l_TradeConfig_0 then
        return false;
    else
        local l_IsTrading_0 = l_TradeConfig_0:FindFirstChild("IsTrading");
        if not l_IsTrading_0 then
            return false;
        else
            return l_IsTrading_0.Value;
        end;
    end;
end;
v0.PlayerCanTrade = function(v22) --[[ Line: 59 ]] --[[ Name: PlayerCanTrade ]]
    local l_TradeConfig_1 = v22:FindFirstChild("TradeConfig");
    if not l_TradeConfig_1 then
        return false;
    else
        local l_CanTrade_0 = l_TradeConfig_1:FindFirstChild("CanTrade");
        if not l_CanTrade_0 then
            return false;
        else
            return l_CanTrade_0.Value;
        end;
    end;
end;
v0.PlayerEnabledRequests = function(v25) --[[ Line: 67 ]] --[[ Name: PlayerEnabledRequests ]]
    local l_TradeConfig_2 = v25:FindFirstChild("TradeConfig");
    if not l_TradeConfig_2 then
        return true;
    else
        local l_RequestsEnabled_0 = l_TradeConfig_2:FindFirstChild("RequestsEnabled");
        if not l_RequestsEnabled_0 then
            return true;
        else
            return l_RequestsEnabled_0.Value;
        end;
    end;
end;
v0.EnablePlayerRequestButton = function(v28) --[[ Line: 76 ]] --[[ Name: EnablePlayerRequestButton ]]
    -- upvalues: v9 (copy), v0 (copy)
    v9[v28] = nil;
    v0.UpdatePlayerButton(v28);
end;
v0.UpdatePlayerButton = function(v29) --[[ Line: 82 ]] --[[ Name: UpdatePlayerButton ]]
    -- upvalues: v10 (ref), v9 (copy)
    local v30 = v10[v29];
    if not v30 then
        return;
    else
        v30 = v30.Button;
        v30.TextLabel.TextScaled = false;
        if v9[v29] then
            v30.BackgroundTransparency = 0.75;
            v30.AutoButtonColor = false;
            local l_TextLabel_0 = v30.TextLabel;
            local l_DisplayName_1 = v29.DisplayName;
            local l_Name_1 = v29.Name;
            if l_DisplayName_1 ~= l_Name_1 then
                l_DisplayName_1 = l_DisplayName_1 .. " (" .. l_Name_1 .. ")";
            end;
            l_TextLabel_0.Text = l_DisplayName_1 .. " (Request Sent)";
        else
            v30.BackgroundTransparency = 0;
            v30.AutoButtonColor = true;
            local l_TextLabel_1 = v30.TextLabel;
            local l_DisplayName_2 = v29.DisplayName;
            local l_Name_2 = v29.Name;
            if l_DisplayName_2 ~= l_Name_2 then
                l_DisplayName_2 = l_DisplayName_2 .. " (" .. l_Name_2 .. ")";
            end;
            l_TextLabel_1.Text = l_DisplayName_2;
        end;
        v30.TextLabel.TextScaled = not v30.TextLabel.TextFits;
        return;
    end;
end;
v0.Init = function(v37) --[[ Line: 115 ]] --[[ Name: Init ]]
    -- upvalues: v3 (ref), v2 (copy), v0 (copy), v8 (ref)
    v3 = v37:FindFirstChild("TradeLayer", true);
    v2.ClientListen("TradeInformOfRequest", function(v38, v39) --[[ Line: 120 ]]
        -- upvalues: v0 (ref)
        v0.ShowIncomingRequest(v38, v39);
    end);
    v2.ClientListen("TradePlayerDenyRequest", function(_, v41, v42) --[[ Line: 126 ]]
        -- upvalues: v0 (ref)
        if v42 then
            require(game.ReplicatedStorage.AlertBoxes):Push(v42, nil, "Red", false, true);
        end;
        v0.EnablePlayerRequestButton(v41);
    end);
    v2.ClientListen("TradeRequestRescinded", function(_, v44) --[[ Line: 148 ]]
        -- upvalues: v0 (ref)
        print("request rescinded by " .. v44.Name);
        v0.RemoveIncomingRequest(v44);
    end);
    v2.ClientListen("TradeServerHeardRequest", function(_, _) --[[ Line: 153 ]]
        -- upvalues: v8 (ref)
        v8 = false;
    end);
end;
local function _(v47, v48) --[[ Line: 161 ]] --[[ Name: assignButton ]]
    local v49 = false;
    v47.MouseButton1Click:Connect(function() --[[ Line: 163 ]]
        -- upvalues: v49 (ref), v48 (copy)
        if v49 then
            return;
        else
            v49 = true;
            v48();
            wait(0.1);
            v49 = false;
            return;
        end;
    end);
end;
v0.ToggleOutgoingRequestList = function() --[[ Line: 173 ]] --[[ Name: ToggleOutgoingRequestList ]]
    -- upvalues: v4 (ref), v0 (copy)
    local v51 = v4 ~= nil;
    print("toggling, wasvisible ", v51);
    if v51 then
        v0.HideOutgoingRequestList();
        return;
    else
        v0.ShowOutgoingRequestList();
        return;
    end;
end;
v0.ShowOutgoingRequestList = function() --[[ Line: 186 ]] --[[ Name: ShowOutgoingRequestList ]]
    -- upvalues: v4 (ref), v1 (copy), v0 (copy), v9 (copy), v3 (ref), v10 (ref), v5 (ref)
    local v52 = require(game.ReplicatedStorage.Gui.TradeGui);
    if v52.IsVisible() then
        return;
    elseif v4 then
        return;
    else
        v4 = script:FindFirstChild("TradeRequestList"):Clone();
        v1.ResizeGui(v4);
        local v53 = require(game.ReplicatedStorage.CameraTools);
        v53.DisablePlayerMovement();
        v53.EnableBlur("TradeRequestGui", function() --[[ Line: 207 ]]
            -- upvalues: v0 (ref)
            v0.HideOutgoingRequestList();
        end);
        local l_GlobalSettings_1 = game.Workspace:FindFirstChild("GlobalSettings");
        local v55;
        if not l_GlobalSettings_1 then
            v55 = false;
        else
            l_GlobalSettings_1 = l_GlobalSettings_1:FindFirstChild("TradeEnabled");
            v55 = not not l_GlobalSettings_1 and l_GlobalSettings_1.Value;
        end;
        if not v55 then
            for v56, _ in pairs(v9) do
                v52.EnablePlayerRequestButton(v56);
            end;
        end;
        v55 = v4.ScrollingFrame.EntryFrame:Clone();
        v4.ScrollingFrame.EntryFrame:Destroy();
        v4.Parent = v3;
        l_GlobalSettings_1 = game:GetService("Players");
        local l_LocalPlayer_0 = l_GlobalSettings_1.LocalPlayer;
        v10 = {};
        local function v67(v59) --[[ Line: 232 ]] --[[ Name: addPlayerButton ]]
            -- upvalues: l_LocalPlayer_0 (copy), v10 (ref), v55 (copy), v0 (ref), v4 (ref)
            if v59 == l_LocalPlayer_0 then
                return;
            elseif v10[v59] then
                return;
            else
                local v60 = v55:Clone();
                v10[v59] = v60;
                local l_Button_0 = v60.Button;
                local function v64() --[[ Line: 246 ]]
                    -- upvalues: v60 (copy), v0 (ref), v59 (copy)
                    if not v60:FindFirstChild("Button") then
                        return;
                    else
                        local v62, v63 = v0.SendTradeRequest(v59);
                        if not v62 then
                            require(game.ReplicatedStorage.AlertBoxes):Push(v63, nil, "Red", false, true);
                        end;
                        return;
                    end;
                end;
                local v65 = false;
                do
                    local l_v65_0 = v65;
                    l_Button_0.MouseButton1Click:Connect(function() --[[ Line: 163 ]]
                        -- upvalues: l_v65_0 (ref), v64 (copy)
                        if l_v65_0 then
                            return;
                        else
                            l_v65_0 = true;
                            v64();
                            wait(0.1);
                            l_v65_0 = false;
                            return;
                        end;
                    end);
                end;
                v60.Parent = v4.ScrollingFrame;
                v0.UpdatePlayerButton(v59);
                return;
            end;
        end;
        local l_v4_FirstChild_0 = v4:FindFirstChild("CloseBar", true);
        local function v69() --[[ Line: 265 ]]
            -- upvalues: v0 (ref)
            v0.HideOutgoingRequestList();
        end;
        local v70 = false;
        local l_v69_0 = v69 --[[ copy: 7 -> 12 ]];
        do
            local l_v70_0 = v70;
            l_v4_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 163 ]]
                -- upvalues: l_v70_0 (ref), l_v69_0 (copy)
                if l_v70_0 then
                    return;
                else
                    l_v70_0 = true;
                    l_v69_0();
                    wait(0.1);
                    l_v70_0 = false;
                    return;
                end;
            end);
        end;
        l_v4_FirstChild_0 = l_GlobalSettings_1:GetPlayers();
        for _, v74 in ipairs(l_v4_FirstChild_0) do
            v67(v74);
        end;
        v5 = {};
        table.insert(v5, l_GlobalSettings_1.PlayerAdded:Connect(function(v75) --[[ Line: 283 ]]
            -- upvalues: v67 (copy)
            v67(v75);
        end));
        table.insert(v5, l_GlobalSettings_1.PlayerRemoving:Connect(function(v76) --[[ Line: 287 ]]
            -- upvalues: v10 (ref)
            local v77 = v10[v76];
            if v77 then
                v77:Destroy();
            end;
        end));
        v69 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v69.UseGamepadUI() then
            v69.DisableYMenuSelect();
            v69.EnableCursor(v4);
        end;
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("TradeRequestListGamepadClose", function(_, v79, _) --[[ Line: 309 ]]
                -- upvalues: v4 (ref), v0 (ref)
                if v79 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v4 then
                    return Enum.ContextActionResult.Pass;
                else
                    v0.HideOutgoingRequestList();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
        end;
        return;
    end;
end;
v0.CanSendTradeRequest = function(v81) --[[ Line: 320 ]] --[[ Name: CanSendTradeRequest ]]
    -- upvalues: v9 (copy), v0 (copy)
    if workspace:GetAttribute("IsShuttingDown") then
        return false, "Cannot trade while server is preparing to shut down.";
    else
        local l_GlobalSettings_2 = game.Workspace:FindFirstChild("GlobalSettings");
        local v83;
        if not l_GlobalSettings_2 then
            v83 = false;
        else
            l_GlobalSettings_2 = l_GlobalSettings_2:FindFirstChild("TradeEnabled");
            v83 = not not l_GlobalSettings_2 and l_GlobalSettings_2.Value;
        end;
        if not v83 then
            return false, "Onett has disabled trading";
        elseif v81 == game:GetService("Players").LocalPlayer then
            return false, "Error";
        elseif v9[v81] then
            return false, "Request is pending";
        elseif v0.PlayerIsTrading(v81) then
            return false, v81.Name .. " is in a trade";
        elseif not v0.PlayerCanTrade(v81) then
            return false, v81.Name .. " has not unlocked trading (20 Bees and Playtime Cadet Badge)";
        elseif not v0.PlayerEnabledRequests(v81) then
            return false, v81.Name .. " has disabled trade requests";
        else
            return true;
        end;
    end;
end;
v0.SendTradeRequest = function(v84) --[[ Line: 356 ]] --[[ Name: SendTradeRequest ]]
    -- upvalues: v0 (copy), v9 (copy), v2 (copy)
    local v85, v86 = v0.CanSendTradeRequest(v84);
    if not v85 then
        return false, v86;
    else
        v9[v84] = true;
        v0.UpdatePlayerButton(v84);
        require(game.ReplicatedStorage.AlertBoxes):Push("Sent Trade Request to " .. v84.Name, nil, nil, false, true);
        v2.ClientCall("TradePlayerRequestStart", v84.UserId);
        return true;
    end;
end;
v0.HideOutgoingRequestList = function() --[[ Line: 376 ]] --[[ Name: HideOutgoingRequestList ]]
    -- upvalues: v4 (ref), v10 (ref), v5 (ref)
    if not v4 then
        return;
    else
        v4:Destroy();
        v4 = nil;
        v10 = {};
        if v5 then
            for _, v88 in pairs(v5) do
                v88:Disconnect();
            end;
            v5 = nil;
        end;
        local v89 = require(game.ReplicatedStorage.CameraTools);
        v89.EnablePlayerMovement();
        v89.DisableBlur("TradeRequestGui");
        local v90 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v90.UseGamepadUI() then
            v90.EnableYMenuSelect();
            v90.DisableCursor();
        end;
        game:GetService("ContextActionService"):UnbindAction("TradeRequestListGamepadClose");
        return;
    end;
end;
v0.ShowIncomingRequest = function(v91, v92) --[[ Line: 416 ]] --[[ Name: ShowIncomingRequest ]]
    -- upvalues: v7 (ref), v6 (ref), v1 (copy), v8 (ref), v2 (copy), v0 (copy), v3 (ref)
    for _, v94 in ipairs(v7) do
        if v94.Player == v91 then
            return false;
        end;
    end;
    table.insert(v7, {
        Player = v91, 
        SessionID = v92
    });
    if not v6 then
        v6 = script.IncomingTradeRequestFrame:Clone();
        v1.ResizeGui(v6);
        local l_ButtonAccept_0 = v6.ButtonAccept;
        local function v97() --[[ Line: 432 ]]
            -- upvalues: v8 (ref), v7 (ref), v2 (ref), v0 (ref)
            if v8 then
                return;
            elseif #v7 <= 0 then
                return;
            else
                local v96 = v7[#v7];
                table.remove(v7, #v7);
                v8 = true;
                v2.ClientCall("TradePlayerConfirmStart", v96.SessionID);
                v0.HideIncomingRequests();
                return;
            end;
        end;
        local v98 = false;
        local l_v97_0 = v97 --[[ copy: 3 -> 7 ]];
        do
            local l_v98_0 = v98;
            l_ButtonAccept_0.MouseButton1Click:Connect(function() --[[ Line: 163 ]]
                -- upvalues: l_v98_0 (ref), l_v97_0 (copy)
                if l_v98_0 then
                    return;
                else
                    l_v98_0 = true;
                    l_v97_0();
                    wait(0.1);
                    l_v98_0 = false;
                    return;
                end;
            end);
        end;
        l_ButtonAccept_0 = v6.ButtonDeny;
        v97 = function() --[[ Line: 446 ]]
            -- upvalues: v7 (ref), v2 (ref), v0 (ref)
            if #v7 <= 0 then
                return;
            else
                local v101 = v7[#v7];
                table.remove(v7, #v7);
                v2.ClientCall("TradePlayerDenyRequest", v101.SessionID);
                v0.UpdateIncomingFrame();
                return;
            end;
        end;
        v98 = false;
        do
            local l_v98_1 = v98;
            l_ButtonAccept_0.MouseButton1Click:Connect(function() --[[ Line: 163 ]]
                -- upvalues: l_v98_1 (ref), v97 (copy)
                if l_v98_1 then
                    return;
                else
                    l_v98_1 = true;
                    v97();
                    wait(0.1);
                    l_v98_1 = false;
                    return;
                end;
            end);
        end;
    end;
    task.spawn(function() --[[ Line: 460 ]]
        -- upvalues: v7 (ref), v92 (copy), v2 (ref), v0 (ref)
        wait(10);
        for v103, v104 in ipairs(v7) do
            if v104.SessionID == v92 then
                table.remove(v7, v103);
                v2.ClientCall("TradePlayerDenyRequest", v92);
                v0.UpdateIncomingFrame();
                return;
            end;
        end;
    end);
    v0.UpdateIncomingFrame();
    v6.Parent = v3;
end;
v0.RegisterServerResponse = function() --[[ Line: 480 ]] --[[ Name: RegisterServerResponse ]]
    -- upvalues: v8 (ref)
    v8 = false;
end;
v0.HideIncomingRequests = function() --[[ Line: 484 ]] --[[ Name: HideIncomingRequests ]]
    -- upvalues: v6 (ref)
    if not v6 then
        return;
    else
        v6:Destroy();
        v6 = nil;
        return;
    end;
end;
v0.UpdateIncomingFrame = function() --[[ Line: 491 ]] --[[ Name: UpdateIncomingFrame ]]
    -- upvalues: v6 (ref), v7 (ref), v0 (copy)
    if not v6 then
        return;
    elseif not v7 then
        return;
    elseif #v7 <= 0 then
        v0.HideIncomingRequests();
        return;
    else
        local v105 = v7[#v7];
        v6.TextLabel.Text = v105.Player.Name .. " would like to Trade";
        return;
    end;
end;
v0.RemoveIncomingRequest = function(v106) --[[ Line: 504 ]] --[[ Name: RemoveIncomingRequest ]]
    -- upvalues: v7 (ref), v0 (copy)
    print("trying to remove incoming trade request from " .. v106.Name);
    if not v7 then
        return;
    else
        local v107 = {};
        for _, v109 in ipairs(v7) do
            if v109.Player ~= v106 then
                table.insert(v107, v109);
            end;
        end;
        v7 = v107;
        v0.UpdateIncomingFrame();
        return;
    end;
end;
return v0;