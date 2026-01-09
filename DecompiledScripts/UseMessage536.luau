local v0 = -1;
local v1 = nil;
local v2 = nil;
return function() --[[ Line: 18 ]] --[[ Name: getMsg ]]
    -- upvalues: v0 (ref), v2 (ref), v1 (ref)
    local v3 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v3 then
        return "Error";
    else
        local v4 = require(game.ReplicatedStorage.StickerSeeker);
        local v5 = v4.ResolveQuestState(v3);
        if v5 == "No Sticker-Seeker Equipped" then
            return "You must equip the Sticker-Seeker to use the Sticker-Seeker Quest Machine", "Red", true, true;
        else
            local v6 = v4.GetQuestID(v3);
            if v5 == "No Quest" then
                return "Begin a Sticker-Seeker Quest (Rank " .. tostring(v6) .. ")";
            elseif v5 == "Quest Complete" then
                return "Turn in your Sticker-Seeker Quest";
            elseif v5 == "Quest Unfinished" then
                local v7 = tick();
                local v8 = v7 - v0;
                v0 = v7;
                if v8 > 1 then
                    v2 = v7 + 2;
                    v1 = "Your Sticker-Seeker quest is in progress...";
                    return v1, nil, true, true;
                else
                    if v2 < v7 then
                        v2 = 1e999;
                        local v9, v10, v11 = require(game.ReplicatedStorage.StickerSeeker.StickerSeekerRewardGen).GetNextEggInfo(v3);
                        if not v9 then
                            v1 = "You've earned all the Eggs!";
                        elseif v10 == 1 then
                            v1 = "Next Egg Reward: " .. v9 .. " Egg at Rank " .. tostring(v11);
                        else
                            v1 = "Next Egg Reward: " .. tostring(v10) .. " " .. v9 .. " Eggs at Rank " .. tostring(v11);
                        end;
                    end;
                    return v1, nil, true, true;
                end;
            else
                return "Error";
            end;
        end;
    end;
end;