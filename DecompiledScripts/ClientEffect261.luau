return function() --[[ Line: 3 ]] --[[ Name: run ]]
    script.Parent.DinnerPlate.FoodSound:Play();
    local v0 = require(game.ReplicatedStorage.CameraTools);
    local l_CameraTarget_0 = script.Parent.CameraTarget;
    local l_Position_0 = l_CameraTarget_0.Position;
    local _ = l_CameraTarget_0.CameraEat.WorldPosition;
    local v4 = CFrame.new(l_CameraTarget_0.CameraEat.WorldPosition, l_Position_0);
    local v5 = CFrame.new(l_CameraTarget_0.CameraEat2.WorldPosition, l_Position_0);
    local v6 = CFrame.new(l_CameraTarget_0.CameraEat3.WorldPosition, l_Position_0);
    spawn(function() --[[ Line: 14 ]]
        -- upvalues: v0 (copy), v4 (copy), v5 (copy), v6 (copy)
        local _ = v0.Cutscenes.ZoomDisplay(nil, v4, 0, 1, true);
        wait(0.27);
        local _ = v0.Cutscenes.ZoomDisplay(nil, v5, 0, 0.7, true);
        wait(0.27);
        local _ = v0.Cutscenes.ZoomDisplay(nil, v6, 0, 0.41, true);
    end);
end;