local v0 = {};
local v1 = {};
local v2 = 0;
local l_BuffSparkles_0 = script.BuffSparkles;
local v4 = nil;
v0.InitUpdateLoop = function() --[[ Line: 16 ]] --[[ Name: InitUpdateLoop ]]
    -- upvalues: v4 (ref), v0 (copy), v2 (ref)
    if v4 then
        return;
    else
        local v5 = 0;
        v4 = game:GetService("RunService").Stepped:Connect(function(v6) --[[ Line: 23 ]]
            -- upvalues: v5 (ref), v0 (ref), v2 (ref), v4 (ref)
            v5 = v5 + v6;
            if v5 < 0.2 then
                return;
            else
                v0.UpdateSparkles();
                if v2 <= 0 then
                    v4:Disconnect();
                    v4 = nil;
                end;
                return;
            end;
        end);
        return;
    end;
end;
v0.CreateSparkles = function(v7, v8, v9) --[[ Line: 40 ]] --[[ Name: CreateSparkles ]]
    -- upvalues: v2 (ref), l_BuffSparkles_0 (copy), v1 (ref), v0 (copy)
    if not v7 then
        return nil;
    elseif v2 >= 2500 then
        return nil;
    else
        local v10 = l_BuffSparkles_0:Clone();
        v10.Parent = v7;
        if v8 then
            v10.Color = ColorSequence.new(v8);
        end;
        if v9 == nil then
            v9 = 1;
        end;
        v1[v10] = time() + v9;
        v2 = v2 + 1;
        v0.InitUpdateLoop();
        return v10;
    end;
end;
v0.UpdateSparkles = function() --[[ Line: 67 ]] --[[ Name: UpdateSparkles ]]
    -- upvalues: v1 (ref), v2 (ref)
    local v11 = {};
    local v12 = time();
    for v13, v14 in pairs(v1) do
        if v14 + 1 < v12 then
            v13:Destroy();
            v2 = v2 - 1;
        else
            if v14 <= v12 then
                v13.Rate = 0;
            end;
            v11[v13] = v14;
        end;
    end;
    v1 = v11;
end;
v0.Update = function() --[[ Line: 89 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy)
    v0.UpdateSparkles();
end;
return v0;