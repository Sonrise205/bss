local l_Value_0 = script.Parent.AmuletType.Value;
return function(v1) --[[ Line: 4 ]]
    -- upvalues: l_Value_0 (copy)
    local v2 = require(game.ServerStorage.PlayerStatManager).GetStats(v1);
    if not v2 then
        return false;
    else
        local v3 = math.min(require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(v2) / 45, 1);
        require(game.ServerStorage.AmuletManager).RewardWithOffer(v1, {
            require(game.ReplicatedStorage.Amulets).Generate(l_Value_0, v3, true)
        }, "You created a...");
        script.Parent.Star.Sound:Play();
        task.spawn(function() --[[ Line: 26 ]]
            -- upvalues: v1 (copy)
            wait(0.5);
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "StickerTokenEvent", 
                Chance = 1.0E-4, 
                Sticker = "Cyan Star", 
                Target = v1, 
                Pos = script.Parent.Star.Position + Vector3.new(0, 8, 0, 0), 
                TokenPos = Vector3.new(147.7530059814453, 64.67500305175781, 317.46099853515625, 0), 
                Dur = 86400, 
                Source = "Diamond Star Amulet Generator", 
                AlwaysCollect = true, 
                Msg = "Oh! The Generator spawned something weird."
            });
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "StickerTokenEvent", 
                Chance = 1.0E-6, 
                Sticker = "Star Cub Skin", 
                Target = v1, 
                Pos = script.Parent.Star.Position + Vector3.new(0, 8, 0, 0), 
                TokenPos = Vector3.new(147.7530059814453, 64.67500305175781, 317.46099853515625, 0), 
                Dur = 86400, 
                Source = "Diamond Star Amulet Generator", 
                AlwaysCollect = true, 
                Msg = "Oh! The Generator spawned something weird."
            });
        end);
        return;
    end;
end;