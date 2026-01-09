local v0 = {};
local v1 = nil;
local v2 = require(game.ReplicatedStorage.Events);
local v3 = false;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = 0;
local v10 = nil;
local v11 = nil;
v0.Init = function() --[[ Line: 59 ]] --[[ Name: Init ]]
    -- upvalues: v3 (ref), v1 (ref), v6 (ref), v2 (copy), v9 (ref), v7 (ref), v8 (ref), v4 (ref), v0 (copy), v5 (ref)
    if v3 then
        return;
    else
        v3 = true;
        v1 = require(game.ReplicatedStorage.Leaderboards);
        local l_BoardDefs_0 = v1.BoardDefs;
        local l_GuiArrangement_0 = v1.GuiArrangement;
        v6 = {};
        v2.ClientListen("FetchLeaderboardCache", function(v14, v15, v16) --[[ Line: 72 ]]
            -- upvalues: v9 (ref), v6 (ref), v7 (ref), v8 (ref), v4 (ref), v0 (ref)
            v9 = v9 + 1;
            if not v16 then
                return;
            else
                v6[v15 .. v14] = v16;
                if v14 ~= v7 or v15 ~= v8 then
                    print("player already switched board");
                    return;
                else
                    if v4 then
                        v0.UpdateToCache(v14, v15, v16);
                    end;
                    return;
                end;
            end;
        end);
        v5 = script.LeaderboardsGui;
        local l_v5_FirstChild_0 = v5:FindFirstChild("LBButton", true);
        local l_Parent_0 = l_v5_FirstChild_0.Parent;
        l_v5_FirstChild_0.Parent = script;
        for _, v20 in ipairs(l_GuiArrangement_0) do
            local v21 = v20[1];
            local v22 = v20[2];
            local v23 = l_BoardDefs_0[v21];
            if not v23 then
                print("NO leaderboard named ", v21);
            end;
            local v24 = v22 .. " " .. v23.Title;
            local v25 = l_v5_FirstChild_0:Clone();
            v25.Name = "Button" .. v22 .. v21;
            local l_LBButtonText_0 = v25:FindFirstChild("LBButtonText");
            l_LBButtonText_0.TextScaled = false;
            l_LBButtonText_0.Text = v24;
            v25.Parent = l_Parent_0;
        end;
        local l_v5_FirstChild_1 = v5:FindFirstChild("Entry4", true);
        local l_Parent_1 = l_v5_FirstChild_1.Parent;
        l_v5_FirstChild_1.PlayerScore.Text = "Loading...";
        l_v5_FirstChild_1.Parent = script;
        for v29 = 4, 100 do
            local v30 = "Entry" .. v29;
            local v31 = l_v5_FirstChild_1:Clone();
            v31.Name = v30;
            v31.Parent = l_Parent_1;
        end;
        return;
    end;
end;
local function _(v32, v33) --[[ Line: 143 ]] --[[ Name: assignButton ]]
    local v34 = false;
    v32.MouseButton1Click:Connect(function() --[[ Line: 145 ]]
        -- upvalues: v34 (ref), v33 (copy)
        if v34 then
            return;
        else
            v34 = true;
            v33();
            wait(0.1);
            v34 = false;
            return;
        end;
    end);
