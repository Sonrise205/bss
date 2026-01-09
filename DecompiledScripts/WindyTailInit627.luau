windyTailInit = function(v0) --[[ Line: 1 ]] --[[ Name: windyTailInit ]]
    local l_Body_0 = v0.Body;
    spawn(function() --[[ Line: 5 ]]
        -- upvalues: l_Body_0 (copy), v0 (copy)
        wait(0.1);
        if l_Body_0.Parent == nil then
            return;
        elseif not v0.Body or v0.Body ~= l_Body_0 then
            return;
        else
            local v2 = {};
            local v3 = {};
            local function v10(v4, v5) --[[ Line: 16 ]] --[[ Name: makeWisp ]]
                -- upvalues: v2 (ref), v3 (ref)
                local l_Part_0 = Instance.new("Part");
                table.insert(v2, l_Part_0);
                l_Part_0.Transparency = 1;
                l_Part_0.CanCollide = false;
                l_Part_0.Anchored = false;
                l_Part_0.Size = Vector3.new();
                l_Part_0.CFrame = v4.WorldCFrame;
                local l_Attachment_0 = Instance.new("Attachment");
                l_Attachment_0.Parent = l_Part_0;
                l_Part_0.Parent = game.Workspace.Particles;
                local l_AlignPosition_0 = Instance.new("AlignPosition");
                l_AlignPosition_0.Parent = l_Attachment_0;
                l_AlignPosition_0.Attachment0 = l_Attachment_0;
                l_AlignPosition_0.Attachment1 = v4;
                l_AlignPosition_0.Responsiveness = v5;
                l_AlignPosition_0.Enabled = false;
                v4.Wisp.Attachment0 = l_Attachment_0;
                v4.Wisp.Enabled = false;
                local l_AlignOrientation_0 = Instance.new("AlignOrientation");
                l_AlignOrientation_0.Parent = l_Attachment_0;
                l_AlignOrientation_0.Attachment0 = l_Attachment_0;
                l_AlignOrientation_0.Attachment1 = v4;
                l_AlignOrientation_0.Responsiveness = 25;
                l_AlignOrientation_0.Enabled = false;
                v3[l_Part_0] = v4.Wisp;
            end;
            v10(l_Body_0.Trail1A, 14);
            v10(l_Body_0.Trail2A, 12);
            v10(l_Body_0.Trail3A, 12);
            v10(l_Body_0.Trail4A, 10);
            l_Body_0:GetPropertyChangedSignal("Parent"):connect(function() --[[ Line: 58 ]]
                -- upvalues: l_Body_0 (ref), v2 (ref), v3 (ref)
                if l_Body_0.Parent == nil then
                    for _, v12 in ipairs(v2) do
                        v12:Destroy();
                    end;
                    v3 = nil;
                    v2 = nil;
                end;
            end);
            wait(0.1);
            for _, v14 in ipairs(v2) do
                v14.Position = l_Body_0.Position;
                v14.Attachment.AlignPosition.Enabled = true;
                v14.Attachment.AlignOrientation.Enabled = true;
                v3[v14].Enabled = true;
            end;
            return;
        end;
    end);
end;
return windyTailInit;