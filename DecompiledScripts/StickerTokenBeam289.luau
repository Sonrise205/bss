return function(v0) --[[ Line: 5 ]] --[[ Name: run ]]
    local v1 = ((v0.EventId or 1) - 1) % 6 + 1;
    require(game.ReplicatedStorage.ParticleTools):MakeStickerGlob(v0.Pos[1], v0.Pos[2], 0.5, nil, 0.6, v1);
end;