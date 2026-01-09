return function() --[[ Line: 3 ]] --[[ Name: run ]]
    local _ = require(game.ReplicatedStorage.CameraTools);
    local l_CameraTarget_0 = script.Parent.CameraTarget;
    local l_Position_0 = l_CameraTarget_0.Position;
    local _ = l_CameraTarget_0.CameraStart.WorldPosition;
    local l_WorldPosition_1 = l_CameraTarget_0.CameraPos.WorldPosition;
    local _ = CFrame.new(l_WorldPosition_1, l_Position_0);
end;