local v0 = {};
v0.__index = v0;
local l_BeequipReqProtoRow_0 = script.BeequipReqProtoRow;
l_BeequipReqProtoRow_0.StatRow.BackgroundTransparency = 1;
local v2 = l_BeequipReqProtoRow_0:Clone();
local _ = require(game.ReplicatedStorage.ScreenInfo);
local l_OnlyFor_0 = script.OnlyFor;
local v5 = l_OnlyFor_0:Clone();
local _ = Color3.fromRGB(197, 255, 202);
local _ = Color3.fromRGB(45, 80, 59);
local _ = Color3.fromRGB(255, 211, 211);
local _ = Color3.fromRGB(80, 19, 19);
local _ = Color3.fromRGB(255, 236, 137);
local _ = Color3.fromRGB(126, 116, 69);
v0.new = function(v12, v13) --[[ Line: 56 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v14 = {
        File = nil, 
        Gui = nil, 
        Unscaled = v13
    };
    setmetatable(v14, v0);
    v14:SetBeequipFile(v12);
    return v14;
end;
v0.SetBeequipFile = function(v15, v16) --[[ Line: 72 ]] --[[ Name: SetBeequipFile ]]
    if v15.File == v16 then
        return;
    else
        v15.File = v16;
        v15:UpdateGui();
        return;
    end;
end;
v0.FetchGui = function(v17) --[[ Line: 79 ]] --[[ Name: FetchGui ]]
    if v17.Gui then
        return v17.Gui;
    else
        return v17:UpdateGui();
    end;
end;
v0.GetProtos = function(v18) --[[ Line: 88 ]] --[[ Name: GetProtos ]]
    -- upvalues: l_BeequipReqProtoRow_0 (copy), v5 (copy), v2 (copy), l_OnlyFor_0 (copy)
    if v18.Unscaled then
        return l_BeequipReqProtoRow_0.StatRow, v5;
    else
        return v2.StatRow, l_OnlyFor_0;
    end;
end;
v0.GetRowDimensions = function(v19) --[[ Line: 96 ]] --[[ Name: GetRowDimensions ]]
    local l_v19_Protos_0 = v19:GetProtos();
    local l_Offset_0 = l_v19_Protos_0.Size.X.Offset;
    local l_Offset_1 = l_v19_Protos_0.Size.Y.Offset;
    return l_Offset_0, l_Offset_1, l_v19_Protos_0.Size.X.Offset, l_Offset_1 * 0.5, l_v19_Protos_0.Position.X.Offset, l_Offset_1 * 0.1;
end;
v0.CreateTypesRow = function(v23) --[[ Line: 111 ]] --[[ Name: CreateTypesRow ]]
    local l_File_0 = v23.File;
    if not l_File_0 then
        return nil;
    else
        local l_l_File_0_EligableBeeTypes_0 = l_File_0:GetEligableBeeTypes();
        if not l_l_File_0_EligableBeeTypes_0 or #l_l_File_0_EligableBeeTypes_0 <= 0 then
            return nil;
        else
            local v26 = #l_l_File_0_EligableBeeTypes_0 * 32.592592592592595 - 5.9259259259259265;
            local l_Frame_0 = Instance.new("Frame");
            l_Frame_0.Name = "EligableBeeRow";
            l_Frame_0.BorderSizePixel = 0;
            l_Frame_0.BackgroundTransparency = 1;
            local v28 = l_Frame_0:Clone();
            l_Frame_0.Size = UDim2.new(0, v26, 0, 26.666666666666668);
            local v29 = require(game.ReplicatedStorage.Gui.BeeFaceGui);
            for v30, v31 in ipairs(l_l_File_0_EligableBeeTypes_0) do
                local v32 = v29.GetFace(v31, 26.666666666666668);
                local v33 = (v30 - 1) * 32.592592592592595;
                v32.Position = UDim2.new(0, v33, 0, 0);
                v32.Parent = l_Frame_0;
            end;
            local _, v35 = v23:GetProtos();
            local v36 = v35:Clone();
            v28.Size = UDim2.new(0, v36.Size.X.Offset + v26, 0, 26.666666666666668);
            v36.Position = UDim2.new(0, 0, 0, 0);
            v36.Parent = v28;
            l_Frame_0.Position = UDim2.new(0, v36.Size.X.Offset, 0, 0);
            l_Frame_0.Parent = v28;
            local l_BoolValue_0 = Instance.new("BoolValue");
            l_BoolValue_0.Name = "MenuCenterX";
            l_BoolValue_0.Value = true;
            l_BoolValue_0.Parent = v28;
            return v28;
        end;
    end;
end;
v0.UpdateGui = function(v38) --[[ Line: 168 ]] --[[ Name: UpdateGui ]]
    -- upvalues: l_BeequipReqProtoRow_0 (copy)
    if not v38.File then
        v38.Gui = nil;
        return nil;
    else
        local l_File_1 = v38.File;
        local l_Requirements_0 = l_File_1:GetTypeDef().Requirements;
        if not l_Requirements_0 then
            v38.Gui = nil;
            return nil;
        else
            local _, _ = l_File_1:GenerateModifiers();
            local l_v38_RowDimensions_0, v44, _, v46, v47, v48 = v38:GetRowDimensions();
            local l_v38_Protos_0, _ = v38:GetProtos();
            local v51 = {};
            if l_Requirements_0.Rarities then
                local l_Rarities_0 = l_Requirements_0.Rarities;
                if #l_Rarities_0 == 1 then
                    table.insert(v51, "Bee must be " .. l_Rarities_0[1]);
                elseif #l_Rarities_0 == 2 then
                    table.insert(v51, "Bee must be " .. l_Rarities_0[1] .. " or " .. l_Rarities_0[2]);
                else
                    local v53 = "Bee Must be ";
                    for v54 = 1, #l_Rarities_0 - 1 do
                        v53 = v53 .. l_Rarities_0[v54] .. ", ";
                    end;
                    table.insert(v51, v53 .. "or " .. l_Rarities_0[#l_Rarities_0]);
                end;
            end;
            if l_Requirements_0.Gifted then
                table.insert(v51, "Bee must be Gifted");
            end;
            local v55 = l_Requirements_0.Mutation or l_Requirements_0.MutationGroup;
            if v55 then
                local v56 = typeof(v55);
                if v56 == "boolean" then
                    table.insert(v51, "Bee must have a Mutation");
                elseif v56 == "string" then
                    local v57 = {
                        A = true, 
                        E = true, 
                        I = true, 
                        O = true
                    };
                    local v58 = string.sub(v55, 1, 1);
                    local _ = nil;
                    table.insert(v51, "Bee must have " .. (v57[string.upper(v58)] and "an " or "a ") .. v55 .. " Mutation");
                end;
            end;
            if l_Requirements_0.AbilityTags then
                local l_AbilityTags_0 = l_Requirements_0.AbilityTags;
                for _, v62 in ipairs(l_AbilityTags_0) do
                    table.insert(v51, "Bee must know \"" .. v62 .. "\" ability");
                end;
            end;
            local l_v46_0 = v46;
            local v64 = {};
            local l_v38_TypesRow_0 = v38:CreateTypesRow();
            if l_v38_TypesRow_0 then
                l_v38_TypesRow_0.Position = UDim2.new(0, v47, 0, l_v46_0);
                l_v46_0 = l_v46_0 + (l_v38_TypesRow_0.Size.Y.Offset + v48 + v46);
                table.insert(v64, l_v38_TypesRow_0);
            end;
            if #v51 > 0 then
                for _, v67 in ipairs(v51) do
                    local v68 = l_v38_Protos_0:Clone();
                    local v69 = "\226\128\162 " .. v67;
                    v68.TextLabel.Text = v69;
                    v68.Position = UDim2.new(0, v47, 0, l_v46_0);
                    local v70 = math.ceil(string.len(v69) / 48) * v44;
                    if v70 > 1 then
                        v68.Size = UDim2.new(0, l_v38_RowDimensions_0, 0, v70);
                    end;
                    l_v46_0 = l_v46_0 + (v70 + v48);
                    table.insert(v64, v68);
                end;
                l_v46_0 = l_v46_0 - v48 + v46;
            end;
            if #v64 <= 0 then
                v38.Gui = nil;
                return nil;
            else
                local v71 = l_BeequipReqProtoRow_0:Clone();
                v71:FindFirstChild("StatRow"):Destroy();
                v71.Size = UDim2.new(0, l_BeequipReqProtoRow_0.Size.X.Offset, 0, l_v46_0);
                local v72 = v71:Clone();
                v72.Size = UDim2.new(1, -3 * v47, 1, -3 * v46);
                v72.AnchorPoint = Vector2.new(0.5, 0.5);
                v72.Position = UDim2.new(0.5, 0, 0.5, 0);
                v72.BackgroundTransparency = 1;
                v72.BackgroundColor3 = l_v38_Protos_0.BackgroundColor3;
                v72.Parent = v71;
                for _, v74 in ipairs(v64) do
                    v74.Parent = v71;
                end;
                v38.Gui = v71;
                return v71;
            end;
        end;
    end;
end;
return v0;