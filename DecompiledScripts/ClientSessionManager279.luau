local v0 = {};
local v1 = require(game.ReplicatedFirst.PlaceInfo);
v0.Init = function() --[[ Line: 15 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    print("server version: " .. game.Workspace:WaitForChild("ServerVersion").Value);
    local v2 = require(game.ReplicatedStorage.CameraTools);
    v2.DisablePlayerMovement();
    local v3 = require(script.ClientGuiManager);
    v3.PreloadAssets();
    v3.Init();
    v0.InitSystemsPreFileLoad();
    v0._InitListeners();
    require(game.ReplicatedStorage.Events).ClientCall("ClientSetUpListeners");
    require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    v0.InitSystemsPostFileLoad();
    v3.EndLoadingSequence();
    v2.EnablePlayerMovement();
end;
v0._InitListeners = function() --[[ Line: 69 ]] --[[ Name: _InitListeners ]]
    local l_Listeners_0 = game:GetService("ReplicatedStorage"):WaitForChild("ClientScripts"):WaitForChild("Listeners");
    local v5 = {};
    for _, v7 in ipairs(l_Listeners_0:GetChildren()) do
        v5[v7.Name] = require(v7);
    end;
end;
v0.InitSystemsPreFileLoad = function() --[[ Line: 83 ]] --[[ Name: InitSystemsPreFileLoad ]]
    -- upvalues: v1 (copy)
    require(game.ReplicatedStorage.CharacterGui).ClientInit();
    require(game.ReplicatedStorage.LocalFX).ClientInit();
    require(game.ReplicatedStorage.LocalPlanters).RegisterListeners();
    require(game.ReplicatedStorage.LocalPuffshrooms).Init();
    require(game.ReplicatedStorage.LocalFlyingEntity).ClientInit();
    require(game.ReplicatedStorage.Gui.MonsterGui).ClientInit();
    require(game.ReplicatedStorage.CollectiblesAnimator).Init();
    require(game.ReplicatedStorage.LocalBalloons).Init();
    require(game.ReplicatedStorage.LocalAmulets).Init();
    require(game.ReplicatedStorage.DupedTokensAnimator).Init();
    require(game.ReplicatedStorage.FieldCorruptionAnimator).Init();
    require(game.ReplicatedStorage.Stickers.HiddenStickers).ClientInit();
    require(game.ReplicatedStorage.Stickers.StickerPrinters).InitListeners();
    if v1.PlaceType == "Classic Minigame" then
        require(game.ReplicatedStorage.LocalBrickBlooms).Init();
    end;
    require(game.ReplicatedStorage.LocalPoppablePlants).Init();
    require(game.ReplicatedStorage.ClientGlobalChat).Init();
    require(game.ReplicatedStorage.ClientScripts.LocalPartTools).HideSproutsOnLoad();
    require(game.ReplicatedStorage.Gui.ServerShutdownGui).Init();
end;
v0.InitSystemsPostFileLoad = function() --[[ Line: 176 ]] --[[ Name: InitSystemsPostFileLoad ]]
    -- upvalues: v1 (copy)
    require(game.ReplicatedStorage.Collectors.LocalCollect).Init();
    require(game.ReplicatedStorage.LocalNectarPots).Init();
    require(game.ReplicatedStorage.LocalBees).Init();
    require(game.ReplicatedStorage.ShopTools.CyclingShopTools).ClientInit();
    require(game.ReplicatedStorage.LocalAnimation.LocalRoboBearNPC).Init();
    require(game.ReplicatedStorage.ClientScripts.LocalPartTools).InitLocalPartsPostLoad();
    require(game.ReplicatedStorage.LocalAnimation.LocalBees).Init();
    if game.ReplicatedFirst.IsBeesmas.Value then
        require(game.ReplicatedStorage.BeesmasDecorations2020).ClientInit();
        require(game.ReplicatedStorage.XmasTreeTools).LocalInit();
    end;
    task.spawn(function() --[[ Line: 223 ]]
        pcall(function() --[[ Line: 224 ]]
            require(game.ReplicatedStorage.StickerStack.StickerStackMachine).InitModel();
        end);
    end);
    spawn(function() --[[ Line: 230 ]]
        wait(2);
        require(game.ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles();
    end);
    spawn(function() --[[ Line: 236 ]]
        workspace:WaitForChild("GlitchParticlesFolder").ChildAdded:Connect(function(v8) --[[ Line: 238 ]]
            if not require(game.ReplicatedStorage.GlitchFX).IsEnabled() then
                v8:Destroy();
            end;
        end);
    end);
    if not v1.IsHiveHub then
        spawn(function() --[[ Line: 250 ]]
            local l_CloverFieldWallDoor_0 = workspace.Map.Ground:FindFirstChild("CloverFieldWallDoor");
            if not l_CloverFieldWallDoor_0 then
                return;
            else
                local _ = {};
                local v11 = Color3.fromRGB(38, 255, 31);
                local v12 = 0;
                while wait(0.2) do
                    local v13 = (math.sin(v12 * 25 + 11.1) + 1) * 127.5;
                    local v14 = (math.cos(v12 * 11.5213) + 1) * 127.5;
                    local v15 = (math.sin(v12 * 6.1415) + 1) * 127.5;
                    l_CloverFieldWallDoor_0.Color = Color3.fromRGB(v13, v14, v15):Lerp(v11, 0.6);
                    v12 = v12 + 0.025;
                end;
                return;
            end;
        end);
    end;
    if game.ReplicatedFirst.IsBeesmas.Value then
        require(game.ReplicatedStorage.BeesmasDecorations2020).ClientInit();
        require(game.ReplicatedStorage.XmasTreeTools).LocalInit();
    end;
    require(game.ReplicatedStorage.ImmersiveAdTools).Update();
    pcall(function() --[[ Line: 298 ]]
        local v16 = workspace:WaitForChild("MonsterBarriers", 5);
        if v16 then
            v16.Parent = game.ReplicatedStorage;
        end;
    end);
end;
return v0;