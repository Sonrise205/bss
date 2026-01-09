local v0 = {};
local v1 = nil;
local v2 = nil;
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
v0.Init = function() --[[ Line: 11 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v2 (ref), v3 (ref)
    if v1 then
        return;
    else
        local v7 = require(game.ReplicatedStorage.ScreenInfo);
        local _ = v7.GetScreenGui();
        v1 = script.ChooseAMythicBox;
        v1.Visible = true;
        v7.ResizeGui(v1);
        v1.Visible = false;
        local l_TypesOfRarity_0 = require(game.ReplicatedStorage.BeeTypes):GetTypesOfRarity("Mythic");
        local v10 = require(game.ReplicatedStorage.Gui.BeeFaceGui);
        for _, v12 in ipairs(l_TypesOfRarity_0) do
            local v13 = v10.GetFace(v12, 64, true);
            v13.Name = v12 .. "Button";
            v13.MouseButton1Click:connect(function() --[[ Line: 34 ]]
                -- upvalues: v2 (ref), v3 (ref), v12 (copy)
                if not v2 then
                    return;
                else
                    v3 = v12;
                    v2 = nil;
                    return;
                end;
            end);
            v13.Parent = v1.BeeFrame;
        end;
        return;
    end;
end;
v0.Open = function() --[[ Line: 83 ]] --[[ Name: Open ]]
    -- upvalues: v0 (copy), v1 (ref), v2 (ref), v4 (ref), v5 (ref), v6 (ref), v3 (ref)
    v0.Init();
    if v1.Visible then
        return;
    else
        v2 = true;
        v1.Parent = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
        v1.Visible = true;
        local v14 = require(game.ReplicatedStorage.CameraTools);
        v14.DisablePlayerMovement();
        v14.EnableBlur("ChooseAMythic", function() --[[ Line: 108 ]]

        end);
        local v15 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        v15.DisableYMenuSelect();
        if v15.UseGamepadUI() then
            local l_GamepadService_0 = game.GamepadService;
            v4 = l_GamepadService_0.GamepadCursorEnabled;
            if v4 then
                l_GamepadService_0:DisableGamepadCursor();
            end;
            local l_GuiService_0 = game:GetService("GuiService");
            v5 = l_GuiService_0.GuiNavigationEnabled;
            v6 = l_GuiService_0.SelectedObject;
            l_GuiService_0.GuiNavigationEnabled = true;
            l_GuiService_0:AddSelectionParent("ChooseAMythicBox", v1);
            v1.SelectionGroup = true;
            l_GuiService_0:Select(v1);
        end;
        local v18 = nil;
        while v18 == nil do
            while v3 == nil do
                wait();
            end;
            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Hatch A " .. v3 .. " Bee?") then
                v18 = v3;
                break;
            else
                v2 = true;
                v3 = nil;
            end;
        end;
        v0.Close();
        return v18;
    end;
end;
v0.Close = function() --[[ Line: 162 ]] --[[ Name: Close ]]
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref)
    if not v1 then
        return;
    elseif not v1.Visible then
        return;
    else
        v1.Visible = false;
        v1.Parent = script;
        v2 = nil;
        v3 = nil;
        local v19 = require(game.ReplicatedStorage.CameraTools);
        v19.EnablePlayerMovement();
        v19.DisableBlur("ChooseAMythic");
        if game:GetService("UserInputService").GamepadEnabled then
            if v4 then
                game.GamepadService:EnableGamepadCursor(nil);
            end;
            local _ = game:GetService("ContextActionService");
            local l_GuiService_1 = game:GetService("GuiService");
            l_GuiService_1:RemoveSelectionGroup("ChooseAMythicBox");
            l_GuiService_1.GuiNavigationEnabled = v5;
            if v5 then
                l_GuiService_1.SelectedObject = v6;
            else
                l_GuiService_1.SelectedObject = nil;
            end;
        end;
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        return;
    end;
end;
return v0;