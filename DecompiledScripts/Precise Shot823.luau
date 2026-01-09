local _ = {};
local _ = game:GetService("TweenService");
local v2 = {
    true, 
    true, 
    true
};
return function(v3) --[[ Line: 9 ]] --[[ Name: run ]]
    -- upvalues: v2 (copy)
    local v4 = require(game.ReplicatedStorage.LocalFX);
    local l_Start_0 = v3.Start;
    local l_Goal_0 = v3.Goal;
    local v7 = v3.Scale or 1;
    local v8 = {
        Purple = Color3.fromRGB(100, 50, 175), 
        Orange = Color3.fromRGB(175, 74, 56), 
        Red = Color3.fromRGB(223, 25, 32)
    };
    if v3.SoundSpeed then
        local v9 = require(game.ReplicatedStorage.SoundTools);
        local v10 = script.ShotSound:Clone();
        v10.PlaybackSpeed = v3.SoundSpeed;
        if v3.Volume then
            v10.Volume = v3.Volume;
        end;
        v9.Play(v10, v3.Start);
    end;
    local v11 = v3.AC or v2;
    if v11[3] then
        v4.ClientRun("BeamShot", {
            Start = l_Start_0, 
            Goal = l_Goal_0, 
            Color = v8.Purple, 
            Dur = 0.192, 
            Length = 4 * v7, 
            Radius = 2.25 * v7
        });
    end;
    if v11[2] then
        v4.ClientRun("BeamShot", {
            Start = l_Start_0, 
            Goal = l_Goal_0, 
            Color = v8.Orange, 
            Dur = 0.36, 
            Length = 14 * v7, 
            Radius = 0.5 * v7
        });
    end;
    if v11[1] then
        v4.ClientRun("BeamShot", {
            Start = l_Start_0, 
            Goal = l_Goal_0, 
            Color = v8.Red, 
            Dur = 0.264, 
            Length = 10 * v7, 
            Radius = 1.2 * v7
        });
    end;
end;