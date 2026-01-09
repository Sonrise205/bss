local v0 = {};
local v2 = {
    {
        Text = "Welcome to Bee Swarm Simulator! In this game, you collect pollen from flowers and make honey.", 
        Image = "rbxgameasset://Images/landscape", 
        Title = "Welcome!"
    }, 
    {
        Text = "But you don't do it alone... You are the leader of your own personal swarm of bees!", 
        Image = "rbxgameasset://Images/swarmexample"
    }, 
    {
        Text = "To hatch bees, walk up to an unclaimed honeycomb and press \"Claim Hive\".", 
        Image = "rbxgameasset://Images/claimhive", 
        Title = "Claiming Your Hive"
    }, 
    {
        Init = function() --[[ Line: 8 ]] --[[ Name: Init ]]
            if not require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                return nil;
            else
                return {
                    Text = "Select menus by pressing " .. string.sub(game:GetService("UserInputService"):GetStringForKeyCode(Enum.KeyCode.ButtonY), 7) .. " on the controller, then use the Virtual Cursor to navigate the menu.", 
                    Image = "rbxgameasset://Images/moveegg3", 
                    Title = "Hatching Eggs"
                };
            end;
        end
    }, 
    {
        Text = "Open the Egg menu, then click and drag an egg onto one of the glowing Hive Slots.", 
        Image = "rbxgameasset://Images/moveegg3"
    }, 
    {
        Text = "Your egg will hatch into a bee! That bee's face will appear on the chosen Hive Slot.", 
        Image = "rbxgameasset://Images/hatch1"
    }, 
    {
        Text = function() --[[ Line: 21 ]] --[[ Name: Text ]]
            if not require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                return "Once you have your bees, walk into a flower field. Press or hold the Right Trigger down to collect pollen.";
            else
                local l_UserInputService_0 = game:GetService("UserInputService");
                if not l_UserInputService_0.MouseEnabled and l_UserInputService_0.TouchEnabled then
                    return "Once you have your bees, walk into a flower field. Tap or hold the screen to collect pollen.";
                else
                    return "Once you have your bees, walk into a flower field. Click or hold the mouse button down to collect pollen.";
                end;
            end;
        end, 
        Image = "rbxgameasset://Images/collectingpollen", 
        Title = "Collecting Pollen"
    }, 
    {
        Text = "Your bees will automatically collect pollen from flowers nearby.", 
        Image = nil
    }, 
    {
        Text = "After a while, your bees will get tired and return to your hive to sleep. After they wake up, they'll come find you.", 
        Image = "rbxgameasset://Images/sleepbee", 
        Title = "Bee Sleep"
    }, 
    {
        Text = "As you collect pollen, the meter on your backpack will fill up.", 
        Image = "rbxgameasset://Images/meterfull", 
        Title = "Making Honey"
    }, 
    {
        Text = "When it's full, return to your hive and press \"Make Honey\". Your bees will begin converting pollen to honey.", 
        Image = "rbxgameasset://Images/makehoney", 
        Title = "Making Honey"
    }, 
    {
        Image = "rbxgameasset://Images/beehoneymaking"
    }, 
    {
        Text = "Use honey to buy a faster scooper, a bigger backpack, or more bee eggs!", 
        Image = "rbxgameasset://Images/shopexterior", 
        Title = "Making Honey"
    }, 
    {
        Image = "rbxgameasset://Images/shopinterior"
    }, 
    {
        Image = "rbxgameasset://Images/eggmachine"
    }, 
    {
        Text = "Be careful, Some flower fields have hostile bugs and monsters in them!", 
        Image = "rbxgameasset://Images/ladybugattack", 
        Title = "Bugs and Monsters"
    }, 
    {
        Text = "If they kill you, you lose all the pollen in your backpack.", 
        Image = nil, 
        Title = "Bugs and Monsters"
    }, 
    {
        Text = "You can't attack monsters yourself, but your bees will defend you!", 
        Image = "rbxgameasset://Images/rhinobattle", 
        Title = "Bugs and Monsters"
    }, 
    {
        Text = "Discover new types of bees by hatching eggs and transforming bees with Royal Jelly.", 
        Image = "rbxgameasset://Images/discoveringbees2", 
        Title = "Bee Types"
    }, 
    {
        Text = "There are many different types, all with different strengths and abilities!", 
        Image = "rbxgameasset://Images/manytypes", 
        Title = "Bee Types"
    }, 
    {
        Text = "Some boost the pollen you receive from flowers of a certain color.", 
        Image = "rbxgameasset://Images/boostability", 
        Title = "Bee Abilities"
    }, 
    {
        Text = "Some collect pollen from many flowers at once!", 
        Image = "rbxgameasset://Images/areaability", 
        Title = "Bee Abilities"
    }, 
    {
        Text = "Activate your bee's abilities by collecting the tokens they spawn.", 
        Image = "rbxgameasset://Images/activatingabilities", 
        Title = "Bee Abilities"
    }, 
    {
        Text = "Combo abilities to boost their power!", 
        Image = "rbxgameasset://Images/combos", 
        Title = "Bee Abilities"
    }, 
    {
        Text = "To see a bee's stats and abilities, click on its face in the Bee menu.", 
        Image = "rbxgameasset://Images/beemenu", 
        Title = "Bee Abilities"
    }, 
    {
        Image = "rbxgameasset://Images/beeinfobox"
    }, 
    {
        Text = "There are bears around the map who have quests for you to do.", 
        Image = "rbxgameasset://Images/bearexamples2", 
        Title = "Bears and Quests"
    }, 
    {
        Text = "You can tell they have something for you when you see a \"!\" symbol in front of them.", 
        Image = "rbxgameasset://Images/npcnotice", 
        Title = "Bears and Quests"
    }, 
    {
        Text = "To talk to a bear, walk onto the platform in front of them and press \"Talk to Bear\".", 
        Image = "rbxgameasset://Images/talkingtonpcs", 
        Title = "Bears and Quests"
    }, 
    {
        Text = "Quests they give you will be listed in the Quest menu.", 
        Image = "rbxgameasset://Images/questmenu", 
        Title = "Bears and Quests"
    }, 
    {
        Text = "There, you can see which tasks you have to complete, and how much progress you've made.", 
        Image = "rbxgameasset://Images/questprogress", 
        Title = "Bears and Quests"
    }, 
    {
        Text = "Completing quests is a great way to earn honey, eggs, and more!", 
        Image = nil, 
        Title = "Bears and Quests"
    }, 
    {
        Text = "As you hatch more eggs and discover more types of bees, you'll be able to do more things!", 
        Image = "rbxgameasset://Images/egggates", 
        Title = "Making Progress"
    }, 
    {
        Text = "Gates with numbers on them require you to hatch a certain number of eggs to pass.", 
        Image = nil, 
        Title = "Making Progress"
    }, 
    {
        Text = "Platforms with magnefying glass icons require you to discover a certain number of bee types to activate them.", 
        Image = "rbxgameasset://Images/discovertoys", 
        Title = "Making Progress"
    }, 
    {
        Text = "You can see how many bees you have and which types you've discovered in the Bee menu.", 
        Image = "rbxgameasset://Images/beecounts (1)", 
        Title = "Making Progress"
    }, 
    {
        Text = "Grow your hive to work your way to the very top of the mountain! Good luck!", 
        Image = "rbxgameasset://Images/thatsit", 
        Title = "That's it!"
    }
};
local l_TutorialImages_0 = script.TutorialImages;
local v4 = {
    "Text", 
    "Image", 
    "Title"
};
local v5 = {};
local v6 = {};
local function v15(v7) --[[ Line: 82 ]] --[[ Name: _pushFrame ]]
    -- upvalues: l_TutorialImages_0 (copy), v4 (copy), v5 (copy), v6 (copy)
    if v7.Init then
        local v8 = v7.Init();
        if not v8 then
            return;
        else
            for v9, _ in pairs(v7) do
                v7[v9] = nil;
            end;
            for v11, v12 in pairs(v8) do
                v7[v11] = v12;
            end;
        end;
    end;
    if v7.Image then
        v7.Image = l_TutorialImages_0:FindFirstChild(v7.Image).Decal.Texture;
    end;
    if type(v7.Text) == "function" then
        v7.Text = v7.Text();
    end;
    for _, v14 in ipairs(v4) do
        if not v7[v14] then
            v7[v14] = v5[v14];
        end;
        v5[v14] = v7[v14];
    end;
    table.insert(v6, v7);
