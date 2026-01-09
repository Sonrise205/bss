local v0 = {};
v0.__index = v0;
local l_BeequipStatsBoxProto_0 = script.BeequipStatsBoxProto;
local v2 = l_BeequipStatsBoxProto_0:Clone();
local l_StatRow_0 = v2.StatRow;
local l_StatRow_1 = l_BeequipStatsBoxProto_0.StatRow;
l_StatRow_1.BackgroundTransparency = 0;
local _ = l_StatRow_1.Size.X.Offset;
local l_Offset_1 = l_StatRow_1.Position.Y.Offset;
local _ = l_StatRow_1.Position.X.Offset;
local _ = l_StatRow_1.Size.X.Offset;
local _ = l_StatRow_1.Size.Y.Offset;
local _ = l_Offset_1 * 0.5;
local v11 = Color3.fromRGB(197, 255, 202);
local v12 = Color3.fromRGB(45, 80, 59);
local v13 = Color3.fromRGB(255, 211, 211);
local v14 = Color3.fromRGB(80, 19, 19);
local v15 = Color3.fromRGB(255, 236, 137);
local v16 = Color3.fromRGB(126, 116, 69);
v0.new = function(v17, v18) --[[ Line: 55 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v19 = {
        File = nil, 
        Gui = nil, 
        Unscaled = v18
    };
    setmetatable(v19, v0);
    v19:SetBeequipFile(v17);
    return v19;
end;
v0.GetProtoGui = function(v20) --[[ Line: 73 ]] --[[ Name: GetProtoGui ]]
    -- upvalues: v2 (copy), l_BeequipStatsBoxProto_0 (copy)
    if v20.Unscaled then
        return v2;
    else
        return l_BeequipStatsBoxProto_0;
    end;
end;
v0.GetProtoRow = function(v21) --[[ Line: 82 ]] --[[ Name: GetProtoRow ]]
    -- upvalues: l_StatRow_0 (copy), l_StatRow_1 (copy)
    if v21.Unscaled then
        return l_StatRow_0;
    else
        return l_StatRow_1;
    end;
end;
v0.SetBeequipFile = function(v22, v23) --[[ Line: 91 ]] --[[ Name: SetBeequipFile ]]
    if v22.File == v23 then
        return;
    else
        v22.File = v23;
        v22:UpdateGui();
        return;
    end;
end;
v0.GetRowDimensions = function(v24) --[[ Line: 98 ]] --[[ Name: GetRowDimensions ]]
    local l_v24_ProtoRow_0 = v24:GetProtoRow();
    l_v24_ProtoRow_0.BackgroundTransparency = 0;
    local l_Offset_5 = l_v24_ProtoRow_0.Size.X.Offset;
    local l_Offset_6 = l_v24_ProtoRow_0.Position.Y.Offset;
    return l_Offset_5, l_Offset_6, l_v24_ProtoRow_0.Position.X.Offset, l_v24_ProtoRow_0.Size.X.Offset, l_v24_ProtoRow_0.Size.Y.Offset, l_Offset_6 * 0.5;
end;
v0.FetchGui = function(v28, v29) --[[ Line: 113 ]] --[[ Name: FetchGui ]]
    if v28.Gui then
        return v28.Gui, v28.AbilityRows;
    else
        return v28:UpdateGui(v29);
    end;
end;
v0.UpdateGui = function(v30, _) --[[ Line: 121 ]] --[[ Name: UpdateGui ]]
    -- upvalues: v11 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), l_BeequipStatsBoxProto_0 (copy), l_StatRow_1 (copy)
    if not v30.File then
        v30.Gui = nil;
        v30.AbilityRows = nil;
        return nil;
    else
        local l_File_0 = v30.File;
        local _ = l_File_0:GetTypeDef();
        local v34, v35, v36 = l_File_0:GenerateModifiers();
        local _, v38, v39, v40, v41, v42 = v30:GetRowDimensions();
        local v43 = require(game.ReplicatedStorage.BeeStats.BeeStatMods);
        local l_v38_0 = v38;
        local v45 = {};
        for _, v47 in ipairs(v34) do
            local v48 = v43.GetType(v47.Stat);
            if not v48 then
                warn("there is no BeequipStatMod for " .. tostring(v47.Stat));
            else
                local v49 = v30:GetProtoRow():Clone();
                v49.Name = v47.Stat .. " Row";
                local v50, v51 = v48.Desc(v47);
                v49.TextLabel.Text = v50;
                if v51 then
                    v49.TextLabel.TextColor3 = v11;
                    v49.TextLabel.TextStrokeColor3 = v12;
                else
                    v49.TextLabel.TextColor3 = v13;
                    v49.TextLabel.TextStrokeColor3 = v14;
                end;
                v49.Position = UDim2.new(0, v39, 0, l_v38_0);
                local v52 = math.ceil(string.len(v50) / 27) * v41;
                if v52 > 1 then
                    v49.Size = UDim2.new(0, v40, 0, v52);
                end;
                l_v38_0 = l_v38_0 + (v52 + v42);
                table.insert(v45, v49);
            end;
        end;
        local v53 = nil;
        if v36 and #v36 > 0 then
            v53 = {};
            for _, v55 in ipairs(v36) do
                local v56 = v55[1];
                local v57 = v55[2];
                local v58 = v30:GetProtoRow():Clone();
                v58.Name = "Ability " .. v56 .. " Row";
                local v59 = "+Ability: " .. v56;
                if v57 then
                    v59 = v59 .. " (from Wax)";
                end;
                v58.TextLabel.Text = v59;
                v53[v56] = v58;
                v58.TextLabel.TextColor3 = v11;
                v58.TextLabel.TextStrokeColor3 = v12;
                v58.ButtonOverlay.Visible = true;
                v58.Position = UDim2.new(0, v39, 0, l_v38_0);
                local _ = nil;
                local v61 = math.ceil(string.len(v59) / 25) * v41;
                if v61 > 1 then
                    v58.Size = UDim2.new(0, v40, 0, v61);
                end;
                l_v38_0 = l_v38_0 + (v61 + v42);
                table.insert(v45, v58);
            end;
        end;
        if v35 then
            local v62 = require(game.ReplicatedStorage.StatModifiers);
            for _, v64 in ipairs(v35) do
                local v65 = v30:GetProtoRow():Clone();
                v65.Name = v64.Type .. " Row";
                local v66, v67 = v62.Description(v64);
                v66 = "[Hive Bonus] " .. v66;
                if v64.FromUpgrade and v64.FromUpgrade > 0 then
                    local _ = v64.Value;
                    local _ = v64.FromUpgrade;
                    if v64.Op == "Add" then

                    end;
                end;
                v65.TextLabel.Text = v66;
                v65.TextLabel.TextSize = v65.TextLabel.TextSize * 0.85;
                if v67 then
                    v65.TextLabel.TextColor3 = v13;
                    v65.TextLabel.TextStrokeColor3 = v14;
                else
                    v65.TextLabel.TextColor3 = v15;
                    v65.TextLabel.TextStrokeColor3 = v16;
                end;
                v65.Position = UDim2.new(0, v39, 0, l_v38_0);
                local _ = nil;
                local v71 = math.ceil(string.len(v66) / 32) * v41;
                if v71 > 1 then
                    v65.Size = UDim2.new(0, v40, 0, v71);
                end;
                l_v38_0 = l_v38_0 + (v71 + v42);
                table.insert(v45, v65);
            end;
        end;
        l_v38_0 = l_v38_0 - v42 + v38;
        local v72 = v30:GetProtoGui():Clone();
        v72:FindFirstChild("StatRow"):Destroy();
        v72.Size = UDim2.new(0, l_BeequipStatsBoxProto_0.Size.X.Offset, 0, l_v38_0);
        local v73 = v72:Clone();
        v73.Size = UDim2.new(1, -3 * v39, 1, -3 * v38);
        v73.AnchorPoint = Vector2.new(0.5, 0.5);
        v73.Position = UDim2.new(0.5, 0, 0.5, 0);
        v73.BackgroundTransparency = 0;
        v73.BackgroundColor3 = l_StatRow_1.BackgroundColor3;
        v73.Parent = v72;
        for _, v75 in ipairs(v45) do
            v75.Parent = v72;
            v75.ZIndex = 2;
        end;
        v30.Gui = v72;
        v30.AbilityRows = v53;
        return v72, v53;
    end;
end;
return v0;