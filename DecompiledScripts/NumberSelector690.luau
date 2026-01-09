local v0 = {};
local v1 = require(game.ReplicatedStorage.NumberCommas);
local v7 = {
    SetValue = function(v2, v3) --[[ Line: 17 ]]
        -- upvalues: v1 (copy)
        if v2.Max and v2.Max < v3 then
            v3 = v2.Max;
        elseif v2.Min and v3 < v2.Min then
            v3 = v2.Min;
        end;
        if v3 == v2.Value then
            return true;
        else
            v2.Value = v3;
            v2.Display.Text = v1(v3);
            if v2.ChangeCallback then
                v2.ChangeCallback(v3);
            end;
            return true;
        end;
    end, 
    SetBounds = function(v4, v5, v6) --[[ Line: 39 ]]
        v4.Max = v6 or v4.Max;
        v4.Min = v5 or v4.Min;
        v4:SetValue(v4.Value);
    end
};
v0.Make = function(v8, v9, v10, v11, v12, v13, v14) --[[ Line: 53 ]] --[[ Name: Make ]]
    -- upvalues: v7 (copy)
    if not v11 then
        v11 = 0;
    end;
    local v15 = {
        ButtonInc = v9, 
        ButtonDec = v10, 
        Min = v12, 
        Max = v13, 
        ChangeCallback = v14, 
        Display = v8
    };
    for v16, v17 in pairs(v7) do
        v15[v16] = v17;
    end;
    v15:SetValue(v11);
    local function v30(v18, v19) --[[ Line: 77 ]] --[[ Name: prepareButton ]]
        -- upvalues: v15 (copy)
        local v20 = nil;
        local v21 = 0;
        local v22 = 0;
        v18.InputBegan:Connect(function(v23) --[[ Line: 86 ]]
            -- upvalues: v20 (ref), v22 (ref), v21 (ref), v15 (ref), v19 (copy)
            if v23.UserInputState ~= Enum.UserInputState.Begin then
                return;
            elseif v20 ~= nil then
                return;
            else
                v20 = v23;
                local v24 = v22 + 1;
                v22 = v24;
                v21 = tick();
                v15:SetValue(v15.Value + v19);
                local v25 = 0.4;
                local l_v19_0 = v19;
                local v27 = v19 / 50;
                local _ = v15.Value;
                while true do
                    wait(v25);
                    if v20 == v23 and v24 == v22 then
                        v15:SetValue(v15.Value + l_v19_0);
                        v25 = v25 * 0.85;
                        if v25 < 0.02 then
                            v25 = 0.02;
                            l_v19_0 = math.floor((l_v19_0 + v27) / v19) * v19;
                            v27 = v27 * (math.pow(math.clamp((tick() - v21) / 8, 0, 1), 1) * 0.01 + 1.015);
                        end;
                    else
                        break;
                    end;
                end;
                return;
            end;
        end);
        v18.InputEnded:Connect(function(v29) --[[ Line: 156 ]]
            -- upvalues: v20 (ref)
            if v20 == v29 then
                v20 = nil;
            end;
        end);
    end;
    v30(v9, 1);
    v30(v10, -1);
    return v15;
end;
return v0;