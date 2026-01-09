local v0 = {};
local _ = require(game.ReplicatedStorage.MemoryMatchGameTypes);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = false;
local v4 = nil;
v0.SetActiveGame = function(v5) --[[ Line: 13 ]] --[[ Name: SetActiveGame ]]
    -- upvalues: v0 (copy), v4 (ref)
    v0.InitListeners();
    v4 = v5;
end;
v0.InitListeners = function() --[[ Line: 18 ]] --[[ Name: InitListeners ]]
    -- upvalues: v3 (ref), v4 (ref), v2 (copy)
    if v3 then
        return;
    else
        v3 = true;
        local v7 = {
            RevealTile = function(v6) --[[ Line: 25 ]]
                -- upvalues: v4 (ref)
                if not v4 then
                    return;
                else
                    v4:RegisterTileRevealed(v6.TileIndex, v6.TileType);
                    return;
                end;
            end
        };
        v2.ClientListen("MemoryMatchEvent", function(v8) --[[ Line: 43 ]]
            -- upvalues: v7 (copy)
            v7[v8.Action](v8);
        end);
        return;
    end;
end;
return v0;