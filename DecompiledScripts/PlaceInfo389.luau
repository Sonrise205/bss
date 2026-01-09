local v0 = {};
local v1 = require(game.ReplicatedStorage.TeleportManager);
local v2 = v1.GetPlaceType();
v0.IsMain = v2 == "Main";
v0.IsHiveHub = v2 == "Hive Hub";
v0.IsClassicMinigame = v2 == "Classic Minigame";
v0.PlaceType = v2;
game.ReplicatedFirst.PlaceType.Value = v2;
script.IsHiveHub.Value = v0.IsHiveHub;
script.IsClassicMinigame.Value = v0.IsClassicMinigame;
v0.IsReleaseGame = v1.GetExperienceID() == 601130232;
v0.ExperienceID = v1.GetExperienceID();
v0.ExperienceName = v1.GetExperienceName();
v0.IsPrivateTest = ({
    ["Test Group"] = true, 
    Buzz = true, 
    Buzztest2 = true
})[v0.ExperienceName] or false;
v0.IsTestPlace = v0.IsPrivateTest or v0.ExperienceName == "Public Test Realm";
local l_RunService_0 = game:GetService("RunService");
v0.IsStudio = l_RunService_0:IsStudio();
if not l_RunService_0:IsClient() then
    local function _() --[[ Line: 44 ]] --[[ Name: getServerType ]]
        if game.PrivateServerId ~= "" then
            if game.PrivateServerOwnerId ~= 0 then
                return "VIPServer";
            else
                return "ReservedServer";
            end;
        else
            return "StandardServer";
        end;
    end;
    v0.IsPublicServer = (if game.PrivateServerId ~= "" then game.PrivateServerOwnerId ~= 0 and "VIPServer" or "ReservedServer" else "StandardServer") == "StandardServer";
    script.IsPublicServer.Value = v0.IsPublicServer;
end;
return v0;