end;
v0.Show = function() --[[ Line: 154 ]] --[[ Name: Show ]]
    -- upvalues: v4 (ref), v0 (copy), v5 (ref), v1 (ref)
    if v4 then
        return;
    else
        v0.Init();
        require(game.ReplicatedStorage.ClientStatCache).GetIntervalBackups();
        v4 = v5:Clone();
        local v36 = require(game.ReplicatedStorage.ScreenInfo);
        v36.ResizeGui(v4);
        local v37 = require(game.ReplicatedStorage.CameraTools);
        v37.DisablePlayerMovement();
        local function v38() --[[ Line: 171 ]]
            -- upvalues: v0 (ref)
            v0.Hide();
        end;
        v37.EnableBlur("LeaderboardsGui", v38);
        v4.Parent = v36.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
        local l_v4_FirstChild_0 = v4:FindFirstChild("LBSelectScrollingFrame", true);
        local _ = v1.BoardDefs;
        local l_GuiArrangement_1 = v1.GuiArrangement;
        for _, v43 in ipairs(l_GuiArrangement_1) do
            local v44 = v43[1];
            local v45 = v43[2];
            local l_l_v4_FirstChild_0_FirstChild_0 = l_v4_FirstChild_0:FindFirstChild("Button" .. v45 .. v44);
            local l_LBButtonText_1 = l_l_v4_FirstChild_0_FirstChild_0:FindFirstChild("LBButtonText");
            l_LBButtonText_1.TextScaled = not l_LBButtonText_1.TextFits;
            local function v48() --[[ Line: 201 ]]
                -- upvalues: v0 (ref), v44 (copy), v45 (copy)
                v0.SwitchToBoard(v44, v45);
            end;
            local v49 = false;
            do
                local l_v49_0 = v49;
                l_l_v4_FirstChild_0_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 145 ]]
                    -- upvalues: l_v49_0 (ref), v48 (copy)
                    if l_v49_0 then
                        return;
                    else
                        l_v49_0 = true;
                        v48();
                        wait(0.1);
                        l_v49_0 = false;
                        return;
                    end;
                end);
            end;
        end;
        v0.SwitchToBoard("Honey", "All-Time");
        local v51 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v51.UseGamepadUI() then
            v51.DisableYMenuSelect();
            v51.EnableCursor(v4);
        end;
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("LeaderboardsGuiGamepadClose", function(_, v53, _) --[[ Line: 223 ]]
                -- upvalues: v4 (ref), v0 (ref)
                if v53 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v4 then
                    return Enum.ContextActionResult.Pass;
                else
                    v0.Hide();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
        end;
        return;
    end;
end;
local v55 = 0;
v0.SwitchToBoard = function(v56, v57) --[[ Line: 234 ]] --[[ Name: SwitchToBoard ]]
    -- upvalues: v7 (ref), v8 (ref), v55 (ref), v0 (copy)
    v7 = v56;
    v8 = v57;
    v55 = v55 + 1;
    local l_v55_0 = v55;
    v0.UpdateLocalInfo(v56, v57);
    local function _() --[[ Line: 244 ]] --[[ Name: updateLB ]]
        -- upvalues: v0 (ref), v56 (copy), v57 (copy)
        local v59 = v0.FetchCacheUntilSuccess(v56, v57);
        if v59 then
            v0.UpdateToCache(v56, v57, v59);
            return;
        else
            v0.ShowLoading(v56, v57);
            return;
        end;
    end;
    local v61 = v0.FetchCacheUntilSuccess(v56, v57);
    if v61 then
        v0.UpdateToCache(v56, v57, v61);
    else
        v0.ShowLoading(v56, v57);
    end;
    task.spawn(function() --[[ Line: 260 ]]
        -- upvalues: l_v55_0 (copy), v55 (ref), v0 (ref), v56 (copy), v57 (copy)
        while true do
            if wait(4) then
                if l_v55_0 ~= v55 then
                    return;
                else
                    local v62 = v0.FetchCacheUntilSuccess(v56, v57);
                    if v62 then
                        v0.UpdateToCache(v56, v57, v62);
                    else
                        v0.ShowLoading(v56, v57);
                    end;
                end;
            else
                return;
            end;
        end;
    end);
end;
v0.Hide = function() --[[ Line: 273 ]] --[[ Name: Hide ]]
    -- upvalues: v4 (ref), v11 (ref)
    if not v4 then
        return;
    else
        v4:Destroy();
        v4 = nil;
        if v11 ~= nil then
            v11:Cancel();
            v11 = nil;
        end;
        local v63 = require(game.ReplicatedStorage.CameraTools);
        v63.EnablePlayerMovement();
        v63.DisableBlur("LeaderboardsGui");
        local v64 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v64.UseGamepadUI() then
            v64.EnableYMenuSelect();
            v64.DisableCursor();
        end;
        game:GetService("ContextActionService"):UnbindAction("LeaderboardsGuiGamepadClose");
        return;
    end;
end;
v0.Toggle = function() --[[ Line: 301 ]] --[[ Name: Toggle ]]
    -- upvalues: v4 (ref), v0 (copy)
    if v4 then
        v0.Toggle();
        return;
    else
        v0.Show();
        return;
    end;
end;
v0.FetchMasterCache = function() --[[ Line: 311 ]] --[[ Name: FetchMasterCache ]]
    -- upvalues: v2 (copy)
    return v2.ClientCall("FetchLeaderboardCache");
end;
v0.ShowLeaderboard = function(_) --[[ Line: 316 ]] --[[ Name: ShowLeaderboard ]]

end;
v0.FetchCacheUntilSuccess = function(v66, v67) --[[ Line: 323 ]] --[[ Name: FetchCacheUntilSuccess ]]
    -- upvalues: v9 (ref), v2 (copy), v4 (ref), v0 (copy), v6 (ref)
    local v68 = v67 .. v66;
    local function v71() --[[ Line: 331 ]]
        -- upvalues: v9 (ref), v2 (ref), v68 (copy), v4 (ref), v0 (ref), v66 (copy), v67 (copy)
        local l_v9_0 = v9;
        v2.ClientCall("FetchLeaderboardCache", v68);
        local v70 = 100;
        while v9 == l_v9_0 do
            wait();
            if v4 == nil then
                return;
            else
                v70 = v70 - 1;
                if v70 <= 0 then
                    break;
                end;
            end;
        end;
        if v9 == l_v9_0 then
            return v0.FetchCacheUntilSuccess(v66, v67);
        else
            return;
        end;
    end;
    task.spawn(v71);
    if v6[v68] then
        return v6[v68];
    else
        return nil;
    end;
end;
v0.UpdateLocalInfo = function(v72, v73) --[[ Line: 360 ]] --[[ Name: UpdateLocalInfo ]]
    -- upvalues: v4 (ref), v1 (ref), v11 (ref), v0 (copy)
    if not v4 then
        return;
    else
        local v74 = v1.BoardDefs[v72];
        local v75 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
        v4:FindFirstChild("TextLblLBTitle", true).Text = v73 .. " " .. v74.Title;
        v4:FindFirstChild("EntriesScrollingFrame", true).CanvasPosition = Vector2.new(0, 0);
        local l_v4_FirstChild_1 = v4:FindFirstChild("FramePrize", true);
        local v77 = nil;
        if v74.Rewards and v74.Rewards[v73] then
            local v78 = v74.Rewards[v73];
            if v78.Ranks == 1 then
                l_v4_FirstChild_1.TextTop100Prize.Text = "#1 Prize";
            else
                l_v4_FirstChild_1.TextTop100Prize.Text = "Top " .. v78.Ranks .. " Prize";
            end;
            local v79 = v78.Top100Tickets or 0;
            if v79 <= 0 then
                if v78.Top100TicketVoucher then
                    l_v4_FirstChild_1.TextTicketPrize.Text = "<font size=\"18\">Top 100 Prize:</font>\n<b>Ticket Voucher</b>";
                    l_v4_FirstChild_1.TextTicketPrize.Visible = true;
                else
                    l_v4_FirstChild_1.TextTicketPrize.Visible = false;
                end;
            else
                l_v4_FirstChild_1.TextTicketPrize.Text = "<font size=\"18\">Top 100 Prize:</font>\n<b>" .. tostring(v79) .. " Tickets</b>";
                l_v4_FirstChild_1.TextTicketPrize.Visible = true;
            end;
            v77 = v78.Item;
            if v77.Category == "Sticker" and type(v77.Type) == "table" then
                local v80 = nil;
                local v81 = require(game.ReplicatedStorage.Stickers);
                for _, v83 in ipairs(v77.Type) do
                    if v81.GetPlayerStickerTypeSpread(v75, v83) ~= 0 then
                        v80 = v83;
                        break;
                    end;
                end;
                if v80 == nil then
                    v77 = nil;
                else
                    local v84 = {};
                    for v85, v86 in pairs(v77) do
                        v84[v85] = v86;
                    end;
                    v84.Type = v80;
                    v77 = v84;
                end;
            end;
        end;
        if v77 then
            local v87 = require(game.ReplicatedStorage.ItemPackages);
            local v88 = v87.Title(v77, true);
            l_v4_FirstChild_1.ImagePrize.Image = v87.Icon(v77);
            l_v4_FirstChild_1.TextPrizeName.Text = v88;
            l_v4_FirstChild_1.Visible = true;
            if v11 == nil then
                local l_ImagePrize_0 = l_v4_FirstChild_1.ImagePrize;
                l_ImagePrize_0.Rotation = -7;
                v11 = game:GetService("TweenService"):Create(l_ImagePrize_0, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Rotation = 4
                });
                v11:Play();
            end;
        else
            l_v4_FirstChild_1.Visible = false;
            if v11 then
                v11:Cancel();
                v11 = nil;
            end;
        end;
        v4:FindFirstChild("TextYourScore", true).Text = "";
        v0.SetLastUpdatedTime(nil);
        v0.SetResetTimer(nil, v73);
        return;
    end;
