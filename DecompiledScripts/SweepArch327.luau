local v0 = require(game.ReplicatedStorage.Particles.SweepArch);
return function(v1) --[[ Line: 3 ]] --[[ Name: run ]]
    -- upvalues: v0 (copy)
    v0.Make(v1.CF, v1.Length, v1.MinLength, v1.Angle, v1.Dur);
end;