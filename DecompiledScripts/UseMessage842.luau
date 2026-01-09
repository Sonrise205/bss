return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    elseif not require(game.ReplicatedStorage.StickerStack).IsOffCooldown(v0) then
        return "Your Sticker Stack Boost is Activated!", nil, true, true;
    elseif require(game.ReplicatedStorage.StickerStack.StickerStackMachine).IsAnimating() then
        return "Your Stickers are charging up the Stack...", nil, true, true;
    else
        return "Add a Sticker to the Sticker Stack", nil, false;
    end;
end;