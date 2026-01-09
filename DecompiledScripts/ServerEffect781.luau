return function(v0) --[[ Line: 3 ]]
    script.Parent.CameraTarget.SoundNaughty:Play();
    require(game.ServerStorage.GameEffectsServer).Run({
        Type = "NaughtyList", 
        Player = v0
    });
end;