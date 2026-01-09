local v0 = {};
local v1 = nil;
local v2 = nil;
v0.InitFirst = function() --[[ Line: 11 ]] --[[ Name: InitFirst ]]
    -- upvalues: v0 (copy)
    v0._DisableCoreGuis();
    require(game.ReplicatedFirst.LoadingGui).Show();
end;
v0.Init = function() --[[ Line: 24 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    local l_PlayerGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    local l_ScreenGui_0 = l_PlayerGui_0:FindFirstChild("ScreenGui");
    while l_ScreenGui_0 == nil do
        wait();
        l_ScreenGui_0 = l_PlayerGui_0:FindFirstChild("ScreenGui");
    end;
    v0._CreateMenus();
    require(game.ReplicatedStorage.ChatTools).InitChat();
    task.spawn(function() --[[ Line: 62 ]]
        -- upvalues: l_PlayerGui_0 (copy)
        wait(2);
        local l_TouchGui_0 = l_PlayerGui_0:FindFirstChild("TouchGui");
        if l_TouchGui_0 then
            l_TouchGui_0.DisplayOrder = 7;
            local l_TouchControlFrame_0 = l_TouchGui_0:FindFirstChild("TouchControlFrame");
            if l_TouchControlFrame_0 then
                local l_l_TouchControlFrame_0_Children_0 = l_TouchControlFrame_0:GetChildren();
                for _, v9 in ipairs(l_l_TouchControlFrame_0_Children_0) do
                    if v9:IsA("ImageButton") then
                        v9.ImageTransparency = 0.5;
                    end;
                end;
            end;
        end;
    end);
end;
v0.EndLoadingSequence = function() --[[ Line: 90 ]] --[[ Name: EndLoadingSequence ]]
    -- upvalues: v1 (ref)
    require(game.ReplicatedFirst.LoadingGui).Hide();
    task.spawn(function() --[[ Line: 99 ]]
        require(game.ReplicatedStorage.MusicPlayer).UpdateLoop();
    end);
    spawn(function() --[[ Line: 108 ]]
        local v10 = require(game.ReplicatedStorage.ParticleTools);
        local v11 = require(game.ReplicatedStorage.Gui.BadgeMenu);
        local v12 = require(game.ReplicatedStorage.Gui.QuestMenu);
        local v13 = 0;
        while wait(0.03333333333333333) do
            v10.Update();
            if v13 % 6 == 0 then
                v11.CheckUpdates();
            end;
            if v13 % 15 == 0 then
                v12.AlertCompletions();
            end;
            v13 = v13 + 1;
        end;
    end);
    v1 = true;
end;
v0.PreloadAssets = function() --[[ Line: 142 ]] --[[ Name: PreloadAssets ]]
    task.spawn(function() --[[ Line: 144 ]]
        game:GetService("ContentProvider"):PreloadAsync({
            game.ReplicatedStorage.Gui, 
            game.ReplicatedStorage.EggTypes, 
            game.ReplicatedStorage.BeeTypes, 
            game.ReplicatedStorage.RobuxDeals, 
            game.ReplicatedStorage.Collectibles, 
            game.ReplicatedStorage.Gui.MemoryMatch, 
            game.ReplicatedStorage.Badges, 
            game.StarterGui.ScreenGui.Shop, 
            game.StarterGui.ScreenGui.XmasTree
        });
    end);
end;
v0.InitUpdateLoops = function() --[[ Line: 165 ]] --[[ Name: InitUpdateLoops ]]
    task.spawn(function() --[[ Line: 171 ]]
        local v14 = require(game.ReplicatedStorage.ParticleTools);
        local v15 = require(game.ReplicatedStorage.Gui.BadgeMenu);
        local v16 = require(game.ReplicatedStorage.Gui.QuestMenu);
        local v17 = 0;
        while wait(0.03333333333333333) do
            v14.Update();
            if v17 % 6 == 0 then
                v15.CheckUpdates();
            end;
            if v17 % 15 == 0 then
                v16.AlertCompletions();
            end;
            v17 = v17 + 1;
        end;
    end);
    task.spawn(function() --[[ Line: 197 ]]
        wait(2);
        local l_TouchGui_1 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("TouchGui");
        if l_TouchGui_1 then
            l_TouchGui_1.DisplayOrder = 7;
            local l_TouchControlFrame_1 = l_TouchGui_1:FindFirstChild("TouchControlFrame");
            if l_TouchControlFrame_1 then
                local l_l_TouchControlFrame_1_Children_0 = l_TouchControlFrame_1:GetChildren();
                for _, v22 in ipairs(l_l_TouchControlFrame_1_Children_0) do
                    if v22:IsA("ImageButton") then
                        v22.ImageTransparency = 0.5;
                    end;
                end;
            end;
        end;
    end);
end;
v0._CreateMenus = function() --[[ Line: 221 ]] --[[ Name: _CreateMenus ]]
    -- upvalues: v2 (ref)
    local v23 = require(game.ReplicatedStorage.Menus);
    local v24 = require(game.ReplicatedStorage.Gui.EggMenu);
    local v25 = require(game.ReplicatedStorage.Gui.BeeMenu);
    local v26 = require(game.ReplicatedStorage.Gui.QuestMenu);
    local v27 = require(game.ReplicatedStorage.Gui.BadgeMenu);
    local v28 = require(game.ReplicatedStorage.Gui.ShopMenu);
    local v29 = require(game.ReplicatedStorage.Gui.SystemMenu);
    local v30 = require(game.ReplicatedStorage.ClientStatCache);
    local _ = require(game.ReplicatedStorage.Gui.BeePopUp);
    local l_PlayerGui_1 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    local l_ScreenGui_1 = l_PlayerGui_1:WaitForChild("ScreenGui");
    l_PlayerGui_1:SetTopbarTransparency(1);
    local v34 = nil;
    while v34 == nil do
        v34 = v30:Get();
    end;
    local v35 = v23.Make("Menus", Color3.fromRGB(0, 0, 0));
    v2 = v35;
    v35.MakeContentInvisible();
    local v36 = v24.Create();
    v35.AddChild(v36);
    v35.AddChild(v26.Create());
    v35.AddChild(v25.Create());
    local v37 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Create();
    v36.AddChild(v37);
    local v38 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndex).Create();
    v37.AddChild(v38);
    v35.AddChild(v27.Create());
    v35.AddChild(v29.Create());
    v35.AddChild(v28.Create());
    local v39 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager);
    local v40 = v39.new("Beequip Case", "Case");
    v36.AddChild(v40:CreateMenu());
    local v41 = v39.new("Beequip Storage", "Storage");
    local l_v41_Menu_0 = v41:CreateMenu(false);
    v35.AddChild(l_v41_Menu_0);
    local v43 = v39.new("Permanent Beequips", "Permanents");
    v43:CreateMenu();
    local v44 = v39.new("Beequip Inbox", "Inbox");
    v44:CreateMenu();
    v41:AddChild(v43);
    v41:AddChild(v44);
    v35.Construct();
    v30.DoPostRefreshCalls();
    require(game.ReplicatedStorage.MenuTools).RegisterRoot(v35);
    local v45 = require(game.ReplicatedStorage.Gui.GamepadUtil);
    v45.Init();
    for _, v47 in ipairs(v35.Children) do
        if v47.HasTab then
            v47.Tab.Name = v47.Name .. " Tab";
            v45.AddYMenuSelectable(v47.Tab, v47.Name == "Eggs");
        end;
    end;
    local v48, v49 = require(game.ReplicatedStorage.ScreenInfo).GetTileSize();
    v35.Frame.Parent = l_ScreenGui_1;
    v35.Frame.Position = UDim2.new(0, 0, 0, 32 * v49);
    if game.ReplicatedFirst.IsBeesmas.Value then
        local v50 = v23.Make("RightMenus", Color3.fromRGB(0, 0, 0));
        v50.TabsRightToLeft = true;
        v50.MenuSize = UDim2.new(0, v48 * 4, 0, v48 * 5.5);
        v50.MakeContentInvisible();
        local v51 = require(game.ReplicatedStorage.Gui.BeesmasShopMenu);
        v50.AddChild(v51.Create());
        v50.Construct();
        v50.Frame.Parent = l_ScreenGui_1;
        v50.Frame.Position = UDim2.new(1, 0, 0.5, -320 * v49);
    end;
    v35.UpdateAlerts();
    require(game.ReplicatedStorage.Gui.MouseoverBox).Init();
    require(game.ReplicatedStorage.Gui.PlayerActivesGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.TileDisplay).Init(l_ScreenGui_1);
    local v52 = require(game.ReplicatedStorage.Gui.Tutorial);
    v52.Init(l_ScreenGui_1);
    v45.AddYMenuSelectable(v52.OpenButton, true);
    require(game.ReplicatedStorage.Gui.QuestionBox).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.MessagePromptBox).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.QuantityBox).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.ServerMessageBox).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.ErrorMessageBox).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.BeeInspector).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.PopupStack).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.RewardsPopUp).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.BlenderGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.BoostMarketGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.MinigameGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.WindShrineGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.StickBugChallengeGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.RoboBearGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.RoboPartyGui).Init(l_ScreenGui_1);
    require(game.ReplicatedStorage.Gui.ScreenParticles).Init();
    require(game.ReplicatedStorage.Gui.TradeGui).Init(l_ScreenGui_1);
    if game.ReplicatedFirst.IsBeesmas.Value then
        require(game.ReplicatedStorage.Gui.BeesmasShopMenu).CreateTab();
    end;
    v45.InitYMenuSelect();
    local v53 = {
        "EggHuntLayer", 
        "Menus", 
        "BackpackGui", 
        "MeterHUD", 
        "UnderPopUpFrame", 
        "ActivateButton", 
        "PromoPopUp", 
        "TutorialButton", 
        "Alerts", 
        "PlayerActivesGui", 
        "RoboPartyInfo", 
        "ChallengeInfo", 
        "Shop", 
        "XmasTree", 
        "NPC", 
        "PopupStack", 
        "ServerMessage", 
        "MessageBox", 
        "BeeStats", 
        "RewardsPopUp", 
        "BlurShade", 
        "MiscPopUpFrame", 
        "Blender", 
        "RoboBearPrompt", 
        "Tutorial", 
        "BeePopUp", 
        "MinigameLayer", 
        "TradeLayer", 
        "MouseoverBox", 
        "MessagePromptBox", 
        "QuantityBox", 
        "QuestionBox", 
        "ErrorMessage", 
        "CursorLayer"
    };
    local v54 = {};
    for _, v56 in ipairs(v53) do
        local v57 = l_ScreenGui_1:WaitForChild(v56);
        v57.Parent = nil;
        table.insert(v54, v57);
    end;
    l_ScreenGui_1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local v58 = 1;
    for _, v60 in ipairs(v54) do
        v60.ZIndex = v58;
        v58 = v58 + 1;
        v60.Parent = l_ScreenGui_1;
    end;
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        require(game.ReplicatedStorage.Gui.RetroChallengeGui).Init();
    end;
end;
v0._DisableCoreGuis = function() --[[ Line: 566 ]] --[[ Name: _DisableCoreGuis ]]
    local l_StarterGui_0 = game:GetService("StarterGui");
    l_StarterGui_0.ResetPlayerGuiOnSpawn = false;
    l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
    l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
    l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false);
end;
v0.InitListeners = function() --[[ Line: 578 ]] --[[ Name: InitListeners ]]

end;
return v0;