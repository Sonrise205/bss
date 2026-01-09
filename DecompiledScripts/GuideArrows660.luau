local v0 = {};
local l_IsHiveHub_0 = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;
local v2 = false;
local v3 = false;
local _ = game.Workspace:WaitForChild("Honeycombs"):GetChildren();
local function v9() --[[ Line: 12 ]] --[[ Name: makeHiveGuidesInvisible ]]
    -- upvalues: v3 (ref)
    if not v3 then
        return;
    else
        local l_Children_1 = game.Workspace:WaitForChild("Honeycombs"):GetChildren();
        for _, v7 in ipairs(l_Children_1) do
            local l_localpatharrow_0 = v7:FindFirstChild("localpatharrow");
            if l_localpatharrow_0 then
                l_localpatharrow_0:Destroy();
            end;
        end;
        v3 = false;
        return;
    end;
end;
local function v24(v10) --[[ Line: 29 ]] --[[ Name: updateHiveGuides ]]
    -- upvalues: l_IsHiveHub_0 (copy), v3 (ref)
    if l_IsHiveHub_0 then
        return;
    else
        local l_Character_0 = v10.Character;
        if not l_Character_0 then
            return;
        else
            local l_Children_2 = game.Workspace:WaitForChild("Honeycombs"):GetChildren();
            local l_LowerTorso_0 = l_Character_0:FindFirstChild("LowerTorso");
            if not l_LowerTorso_0 then
                return;
            else
                local l_WaistFrontAttachment_0 = l_LowerTorso_0:FindFirstChild("WaistFrontAttachment");
                if not l_WaistFrontAttachment_0 then
                    return;
                else
                    for _, v16 in ipairs(l_Children_2) do
                        local l_localpatharrow_1 = v16:FindFirstChild("localpatharrow");
                        if v16.Owner.Value == nil then
                            local l_patharrow_0 = v16:WaitForChild("patharrow");
                            if not l_localpatharrow_1 then
                                l_localpatharrow_1 = l_patharrow_0:Clone();
                                l_localpatharrow_1.Name = "localpatharrow";
                                l_localpatharrow_1.Parent = v16;
                            end;
                            local l_l_patharrow_0_PrimaryPartCFrame_0 = l_patharrow_0:GetPrimaryPartCFrame();
                            local l_l_Character_0_PrimaryPartCFrame_0 = l_Character_0:GetPrimaryPartCFrame();
                            local v21 = l_l_patharrow_0_PrimaryPartCFrame_0.p - l_l_Character_0_PrimaryPartCFrame_0.p;
                            local v22 = nil;
                            if v21.Magnitude > 10 then
                                local l_unit_0 = (l_l_patharrow_0_PrimaryPartCFrame_0.p - l_l_Character_0_PrimaryPartCFrame_0.p).unit;
                                l_unit_0 = Vector3.new(l_unit_0.X, 0, l_unit_0.Z);
                                l_localpatharrow_1:SetPrimaryPartCFrame(CFrame.new(l_l_patharrow_0_PrimaryPartCFrame_0.p - l_unit_0 * 5, l_l_patharrow_0_PrimaryPartCFrame_0.p + l_unit_0) * CFrame.fromOrientation(-1.5707963267948966, 0, 0));
                                l_localpatharrow_1.Beam.Attachment1 = l_WaistFrontAttachment_0;
                                v22 = 0;
                            else
                                l_localpatharrow_1.Beam.Attachment1 = nil;
                                v22 = 1;
                            end;
                            l_localpatharrow_1.Point1.Transparency = v22;
                            l_localpatharrow_1.Point2.Transparency = v22;
                            l_localpatharrow_1.Base.Transparency = v22;
                        elseif l_localpatharrow_1 then
                            l_localpatharrow_1:Destroy();
                        end;
                    end;
                    v3 = true;
                    return;
                end;
            end;
        end;
    end;
end;
v0.Update = function() --[[ Line: 117 ]] --[[ Name: Update ]]
    -- upvalues: v2 (ref), v9 (copy), v24 (copy)
    if v2 then
        return;
    else
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if not l_LocalPlayer_0 then
            return;
        else
            local l_Honeycomb_0 = l_LocalPlayer_0:FindFirstChild("Honeycomb");
            if l_Honeycomb_0 and l_Honeycomb_0.Value ~= nil then
                v9();
                v2 = true;
                return;
            else
                v24(l_LocalPlayer_0);
                return;
            end;
        end;
    end;
end;
return v0;