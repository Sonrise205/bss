local v0 = {};
local l_TeleportService_0 = game:GetService("TeleportService");
local v2 = {
    ["601130232"] = {
        Main = 1537690962, 
        ["Hive Hub"] = 15579077077, 
        ["Classic Minigame"] = 17579225831, 
        ["Retro Challenge Lobby"] = 17579226768
    }, 
    ["644059407"] = {
        Main = 1711225832, 
        ["Hive Hub"] = 15476489646, 
        ["Classic Minigame"] = 17506526270, 
        ["Retro Challenge Lobby"] = 17573622029
    }, 
    ["1285891599"] = {
        Main = 3700201215, 
        ["Hive Hub"] = 15571389450, 
        ["Classic Minigame"] = 17582544260, 
        ["Retro Challenge Lobby"] = 17582551139
    }, 
    ["1354624888"] = {
        Main = 4079902982, 
        ["Hive Hub"] = 15679230881, 
        ["Classic Minigame"] = 17584373364, 
        ["Retro Challenge Lobby"] = 17584383523
    }, 
    ["1289954547"] = {
        Main = 3719762683, 
        ["Hive Hub"] = 15763567572, 
        ["Classic Minigame"] = 17584365319, 
        ["Retro Challenge Lobby"] = 114856167985827
    }, 
    ["1595763241"] = {
        Main = 4761362334
    }
};
local v3 = {
    ["601130232"] = "Release", 
    ["644059407"] = "Buzz", 
    ["1285891599"] = "Buzztest2", 
    ["1354624888"] = "Test Group", 
    ["1289954547"] = "Public Test Realm", 
    ["1595763241"] = "Roblox Test Place"
};
local v4 = {};
local v5 = {};
local v6 = {};
for v7, v8 in pairs(v2) do
    for v9, v10 in pairs(v8) do
        local v11 = tostring(v10);
        v5[v11] = v7;
        v6[v11] = v9;
    end;
end;
v0.GetPlaceType = function() --[[ Line: 85 ]] --[[ Name: GetPlaceType ]]
    -- upvalues: v6 (copy)
    return v6[tostring(game.PlaceId)] or "Main";
end;
v0.CheckExperienceWhitelist = function(v12) --[[ Line: 90 ]] --[[ Name: CheckExperienceWhitelist ]]
    -- upvalues: v0 (copy), v4 (copy)
    local v13 = v4[v0.GetExperienceName()];
    if not v13 then
        return true;
    else
        local v14 = v13[tostring(v12.UserId)];
        print("userId", v12.UserId, "whitelist", v4);
        if not v14 then
            v12:Kick("You do not have permissions to access this experience");
        end;
        return v14;
    end;
end;
v0.GetExperiencePlaceMap = function() --[[ Line: 112 ]] --[[ Name: GetExperiencePlaceMap ]]
    -- upvalues: v5 (copy), v2 (copy)
    return v2[v5[tostring(game.PlaceId)]];
end;
v0.GetExperienceID = function() --[[ Line: 126 ]] --[[ Name: GetExperienceID ]]
    -- upvalues: v5 (copy)
    return (tonumber(v5[tostring(game.PlaceId)]));
end;
v0.GetExperienceName = function() --[[ Line: 133 ]] --[[ Name: GetExperienceName ]]
    -- upvalues: v5 (copy), v3 (copy)
    return v3[v5[tostring(game.PlaceId)]];
end;
v0.GetPlaceTypeID = function(v15) --[[ Line: 140 ]] --[[ Name: GetPlaceTypeID ]]
    -- upvalues: v0 (copy)
    return v0.GetExperiencePlaceMap()[v15];
end;
local v16 = {};
v0.TeleportPlayer = function(v17, v18, v19) --[[ Line: 151 ]] --[[ Name: TeleportPlayer ]]
    -- upvalues: v16 (copy), v0 (copy), l_TeleportService_0 (copy)
    local v20 = require(game.ServerStorage.PlayerTools);
    local v21 = v20.GetStats(v17);
    if not v21 then
        return false;
    elseif not v20.IsLoaded(v17) then
        return false;
    elseif v16[v17] then
        return;
    else
        if not v19 then
            v19 = v0.GetExperiencePlaceMap()[v18];
        end;
        require(game.ReplicatedStorage.Events).ServerCall("TeleportingToPlace", v17, v18, v19);
        local _ = v21.LiveSession;
        if not require(game.ServerStorage.PlayerSessionManager).RemovePlayer(v17, true) then
            warn("Could not teleport: PlayerManager could not remove player");
            return false;
        else
            print("trying to teleport player");
            v16[v17] = true;
            task.spawn(function() --[[ Line: 210 ]]
                -- upvalues: v17 (copy), l_TeleportService_0 (ref), v19 (ref), v16 (ref)
                wait(3);
                local v23 = 20;
                while v23 > 0 do
                    if not v17:IsDescendantOf(game) then
                        warn("player is no longer descendant of the game");
                        break;
                    else
                        local l_status_0, l_result_0 = pcall(function() --[[ Line: 221 ]]
                            -- upvalues: l_TeleportService_0 (ref), v19 (ref), v17 (ref)
                            l_TeleportService_0:Teleport(v19, v17);
                        end);
                        if l_status_0 then
                            print("successfully teleported player");
                            break;
                        else
                            warn(l_result_0);
                            wait(1);
                            v23 = v23 - 1;
                        end;
                    end;
                end;
                v16[v17] = nil;
            end);
            return;
        end;
    end;
end;
return v0;