local v0 = {};
local v1 = nil;
local v2 = nil;
v0.Init = function() --[[ Line: 8 ]] --[[ Name: Init ]]
    -- upvalues: v2 (ref), v1 (ref)
end;
v0.Update = function() --[[ Line: 21 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy), v2 (ref), v1 (ref)
    v0.Init();
    if not v2 then
        return;
    elseif not v1 then
        return;
    elseif require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideAds", false) then
        v2.Parent = game.ReplicatedStorage;
        v1.Parent = game.ReplicatedStorage;
        return;
    else
        v2.Parent = workspace;
        v1.Parent = workspace;
        return;
    end;
end;
return v0;