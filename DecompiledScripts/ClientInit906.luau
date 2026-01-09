local _ = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.Activatables);
local _ = require(game.ReplicatedStorage.NPCs);
local v3 = require(game.ReplicatedFirst.PlaceInfo);
print("server version: " .. game.Workspace:WaitForChild("ServerVersion").Value);
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false);
print("place version: " .. game.PlaceVersion);
require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
require(game.ReplicatedStorage.Collectors.LocalCollect).Init();
require(game.ReplicatedStorage.CollectiblesAnimator).Init();
require(game.ReplicatedStorage.LocalFX).ClientInit();
require(game.ReplicatedStorage.CharacterGui).ClientInit();
require(game.ReplicatedStorage.LocalPlanters).RegisterListeners();
require(game.ReplicatedStorage.LocalPuffshrooms).Init();
require(game.ReplicatedStorage.LocalBalloons).Init();
require(game.ReplicatedStorage.LocalNectarPots).Init();
require(game.ReplicatedStorage.LocalAmulets).Init();
require(game.ReplicatedStorage.LocalBees).Init();
require(game.ReplicatedStorage.ShopTools.CyclingShopTools).ClientInit();
require(game.ReplicatedStorage.LocalFlyingEntity).ClientInit();
require(game.ReplicatedStorage.Gui.MonsterGui).ClientInit();
require(game.ReplicatedStorage.LocalAnimation.LocalRoboBearNPC).Init();
require(game.ReplicatedStorage.DupedTokensAnimator).Init();
require(game.ReplicatedStorage.FieldCorruptionAnimator).Init();
require(game.ReplicatedStorage.Stickers.HiddenStickers).ClientInit();
if v3.PlaceType == "Classic Minigame" then
    require(game.ReplicatedStorage.LocalBrickBlooms).Init();
end;
task.spawn(function() --[[ Line: 84 ]]
    pcall(function() --[[ Line: 85 ]]
        require(game.ReplicatedStorage.StickerStack.StickerStackMachine).InitModel();
    end);
end);
spawn(function() --[[ Line: 91 ]]
    wait(2);
    require(game.ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles();
end);
spawn(function() --[[ Line: 99 ]]
    workspace:WaitForChild("GlitchParticlesFolder").ChildAdded:Connect(function(v4) --[[ Line: 101 ]]
        if not require(game.ReplicatedStorage.GlitchFX).IsEnabled() then
            v4:Destroy();
        end;
    end);
end);
if not v3.IsHiveHub then
    spawn(function() --[[ Line: 115 ]]
        local l_CloverFieldWallDoor_0 = workspace.Map.Ground:FindFirstChild("CloverFieldWallDoor");
        if not l_CloverFieldWallDoor_0 then
            return;
        else
            local _ = {};
            local v7 = Color3.fromRGB(38, 255, 31);
            local v8 = 0;
            while wait(0.2) do
                local v9 = (math.sin(v8 * 25 + 11.1) + 1) * 127.5;
                local v10 = (math.cos(v8 * 11.5213) + 1) * 127.5;
                local v11 = (math.sin(v8 * 6.1415) + 1) * 127.5;
                l_CloverFieldWallDoor_0.Color = Color3.fromRGB(v9, v10, v11):Lerp(v7, 0.6);
                v8 = v8 + 0.025;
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
pcall(function() --[[ Line: 161 ]]
    local v12 = workspace:WaitForChild("MonsterBarriers", 5);
    if v12 then
        v12.Parent = game.ReplicatedStorage;
    end;
end);