local v0 = {};
local v1 = nil;
local v2 = false;
local v3 = nil;
local v4 = nil;
local v5 = 0;
local v6 = 0;
local v7 = "";
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = nil;
local v17 = nil;
local v18 = nil;
local v19 = {
    "rbxassetid://15706241520", 
    "rbxassetid://15706127759", 
    "rbxassetid://15706127608", 
    "rbxassetid://15706127147", 
    "rbxassetid://15706127904", 
    "rbxassetid://15706127284", 
    "rbxassetid://15706126992", 
    "rbxassetid://15706127425"
};
v0.SetLightOn = function(v20) --[[ Line: 47 ]] --[[ Name: SetLightOn ]]
    -- upvalues: v13 (ref), v14 (ref)
    if v20 then
        v13.Transparency = 0;
        v14.Transparency = 1;
        return;
    else
        v13.Transparency = 1;
        v14.Transparency = 0.5;
        return;
    end;
end;
v0.LightIsOn = function() --[[ Line: 59 ]] --[[ Name: LightIsOn ]]
    -- upvalues: v13 (ref)
    return v13.Transparency == 0;
end;
v0.IsAnimating = function() --[[ Line: 64 ]] --[[ Name: IsAnimating ]]
    -- upvalues: v3 (ref)
    return v3;