end;
v0.ShowLoading = function(v90, _) --[[ Line: 502 ]] --[[ Name: ShowLoading ]]
    -- upvalues: v4 (ref), v1 (ref)
    if not v4 then
        return;
    else
        local _ = v1.BoardDefs[v90];
        local l_v4_FirstChild_2 = v4:FindFirstChild("EntriesScrollingFrame", true);
        for v94 = 1, 100 do
            local l_l_v4_FirstChild_2_FirstChild_0 = l_v4_FirstChild_2:FindFirstChild("Entry" .. v94);
            l_l_v4_FirstChild_2_FirstChild_0.PlayerName.Text = v94 .. ": ";
            l_l_v4_FirstChild_2_FirstChild_0.PlayerScore.Text = "Loading...";
        end;
        return;
    end;
end;
local v96 = 0;
v0.SetResetTimer = function(v97, v98) --[[ Line: 523 ]] --[[ Name: SetResetTimer ]]
    -- upvalues: v10 (ref), v96 (ref), v4 (ref)
    if v10 == v97 then
        return;
    else
        v10 = v97;
        v96 = v96 + 1;
        local l_v96_0 = v96;
        local l_v4_FirstChild_3 = v4:FindFirstChild("TextResetsInPrefix", true);
        local l_v4_FirstChild_4 = v4:FindFirstChild("TextResetsIn", true);
        if v98 == "All-Time" then
            l_v4_FirstChild_3.Visible = false;
            l_v4_FirstChild_4.Visible = false;
            return;
        else
            l_v4_FirstChild_3.Visible = true;
            l_v4_FirstChild_4.Visible = true;
            if v97 == nil then
                l_v4_FirstChild_4.Text = "";
                return;
            else
                local v102 = require(game.ReplicatedStorage.OsTime);
                if v97 - v102() <= 0 then
                    l_v4_FirstChild_4.Text = "";
                    return;
                else
                    local function _() --[[ Line: 564 ]] --[[ Name: updateTimeTxt ]]
                        -- upvalues: v102 (copy), v97 (copy), l_v4_FirstChild_4 (copy)
                        local v103 = v102();
                        local v104 = v97 - v103;
                        if v104 <= 0 then
                            l_v4_FirstChild_4.Text = "";
                            return false;
                        else
                            l_v4_FirstChild_4.Text = require(game.ReplicatedStorage.TimeString)(v104, false);
                            return true;
                        end;
                    end;
                    local v106 = v97 - v102();
                    if v106 <= 0 then
                        l_v4_FirstChild_4.Text = "";
                    else
                        l_v4_FirstChild_4.Text = require(game.ReplicatedStorage.TimeString)(v106, false);
                    end;
                    task.spawn(function() --[[ Line: 582 ]]
                        -- upvalues: v4 (ref), l_v96_0 (copy), v96 (ref), v102 (copy), v97 (copy), l_v4_FirstChild_4 (copy)
                        while true do
                            if wait(1) then
                                if v4 == nil then
                                    return;
                                elseif l_v96_0 ~= v96 then
                                    return;
                                else
                                    local v107 = v102();
                                    local v108 = v97 - v107;
                                    local v109;
                                    if v108 <= 0 then
                                        l_v4_FirstChild_4.Text = "";
                                        v109 = false;
                                    else
                                        l_v4_FirstChild_4.Text = require(game.ReplicatedStorage.TimeString)(v108, false);
                                        v109 = true;
                                    end;
                                    if not v109 then
                                        return;
                                    end;
                                end;
                            else
                                return;
                            end;
                        end;
                    end);
                    return;
                end;
            end;
        end;
    end;