end;
for _, v17 in ipairs(v2) do
    v15(v17);
end;
v2 = v6;
local v18 = nil;
local v19 = nil;
v0.Init = function(v20) --[[ Line: 129 ]] --[[ Name: Init ]]
    -- upvalues: v18 (ref), v19 (ref), v0 (copy), v2 (ref)
    v18 = v20:WaitForChild("Tutorial");
    local l_Box_0 = v18:WaitForChild("Box");
    local l_TextBox_0 = l_Box_0.TextBox;
    local l_Image_0 = l_Box_0.Image;
    local l_ForwardButton_0 = l_Box_0:WaitForChild("ForwardButton");
    local l_BackButton_0 = l_Box_0:WaitForChild("BackButton");
    local l_CloseButton_0 = l_Box_0:WaitForChild("CloseButton");
    local l_PageNumber_0 = l_Box_0:WaitForChild("PageNumber");
    local l_Title_0 = l_Box_0:WaitForChild("Title");
    local v29 = require(game.ReplicatedStorage.ScreenInfo);
    v29.ResizeGui(l_Box_0);
    local v30 = 1;
    v18.Visible = false;
    local function v32() --[[ Line: 152 ]] --[[ Name: close ]]
        -- upvalues: v18 (ref), v19 (ref)
        if not v18.Visible then
            return;
        else
            v18.Visible = false;
            require(game.ReplicatedStorage.CameraTools).EnablePlayerMovement();
            require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
            local l_ContextActionService_0 = game:GetService("ContextActionService");
            l_ContextActionService_0:UnbindAction("TutorialGamepadDForward");
            l_ContextActionService_0:UnbindAction("TutorialGamepadDBack");
            l_ContextActionService_0:UnbindAction("TutorialGamepadExit");
            if v19 then
                v19:Disconnect();
                v19 = nil;
            end;
            return;
        end;
    end;
    v0.Close = v32;
    local function v35(v33) --[[ Line: 186 ]] --[[ Name: setFrame ]]
        -- upvalues: v2 (ref), v30 (ref), l_PageNumber_0 (copy), l_TextBox_0 (copy), l_Title_0 (copy), l_Image_0 (copy), l_ForwardButton_0 (copy), l_BackButton_0 (copy)
        if v33 < 1 then
            v33 = 1;
        elseif #v2 < v33 then
            v33 = #v2;
        end;
        v30 = v33;
        l_PageNumber_0.Text = v33 .. "/" .. #v2;
        local v34 = v2[v33];
        l_TextBox_0.Text = v34.Text;
        l_Title_0.Text = "Tutorial: " .. v34.Title;
        if v34.Image then
            l_Image_0.Image = v34.Image;
        end;
        if #v2 <= v33 then
            l_ForwardButton_0.ImageLabel.ImageTransparency = 0.8;
        else
            l_ForwardButton_0.ImageLabel.ImageTransparency = 0.05;
        end;
        if v33 <= 1 then
            l_BackButton_0.ImageLabel.ImageTransparency = 0.8;
            return;
        else
            l_BackButton_0.ImageLabel.ImageTransparency = 0.05;
            return;
        end;
    end;
    local function v47(v36, v37, v38) --[[ Line: 224 ]] --[[ Name: initArrow ]]
        -- upvalues: v35 (copy), v30 (ref), v0 (ref)
        local _ = {};
        local l_ImageLabel_0 = v36:WaitForChild("ImageLabel");
        local l_Position_0 = l_ImageLabel_0.Position;
        local v42 = l_Position_0 + UDim2.new(v37 * 0.5, 0, 0, 0);
        local v43 = v38 or {};
        table.insert(v43, v36);
        local function v44() --[[ Line: 240 ]] --[[ Name: bpress ]]
            -- upvalues: l_ImageLabel_0 (copy), v42 (copy), l_Position_0 (copy), v35 (ref), v30 (ref), v37 (copy)
            if l_ImageLabel_0.ImageTransparency < 0.8 then
                l_ImageLabel_0.Position = v42;
                l_ImageLabel_0:TweenPosition(l_Position_0, "Out", "Quad", 0.25, true);
            end;
            v35(v30 + v37);
        end;
        v0[v36.Name .. "Press"] = v44;
        for _, v46 in ipairs(v43) do
            v46.MouseButton1Click:connect(v44);
        end;
    end;
    v35(1);
    local v48 = require(game.ReplicatedStorage.ClientStatCache):Get().Totals.Honey < 1000;
    if v48 then
        spawn(function() --[[ Line: 274 ]]
            game:GetService("ContentProvider"):PreloadAsync({
                script.TutorialImages
            });
        end);
    end;
    v18.Visible = v48;
    v47(l_BackButton_0, -1);
    v47(l_ForwardButton_0, 1, {
        l_TextBox_0, 
        l_Box_0.TitleBar, 
        l_Box_0.ButtonBlock
    });
    v18.MouseButton1Click:connect(v32);
    l_CloseButton_0.MouseButton1Click:connect(v32);
    local l_TutorialButton_0 = v20:WaitForChild("TutorialButton");
    v0.OpenButton = l_TutorialButton_0;
    l_TutorialButton_0.Visible = true;
    v29.ResizeGui(l_TutorialButton_0);
    local l_Size_0 = l_TutorialButton_0.Size;
    l_TutorialButton_0.MouseButton1Click:connect(function() --[[ Line: 305 ]]
        -- upvalues: v0 (ref), l_TutorialButton_0 (copy), l_Size_0 (copy)
        v0.Open();
        l_TutorialButton_0.Size = l_TutorialButton_0.Size + l_TutorialButton_0.Size:lerp(UDim2.new(), 0.5);
        l_TutorialButton_0:TweenSize(l_Size_0, "Out", "Elastic", 0.5, true);
    end);
    require(game.ReplicatedStorage.Gui.MouseoverBox).Register(l_TutorialButton_0, "Help");
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        l_TutorialButton_0.Visible = false;
        if v18 then
            v18.Visible = false;
        end;
    end;
