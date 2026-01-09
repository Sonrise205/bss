local _ = {};
local v1 = require(game.ReplicatedStorage.ParticleTools);
return function(v2) --[[ Line: 5 ]] --[[ Name: run ]]
    -- upvalues: v1 (copy)
    local l_Radius_0 = v2.Radius;
    local v4 = Vector3.new(l_Radius_0, l_Radius_0, 2);
    v1:MakeShockwave(v2.Pos, 48, 10, 2, game.ReplicatedStorage.ParticleTools.Ripple, Vector3.new(0.009999999776482582, 0.009999999776482582, 10, 0), v4);
end;