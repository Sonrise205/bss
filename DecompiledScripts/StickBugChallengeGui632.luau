local v0 = {};
local v1 = require(game.ReplicatedStorage.TimeString);
local v2 = require(game.ReplicatedStorage.NumberCommas);
local v3 = nil;
local v4 = nil;
local v5 = -1;
v0.Init = function(v6) --[[ Line: 11 ]] --[[ Name: Init ]]
    -- upvalues: v3 (ref), v4 (ref)
    v3 = v6:WaitForChild("ChallengeInfo");
    v4 = v3:WaitForChild("SBChallengeInfo");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v3);
end;
v0.Start = function(v7, v8, v9) --[[ Line: 25 ]] --[[ Name: Start ]]
    -- upvalues: v3 (ref), v4 (ref), v5 (ref), v0 (copy), v1 (copy)
    task.spawn(function() --[[ Line: 27 ]]
        -- upvalues: v8 (ref), v3 (ref), v4 (ref), v5 (ref), v7 (copy), v0 (ref), v9 (copy), v1 (ref)
        if not v8 then
            v8 = 0;
        end;
        while not v3 do
            wait(1);
        end;
        v4.Visible = true;
        local v10 = v5 + 1;
        v5 = v10;
        local v11 = tick() + v7;
        v0.UpdateScore(v8);
        v0.UpdateTarget(v9, 1);
        v4:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
        task.spawn(function() --[[ Line: 54 ]]
            -- upvalues: v5 (ref), v10 (copy), v11 (copy), v4 (ref), v1 (ref), v0 (ref)
            while v5 == v10 do
                local v12 = v11 - tick();
                if v12 > 0 then
                    v4.TimeValue.Text = v1(v12);
                    wait(1);
                else
                    break;
                end;
            end;
            if v5 == v10 then
                v0.Stop();
            end;
        end);
    end);
end;
v0.UpdateScore = function(v13) --[[ Line: 85 ]] --[[ Name: UpdateScore ]]
    -- upvalues: v4 (ref), v2 (copy)
    if not v4 then
        return;
    else
        v4.ScoreValue.Text = v2(v13);
        return;
    end;
end;
v0.UpdateTarget = function(v14, v15) --[[ Line: 90 ]] --[[ Name: UpdateTarget ]]
    -- upvalues: v4 (ref)
    if not v4 then
        return;
    else
        v4.TargetValue.Text = "Lvl " .. v15 .. " at " .. v14;
        return;
    end;
end;
v0.Stop = function() --[[ Line: 99 ]] --[[ Name: Stop ]]
    -- upvalues: v5 (ref), v4 (ref)
    v5 = v5 + 1;
    if not v4 then
        return;
    else
        v4:TweenPosition(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() --[[ Line: 105 ]]
            -- upvalues: v4 (ref)
            v4.Visible = false;
        end);
        return;
    end;
end;
return v0;