end;
v0.Open = function() --[[ Line: 331 ]] --[[ Name: Open ]]
    -- upvalues: v18 (ref), v0 (copy), v19 (ref)
    if not v18 then
        return;
    elseif require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        v18.Visible = false;
        return;
    elseif v18.Visible then
        return;
    else
        v18.Visible = true;
        local v51 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        v51.DisableYMenuSelect();
        v51.DisableCursor();
        require(game.ReplicatedStorage.CameraTools).DisablePlayerMovement();
        local l_ContextActionService_1 = game:GetService("ContextActionService");
        l_ContextActionService_1:BindAction("TutorialGamepadDForward", function(_, v54, _) --[[ Line: 357 ]]
            -- upvalues: v18 (ref), v0 (ref)
            if v54 ~= Enum.UserInputState.Begin or not v18.Visible then
                return Enum.ContextActionResult.Pass;
            else
                v0.ForwardButtonPress();
                return;
            end;
        end, false, Enum.KeyCode.DPadRight, Enum.KeyCode.ButtonA);
        l_ContextActionService_1:BindAction("TutorialGamepadDBack", function(_, v57, _) --[[ Line: 362 ]]
            -- upvalues: v18 (ref), v0 (ref)
            if v57 ~= Enum.UserInputState.Begin or not v18.Visible then
                return Enum.ContextActionResult.Pass;
            else
                v0.BackButtonPress();
                return;
            end;
        end, false, Enum.KeyCode.DPadLeft);
        l_ContextActionService_1:BindAction("TutorialGamepadExit", function(_, v60, _) --[[ Line: 368 ]]
            -- upvalues: v18 (ref), v0 (ref)
            if v60 ~= Enum.UserInputState.Begin or not v18.Visible then
                return Enum.ContextActionResult.Pass;
            else
                v0.Close();
                return;
            end;
        end, false, Enum.KeyCode.ButtonB);
        local v62 = os.clock();
        local v63 = 0;
        local v64 = 0;
        local l_UserInputService_1 = game:GetService("UserInputService");
        if l_UserInputService_1.GamepadEnabled then
            v19 = l_UserInputService_1.InputChanged:Connect(function(v66, _) --[[ Line: 381 ]]
                -- upvalues: v62 (copy), v63 (ref), v64 (ref), v0 (ref)
                if v66.UserInputType ~= Enum.UserInputType.Gamepad1 then
                    return;
                elseif v66.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                    return;
                else
                    local l_GuiService_0 = game:GetService("GuiService");
                    if l_GuiService_0.GuiNavigationEnabled and l_GuiService_0.SelectedObject ~= nil then
                        return;
                    elseif game.GamepadService.GamepadCursorEnabled then
                        return;
                    else
                        local v69 = os.clock();
                        if v69 - v62 < 0.25 then
                            return;
                        elseif v69 - v63 < 0.01 then
                            return;
                        else
                            v63 = v69;
                            local l_X_0 = v66.Position.X;
                            if math.abs(l_X_0) < 0.5 then
                                v64 = 0;
                                return;
                            else
                                local v71 = math.sign(l_X_0);
                                if v71 == v64 then
                                    return;
                                else
                                    v64 = v71;
                                    if v71 < 0 then
                                        v0.BackButtonPress();
                                        return;
                                    else
                                        v0.ForwardButtonPress();
                                        return;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end);
        end;
        return;
    end;
end;
return v0;