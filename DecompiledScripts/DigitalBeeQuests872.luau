local v0 = {};
local v1 = {
    ["&"] = "rbxassetid://5892392292", 
    ["*"] = "rbxassetid://5892394733", 
    ["{"] = "rbxassetid://5892395910", 
    ["?"] = "rbxassetid://5892396760", 
    ["~"] = "rbxassetid://5892397746", 
    S = script.LetterS.Texture, 
    D = script.LetterD.Texture, 
    C = script.LetterC.Texture, 
    M = script.LetterM.Texture
};
spawn(function() --[[ Line: 24 ]]
    -- upvalues: v1 (copy)
    local l_ContentProvider_0 = game:GetService("ContentProvider");
    local v3 = {
        script.Sounds
    };
    for _, v5 in pairs(v1) do
        local l_Decal_0 = Instance.new("Decal");
        l_Decal_0.Texture = v5;
        table.insert(v3, l_Decal_0);
    end;
    l_ContentProvider_0:PreloadAsync(v3);
end);
local v7 = require(game.ReplicatedStorage.GlitchFX);
local v8 = require(game.ReplicatedStorage.MusicPlayer);
local v9 = require(game.ReplicatedStorage.Events);
local function _() --[[ Line: 49 ]] --[[ Name: getPlayerChar ]]
    return game:GetService("Players").LocalPlayer.Character;
end;
v0.AnimateBookReward = function() --[[ Line: 55 ]] --[[ Name: AnimateBookReward ]]
    local v11 = script.HowToProgramBASIC:Clone();
    local v12 = v11.Size * 1.5;
    local v13 = v11.Orientation + Vector3.new(0, 360, 0, 0);
    v11.Size = v12 * 0.01;
    v11.Parent = game.Workspace;
    local l_TweenService_0 = game:GetService("TweenService");
    l_TweenService_0:Create(v11, TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Size = v12
    }):Play();
    l_TweenService_0:Create(v11, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Orientation = v13
    }):Play();
