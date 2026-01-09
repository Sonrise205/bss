return function(v0) --[[ Line: 6 ]]
    local v1 = require(game.ServerStorage.PlayerStatManager).GetStats(v0);
    if not v1 then
        return false;
    else
        local v2 = v1.Totals.ToyUses["Moon Amulet Generator"] or 0;
        local v3 = math.min(1, v2 / 40);
        local v4 = nil;
        v4 = v2 < 10 and "\240\159\140\153 The moon seems to grow brighter... \240\159\140\153" or "\240\159\140\153 The moon seems happy! \240\159\140\153";
        require(game.ServerStorage.PlayerTools).Alert(v0, v4, "Gold");
        require(game.ServerStorage.AmuletManager).RewardWithOffer(v0, {
            require(game.ReplicatedStorage.Amulets).Generate("Moon Amulet", v3, true)
        }, "You created a...");
        script.Parent.Moon.Sound:Play();
        return;
    end;
end;