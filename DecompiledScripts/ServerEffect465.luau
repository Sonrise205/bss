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
        return;
    end;
end;