end;
v0.ShowGui = function() --[[ Line: 70 ]] --[[ Name: ShowGui ]]
    -- upvalues: v0 (copy), v2 (ref), v1 (ref), v8 (ref)
    v0.FetchModel();
    if v2 then
        return;
    elseif v1 then
        return;
    else
        print("show gui");
        local v21 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v21 then
            return;
        else
            local v22 = require(script.Parent);
            local v23 = v22.GetStackData(v21);
            v0.InitListeners();
            local v24 = require(game.ReplicatedStorage.ScreenInfo);
            local v25 = v24.GetScreenGui();
            v1 = script.StickerStackGui:Clone();
            v24.ResizeGui(v1);
            local v26 = require(game.ReplicatedStorage.CameraTools);
            v26.DisablePlayerMovement();
            v26.EnableBlur("StickerStack", function() --[[ Line: 101 ]]
                -- upvalues: v0 (ref)
                v0.HideGui();
            end);
            v1.Parent = v25:FindFirstChild("MiscPopUpFrame", true);
            local v27 = require(game.ReplicatedStorage.Gui.GamepadUtil);
            if v27.UseGamepadUI() then
                v27.DisableYMenuSelect();
                v27.EnableCursor(v1);
            end;
            if game:GetService("UserInputService").GamepadEnabled then
                game:GetService("ContextActionService"):BindAction("StickerStackGamepadClose", function(_, v29, _) --[[ Line: 120 ]]
                    -- upvalues: v1 (ref), v0 (ref)
                    if v29 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass;
                    elseif not v1 then
                        return Enum.ContextActionResult.Pass;
                    else
                        v0.HideGui();
                        return;
                    end;
                end, false, Enum.KeyCode.ButtonB);
            end;
            local function _(v31, v32) --[[ Line: 129 ]] --[[ Name: assignButton ]]
                local v33 = false;
                v31.MouseButton1Click:Connect(function() --[[ Line: 131 ]]
                    -- upvalues: v33 (ref), v32 (copy)
                    if v33 then
                        return;
                    else
                        v33 = true;
                        v32();
                        wait(0.1);
                        v33 = false;
                        return;
                    end;
                end);
            end;
            local l_v1_FirstChild_0 = v1:FindFirstChild("CloseButton", true);
            local l_HideGui_0 = v0.HideGui;
            local v37 = false;
            local l_l_HideGui_0_0 = l_HideGui_0 --[[ copy: 10 -> 42 ]];
            do
                local l_v37_0 = v37;
                l_v1_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 131 ]]
                    -- upvalues: l_v37_0 (ref), l_l_HideGui_0_0 (copy)
                    if l_v37_0 then
                        return;
                    else
                        l_v37_0 = true;
                        l_l_HideGui_0_0();
                        wait(0.1);
                        l_v37_0 = false;
                        return;
                    end;
                end);
            end;
            l_HideGui_0 = function(v40) --[[ Line: 144 ]] --[[ Name: activateMachine ]]
                -- upvalues: v0 (ref), v2 (ref), v8 (ref)
                v0.HideGui();
                v2 = true;
                v0.ResetModel();
                local l_v8_FirstChild_0 = v8:FindFirstChild("ClockTextLabel", true);
                l_v8_FirstChild_0.Text = "    LOADING   ";
                l_v8_FirstChild_0.Visible = true;
                v0.PreloadImages();
                wait(0.25);
                require(game.ReplicatedStorage.Events).ClientCall("StickerStackActivate", v40);
            end;
            v37 = v1:FindFirstChild("ButtonTicketBoost", true);
            if v21.Eggs.Ticket and v21.Eggs.Ticket >= 25 then
                local l_ButtonTop_0 = v37.ButtonTop;
                local function v43() --[[ Line: 162 ]]
                    -- upvalues: l_HideGui_0 (copy)
                    if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Spend 25 Tickets to activate the Sticker Stack boost?") then
                        return;
                    else
                        l_HideGui_0("Tickets");
                        return;
                    end;
                end;
                local v44 = false;
                local l_v43_0 = v43 --[[ copy: 13 -> 43 ]];
                do
                    local l_v44_0 = v44;
                    l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 131 ]]
                        -- upvalues: l_v44_0 (ref), l_v43_0 (copy)
                        if l_v44_0 then
                            return;
                        else
                            l_v44_0 = true;
                            l_v43_0();
                            wait(0.1);
                            l_v44_0 = false;
                            return;
                        end;
                    end);
                end;
            else
                v37.ButtonTop.AutoButtonColor = false;
                v37.ButtonTop.BackgroundTransparency = 0.75;
            end;
            local v47, v48 = v22.CreateModifierHeap(v23);
            local v49 = require(game.ReplicatedStorage.TimeString);
            local v50 = ("<b>Stack Boost (x" .. tostring(#v23.IDs) .. ") (" .. v49(v48) .. ")</b>\n") .. v47:GetDesc();
            local l_v1_FirstChild_1 = v1:FindFirstChild("BuffTextLabel", true);
            l_v1_FirstChild_1.Text = v50;
            local l_TextSize_0 = game:GetService("TextService"):GetTextSize(v50, l_v1_FirstChild_1.TextSize, Enum.Font.LuckiestGuy, Vector2.new(l_v1_FirstChild_1.AbsoluteSize.X, 1000));
            l_v1_FirstChild_1.Size = UDim2.new(0, l_TextSize_0.X, 0, l_TextSize_0.Y + 12 * v24.GetTileScale());
            l_v1_FirstChild_1.AnchorPoint = Vector2.new(0.5, 0);
            l_v1_FirstChild_1.Position = UDim2.new(0.5, 0, 0, l_v1_FirstChild_1.Position.Y.Offset);
            l_v1_FirstChild_1.Parent.CanvasSize = l_v1_FirstChild_1.Size;
            local v53 = v22.GetDonatableStickerFiles(v21);
            local l_v1_FirstChild_2 = v1:FindFirstChild("InventoryScrollingFrame", true);
            local l_v1_FirstChild_3 = v1:FindFirstChild("NoStickersMessageLabel", true);
            if #v53 > 0 then
                local v56 = require(game.ReplicatedStorage.Gui.GuiGrid).new({
                    TileSize = Vector2.new(60, 60), 
                    Stride = 1.1, 
                    NumCols = 4, 
                    NumRows = math.max(math.ceil(#v53 / 4), 4), 
                    SimpleSlots = true
                });
                v56.Obj.Parent = l_v1_FirstChild_2;
                l_v1_FirstChild_3.Visible = false;
                l_v1_FirstChild_2.CanvasSize = v56.Obj.Size;
                local v57 = require(game.ReplicatedStorage.Gui.StickerTile);
                for _, v59 in ipairs(v53) do
                    local l_v59_TypeDef_0 = v59:GetTypeDef();
                    local v61 = require(game.ReplicatedStorage.ItemPackages);
                    local v62 = l_v59_TypeDef_0.StackReward or {
                        Category = "Eggs", 
                        Type = "Ticket", 
                        Amount = 1
                    };
                    local l_Type_0 = v62.Type;
                    local v64 = require(game.ReplicatedStorage.EggTypes).Get(l_Type_0);
                    if not v64 then
                        print("NO EGG TYPE ", l_Type_0);
                    end;
                    local v65 = v57.new();
                    v65:SetStickerFile(v59);
                    v65:DoOnPress(function() --[[ Line: 257 ]]
                        -- upvalues: v61 (copy), v62 (copy), l_v59_TypeDef_0 (copy), v59 (copy), l_HideGui_0 (copy)
                        local v66 = v61.NumericDescription(v62);
                        local v67 = l_v59_TypeDef_0.StackBuffDesc or "error";
                        local v68 = require(game.ReplicatedStorage.Gui.QuestionBox);
                        local v69 = "Add \"" .. v59:GetDisplayName() .. "\" to the Stack?\nRewards: " .. v66 .. "\nStack Boost: " .. v67 .. ".";
                        if not v68.Ask(v69, true) then
                            return;
                        else
                            v69 = "The " .. v59:GetDisplayName() .. " will be permanently removed from your inventory. Continue?";
                            if not v68.Ask(v69, true) then
                                return;
                            else
                                if v59:GetCosmeticType() ~= "Sticker" then
                                    v69 = "\226\154\160\239\184\143 You are about to donate a " .. v59:GetCosmeticType() .. " to the Sticker Stack. Continue? \226\154\160\239\184\143";
                                    if not v68.Ask(v69, true) then
                                        return;
                                    elseif not v68.Ask("\226\154\160\239\184\143 Are you ABSOLUTELY sure you want to donate this? \226\154\160\239\184\143", true) then
                                        return;
                                    elseif not v68.Ask("\226\154\160\239\184\143 You aren't just clicking too fast, right? \226\154\160\239\184\143", true) then
                                        return;
                                    else
                                        v69 = "\226\154\160\239\184\143 Ok. Last chance... Donate the " .. v59:GetDisplayName() .. "? \226\154\160\239\184\143";
                                        if not v68.Ask(v69, true) then
                                            return;
                                        end;
                                    end;
                                end;
                                l_HideGui_0(v59);
                                return;
                            end;
                        end;
                    end);
                    v65:GrowOnHover();
                    v56:AddTile(v65);
                    local l_v59_DisplayName_0 = v59:GetDisplayName();
                    local v71 = v64.DisplayName .. " x" .. tostring(v62.Amount);
                    l_v59_DisplayName_0 = l_v59_DisplayName_0 .. "\nStack Boost: " .. l_v59_TypeDef_0.StackBuffDesc .. "\nStack Reward: " .. v71;
                    local v72 = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v65.Obj, l_v59_DisplayName_0);
                    local v73 = nil;
                    do
                        local l_v73_0 = v73;
                        l_v73_0 = v65.Obj.Destroying:Connect(function() --[[ Line: 314 ]]
                            -- upvalues: l_v73_0 (ref), v72 (copy)
                            if not l_v73_0 then
                                return;
                            else
                                l_v73_0:Disconnect();
                                for _, v76 in v72 do
                                    v76:Disconnect();
                                end;
                                return;
                            end;
                        end);
                    end;
                end;
                return;
            else
                l_v1_FirstChild_3.Visible = true;
                return;
            end;
        end;
    end;
end;
v0.HideGui = function() --[[ Line: 337 ]] --[[ Name: HideGui ]]
    -- upvalues: v1 (ref)
    if not v1 then
        return;
    else
        local v77 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v77.UseGamepadUI() then
            v77.EnableYMenuSelect();
            v77.DisableCursor();
        end;
        game:GetService("ContextActionService"):UnbindAction("StickerStackGamepadClose");
        print("hide gui");
        v1:Destroy();
        v1 = nil;
        local v78 = require(game.ReplicatedStorage.CameraTools);
        v78.EnablePlayerMovement();
        v78.DisableBlur("StickerStack");
        return;
    end;
end;
v0.ToggleGui = function() --[[ Line: 362 ]] --[[ Name: ToggleGui ]]
    -- upvalues: v0 (copy), v1 (ref)
    v0.FetchModel();
    if v1 then
        v0.HideGui();
        return;
    else
        v0.ShowGui();
        return;
    end;
end;
local v79 = nil;
v0.InitListeners = function() --[[ Line: 376 ]] --[[ Name: InitListeners ]]
    -- upvalues: v79 (ref), v0 (copy), v2 (ref)
    if v79 then
        return;
    else
        v79 = true;
        v0.FetchModel();
        require(game.ReplicatedStorage.Events).ClientListen("StickerStackActivate", function(v80, v81) --[[ Line: 387 ]]
            -- upvalues: v2 (ref), v0 (ref)
            print("server called StickerStackActivate", v80);
            v2 = nil;
            if v80 then
                if v81 then
                    require(game.ReplicatedStorage.GetLocalPlayerStats)().Stickers.Stack = v81;
                end;
                v0.Animate();
            end;
        end);
        return;
    end;
end;
v0.StackCountToAnimTime = function(v82) --[[ Line: 407 ]] --[[ Name: StackCountToAnimTime ]]
    return require(script.Parent).StackCountToAnimTime(v82);
end;
local v83 = 0;
v0.ResetModel = function(v84) --[[ Line: 421 ]] --[[ Name: ResetModel ]]
    -- upvalues: v0 (copy), v8 (ref), v11 (ref), v12 (ref), v7 (ref), v9 (ref), v6 (ref), v5 (ref)
    v0.FetchModel();
    v0.SetLightOn(false);
    local l_v8_FirstChild_1 = v8:FindFirstChild("TopStickerDecal", true);
    v11.Visible = false;
    l_v8_FirstChild_1.Transparency = 1;
    v12.Text = v7;
    l_v8_FirstChild_1.Transparency = 1;
    if v84 then
        v9.Position = Vector3.new(v9.Position.X, v6, v9.Position.Z);
        v9.Size = Vector3.new(v9.Size.X, v5, v9.Size.Z);
        return;
    else
        local l_Y_0 = v9.Position.Y;
        local l_Y_1 = v9.Size.Y;
        local v88 = v6 - l_Y_0;
        local v89 = v5 - l_Y_1;
        local _ = require(game.ReplicatedStorage.NumberTween);
        require(game.ReplicatedStorage.NumberTween).new({
            Start = 0, 
            Goal = 1, 
            Dur = 0.2, 
            EasingStyle = Enum.EasingStyle.Quad, 
            EasingDir = Enum.EasingDirection.In, 
            OnUpdate = function(v91) --[[ Line: 470 ]] --[[ Name: OnUpdate ]]
                -- upvalues: v9 (ref), l_Y_0 (copy), v88 (copy), l_Y_1 (copy), v89 (copy)
                v9.Position = Vector3.new(v9.Position.X, l_Y_0 + v88 * v91, v9.Position.Z);
                v9.Size = Vector3.new(v9.Size.X, l_Y_1 + v89 * v91, v9.Size.Z);
            end
        }):Play();
        return;
    end;
end;
v0.FetchModel = function() --[[ Line: 489 ]] --[[ Name: FetchModel ]]
    -- upvalues: v8 (ref), v9 (ref), v10 (ref), v12 (ref), v11 (ref), v17 (ref), v13 (ref), v14 (ref), v15 (ref), v16 (ref), v4 (ref), v18 (ref), v5 (ref), v6 (ref), v7 (ref)
    if v8 then
        return v8;
    else
        v8 = workspace.Toys["Sticker Stack"].StackModel;
        v9 = v8:FindFirstChild("StackPart", true);
        v10 = v8:FindFirstChild("PopUpGui", true);
        v12 = v8:FindFirstChild("BuffTextLabel", true);
        v11 = v8:FindFirstChild("ClockTextLabel", true);
        v17 = v8:FindFirstChild("Clock", true);
        v13 = v8:FindFirstChild("LightBallOn", true);
        v14 = v8:FindFirstChild("LightBallOff", true);
        v15 = v8:FindFirstChild("Sign", true);
        v16 = v15.CFrame;
        require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(v13);
        v4 = script.Icon:Clone();
        v18 = {
            v8:FindFirstChild("SoundAttach1", true).WorldPosition, 
            v8:FindFirstChild("SoundAttach2", true).WorldPosition
        };
        v4.Parent = script;
        v4.Visible = true;
        v5 = v9.Size.Y;
        v6 = v9.Position.Y;
        v7 = v12.Text;
        require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v17, 110, 1.8);
        return;
    end;
end;
v0.StickerCountToStackHeight = function(v92) --[[ Line: 534 ]] --[[ Name: StickerCountToStackHeight ]]
    -- upvalues: v5 (ref)
    local l_v5_0 = v5;
    for v94 = 1, v92 do
        local v95 = math.clamp((v94 - 1) / 250, 0, 1);
        l_v5_0 = l_v5_0 + (0.15 - v95 * v95 * 0.09999999999999999);
    end;
    return l_v5_0;
end;
v0.InitModel = function() --[[ Line: 545 ]] --[[ Name: InitModel ]]
    -- upvalues: v0 (copy), v9 (ref), v5 (ref), v6 (ref), v12 (ref)
    v0.FetchModel();
    local v96 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
    local v97 = require(game.ReplicatedStorage.StatModifiers).GetModsBySource(v96, "Sticker Stack");
    if not v97 or #v97 <= 0 then
        v0.ResetModel();
        return;
    else
        v0.SetLightOn(true);
        local v98 = v97[1];
        local l_Dur_0 = v98.Dur;
        local l_Start_0 = v98.Start;
        local _ = v98.VisualCombo;
        local v102 = l_Dur_0 - (require(game.ReplicatedStorage.OsTime)() - l_Start_0);
        if v102 <= 0 then
            return;
        else
            local v103 = v0.GetStackModifiers();
            if not v103 then
                return;
            else
                local v104 = #v103;
                local v105 = math.clamp((v104 - 1) / 250, 0, 1);
                local _ = 0.15 - v105 * v105 * 0.09999999999999999;
                local l_Z_0 = v9.Size.Z;
                local l_X_0 = v9.Size.X;
                local l_Z_1 = v9.Position.Z;
                local l_X_1 = v9.Position.X;
                local function _(v111) --[[ Line: 602 ]] --[[ Name: setStackHeight ]]
                    -- upvalues: v5 (ref), v9 (ref), l_X_0 (copy), l_Z_0 (copy), l_X_1 (copy), v6 (ref), l_Z_1 (copy)
                    local v112 = v111 - v5;
                    v9.Size = Vector3.new(l_X_0, v111, l_Z_0);
                    v9.Position = Vector3.new(l_X_1, v112 * 0.5 + v6, l_Z_1);
                end;
                local v114 = v0.StickerCountToStackHeight(#v103);
                local v115 = v114 - v5;
                v9.Size = Vector3.new(l_X_0, v114, l_Z_0);
                v9.Position = Vector3.new(l_X_1, v115 * 0.5 + v6, l_Z_1);
                v115 = require(game.ReplicatedStorage.StatModHeap).new({});
                v115:Add(require(script.Parent).BOOST_MODS_BASE);
                for _, v117 in ipairs(v103) do
                    for _, v119 in ipairs(v117.Mods) do
                        v115:Add(v119);
                    end;
                end;
                v12.Text = ("<b>Stack Boost (x" .. tostring(v104) .. ")</b>\n") .. v115:GetDesc();
                v12.Visible = true;
                v0.AnimateCountdown(v102);
                return;
            end;
        end;
    end;
end;
v0.AnimateCountdown = function(v120, v121) --[[ Line: 638 ]] --[[ Name: AnimateCountdown ]]
    -- upvalues: v3 (ref), v83 (ref), v0 (copy), v11 (ref), v16 (ref), v15 (ref)
    v3 = true;
    if not v121 then
        v83 = v83 + 1;
        v121 = v83;
    end;
    v0.SetLightOn(true);
    local v122 = require(game.ReplicatedStorage.TimeString);
    v11.Text = v122(v120);
    v11.Visible = true;
    local v123 = v120 * 0.1;
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0, 
        Goal = v123, 
        Dur = v120, 
        EasingStyle = Enum.EasingStyle.Quad, 
        EasingDir = Enum.EasingDirection.Out, 
        OnUpdate = function(v124) --[[ Line: 663 ]] --[[ Name: OnUpdate ]]
            -- upvalues: v16 (ref), v15 (ref)
            local v125 = v124 % 1 * 2 * 3.141592653589793;
            local v126 = CFrame.Angles(0, 0, -v125);
            v15.CFrame = v16 * v126;
        end
    }):Play();
    task.spawn(function() --[[ Line: 674 ]]
        -- upvalues: v121 (ref), v83 (ref), v120 (ref), v11 (ref), v122 (copy), v0 (ref), v3 (ref)
        while wait(1) do
            if v121 ~= v83 then
                return;
            else
                v120 = v120 - 1;
                if v120 > 0 then
                    v11.Text = v122(v120);
                else
                    break;
                end;
            end;
        end;
        v0.ResetModel();
        v3 = false;
    end);
end;
v0.GetStackModifiers = function() --[[ Line: 699 ]] --[[ Name: GetStackModifiers ]]
    local v127 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v127 then
        return nil;
    else
        local l_IDs_0 = require(game.ReplicatedStorage.StickerStack).GetStackData(v127).IDs;
        local v129 = {};
        local v130 = {};
        local v131 = require(game.ReplicatedStorage.Stickers.StickerTypes);
        for _, v133 in ipairs(l_IDs_0) do
            local v134 = v131.GetByID(v133);
            if not v134 then
                print("no sticker id ", v133);
            elseif v134.StackBuffs then
                local v135 = {
                    Name = v134.Name, 
                    Image = v134.Image, 
                    Desc = v134.StackBuffDesc, 
                    Sort = math.random(), 
                    Mods = v134.StackBuffs
                };
                table.insert(v130, v134.Image);
                table.insert(v129, v135);
            end;
        end;
        return v129, v130;
    end;
end;
v0.PreloadImages = function() --[[ Line: 754 ]] --[[ Name: PreloadImages ]]
    -- upvalues: v0 (copy), v19 (copy)
    local _, v137 = v0.GetStackModifiers();
    local l_ContentProvider_0 = game:GetService("ContentProvider");
    l_ContentProvider_0:PreloadAsync(v137);
    l_ContentProvider_0:PreloadAsync(v19);
end;
v0.Animate = function() --[[ Line: 762 ]] --[[ Name: Animate ]]
    -- upvalues: v0 (copy), v83 (ref), v3 (ref), v11 (ref), v5 (ref), v9 (ref), v6 (ref), v12 (ref), v4 (ref), v8 (ref), v19 (copy), v10 (ref), v18 (ref)
    v0.SetLightOn(false);
    v0.FetchModel();
    v83 = v83 + 1;
    local l_v83_0 = v83;
    print("ANIMATE ", l_v83_0);
    v3 = true;
    local v140 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v140 then
        return;
    else
        local _ = v140.Stickers.Stack;
        local _ = require(game.ReplicatedStorage.StickerStack).GetStackData(v140).IDs;
        local v143, _ = v0.GetStackModifiers();
        local v145 = #v143;
        local v146 = v0.StackCountToAnimTime(v145);
        print("animTime", v146);
        local v147 = (v146 - 1.5) / v145;
        for v148, v149 in ipairs(v143) do
            v149.AnimTime = (v148 - 1) * v147;
        end;
        v11.Visible = true;
        v0.FetchModel();
        local v150 = require(script.Parent);
        local l_v5_1 = v5;
        local l_Z_2 = v9.Size.Z;
        local l_X_2 = v9.Size.X;
        local l_Z_3 = v9.Position.Z;
        local l_X_3 = v9.Position.X;
        local function _(v156) --[[ Line: 877 ]] --[[ Name: setStackHeight ]]
            -- upvalues: l_v5_1 (ref), v5 (ref), v9 (ref), l_X_2 (copy), l_Z_2 (copy), l_X_3 (copy), v6 (ref), l_Z_3 (copy)
            l_v5_1 = v156;
            local v157 = v156 - v5;
            v9.Size = Vector3.new(l_X_2, v156, l_Z_2);
            v9.Position = Vector3.new(l_X_3, v157 * 0.5 + v6, l_Z_3);
        end;
        local l_l_v5_1_0 = l_v5_1;
        l_v5_1 = l_l_v5_1_0;
        local v160 = l_l_v5_1_0 - v5;
        v9.Size = Vector3.new(l_X_2, l_l_v5_1_0, l_Z_2);
        v9.Position = Vector3.new(l_X_3, v160 * 0.5 + v6, l_Z_3);
        l_l_v5_1_0 = v150.BOOST_DUR_BASE;
        v160 = v150.BOOST_DUR_PER_STICKER;
        local l_BOOST_DUR_MAX_0 = v150.BOOST_DUR_MAX;
        local v162 = require(game.ReplicatedStorage.NumberTween);
        local v163 = math.min(v150.BOOST_DUR_BASE + v150.BOOST_DUR_PER_STICKER * v145, l_BOOST_DUR_MAX_0);
        local v164 = require(game.ReplicatedStorage.TimeString);
        v11.Text = v164(l_l_v5_1_0);
        local v165 = require(game.ReplicatedStorage.StatModHeap).new({});
        v165:Add(v150.BOOST_MODS_BASE);
        local v166 = 1;
        local function _() --[[ Line: 912 ]] --[[ Name: updateTxt ]]
            -- upvalues: v11 (ref), v164 (copy), l_l_v5_1_0 (ref), v166 (ref), v165 (copy), v12 (ref)
            v11.Text = v164(l_l_v5_1_0);
            v12.Text = ("<b>Stack Boost (x" .. tostring(v166 - 1) .. ")</b>\n") .. v165:GetDesc();
        end;
        local function _() --[[ Line: 926 ]] --[[ Name: incStackCount ]]
            -- upvalues: v166 (ref), l_v5_1 (ref), v5 (ref), v9 (ref), l_X_2 (copy), l_Z_2 (copy), l_X_3 (copy), v6 (ref), l_Z_3 (copy), l_l_v5_1_0 (ref), v160 (copy), l_BOOST_DUR_MAX_0 (copy), v11 (ref), v164 (copy), v165 (copy), v12 (ref)
            local v168 = math.clamp((v166 - 1) / 250, 0, 1);
            local v169 = 0.15 - v168 * v168 * 0.09999999999999999;
            v166 = v166 + 1;
            local v170 = l_v5_1 + v169;
            l_v5_1 = v170;
            local v171 = v170 - v5;
            v9.Size = Vector3.new(l_X_2, v170, l_Z_2);
            v9.Position = Vector3.new(l_X_3, v171 * 0.5 + v6, l_Z_3);
            l_l_v5_1_0 = l_l_v5_1_0 + v160;
            l_l_v5_1_0 = math.min(l_l_v5_1_0, l_BOOST_DUR_MAX_0);
            v11.Text = v164(l_l_v5_1_0);
            v12.Text = ("<b>Stack Boost (x" .. tostring(v166 - 1) .. ")</b>\n") .. v165:GetDesc();
        end;
        v11.Text = v164(l_l_v5_1_0);
        v12.Text = ("<b>Stack Boost (x" .. tostring(v166 - 1) .. ")</b>\n") .. v165:GetDesc();
        local v173 = math.clamp(v145 / 50, 0, 1);
        local v174 = v173 * 0.16666665 + 0.16666665;
        local v175 = v173 * 0.25 + 0.25;
        local v176 = UDim2.new(0, 0, 0, 0);
        local l_Size_0 = v4.Size;
        local l_v8_FirstChild_2 = v8:FindFirstChild("TopStickerDecal", true);
        l_v8_FirstChild_2.Transparency = 1;
        local v179 = 0;
        local v180 = require(game.ReplicatedStorage.SoundTools);
        local v181 = {};
        for v182, v183 in ipairs(v19) do
            local v184 = script.Sound:Clone();
            v184.SoundId = v183;
            v184.Volume = 3;
            v181[v182] = v184;
        end;
        local function v201(v185, v186) --[[ Line: 979 ]] --[[ Name: pushPopUp ]]
            -- upvalues: v4 (ref), v174 (copy), v175 (copy), v10 (ref), v179 (ref), v19 (ref), v18 (ref), v180 (copy), v181 (copy), v162 (copy), l_Size_0 (copy), v176 (copy), v165 (copy), v166 (ref), l_v5_1 (ref), v5 (ref), v9 (ref), l_X_2 (copy), l_Z_2 (copy), l_X_3 (copy), v6 (ref), l_Z_3 (copy), l_l_v5_1_0 (ref), v160 (copy), l_BOOST_DUR_MAX_0 (copy), v11 (ref), v164 (copy), v12 (ref), l_v8_FirstChild_2 (copy)
            wait(v185.AnimTime);
            local v187 = v4:Clone();
            v187.Rotation = -8 + math.random() * 16;
            local v188 = math.random();
            v188 = if v186 % 2 == 1 then 0.3333333 - v188 * v174 else 0.666666 + v188 * v174;
            local v189 = 1 - v175 * math.random();
            v187.TextLabel.Text = v185.Desc;
            v187.Position = UDim2.new(v188, 0, v189, 0);
            local l_ImageLabel_0 = v187.ImageLabel;
            l_ImageLabel_0.Image = v185.Image;
            l_ImageLabel_0.Size = UDim2.new(0, 0, 0, 0);
            v187.Parent = v10.Frame;
            local v191 = v179 % #v19 + 1;
            local v192 = v18[v179 % #v18 + 1];
            v180.Play(v181[v191]:Clone(), v192 + Vector3.new(0, 15 - math.random() * 30), 10, true, nil);
            v179 = v179 + 1;
            local v193 = UDim2.new(0.5, 0, 0.8, 0);
            v162.new({
                Dur = 1, 
                EasingStyle = Enum.EasingStyle.Elastic, 
                OnUpdate = function(v194) --[[ Line: 1039 ]] --[[ Name: OnUpdate ]]
                    -- upvalues: v187 (copy), l_ImageLabel_0 (copy)
                    if not v187.Parent then
                        return;
                    else
                        l_ImageLabel_0.Size = UDim2.new(v194, 0, v194, 0);
                        return;
                    end;
                end, 
                OnComplete = function() --[[ Line: 1045 ]] --[[ Name: OnComplete ]]
                    -- upvalues: v162 (ref), v187 (copy), l_Size_0 (ref), v176 (ref), v193 (copy), v165 (ref), v185 (copy), v166 (ref), l_v5_1 (ref), v5 (ref), v9 (ref), l_X_2 (ref), l_Z_2 (ref), l_X_3 (ref), v6 (ref), l_Z_3 (ref), l_l_v5_1_0 (ref), v160 (ref), l_BOOST_DUR_MAX_0 (ref), v11 (ref), v164 (ref), v12 (ref), l_v8_FirstChild_2 (ref)
                    wait(0.2);
                    v162.new({
                        Dur = 0.2, 
                        EasingStyle = Enum.EasingStyle.Quad, 
                        OnUpdate = function(v195) --[[ Line: 1052 ]] --[[ Name: OnUpdate ]]
                            -- upvalues: v187 (ref), l_Size_0 (ref), v176 (ref), v193 (ref)
                            local _ = 1 - v195;
                            v187.Size = l_Size_0:Lerp(v176, v195);
                            v187.Position = v187.Position:Lerp(v193, v195);
                        end, 
                        OnComplete = function() --[[ Line: 1057 ]] --[[ Name: OnComplete ]]
                            -- upvalues: v165 (ref), v185 (ref), v166 (ref), l_v5_1 (ref), v5 (ref), v9 (ref), l_X_2 (ref), l_Z_2 (ref), l_X_3 (ref), v6 (ref), l_Z_3 (ref), l_l_v5_1_0 (ref), v160 (ref), l_BOOST_DUR_MAX_0 (ref), v11 (ref), v164 (ref), v12 (ref), l_v8_FirstChild_2 (ref), v187 (ref)
                            v165:Add(v185.Mods);
                            local v197 = math.clamp((v166 - 1) / 250, 0, 1);
                            local v198 = 0.15 - v197 * v197 * 0.09999999999999999;
                            v166 = v166 + 1;
                            local v199 = l_v5_1 + v198;
                            l_v5_1 = v199;
                            local v200 = v199 - v5;
                            v9.Size = Vector3.new(l_X_2, v199, l_Z_2);
                            v9.Position = Vector3.new(l_X_3, v200 * 0.5 + v6, l_Z_3);
                            l_l_v5_1_0 = l_l_v5_1_0 + v160;
                            l_l_v5_1_0 = math.min(l_l_v5_1_0, l_BOOST_DUR_MAX_0);
                            v11.Text = v164(l_l_v5_1_0);
                            v12.Text = ("<b>Stack Boost (x" .. tostring(v166 - 1) .. ")</b>\n") .. v165:GetDesc();
                            l_v8_FirstChild_2.Texture = v185.Image;
                            l_v8_FirstChild_2.Transparency = 0;
                            v187:Destroy();
                        end
                    }):Play();
                end
            }):Play();
        end;
        v10.Frame.Visible = true;
        task.spawn(function() --[[ Line: 1077 ]]
            -- upvalues: v145 (copy), v201 (copy), v143 (copy), v146 (copy), l_v8_FirstChild_2 (copy), v0 (ref), v163 (ref), l_v83_0 (copy)
            for v202 = 1, v145 do
                task.spawn(function() --[[ Line: 1082 ]]
                    -- upvalues: v201 (ref), v143 (ref), v202 (copy)
                    v201(v143[v202], v202);
                end);
            end;
            wait(v146);
            local v203 = v143[#v143];
            if v203 then
                l_v8_FirstChild_2.Texture = v203.Image;
            end;
            v0.AnimateCountdown(v163, l_v83_0);
        end);
        return;
    end;
end;
return v0;