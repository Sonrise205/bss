local v0 = {};
local l_TweenService_0 = game:GetService("TweenService");
local v2 = {};
v2.__index = v2;
v2.Complete = function(v3) --[[ Line: 14 ]] --[[ Name: Complete ]]
    if v3.Completed then
        return;
    else
        v3.Completed = true;
        if v3.OnComplete then
            for _, v5 in ipairs(v3.OnComplete) do
                v5();
            end;
        end;
        return;
    end;
end;
v2.DoOnComplete = function(v6, v7) --[[ Line: 24 ]] --[[ Name: DoOnComplete ]]
    if not v6.OnComplete then
        v6.OnComplete = {};
    end;
    table.insert(v6.OnComplete, v7);
end;
v2.Destroy = function(v8) --[[ Line: 34 ]] --[[ Name: Destroy ]]
    v8.Completed = true;
end;
local v9 = {};
v0.CutSceneToCFrame = function(v10) --[[ Line: 52 ]] --[[ Name: CutSceneToCFrame ]]
    if v10.Completed then
        return nil, true;
    else
        local v11 = tick() - v10.StartTick;
        if v10.Dur and v10.Dur < v11 then
            v10:Complete();
            return nil, true;
        else
            return v10:Update(v11);
        end;
    end;
end;
v0.Update = function() --[[ Line: 75 ]] --[[ Name: Update ]]
    -- upvalues: v9 (ref), v0 (copy)
    if #v9 == 0 then
        return nil;
    else
        local v12 = {};
        local v13 = nil;
        for v14, v15 in ipairs(v9) do
            local v16, v17 = v0.CutSceneToCFrame(v15);
            if not v17 then
                table.insert(v12, v15);
            end;
            if v16 then
                v13 = v16;
                for _ = v14 + 1, #v9 do
                    table.insert(v12, v15);
                end;
                break;
            end;
        end;
        v9 = v12;
        return v13;
    end;
end;
local function v23(v19, v20) --[[ Line: 120 ]] --[[ Name: _csZoomeDisplayUpdate ]]
    -- upvalues: l_TweenService_0 (copy)
    if v20 < v19.ZoomDur then
        local v21 = v20 / v19.ZoomDur;
        local l_l_TweenService_0_Value_0 = l_TweenService_0:GetValue(v21, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        return (v19.StartCF:Lerp(v19.GoalCF, l_l_TweenService_0_Value_0));
    else
        return v19.GoalCF;
    end;
end;
v0.ZoomDisplay = function(v24, v25, v26, v27, v28) --[[ Line: 134 ]] --[[ Name: ZoomDisplay ]]
    -- upvalues: v23 (copy), v2 (copy), v9 (ref)
    local v29 = require(script.Parent);
    if not v24 then
        v24 = v29.GetActiveCFrame();
    end;
    local v30 = {
        Alive = true, 
        StartTick = tick(), 
        Age = 0, 
        Dur = v26 + v27, 
        PrecedingCF = v29.GetActiveCFrame(), 
        StartCF = v24, 
        GoalCF = v25, 
        ZoomDur = v26, 
        ShowDur = v27, 
        Completed = false, 
        Update = v23
    };
    setmetatable(v30, v2);
    if v28 then
        v30:DoOnComplete(function() --[[ Line: 167 ]]
            -- upvalues: v29 (copy), v30 (copy)
            v29.GetActiveCamera().CFrame = v30.PrecedingCF;
        end);
    end;
    table.insert(v9, 1, v30);
    return v30;
end;
return v0;