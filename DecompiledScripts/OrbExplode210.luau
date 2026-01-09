local _ = {};
local _ = require(game.ReplicatedStorage.ParticleTools);
local v2 = require(game.ReplicatedStorage.Utils.Easing);
local _ = function(_) --[[ Line: 8 ]] --[[ Name: elasticEaseOut ]]
    -- upvalues: v2 (copy)
    return v2.inElastic();
end;
local v5 = nil;
local function _(v6) --[[ Line: 35 ]] --[[ Name: pushOrb ]]
    -- upvalues: v5 (ref)
    table.insert(v5, v6);
end;
local function v18(v8) --[[ Line: 42 ]] --[[ Name: updateOrbs ]]
    -- upvalues: v5 (ref), v2 (copy)
    local v9 = {};
    for _, v11 in ipairs(v5) do
        local v12 = v11.Age + v8;
        v11.Age = v12;
        local l_Dur_0 = v11.Dur;
        if l_Dur_0 < v12 then
            v11.Orb:Destroy();
            v11.ForceField:Destroy();
        else
            local _ = v12 / v11.Dur;
            local v15 = v2.outElastic(v12, 0, 1, l_Dur_0 * 0.6, 0.05, 0.4);
            local v16 = v11.Diameter * (0.1 + 0.9 * v15);
            v11.ForceField.Size = Vector3.new(v16, v16, v16);
            v11.ForceField.Transparency = math.min(1, (math.pow(v12 / (l_Dur_0 * 0.6), 0.1)));
            local v17 = v2.outQuint(v12, 0, 1, l_Dur_0);
            v16 = v11.Diameter * 0.8 * (0.1 + 0.9 * v17);
            v11.Orb.Size = Vector3.new(v16, v16, v16);
            v11.Orb.Transparency = v17;
            table.insert(v9, v11);
        end;
    end;
    v5 = v9;
end;
local function _() --[[ Line: 90 ]] --[[ Name: initiate ]]
    -- upvalues: v5 (ref), v18 (copy)
    v5 = {};
    game:GetService("RunService").RenderStepped:Connect(v18);
end;
return function(v20) --[[ Line: 102 ]] --[[ Name: run ]]
    -- upvalues: v5 (ref), v18 (copy)
    if not v5 then
        v5 = {};
        game:GetService("RunService").RenderStepped:Connect(v18);
    end;
    local l_Pos_0 = v20.Pos;
    local v22 = v20.Color or Color3.fromRGB(255, 255, 255);
    local v23 = v20.Radius or 20;
    local v24 = v23 + v23;
    local v25 = script.Orb:Clone();
    v25.Color = v22;
    v25.Size = Vector3.new(v24 * 0.8 * 0.1, v24 * 0.8 * 0.1, v24 * 0.8 * 0.1);
    v25.Position = l_Pos_0;
    v25.Material = Enum.Material.Neon;
    v25.Parent = game.Workspace.Particles;
    local v26 = script.Orb:Clone();
    v26.Color = v22;
    v26.Size = Vector3.new(v24 * 0.1, v24 * 0.1, v24 * 0.1);
    v26.Position = l_Pos_0;
    v26.Parent = game.Workspace.Particles;
    local v27 = v20.Dur or 2;
    local v28 = {
        Age = 0, 
        Dur = v27, 
        Diameter = v24, 
        Orb = v25, 
        ForceField = v26
    };
    table.insert(v5, v28);
end;