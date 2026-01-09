local _ = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local v3 = {
    FALL_DUR = 5, 
    COLLECTIBLE_DUR = 3
};
local v4 = nil;
local v5 = nil;
local v6 = nil;
v3.Init = function() --[[ Line: 18 ]] --[[ Name: Init ]]
    -- upvalues: v5 (ref), v4 (ref), v6 (ref), v3 (copy)
    if v5 then
        return;
    else
        if not v4 then
            v4 = Instance.new("Folder");
            v4.Name = "Snowflakes";
            v4.Parent = workspace.Particles;
        end;
        v5 = {};
        v6 = game:GetService("RunService").RenderStepped:Connect(function(_) --[[ Line: 33 ]]
            -- upvalues: v5 (ref), v3 (ref), v6 (ref)
            local v8 = {};
            for _, v10 in ipairs(v5) do
                local v11 = tick() - v10.Start;
                if v11 < v3.FALL_DUR then
                    local v12 = v11 / v3.FALL_DUR;
                    local v13 = v10.PosStart:Lerp(v10.Pos, v12);
                    v10.Part.CFrame = CFrame.new(v13);
                    local v14 = math.cos(v11 * 6) * 0.3;
                    v10.Icon.Position = UDim2.new(v14 + 0.5, 0, 0.5, 0);
                    table.insert(v8, v10);
                else
                    v10.Part:Destroy();
                end;
            end;
            if #v8 <= 0 then
                v6:Disconnect();
                v6 = nil;
                v5 = nil;
                return;
            else
                v5 = v8;
                return;
            end;
        end);
        return;
    end;
end;
v3.Run = function(v15) --[[ Line: 90 ]] --[[ Name: Run ]]
    -- upvalues: v3 (copy), v4 (ref), v5 (ref)
    v3.Init();
    local l_Pos_0 = v15.Pos;
    local v17 = l_Pos_0 + Vector3.new(0, 100, 0, 0);
    local v18 = {
        Part = nil, 
        Start = tick(), 
        PosStart = v17, 
        Pos = l_Pos_0
    };
    local v19 = script.SnowflakePart:Clone();
    v19.CFrame = CFrame.new(v17);
    v19.Parent = v4;
    v18.Part = v19;
    v18.Icon = v19.Attachment.BillboardGui.ImageLabel;
    table.insert(v5, v18);
end;
return v3;