local v0 = require(game.ReplicatedStorage.CameraTools);
local l_Init_0 = script:WaitForChild("Init");
local l_Update_0 = script:WaitForChild("Update");
l_Init_0.OnInvoke = function(_, _) --[[ Line: 6 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v0 (copy)
    v0.CameraType = "Custom";
end;
l_Update_0.OnInvoke = function(_, _) --[[ Line: 12 ]] --[[ Name: OnInvoke ]]

end;
l_Init_0.OnInvoke = function(_, _) --[[ Line: 16 ]] --[[ Name: OnInvoke ]]
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
end;
script.Close.OnInvoke = function(_, _) --[[ Line: 25 ]] --[[ Name: OnInvoke ]]
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
end;