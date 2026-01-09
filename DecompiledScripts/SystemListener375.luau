local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.AlertBoxes);
local v4 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.ClientScripts.MonsterTimers);
local function v9(v6) --[[ Line: 13 ]] --[[ Name: reinitBeequips ]]
    -- upvalues: v4 (copy)
    local v7 = require(game.ReplicatedStorage.Beequips);
    local v8 = v4:Get();
    if not v8 then
        return;
    else
        v7.InitializePlayerStatClasses(v8);
        if v6.UpdateBeequipHiveView then
            require(game.ReplicatedStorage.Beequips.BeequipHiveView).Update(true, false);
            require(game.ReplicatedStorage.Gui.BeeInspector).UpdateStatBoxToActiveSlot();
        end;
        return;
    end;
end;
local _ = function(_) --[[ Line: 34 ]] --[[ Name: reinitStickers ]]
    -- upvalues: v4 (copy)
    local v11 = require(game.ReplicatedStorage.Stickers);
    local v12 = v4:Get();
    v11.InitializePlayerStatClasses(v12);
end;
v1.ClientListen("ClientPrint", function(v14) --[[ Line: 40 ]]
    print(v14);
end);
local v15 = require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame";
v1.ClientListen("ServerSystemEvent", function(v16, v17) --[[ Line: 50 ]]
    -- upvalues: v9 (copy), v15 (copy), v2 (copy), v4 (copy)
    local v18 = require(game.ReplicatedStorage.ClientStatCache);
    v18:Get();
    if v16 == "CacheReset" then
        v18:FullReset(v17);
        v9(v17);
        require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        require(game.ReplicatedStorage.Gui.EggMenu).Update();
        require(game.ReplicatedStorage.Gui.CubMenu).Update();
        require(game.ReplicatedStorage.Gui.ShopMenu).Update();
        if v15 then
            require(game.ReplicatedStorage.Gui.RetroChallengeGui).Refresh();
            return;
        end;
    elseif v16 == "CacheResetStat" then
        local _ = v2:Get();
        local l_Path_0 = v17.Path;
        local l_Value_0 = v17.Value;
        v4:Set(l_Path_0, l_Value_0);
        if l_Path_0 == nil or v17.UpdatesBeequips then
            v9(v17);
        end;
        if l_Path_0 == nil or v17.UpdatesStickers then
            local v22 = require(game.ReplicatedStorage.Stickers);
            local v23 = v4:Get();
            v22.InitializePlayerStatClasses(v23);
        end;
        if v17.UpdateQuestMenu then
            require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        end;
        if v17.UpdateEggMenu then
            require(game.ReplicatedStorage.Gui.EggMenu).Update();
        end;
        if v17.UpdateCubMenu then
            require(game.ReplicatedStorage.Gui.CubMenu).Update();
        end;
        if v17.UpdateBeequipsMenus then
            require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        end;
        if v17.UpdateStickerMenus then
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
            return;
        end;
    elseif v16 == "FullCacheReset" then
        v4:FullReset(v17);
        v9(v17);
        local v24 = require(game.ReplicatedStorage.Stickers);
        local v25 = v4:Get();
        v24.InitializePlayerStatClasses(v25);
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        require(game.ReplicatedStorage.Gui.EggMenu).Update();
        require(game.ReplicatedStorage.Gui.CubMenu).Update();
        require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
        if v15 then
            require(game.ReplicatedStorage.Gui.RetroChallengeGui).Refresh();
            return;
        end;
    elseif v16 == "AlertShopMenu" then
        require(game.ReplicatedStorage.Gui.ShopMenu).Alert();
    end;
end);
return v0;