end;
local v110 = 0;
v0.SetLastUpdatedTime = function(v111) --[[ Line: 609 ]] --[[ Name: SetLastUpdatedTime ]]
    -- upvalues: v110 (ref), v4 (ref)
    if v111 == v110 then
        return;
    else
        v110 = v111;
        local l_v4_FirstChild_5 = v4:FindFirstChild("TextLastUpdated", true);
        if v111 == nil then
            l_v4_FirstChild_5.Text = "";
            return;
        else
            local v113 = require(game.ReplicatedStorage.OsTime);
            local function _() --[[ Line: 628 ]] --[[ Name: updateTimeTxt ]]
                -- upvalues: v110 (ref), l_v4_FirstChild_5 (copy), v113 (copy)
                if v110 == nil then
                    l_v4_FirstChild_5.Text = "";
                    return false;
                else
                    local v114 = v113() - v110;
                    if v114 <= 0 then
                        l_v4_FirstChild_5.Text = "";
                        return false;
                    elseif v114 > 86400 then
                        l_v4_FirstChild_5.Text = "";
                        return true;
                    else
                        l_v4_FirstChild_5.Text = require(game.ReplicatedStorage.TimeString)(v114, true) .. " Ago";
                        return true;
                    end;
                end;
            end;
            if v110 == nil then
                l_v4_FirstChild_5.Text = "";
            else
                local v116 = v113() - v110;
                if v116 <= 0 then
                    l_v4_FirstChild_5.Text = "";
                elseif v116 > 86400 then
                    l_v4_FirstChild_5.Text = "";
                else
                    l_v4_FirstChild_5.Text = require(game.ReplicatedStorage.TimeString)(v116, true) .. " Ago";
                end;
            end;
            task.spawn(function() --[[ Line: 659 ]]
                -- upvalues: v4 (ref), v111 (copy), v111 (copy), v110 (ref), l_v4_FirstChild_5 (copy), v113 (copy)
                while true do
                    if wait(1) then
                        if v4 == nil then
                            return;
                        elseif v111 ~= v111 then
                            return;
                        else
                            local v117;
                            if v110 == nil then
                                l_v4_FirstChild_5.Text = "";
                                v117 = false;
                            else
                                local v118 = v113() - v110;
                                if v118 <= 0 then
                                    l_v4_FirstChild_5.Text = "";
                                    v117 = false;
                                elseif v118 > 86400 then
                                    l_v4_FirstChild_5.Text = "";
                                    v117 = true;
                                else
                                    l_v4_FirstChild_5.Text = require(game.ReplicatedStorage.TimeString)(v118, true) .. " Ago";
                                    v117 = true;
                                end;
                            end;
                            if not v117 then
                                return;
                            end;
                        end;
                    else
                        return;
                    end;
                end;
            end);
            return;
        end;
    end;
