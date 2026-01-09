return function() --[[ Line: 2 ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return;
    elseif require(game.ReplicatedStorage.StickerStack.StickerStackMachine).IsAnimating() then
        return;
    elseif not require(game.ReplicatedStorage.StickerStack).IsOffCooldown(v0) then
        return;
    else
        require(game.ReplicatedStorage.StickerStack.StickerStackMachine).ToggleGui();
        return;
    end;
end;