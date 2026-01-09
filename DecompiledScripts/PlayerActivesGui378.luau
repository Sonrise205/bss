local v0 = {};
local _ = require(game.ReplicatedStorage.PlayerActives);
local _ = require(script.PAGuiTiles);
local v3 = require(script.PAGuiGrid);
local v4 = nil;
v0.Init = function(v5) --[[ Line: 27 ]] --[[ Name: Init ]]
    -- upvalues: v3 (copy), v4 (ref)
    local v6 = v3.new({
        Name = "PlayerActivesGui"
    });
    v6:ClientLoad();
    v6:AddToScreen(v5);
    v4 = v6;
    return v6;
end;
v0.GetActive = function() --[[ Line: 55 ]] --[[ Name: GetActive ]]
    -- upvalues: v4 (ref)
    return v4;
end;
v0.Update = function() --[[ Line: 59 ]] --[[ Name: Update ]]

end;
v0.UpdateEggTypeCount = function(v7, _) --[[ Line: 65 ]] --[[ Name: UpdateEggTypeCount ]]
    -- upvalues: v4 (ref)
    if not v4 then
        return;
    else
        local v9 = require(game.ReplicatedStorage.EggTypes).Get(v7);
        if not v9 or not v9.PlayerActive then
            return;
        else
            local l_v4_PlayerActiveTile_0 = v4:GetPlayerActiveTile(v9.PlayerActive);
            if not l_v4_PlayerActiveTile_0 then
                return;
            else
                l_v4_PlayerActiveTile_0:ResolveCount();
                return;
            end;
        end;
    end;
end;
return v0;