end;
v0.UpdateToCache = function(v119, v120, v121) --[[ Line: 685 ]] --[[ Name: UpdateToCache ]]
    -- upvalues: v4 (ref), v0 (copy), v1 (ref)
    if not v4 then
        return;
    else
        if v120 ~= "All-Time" then
            local l_ResetTime_0 = v121.ResetTime;
            v0.SetResetTimer(l_ResetTime_0, v120);
        end;
        v0.SetLastUpdatedTime(v121.Time);
        local l_EpochInterval_0 = v121.EpochInterval;
        local v124 = v1.BoardDefs[v119];
        if not v124 then
            warn("NO leaderboard named", v119);
        end;
        local v125 = nil;
        v125 = if v124.ScoreToDisplayedValue then v124.ScoreToDisplayedValue else require(game.ReplicatedStorage.NumberCommas);
        local v126 = v121.Leaders or {};
        local l_v4_FirstChild_6 = v4:FindFirstChild("EntriesScrollingFrame", true);
        for v128, v129 in ipairs(v126) do
            local l_l_v4_FirstChild_6_FirstChild_0 = l_v4_FirstChild_6:FindFirstChild("Entry" .. v128);
            l_l_v4_FirstChild_6_FirstChild_0.PlayerName.Text = v128 .. ": " .. v129.Name;
            local l_Score_0 = v129.Score;
            l_l_v4_FirstChild_6_FirstChild_0.PlayerScore.Text = v125(l_Score_0);
        end;
        local v132 = #v126;
        while v132 < 100 do
            v132 = v132 + 1;
            local l_l_v4_FirstChild_6_FirstChild_1 = l_v4_FirstChild_6:FindFirstChild("Entry" .. v132);
            l_l_v4_FirstChild_6_FirstChild_1.PlayerName.Text = v132 .. ": ";
            l_l_v4_FirstChild_6_FirstChild_1.PlayerScore.Text = "";
        end;
        local v134 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
        local v135 = v0.PlayerStatsToScore(v134, v124.Calculation, v120, l_EpochInterval_0) or 0;
        v4:FindFirstChild("TextYourScore", true).Text = v125(v135);
        return;
    end;
end;
local v136 = {
    ["All-Time"] = nil, 
    Hourly = "Hour", 
    Daily = "Day", 
    Weekly = "Week", 
    Monthly = "Month"
};
v0.PlayerStatsToScore = function(v137, v138, v139, v140) --[[ Line: 790 ]] --[[ Name: PlayerStatsToScore ]]
    -- upvalues: v136 (copy)
    if not v137 then
        return nil;
    else
        local v141, v142 = v138(v137, v136[v139], v140);
        if not v141 then
            return nil;
        else
            if not v142 and v139 ~= "All-Time" then
                local v143 = v136[v139];
                local v144, v145 = require(game.ReplicatedStorage.ClientStatCache).GetIntervalBackup(v143);
                if not v144 then
                    return nil;
                elseif v145 ~= v140 then
                    warn("Client backup epoch interval is misaligned from leaderboard");
                    return nil;
                else
                    v141 = v141 - (v138(v144) or 0);
                end;
            end;
            v141 = math.floor(v141 + 0.5);
            if v141 < 1 then
                return nil;
            else
                return v141;
            end;
        end;
    end;
end;
return v0;