local l_StarterGui_0 = game:GetService("StarterGui");
l_StarterGui_0.ResetPlayerGuiOnSpawn = false;
l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
local l_PlayerGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local l_ScreenGui_0 = l_PlayerGui_0:FindFirstChild("ScreenGui");
while l_ScreenGui_0 == nil do
    wait();
    l_ScreenGui_0 = l_PlayerGui_0:FindFirstChild("ScreenGui");
end;
local v3 = false;
local v4 = require(game.ReplicatedFirst.LoadingGui);
v4.Show();
local v5 = require(game.ReplicatedStorage.Menus);
local v6 = require(game.ReplicatedStorage.Gui.EggMenu);
local v7 = require(game.ReplicatedStorage.Gui.BeeMenu);
local v8 = require(game.ReplicatedStorage.Gui.QuestMenu);
local v9 = require(game.ReplicatedStorage.Gui.BadgeMenu);
local v10 = require(game.ReplicatedStorage.Gui.ShopMenu);
local v11 = require(game.ReplicatedStorage.Gui.SystemMenu);
local v12 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.Gui.BeePopUp);
local l_PlayerGui_1 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local l_ScreenGui_1 = l_PlayerGui_1:WaitForChild("ScreenGui");
l_PlayerGui_1:SetTopbarTransparency(1);
local v16 = nil;
while v16 == nil do
    v16 = v12:Get();
end;
local v17 = v5.Make("Menus", Color3.fromRGB(0, 0, 0));
v17.MakeContentInvisible();
local v18 = v6.Create();
v17.AddChild(v18);
v17.AddChild(v8.Create());
v17.AddChild(v7.Create());
local v19 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Create();
v18.AddChild(v19);
local v20 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndex).Create();
v19.AddChild(v20);
v17.AddChild(v9.Create());
v17.AddChild(v11.Create());
v17.AddChild(v10.Create());
local v21 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager);
local v22 = v21.new("Beequip Case", "Case");
v18.AddChild(v22:CreateMenu());
local v23 = v21.new("Beequip Storage", "Storage");
local l_v23_Menu_0 = v23:CreateMenu(false);
v17.AddChild(l_v23_Menu_0);
local v25 = v21.new("Permanent Beequips", "Permanents");
v25:CreateMenu();
local v26 = v21.new("Beequip Inbox", "Inbox");
v26:CreateMenu();
v23:AddChild(v25);
v23:AddChild(v26);
v17.Construct();
v12.DoPostRefreshCalls();
require(game.ReplicatedStorage.MenuTools).RegisterRoot(v17);
local v27 = require(game.ReplicatedStorage.Gui.GamepadUtil);
v27.Init();
for _, v29 in ipairs(v17.Children) do
    if v29.HasTab then
        v29.Tab.Name = v29.Name .. " Tab";
        v27.AddYMenuSelectable(v29.Tab, v29.Name == "Eggs");
    end;
end;
local v30, v31 = require(game.ReplicatedStorage.ScreenInfo).GetTileSize();
v17.Frame.Parent = l_ScreenGui_1;
v17.Frame.Position = UDim2.new(0, 0, 0, 32 * v31);
if game.ReplicatedFirst.IsBeesmas.Value then
    local v32 = v5.Make("RightMenus", Color3.fromRGB(0, 0, 0));
    v32.TabsRightToLeft = true;
    v32.MenuSize = UDim2.new(0, v30 * 4, 0, v30 * 5.5);
    v32.MakeContentInvisible();
    local v33 = require(game.ReplicatedStorage.Gui.BeesmasShopMenu);
    v32.AddChild(v33.Create());
    v32.Construct();
    v32.Frame.Parent = l_ScreenGui_1;
    v32.Frame.Position = UDim2.new(1, 0, 0.5, -320 * v31);
end;
v17.UpdateAlerts();
require(game.ReplicatedStorage.Gui.MouseoverBox).Init();
require(game.ReplicatedStorage.Gui.PlayerActivesGui).Init(l_ScreenGui_1);
require(game.ReplicatedStorage.Gui.TileDisplay).Init(l_ScreenGui_1);
local v34 = require(game.ReplicatedStorage.Gui.Tutorial);
v34.Init(l_ScreenGui_1);
v27.AddYMenuSelectable(v34.OpenButton, true);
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
v27.InitYMenuSelect();
local v35 = {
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
    "LoadingMessage", 
    "CursorLayer"
};
local v36 = {};
for _, v38 in ipairs(v35) do
    local v39 = l_ScreenGui_1:WaitForChild(v38);
    v39.Parent = nil;
    table.insert(v36, v39);
end;
l_ScreenGui_1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
local v40 = 1;
for _, v42 in ipairs(v36) do
    v42.ZIndex = v40;
    v40 = v40 + 1;
    v42.Parent = l_ScreenGui_1;
end;
local v43 = require(game.ReplicatedFirst.PlaceInfo);
if v43.PlaceType == "Classic Minigame" then
    require(game.ReplicatedStorage.Gui.RetroChallengeGui).Init();
end;
require(game.ReplicatedStorage.Stickers.StickerPrinters).InitListeners();
wait(2);
v4.Hide();
v3 = true;
spawn(function() --[[ Line: 545 ]]
    -- upvalues: v43 (copy)
    require(game.ReplicatedStorage.ChatTools).InitChat();
    if not v43.IsHiveHub then
        require(game.ReplicatedStorage.DigitalBeeQuests).LoadPlayer();
    end;
end);
spawn(function() --[[ Line: 565 ]]
    local v44 = require(game.ReplicatedStorage.ParticleTools);
    local v45 = require(game.ReplicatedStorage.Gui.BadgeMenu);
    local v46 = require(game.ReplicatedStorage.Gui.QuestMenu);
    local v47 = 0;
    while wait(0.03333333333333333) do
        v44.Update();
        if v47 % 6 == 0 then
            v45.CheckUpdates();
        end;
        if v47 % 15 == 0 then
            v46.AlertCompletions();
        end;
        v47 = v47 + 1;
    end;
end);
task.spawn(function() --[[ Line: 594 ]]
    require(game.ReplicatedStorage.MusicPlayer).UpdateLoop();
end);
spawn(function() --[[ Line: 603 ]]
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
wait(2);
local l_TouchGui_0 = l_PlayerGui_1:FindFirstChild("TouchGui");
if l_TouchGui_0 then
    l_TouchGui_0.DisplayOrder = 7;
    local l_TouchControlFrame_0 = l_TouchGui_0:FindFirstChild("TouchControlFrame");
    if l_TouchControlFrame_0 then
        local l_l_TouchControlFrame_0_Children_0 = l_TouchControlFrame_0:GetChildren();
        for _, v52 in ipairs(l_l_TouchControlFrame_0_Children_0) do
            if v52:IsA("ImageButton") then
                v52.ImageTransparency = 0.5;
            end;
        end;
    end;
end;