end;
v0.UserIDToPassword = function(v15) --[[ Line: 88 ]] --[[ Name: UserIDToPassword ]]
    local v16 = (1 + (v15 % 65536 * 65536 + math.floor(v15 / 65536))) * (1 + v15) % 4294967296;
    local v17 = Random.new(v16);
    local v18 = {
        "&", 
        "*", 
        "{", 
        "?", 
        "~"
    };
    local v19 = "";
    for _ = 1, 4 do
        local v21 = v17:NextInteger(1, #v18);
        v19 = v19 .. v18[v21];
        table.remove(v18, v21);
    end;
    return v19;
end;
v0.GetLocalPlayerPassword = function() --[[ Line: 125 ]] --[[ Name: GetLocalPlayerPassword ]]
    -- upvalues: v0 (copy)
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_0 then
        return nil;
    else
        return v0.UserIDToPassword(l_LocalPlayer_0.UserId);
    end;
end;
local v32 = {
    ["Dandelion Field"] = function() --[[ Line: 137 ]]
        -- upvalues: v7 (copy)
        local l_Stem_0 = game.Workspace.Decorations.Dandelion1.Stem;
        local l_Stem_1 = game.Workspace.Decorations["Big Dandelion"].Stem;
        local v25 = game.Workspace.FlowerZones["Dandelion Field"];
        v7.GlitchPartColor(l_Stem_0);
        v7.GlitchPartColor(l_Stem_1);
        v7.AuraAroundPart(l_Stem_0, 1, 2);
        v7.AuraAroundPart(l_Stem_1, 1, 2);
        v7.AuraAroundPart(v25, 1, 5);
    end, 
    ["Blue Flower Field"] = function() --[[ Line: 153 ]]
        -- upvalues: v7 (copy)
        local v26 = game.Workspace.FlowerZones["Blue Flower Field"];
        v7.AuraAroundPart(v26, 1, 5, nil, 12);
        for v27 = 1, 5 do
            if math.random() < 0.4 then
                local v28 = game.Workspace.Decorations.Misc["Blue Flower " .. v27];
                for _, v30 in ipairs(v28:GetChildren()) do
                    if not v30:FindFirstChild("ColorTag") then
                        local l_Color3Value_0 = Instance.new("Color3Value");
                        l_Color3Value_0.Name = "ColorTag";
                        l_Color3Value_0.Value = v30.Color;
                        l_Color3Value_0.Parent = v30;
                    end;
                    v7.GlitchPartColor(v30, v30.ColorTag.Value);
                end;
            end;
        end;
    end
};
local v33 = nil;
v0.GetScene = function() --[[ Line: 190 ]] --[[ Name: GetScene ]]
    -- upvalues: v33 (ref)
    return v33;
end;
v0.LoadScene = function() --[[ Line: 194 ]] --[[ Name: LoadScene ]]
    -- upvalues: v33 (ref), v7 (copy), v9 (copy), v1 (copy), v0 (copy)
    if v33 then
        return v33;
    else
        local v34 = {};
        v33 = v34;
        v34.PCPlatform = workspace.Toys.DBScreenShow.Platform;
        v34.DBCave = workspace.Map.Buildings.DBCave;
        v34.PCScreen = v34.DBCave.DBCWindow;
        v34.PCFrame = v34.DBCave.Frame;
        v34.PCRevealed = true;
        v34.DBSpawnPos = workspace.Map.Buildings.DBCave.DBSpawn;
        v34.RevealPC = function(v35) --[[ Line: 219 ]]
            v35.PCScreen.Glass.Transparency = 0.5;
            for _, v37 in ipairs(v35.PCScreen:GetChildren()) do
                if v37.Name == "Dot" then
                    v37.Transparency = 1;
                end;
            end;
            v35.PCPlatform.Transparency = 0;
            v35.PCPlatform.Circle.Transparency = 0;
            v35.PCPlatform.Circle.SurfaceGui.TextLabel.Visible = true;
        end;
        v34.HidePC = function(v38) --[[ Line: 240 ]]
            if not v38.PCRevealed then
                return;
            else
                v38.PCRevealed = false;
                v38.PCScreen.Glass.Transparency = 0;
                for _, v40 in ipairs(v38.PCScreen:GetChildren()) do
                    if v40.Name == "Dot" then
                        v40.Transparency = 0;
                    end;
                end;
                v38.PCPlatform.Transparency = 1;
                v38.PCPlatform.Circle.Transparency = 1;
                v38.PCPlatform.Circle.SurfaceGui.TextLabel.Visible = false;
                return;
            end;
        end;
        v34.Walls = {
            v34.DBCave.DBCaveLeft, 
            v34.DBCave.DBCaveTop2, 
            v34.DBCave.DBCaveRight, 
            v34.DBCave.DBCaveFloor, 
            v34.DBCave.DBCaveBack
        };
        v34.WallSmilies = {
            v34.DBCave.DBCaveLeftSmiley, 
            v34.DBCave.DBCaveTopSmiley, 
            v34.DBCave.DBCaveRightSmiley
        };
        for _, v42 in ipairs(v34.Walls) do
            local l_Color3Value_1 = Instance.new("Color3Value");
            l_Color3Value_1.Name = "OGColor";
            l_Color3Value_1.Value = v42.Color;
            l_Color3Value_1.Parent = v42;
        end;
        local l_Texture_0 = script.SadFace.Texture;
        local l_Texture_1 = script.HappyFace.Texture;
        v34.SetVisibleSmileyCount = function(v46, v47) --[[ Line: 295 ]]
            -- upvalues: l_Texture_1 (copy), l_Texture_0 (copy)
            local v48 = 1;
            while v48 <= v47 do
                local l_Decal_1 = v46.WallSmilies[v48].Decal;
                l_Decal_1.Texture = l_Texture_1;
                l_Decal_1.Color3 = Color3.fromRGB(255, 0, 255);
                v48 = v48 + 1;
            end;
            v48 = v47 + 1;
            while v48 <= #v46.WallSmilies do
                local l_Decal_2 = v46.WallSmilies[v48].Decal;
                l_Decal_2.Texture = l_Texture_0;
                l_Decal_2.Color3 = Color3.fromRGB(255, 255, 255);
                v48 = v48 + 1;
            end;
        end;
        v34.AnimSmileyInit = function(v51, v52) --[[ Line: 351 ]]
            -- upvalues: l_Texture_0 (copy)
            local v53 = Color3.fromRGB(12, 23, 95);
            v51.Walls[4].Color = v53;
            v51.Walls[5].Color = v53;
            if not v52 then
                wait(0.15);
            end;
            local v54 = 1;
            while v54 <= #v51.WallSmilies do
                local l_Decal_3 = v51.WallSmilies[v54].Decal;
                l_Decal_3.Texture = l_Texture_0;
                v51.Walls[v54].Color = v53;
                l_Decal_3.Color3 = Color3.fromRGB(255, 255, 255);
                if not v52 then
                    if v54 == 2 then
                        v51:PlaySound("Error");
                    end;
                    wait(0.15);
                end;
                v54 = v54 + 1;
            end;
        end;
        v34.ShowGlitchAuraAroundPlayer = function(_, v57) --[[ Line: 403 ]]
            -- upvalues: v7 (ref)
            if not v57 then
                v57 = game:GetService("Players").LocalPlayer;
            end;
            if not v57.Character then
                return false;
            else
                local l_PrimaryPart_0 = v57.Character.PrimaryPart;
                if not l_PrimaryPart_0 then
                    return false;
                else
                    v7.AuraAroundPart(l_PrimaryPart_0, 3, nil, nil, 13);
                    return true;
                end;
            end;
        end;
        v34.PCViewStart = function(_) --[[ Line: 424 ]]
            local v60 = require(game.ReplicatedStorage.LocalCameraTools);
            if v60.GetActiveCamState() ~= "DigitalBeeCutscene" then
                if not game:GetService("Players").LocalPlayer then
                    return nil;
                else
                    v60.SetActiveCamState("DigitalBeeCutscene");
                end;
            end;
        end;
        v34.PCViewStop = function(_) --[[ Line: 441 ]]
            local v62 = require(game.ReplicatedStorage.LocalCameraTools);
            if v62.GetActiveCamState() == "DigitalBeeCutscene" then
                if not game:GetService("Players").LocalPlayer then
                    return nil;
                else
                    v62.SetActiveCamState("Default");
                end;
            end;
        end;
        v34.PlaySound = function(_, v64) --[[ Line: 454 ]]
            script.Sounds["Sound" .. v64]:Play();
        end;
        v34.DBSpawnInCave = function(v65, _) --[[ Line: 464 ]]
            -- upvalues: v9 (ref), v7 (ref)
            v9.ClientCall("DigitalBeeEvent", "CreateBee");
            v65.Bee = v9.ClientCall("FetchDigitalBeeModel");
            spawn(function() --[[ Line: 477 ]]
                -- upvalues: v65 (copy), v7 (ref)
                while wait(2 + math.random() * 2) and v65.Bee and v65.Bee.Parent do
                    v7.GlitchImageGui(v65.Bee.FaceGui.Frame.ImageLabel);
                end;
            end);
        end;
        v34.DBAnimateSpin = function(_, v68) --[[ Line: 491 ]]
            -- upvalues: v9 (ref)
            v9.ClientCall("DigitalBeeEvent", "AnimateSpin", {
                Dur = v68 or 1
            });
        end;
        v34.DBGlitchColors = function(v69) --[[ Line: 499 ]]
            -- upvalues: v7 (ref)
            if not v69.Bee then
                return;
            else
                v7.GlitchDigitalColors(v69.Bee);
                return;
            end;
        end;
        v34.DBShowChar = function(v70, v71) --[[ Line: 508 ]]
            -- upvalues: v1 (ref)
            local v72 = v1[v71];
            if not v71 then
                v72 = "http://www.roblox.com/asset/?id=5837382928";
            end;
            if not v70.Bee then
                return;
            else
                v70.Bee.FaceGui.Frame.ImageLabel.Image = v72;
                return;
            end;
        end;
        v34.DBShowPassword = function(v73, v74) --[[ Line: 526 ]]
            -- upvalues: v0 (ref), v7 (ref)
            if not v74 then
                v74 = v0.GetLocalPlayerPassword();
            end;
            v7.AuraAroundPart(v73.DBSpawnPos, 2, 2, nil, 13);
            wait(1);
            v73:PlaySound("Melody1");
            for v75 = 1, string.len(v74) do
                v73:DBShowChar((string.sub(v74, v75, v75)));
                wait(1.2);
            end;
            v73:DBShowChar(nil);
            v7.AuraAroundPart(v73.DBSpawnPos, 2, 2, nil, 13);
        end;
        v34.DBShowFieldInitials = function(v76, _) --[[ Line: 556 ]]
            -- upvalues: v7 (ref)
            local _, v79 = require(script.DBQFinalPuzzle).GetLocalUserPassword();
            v7.AuraAroundPart(v76.DBSpawnPos, 2, 2, nil, 13);
            wait(1);
            v76:PlaySound("Melody2");
            for v80 = 1, #v79 do
                v76:DBShowChar((string.sub(v79[v80], 1, 1)));
                wait(1.2);
            end;
            v76:DBShowChar(nil);
            v7.AuraAroundPart(v76.DBSpawnPos, 2, 2, nil, 13);
        end;
        v34.DBBeginDBQ3FieldPuzzle = function(v81) --[[ Line: 578 ]]
            -- upvalues: v9 (ref), v0 (ref)
            v9.ClientCall("DigitalBeeEvent", "BeginDBQ3FieldPuzzle", {});
            spawn(function() --[[ Line: 583 ]]
                -- upvalues: v81 (copy), v0 (ref)
                local v82 = require(script.DBQ3FieldPuzzle).GetLocalUserPassword();
                local v83 = {};
                table.insert(v83, (string.sub(v82, 1, 1)));
                table.insert(v83, (string.sub(v82, 2, 2)));
                table.insert(v83, (string.sub(v82, 3, 3)));
                local v84 = 1;
                repeat
                    local v85 = (v84 + 1 - 1) % #v83 + 1;
                    local v86 = v83[v85];
                    v81:DBShowChar(v86);
                    v84 = v85;
                    wait(0.75 + math.random() * 0.75);
                until v0.GetStep() ~= 4;
                v81:DBShowChar();
            end);
        end;
        return;
    end;
end;
local v131 = {
    [0] = {
        ReloadClient = function() --[[ Line: 637 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            v33:HidePC();
        end
    }, 
    [1] = {
        InitClient = function() --[[ Line: 651 ]] --[[ Name: InitClient ]]
            -- upvalues: v33 (ref), v7 (copy)
            local l_v33_0 = v33;
            local v88 = workspace.Shops.BasicShop.Items["Strange Goggles"];
            v7.AuraAroundPart(v88, 2, nil, nil, 20);
            l_v33_0:RevealPC();
        end, 
        InitServer = function(_) --[[ Line: 670 ]] --[[ Name: InitServer ]]

        end, 
        ReloadClient = function() --[[ Line: 674 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            v33:RevealPC();
        end, 
        ReloadServer = function(_) --[[ Line: 681 ]] --[[ Name: ReloadServer ]]

        end, 
        CompleteClient = function() --[[ Line: 686 ]] --[[ Name: CompleteClient ]]

        end, 
        CompleteServer = function(_) --[[ Line: 690 ]] --[[ Name: CompleteServer ]]

        end, 
        RevealARClient = function() --[[ Line: 694 ]] --[[ Name: RevealARClient ]]
            -- upvalues: v33 (ref)
            v33:RevealPC();
        end, 
        RevealARServer = function(_) --[[ Line: 699 ]] --[[ Name: RevealARServer ]]

        end, 
        HideARClient = function() --[[ Line: 704 ]] --[[ Name: HideARClient ]]

        end
    }, 
    [2] = {
        InitClient = function() --[[ Line: 714 ]] --[[ Name: InitClient ]]
            -- upvalues: v8 (copy), v33 (ref), v7 (copy), v0 (copy)
            v8.SetSilence(true);
            local l_v33_1 = v33;
            local l_DBSpawnPos_0 = l_v33_1.DBSpawnPos;
            l_v33_1:RevealPC();
            v7.AuraAroundPart(l_DBSpawnPos_0, 2, 2, nil, 13);
            l_v33_1:PCViewStart();
            wait(0.25);
            v7.AuraAroundPart(l_DBSpawnPos_0, 2, 2, nil, 13);
            wait(0.4);
            l_v33_1:PlaySound("Startup");
            l_v33_1:DBSpawnInCave();
            require(script.DBQPasswordPuzzle).InitializeGlyphs();
            l_v33_1:DBGlitchColors();
            l_v33_1:DBAnimateSpin(1.75);
            wait(1);
            v7.AuraAroundPart(l_DBSpawnPos_0, 2, 2, nil, 13);
            wait(1);
            v7.AuraAroundPart(l_DBSpawnPos_0, 2, 2, nil, 13);
            wait(1.2);
            l_v33_1:AnimSmileyInit();
            v7.AuraAroundPart(l_DBSpawnPos_0, 2, 2, nil, 13);
            wait(1);
            l_v33_1:DBShowPassword();
            v7.AuraAroundPart(l_DBSpawnPos_0, 2, 2, nil, 13);
            wait(2);
            l_v33_1:PCViewStop();
            v8.SetSilence(false);
            spawn(function() --[[ Line: 765 ]]
                -- upvalues: v0 (ref)
                while true do
                    if wait(2 + math.random() * 6) then
                        if v0.GetStep() ~= 2 then
                            return;
                        else
                            v0.GlitchFieldFX("Dandelion Field");
                        end;
                    else
                        return;
                    end;
                end;
            end);
        end, 
        InitServer = function(_) --[[ Line: 775 ]] --[[ Name: InitServer ]]

        end, 
        ReloadClient = function() --[[ Line: 779 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref), v0 (copy)
            local l_v33_2 = v33;
            l_v33_2:RevealPC();
            l_v33_2:DBSpawnInCave(true);
            l_v33_2:AnimSmileyInit(true);
            require(script.DBQPasswordPuzzle).InitializeGlyphs();
            spawn(function() --[[ Line: 791 ]]
                -- upvalues: v0 (ref)
                while true do
                    if wait(2 + math.random() * 6) then
                        if v0.GetStep() ~= 2 then
                            return;
                        else
                            v0.GlitchFieldFX("Dandelion Field");
                        end;
                    else
                        return;
                    end;
                end;
            end);
        end, 
        ReloadServer = function(_) --[[ Line: 801 ]] --[[ Name: ReloadServer ]]

        end, 
        CompleteClient = function() --[[ Line: 806 ]] --[[ Name: CompleteClient ]]

        end, 
        CompleteServer = function(_) --[[ Line: 810 ]] --[[ Name: CompleteServer ]]

        end, 
        RevealARClient = function() --[[ Line: 814 ]] --[[ Name: RevealARClient ]]
            -- upvalues: v33 (ref)
            v33:RevealPC();
        end, 
        RevealARServer = function(_) --[[ Line: 819 ]] --[[ Name: RevealARServer ]]

        end, 
        HideARClient = function() --[[ Line: 824 ]] --[[ Name: HideARClient ]]

        end
    }, 
    [3] = {
        InitClient = function() --[[ Line: 836 ]] --[[ Name: InitClient ]]
            -- upvalues: v7 (copy)
            v7.AuraAroundPart(script.DBRoyalJellyPos, 3, nil, nil, 13);
        end, 
        InitServer = function(v100) --[[ Line: 847 ]] --[[ Name: InitServer ]]
            local v101 = require(game.ServerStorage.LootRing);
            local v102 = {};
            for _ = 1, 8 do
                table.insert(v102, {
                    Category = "Honey", 
                    Amount = 64, 
                    BufferMsg = true, 
                    VisibleSource = "?NULL"
                });
            end;
            v101.Spawn(v102, script.DBRoyalJellyPos.Position, {
                v100
            }, false, 60);
            wait(0.25);
            local v104 = {
                Dur = 60, 
                Pos = script.DBRoyalJellyPos.Position, 
                Item = {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1, 
                    VisibleSource = "?NULL"
                }, 
                Targets = {
                    v100
                }, 
                Unlinkable = true
            };
            require(game.ReplicatedStorage.Collectibles).Make(v104);
        end, 
        ReloadClient = function() --[[ Line: 880 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            local l_v33_3 = v33;
            l_v33_3:RevealPC();
            l_v33_3:DBSpawnInCave(true);
            l_v33_3:AnimSmileyInit(true);
        end
    }, 
    [4] = {
        InitClient = function() --[[ Line: 898 ]] --[[ Name: InitClient ]]
            -- upvalues: v8 (copy), v33 (ref), v7 (copy)
            require(script.DBQ3FieldPuzzle).InitializeGlyphs();
            v8.SetSilence(true);
            local l_v33_4 = v33;
            l_v33_4:PCViewStart();
            wait(0.6);
            v7.AuraAroundPart(l_v33_4.Walls[1], 1.5, 2, nil, 13);
            wait(0.4);
            l_v33_4:PlaySound("Glitch");
            wait(0.2);
            v7.AuraAroundPart(l_v33_4.Walls[1], 1.5, 2, nil, 13);
            v7.AuraAroundPart(l_v33_4.WallSmilies[1], 1.5, 2, nil, 13);
            wait(0.5);
            v7.AuraAroundPart(l_v33_4.WallSmilies[1], 1.5, 2, nil, 13);
            l_v33_4:SetVisibleSmileyCount(1);
            wait(1.3);
            v7.AuraAroundPart(l_v33_4.DBSpawnPos, 2, 2, nil, 13);
            l_v33_4:DBGlitchColors();
            l_v33_4:PlaySound("Melody1");
            l_v33_4:DBAnimateSpin(1.75);
            wait(0.5);
            l_v33_4:DBBeginDBQ3FieldPuzzle();
            wait(1.25);
            v7.AuraAroundPart(l_v33_4.DBSpawnPos, 2, 2, nil, 13);
            wait(2);
            v8.SetSilence(false);
            l_v33_4:PCViewStop();
        end, 
        ReloadClient = function() --[[ Line: 940 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            local l_v33_5 = v33;
            l_v33_5:RevealPC();
            l_v33_5:DBSpawnInCave(true);
            l_v33_5:AnimSmileyInit(true);
            l_v33_5:SetVisibleSmileyCount(1);
            require(script.DBQ3FieldPuzzle).InitializeGlyphs();
            spawn(function() --[[ Line: 953 ]]
                -- upvalues: l_v33_5 (copy)
                wait(3);
                l_v33_5:DBBeginDBQ3FieldPuzzle();
            end);
        end
    }, 
    [5] = {
        InitClient = function() --[[ Line: 967 ]] --[[ Name: InitClient ]]
            -- upvalues: v7 (copy), v33 (ref)
            v7.AuraAroundPart(script.TFCenter1, 3, nil, nil, 13);
            v7.AuraAroundPart(script.TFCenter2, 3, nil, nil, 13);
            v7.AuraAroundPart(script.TFCenter3, 3, nil, nil, 13);
            local l_v33_6 = v33;
            l_v33_6:DBShowChar();
            v7.AuraAroundPart(l_v33_6.Bee, 2, 2, nil, 13);
        end, 
        InitServer = function(v109) --[[ Line: 984 ]] --[[ Name: InitServer ]]
            local l_CenterPoint_0 = (require(game.ServerStorage.PlayerTools).PlayerToFlowerZone(v109) or require(game.ServerStorage.FlowerTools):GetZone("Clover Field")).CenterPoint;
            local v111 = require(game.ServerStorage.LootRing);
            local v112 = {};
            for _ = 1, 8 do
                table.insert(v112, {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 1, 
                    BufferMsg = true, 
                    VisibleSource = "0x4C4F4C"
                });
            end;
            v111.Spawn(v112, l_CenterPoint_0, {
                v109
            }, false, 60);
            wait(0.25);
            local v114 = {
                Dur = 60, 
                Pos = l_CenterPoint_0, 
                Item = {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1, 
                    VisibleSource = "0x4C4F4C"
                }, 
                Targets = {
                    v109
                }, 
                Unlinkable = true
            };
            require(game.ReplicatedStorage.Collectibles).Make(v114);
            local v115 = require(game.ServerStorage.DigitalBeeManager).FetchBee(v109);
            if not v115 then
                return;
            else
                v115.Phase = "Step6";
                v115:AnimateSpin({
                    Dur = 1
                });
                v115:TeleportToSpawn();
                return;
            end;
        end, 
        ReloadClient = function() --[[ Line: 1043 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            local l_v33_7 = v33;
            l_v33_7:RevealPC();
            l_v33_7:DBSpawnInCave(true);
            l_v33_7:AnimSmileyInit(true);
            l_v33_7:SetVisibleSmileyCount(1);
        end
    }, 
    [6] = {
        InitClient = function() --[[ Line: 1062 ]] --[[ Name: InitClient ]]
            -- upvalues: v8 (copy), v33 (ref), v7 (copy), v0 (copy)
            require(script.DBQFinalPuzzle).InitializeGlyphs();
            v8.SetSilence(true);
            local l_v33_8 = v33;
            l_v33_8:PCViewStart();
            wait(0.6);
            v7.AuraAroundPart(l_v33_8.Walls[2], 1.5, 2, nil, 13);
            wait(0.6);
            v7.AuraAroundPart(l_v33_8.Walls[2], 1.5, 2, nil, 13);
            v7.AuraAroundPart(l_v33_8.WallSmilies[2], 1.5, 2, nil, 13);
            wait(0.3);
            l_v33_8:PlaySound("Glitch");
            wait(0.2);
            v7.AuraAroundPart(l_v33_8.WallSmilies[2], 1.5, 2, nil, 13);
            l_v33_8:SetVisibleSmileyCount(2);
            wait(1.3);
            l_v33_8:DBShowFieldInitials();
            wait(2);
            v8.SetSilence(false);
            l_v33_8:PCViewStop();
            spawn(function() --[[ Line: 1104 ]]
                -- upvalues: v0 (ref)
                while true do
                    if wait(2 + math.random() * 6) then
                        if v0.GetStep() ~= 6 then
                            return;
                        else
                            v0.GlitchFieldFX("Blue Flower Field");
                        end;
                    else
                        return;
                    end;
                end;
            end);
        end, 
        ReloadClient = function() --[[ Line: 1114 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref), v0 (copy)
            local l_v33_9 = v33;
            l_v33_9:RevealPC();
            l_v33_9:DBSpawnInCave(true);
            l_v33_9:AnimSmileyInit(true);
            l_v33_9:SetVisibleSmileyCount(2);
            require(script.DBQFinalPuzzle).InitializeGlyphs();
            spawn(function() --[[ Line: 1125 ]]
                -- upvalues: v0 (ref)
                while true do
                    if wait(2 + math.random() * 6) then
                        if v0.GetStep() ~= 6 then
                            return;
                        else
                            v0.GlitchFieldFX("Blue Flower Field");
                        end;
                    else
                        return;
                    end;
                end;
            end);
        end
    }, 
    [7] = {
        InitClient = function() --[[ Line: 1142 ]] --[[ Name: InitClient ]]
            -- upvalues: v7 (copy)
            v7.AuraAroundPart(script.DBRewardPos3, 3, nil, nil, 13);
        end, 
        InitServer = function(v119) --[[ Line: 1154 ]] --[[ Name: InitServer ]]
            local v120 = require(game.ServerStorage.LootRing);
            local v121 = {};
            for _ = 1, 8 do
                table.insert(v121, {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 1, 
                    BufferMsg = true, 
                    VisibleSource = ">> \226\152\186"
                });
            end;
            v120.Spawn(v121, script.DBRewardPos3.Position, {
                v119
            }, false, 60);
            local v123 = {
                Dur = 60, 
                Pos = script.DBRewardPos3.Position, 
                Item = {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
                    Amount = 1, 
                    VisibleSource = ">> \226\152\186"
                }, 
                Targets = {
                    v119
                }, 
                Unlinkable = true
            };
            require(game.ReplicatedStorage.Collectibles).Make(v123);
        end, 
        ReloadClient = function() --[[ Line: 1185 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            local l_v33_10 = v33;
            l_v33_10:RevealPC();
            l_v33_10:DBSpawnInCave(true);
            l_v33_10:AnimSmileyInit(true);
            l_v33_10:SetVisibleSmileyCount(2);
        end
    }, 
    [8] = {
        InitClient = function() --[[ Line: 1206 ]] --[[ Name: InitClient ]]
            -- upvalues: v8 (copy), v33 (ref), v7 (copy), v0 (copy)
            require(script.DBQFinalPuzzle).InitializeGlyphs();
            v8.SetSilence(true);
            local l_v33_11 = v33;
            l_v33_11:PCViewStart();
            wait(0.6);
            v7.AuraAroundPart(l_v33_11.Walls[3], 1.5, 2, nil, 13);
            wait(0.4);
            l_v33_11:PlaySound("Glitch");
            wait(0.2);
            v7.AuraAroundPart(l_v33_11.Walls[3], 1.5, 2, nil, 13);
            v7.AuraAroundPart(l_v33_11.WallSmilies[3], 1.5, 2, nil, 13);
            wait(0.5);
            v7.AuraAroundPart(l_v33_11.WallSmilies[3], 1.5, 2, nil, 13);
            l_v33_11:SetVisibleSmileyCount(3);
            wait(0.5);
            l_v33_11:PlaySound("Startup");
            l_v33_11.Walls[1].Color = Color3.fromRGB(140, 140, 140);
            l_v33_11.Walls[2].Color = Color3.fromRGB(0, 0, 0);
            l_v33_11.Walls[3].Color = Color3.fromRGB(140, 140, 140);
            l_v33_11.Walls[4].Color = Color3.fromRGB(0, 0, 0);
            l_v33_11.Walls[5].Color = Color3.fromRGB(0, 0, 0);
            wait(0.15);
            v7.AuraAroundPart(l_v33_11.DBSpawnPos, 2, 2, nil, 13);
            l_v33_11:DBGlitchColors();
            l_v33_11:DBAnimateSpin(1.75);
            wait(1);
            v7.AuraAroundPart(l_v33_11.DBSpawnPos, 2, 2, nil, 13);
            wait(2);
            l_v33_11:DBGlitchColors();
            l_v33_11:PlaySound("Melody1");
            l_v33_11:DBAnimateSpin(1);
            wait(0.75);
            v7.AuraAroundPart(script.DBSJPos, 3, nil, nil, 13);
            wait(0.15);
            v0.AnimateBookReward();
            wait(0.5);
            l_v33_11:PlaySound("GB");
            wait(2);
            v8.SetSilence(false);
            l_v33_11:PCViewStop();
            l_v33_11.PCScreen.Glass.CanCollide = false;
            l_v33_11.PCScreen.Glass.Transparency = 1;
        end, 
        InitServer = function(v126) --[[ Line: 1299 ]] --[[ Name: InitServer ]]
            wait(4);
            local v127 = {
                Dur = 60, 
                Pos = script.DBSJPos.Position, 
                Item = {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 1, 
                    VisibleSource = "Digital Bee"
                }, 
                Targets = {
                    v126
                }, 
                Unlinkable = true
            };
            require(game.ReplicatedStorage.Collectibles).Make(v127);
            wait(2.4);
            local v128 = require(game.ServerStorage.DigitalBeeManager);
            if not v128.FetchBee(v126) then
                return;
            else
                v128.RemovePlayer(v126);
                wait(1.85);
                local v129 = require(game.ServerStorage.PlayerTools);
                pcall(function() --[[ Line: 1328 ]]
                    -- upvalues: v126 (copy)
                    game:GetService("BadgeService"):AwardBadge(v126.userId, 2124634293);
                end);
                v129.Alert(v126, "\226\152\186 You completed Digital Bee's Ready Player 2 Puzzle! \226\152\186", "TaDah");
                v129.Alert(v126, "\226\152\186 You've obtained \"How To Program BASIC\" \226\152\186");
                v129.SetFlag(v126, "CompletedRP2");
                return;
            end;
        end, 
        ReloadClient = function() --[[ Line: 1342 ]] --[[ Name: ReloadClient ]]
            -- upvalues: v33 (ref)
            local l_v33_12 = v33;
            l_v33_12:RevealPC();
            l_v33_12:SetVisibleSmileyCount(3);
            l_v33_12.PCScreen.Glass.CanCollide = false;
            l_v33_12.PCScreen.Glass.Transparency = 1;
            l_v33_12.Walls[1].Color = Color3.fromRGB(140, 140, 140);
            l_v33_12.Walls[2].Color = Color3.fromRGB(0, 0, 0);
            l_v33_12.Walls[3].Color = Color3.fromRGB(140, 140, 140);
            l_v33_12.Walls[4].Color = Color3.fromRGB(0, 0, 0);
            l_v33_12.Walls[5].Color = Color3.fromRGB(0, 0, 0);
        end
    }
};
v0.GlitchFieldFX = function(v132) --[[ Line: 1375 ]] --[[ Name: GlitchFieldFX ]]
    -- upvalues: v32 (copy)
    local v133 = v32[v132];
    if not v133 then
        return;
    else
        v133();
        return;
    end;
end;
v0.ShowPasswordCutscene = function() --[[ Line: 1384 ]] --[[ Name: ShowPasswordCutscene ]]
    -- upvalues: v0 (copy), v33 (ref), v8 (copy), v7 (copy)
    v0.LoadScene();
    v33:PCViewStart();
    v8.SetSilence(true);
    wait(0.25);
    v7.AuraAroundPart(v33.DBSpawnPos, 2, 2, nil, 13);
    v33:DBShowPassword();
    v8.SetSilence(false);
    wait(0.5);
    v33:PCViewStop();
end;
v0.ShowFieldInitialCutscene = function() --[[ Line: 1399 ]] --[[ Name: ShowFieldInitialCutscene ]]
    -- upvalues: v0 (copy), v33 (ref), v8 (copy), v7 (copy)
    v0.LoadScene();
    v33:PCViewStart();
    v8.SetSilence(true);
    wait(0.25);
    v7.AuraAroundPart(v33.DBSpawnPos, 2, 2, nil, 13);
    v33:DBShowFieldInitials();
    v8.SetSilence(false);
    wait(0.5);
    v33:PCViewStop();
end;
v0.GetStepDefinition = function(v134) --[[ Line: 1414 ]] --[[ Name: GetStepDefinition ]]
    -- upvalues: v131 (copy)
    return v131[v134];
end;
v0.RevealAR = function() --[[ Line: 1427 ]] --[[ Name: RevealAR ]]

end;
v0.HideAR = function() --[[ Line: 1434 ]] --[[ Name: HideAR ]]

end;
v0.GetStep = function() --[[ Line: 1440 ]] --[[ Name: GetStep ]]
    local v135 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v135 then
        return 0;
    else
        local l_DBQuest_0 = v135.DBQuest;
        if not l_DBQuest_0 then
            l_DBQuest_0 = {
                Step = 0
            };
            v135.DBQuest = l_DBQuest_0;
        end;
        return l_DBQuest_0.Step or 0;
    end;
end;
v0.InitStep = function(v137, v138) --[[ Line: 1458 ]] --[[ Name: InitStep ]]
    -- upvalues: v9 (copy), v131 (copy)
    local v139 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local l_DBQuest_1 = v139.DBQuest;
    if not l_DBQuest_1 then
        l_DBQuest_1 = {
            Step = 0
        };
        v139.DBQuest = l_DBQuest_1;
    end;
    if v137 <= l_DBQuest_1.Step then
        return;
    else
        l_DBQuest_1.Step = v137;
        if not v138 then
            v9.ClientCall("DigitalBeeEvent", "InitStep", {
                Step = v137
            });
        end;
        local v141 = v131[v137];
        if not v141 then
            error("no dbq step def " .. v137);
            return;
        else
            if v141.InitClient then
                v141.InitClient();
            end;
            return;
        end;
    end;
end;
v0.IncrementStep = function() --[[ Line: 1497 ]] --[[ Name: IncrementStep ]]
    -- upvalues: v0 (copy)
    local v142 = v0.GetStep();
    v0.InitStep(v142 + 1);
end;
v0.LoadPlayer = function() --[[ Line: 1505 ]] --[[ Name: LoadPlayer ]]
    -- upvalues: v131 (copy), v0 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).TypeInfo ~= "Main" then
        return;
    else
        local v143 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local l_DBQuest_2 = v143.DBQuest;
        if not l_DBQuest_2 then
            l_DBQuest_2 = {
                Step = 0
            };
            v143.DBQuest = l_DBQuest_2;
        end;
        local l_Step_0 = l_DBQuest_2.Step;
        local v146 = v131[l_Step_0];
        if not v146 then
            error("no dbq step def " .. l_Step_0);
            return;
        else
            v0.LoadScene();
            if v146.ReloadClient then
                v146.ReloadClient();
            end;
            return;
        end;
    end;
end;
return v0;