return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    if require(game.ReplicatedStorage.LocalCameraTools).GetActiveCamState() == "XmasTree" then
        return "Exit Beesmas Tree", "Red";
    else
        return "View Beesmas Tree";
    end;
end;