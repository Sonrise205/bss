tadpoleTailInit = function(v0) --[[ Line: 1 ]] --[[ Name: tadpoleTailInit ]]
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
            local function v8(v4) --[[ Line: 18 ]] --[[ Name: initSegment ]]
                -- upvalues: l_Body_0 (ref), v2 (copy), v3 (copy)
                local l_l_Body_0_FirstChild_0 = l_Body_0:FindFirstChild("TailSeg" .. v4);
                l_l_Body_0_FirstChild_0.Parent = game.Workspace.Particles;
                l_l_Body_0_FirstChild_0.Transparency = 1;
                l_l_Body_0_FirstChild_0.CustomPhysicalProperties = nil;
                l_l_Body_0_FirstChild_0.Massless = true;
                for _, v7 in ipairs(l_l_Body_0_FirstChild_0:GetChildren()) do
                    if v7:IsA("Weld") then
                        v7:Destroy();
                    end;
                end;
                v2[l_l_Body_0_FirstChild_0] = true;
                table.insert(v3, l_l_Body_0_FirstChild_0);
            end;
            local v9 = {};
            local function v10(v11) --[[ Line: 35 ]] --[[ Name: destroyWelds ]]
                -- upvalues: v2 (copy), v9 (copy), v10 (copy)
                if v11:IsA("Weld") and (v2[v11.Part0] or v2[v11.Part1]) then
                    table.insert(v9, v11);
                end;
                for _, v13 in ipairs(v11:GetChildren()) do
                    v10(v13);
                end;
            end;
            v8(1);
            v8(2);
            v10(l_Body_0);
            for _, v15 in ipairs(v9) do
                v15:Destroy();
            end;
            l_Body_0:GetPropertyChangedSignal("Parent"):connect(function() --[[ Line: 54 ]]
                -- upvalues: l_Body_0 (ref), v3 (copy)
                if l_Body_0.Parent == nil then
                    for _, v17 in ipairs(v3) do
                        v17:Destroy();
                    end;
                end;
            end);
            local _ = function() --[[ Line: 62 ]] --[[ Name: monitorSegments ]]
                -- upvalues: l_Body_0 (ref), v3 (copy)
                while true do
                    if wait(2) then
                        if l_Body_0.Parent == nil then
                            return;
                        else
                            local l_Position_0 = l_Body_0.Position;
                            for _, v20 in ipairs(v3) do
                                if v20.Parent == nil then
                                    return;
                                else
                                    local v21 = v20.Position - l_Position_0;
                                    if v21:Dot(v21) > 576 then
                                        v20.Position = l_Position_0;
                                    end;
                                end;
                            end;
                        end;
                    else
                        return;
                    end;
                end;
            end;
            return;
        end;
    end);
end;
return tadpoleTailInit;