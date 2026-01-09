local v0 = {};
local v1 = false;
local v2 = nil;
local v3 = nil;
v0.Init = function() --[[ Line: 17 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v2 (ref), v3 (ref)
    if v1 then
        return;
    else
        v1 = true;
        local l_ScreenGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
        v2 = l_ScreenGui_0:WaitForChild("MeterHUD");
        v3 = l_ScreenGui_0:WaitForChild("TutorialButton");
        return;
    end;
end;
v0.HideAll = function() --[[ Line: 39 ]] --[[ Name: HideAll ]]
    -- upvalues: v0 (copy), v2 (ref), v3 (ref)
    v0.Init();
    v2.Visible = false;
    v3.Visible = false;
    require(game.ReplicatedStorage.Activatables).HideButton();
    require(game.ReplicatedStorage.MenuTools).HideRoot();
    local v5 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v5 then
        v5:Hide();
    end;
    require(game.ReplicatedStorage.Gui.TileDisplay).Hide();
    require(game.ReplicatedStorage.Activatables).HideButton();
end;
v0.ShowAll = function() --[[ Line: 68 ]] --[[ Name: ShowAll ]]
    -- upvalues: v0 (copy), v2 (ref), v3 (ref)
    v0.Init();
    v2.Visible = true;
    v3.Visible = true;
    local v6 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v6 then
        v6:Reveal();
    end;
    require(game.ReplicatedStorage.MenuTools).ShowRoot();
    require(game.ReplicatedStorage.Activatables).ShowButton();
    require(game.ReplicatedStorage.Gui.TileDisplay).Show();
end;
return v0;