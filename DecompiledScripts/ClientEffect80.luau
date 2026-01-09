return function() --[[ Line: 3 ]] --[[ Name: run ]]
    script.Parent.CameraTarget.SoundAhh:Play();
    local v0 = require(game.ReplicatedStorage.CameraTools);
    local l_CameraTarget_0 = script.Parent.CameraTarget;
    local l_Position_0 = l_CameraTarget_0.Position;
    local _ = l_CameraTarget_0.CameraStart.WorldPosition;
    local l_WorldPosition_1 = l_CameraTarget_0.CameraPosClose.WorldPosition;
    local v5 = CFrame.new(l_WorldPosition_1, l_Position_0);
    local _ = v0.Cutscenes.ZoomDisplay(nil, v5, 1, 1.5, true);
end;