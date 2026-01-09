local v0 = {};
v0.ClientInit = function() --[[ Line: 11 ]] --[[ Name: ClientInit ]]
    -- upvalues: v0 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("CharacterGuiEvent", function(v1, v2, v3) --[[ Line: 14 ]]
        -- upvalues: v0 (ref)
        v0.DisplayPopUp(v1, v2, v3);
    end);
end;
v0.Fetch = function(v4) --[[ Line: 20 ]] --[[ Name: Fetch ]]
    if not v4 then
        return nil;
    elseif typeof(v4) == "Vector3" then
        local l_Attachment_0 = Instance.new("Attachment");
        local l_Baseplate_0 = game.Workspace.Baseplate;
        l_Attachment_0.Name = "GuiAttachment";
        l_Attachment_0.Parent = l_Baseplate_0;
        l_Attachment_0.Position = v4 - l_Baseplate_0.Position;
        local v7 = script.Gui:Clone();
        v7.Parent = l_Attachment_0;
        return v7, false;
    elseif not v4:FindFirstChild("Head") then
        return nil;
    elseif not v4.Head:FindFirstChild("GuiAttachment") then
        return nil;
    else
        return v4.Head.GuiAttachment:FindFirstChild("Gui"), true;
    end;
end;
v0.Make = function(v8) --[[ Line: 59 ]] --[[ Name: Make ]]
    -- upvalues: v0 (copy)
    local v9, v10 = v0.Fetch(v8);
    if v9 then
        return v9, v10;
    elseif not v8 or not v8:FindFirstChild("Head") then
        return nil;
    else
        local l_GuiAttachment_0 = v8.Head:FindFirstChild("GuiAttachment");
        if not l_GuiAttachment_0 then
            l_GuiAttachment_0 = Instance.new("Attachment");
            l_GuiAttachment_0.Name = "GuiAttachment";
            l_GuiAttachment_0.Position = Vector3.new(0, 2.5, 0, 0);
            l_GuiAttachment_0.Parent = v8.Head;
        end;
        v9 = script.Gui:Clone();
        v9.Parent = l_GuiAttachment_0;
        return v9, true;
    end;
end;
local function _(v12) --[[ Line: 82 ]] --[[ Name: iconIsInWorkspace ]]
    if not v12 then
        return false;
    else
        return v12:IsDescendantOf(workspace);
    end;
end;
local function v22(v14, v15, v16, v17) --[[ Line: 89 ]] --[[ Name: successOrFailAnim ]]
    local l_TweenService_0 = game:GetService("TweenService");
    local v19 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    l_TweenService_0:Create(v14, v19, {
        ImageTransparency = 0
    }):Play();
    if not (not not v14 and v14:IsDescendantOf(workspace)) then
        return;
    else
        v14:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
        wait(0.25);
        if not (not not v14 and v14:IsDescendantOf(workspace)) then
            return;
        else
            v14.Size = UDim2.new(1, 0, 1, 0);
            v14:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true, nil);
            local v20 = nil;
            v20 = if v15 then script.WaxSuccessMark:Clone() else script.WaxFailMark:Clone();
            local l_Size_0 = v20.Size;
            v20.Size = UDim2.new(0, 0, 0, 0);
            v20.Visible = true;
            v20.Parent = v14;
            v20:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1, true, nil);
            wait(1);
            if not (not not v14 and v14:IsDescendantOf(workspace)) then
                return;
            else
                v20:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.1, true, nil);
                v14:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                l_TweenService_0:Create(v14, v19, {
                    ImageTransparency = 1
                }):Play();
                wait(0.2);
                if not v16 then
                    v17.Parent:Destroy();
                    return;
                else
                    v14:Destroy();
                    return;
                end;
            end;
        end;
    end;
end;
v0.DisplayPopUp = function(v23, v24, v25) --[[ Line: 134 ]] --[[ Name: DisplayPopUp ]]
    -- upvalues: v0 (copy), v22 (copy)
    local v26, v27 = v0.Make(v23);
    if not v26 then
        return nil;
    else
        local v28 = v26.ImageLabel:Clone();
        v28.Parent = v26;
        v28.Image = v24;
        if not (not not v28 and v28:IsDescendantOf(workspace)) then
            return;
        elseif v25 == "DoublePop" then
            task.spawn(function() --[[ Line: 160 ]]
                -- upvalues: v28 (copy), v27 (copy), v26 (copy)
                local l_v28_0 = v28;
                if not (not not l_v28_0 and l_v28_0:IsDescendantOf(workspace)) then
                    return;
                else
                    local l_TweenService_1 = game:GetService("TweenService");
                    l_v28_0 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    l_TweenService_1:Create(v28, l_v28_0, {
                        ImageTransparency = 0
                    }):Play();
                    v28:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.12, true, nil);
                    wait(0.12);
                    local l_v28_1 = v28;
                    if not (not not l_v28_1 and l_v28_1:IsDescendantOf(workspace)) then
                        return;
                    else
                        v28:TweenSizeAndPosition(UDim2.new(1.1, 0, 1.1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, nil);
                        wait(0.1);
                        l_v28_1 = v28;
                        if not (not not l_v28_1 and l_v28_1:IsDescendantOf(workspace)) then
                            return;
                        else
                            v28:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                            wait(0.25);
                            l_v28_1 = v28;
                            if not (not not l_v28_1 and l_v28_1:IsDescendantOf(workspace)) then
                                return;
                            else
                                v28:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                                l_TweenService_1:Create(v28, l_v28_0, {
                                    ImageTransparency = 1
                                }):Play();
                                wait(0.2);
                                if not v27 then
                                    v26.Parent:Destroy();
                                    return;
                                else
                                    v28:Destroy();
                                    return;
                                end;
                            end;
                        end;
                    end;
                end;
            end);
            return v28;
        elseif v25 == "SinglePop" then
            task.spawn(function() --[[ Line: 190 ]]
                -- upvalues: v28 (copy), v27 (copy), v26 (copy)
                local l_v28_2 = v28;
                if not (not not l_v28_2 and l_v28_2:IsDescendantOf(workspace)) then
                    return;
                else
                    local l_TweenService_2 = game:GetService("TweenService");
                    l_v28_2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    l_TweenService_2:Create(v28, l_v28_2, {
                        ImageTransparency = 0
                    }):Play();
                    v28:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true, nil);
                    wait(0.44);
                    local l_v28_3 = v28;
                    if not (not not l_v28_3 and l_v28_3:IsDescendantOf(workspace)) then
                        return;
                    else
                        v28:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.15, true, nil);
                        l_TweenService_2:Create(v28, l_v28_2, {
                            ImageTransparency = 1
                        }):Play();
                        wait(0.2);
                        if not v27 then
                            v26.Parent:Destroy();
                            return;
                        else
                            v28:Destroy();
                            return;
                        end;
                    end;
                end;
            end);
            return v28;
        elseif v25 == "LongDisplay" then
            task.spawn(function() --[[ Line: 217 ]]
                -- upvalues: v28 (copy), v27 (copy), v26 (copy)
                local l_TweenService_3 = game:GetService("TweenService");
                local v36 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                l_TweenService_3:Create(v28, v36, {
                    ImageTransparency = 0
                }):Play();
                local l_v28_4 = v28;
                if not (not not l_v28_4 and l_v28_4:IsDescendantOf(workspace)) then
                    return;
                else
                    v28:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                    wait(1.5);
                    l_v28_4 = v28;
                    if not (not not l_v28_4 and l_v28_4:IsDescendantOf(workspace)) then
                        return;
                    else
                        v28:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                        l_TweenService_3:Create(v28, v36, {
                            ImageTransparency = 1
                        }):Play();
                        wait(0.2);
                        if not v27 then
                            v26.Parent:Destroy();
                            return;
                        else
                            v28:Destroy();
                            return;
                        end;
                    end;
                end;
            end);
            return v28;
        elseif v25 == "LargeLongDisplay" then
            task.spawn(function() --[[ Line: 241 ]]
                -- upvalues: v28 (copy), v27 (copy), v26 (copy)
                local l_TweenService_4 = game:GetService("TweenService");
                local v39 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local l_v28_5 = v28;
                if not (not not l_v28_5 and l_v28_5:IsDescendantOf(workspace)) then
                    return;
                else
                    l_TweenService_4:Create(v28, v39, {
                        ImageTransparency = 0
                    }):Play();
                    v28:TweenSizeAndPosition(UDim2.new(2.8, 0, 2.8, 0), UDim2.new(-0.7, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                    wait(2);
                    local l_v28_6 = v28;
                    if not (not not l_v28_6 and l_v28_6:IsDescendantOf(workspace)) then
                        return;
                    else
                        v28:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                        l_TweenService_4:Create(v28, v39, {
                            ImageTransparency = 1
                        }):Play();
                        wait(0.2);
                        if not v27 then
                            v26.Parent:Destroy();
                            return;
                        else
                            v28:Destroy();
                            return;
                        end;
                    end;
                end;
            end);
            return v28;
        elseif v25 == "SpinIn" then
            task.spawn(function() --[[ Line: 264 ]]
                -- upvalues: v28 (copy), v27 (copy), v26 (copy)
                v28.ImageTransparency = 0;
                v28.AnchorPoint = Vector2.new(0.5, 0.5);
                v28.Position = UDim2.new(0.5, 0, 0, 0);
                local _ = game:GetService("TweenService");
                local _ = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                v28.Size = UDim2.new(0, 0, 1.3, 0);
                v28:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true, nil);
                wait(1.5);
                local l_v28_7 = v28;
                if not (not not l_v28_7 and l_v28_7:IsDescendantOf(workspace)) then
                    return;
                else
                    v28:TweenSize(UDim2.new(0, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, true, nil);
                    wait(0.2);
                    if not v27 then
                        v26.Parent:Destroy();
                        return;
                    else
                        v28:Destroy();
                        return;
                    end;
                end;
            end);
            return v28;
        elseif v25 == "WaxSuccess" then
            task.spawn(function() --[[ Line: 291 ]]
                -- upvalues: v22 (ref), v28 (copy), v27 (copy), v26 (copy)
                v22(v28, true, v27, v26);
            end);
            return v28;
        elseif v25 == "WaxFail" then
            task.spawn(function() --[[ Line: 298 ]]
                -- upvalues: v22 (ref), v28 (copy), v27 (copy), v26 (copy)
                v22(v28, false, v27, v26);
            end);
            return v28;
        else
            task.spawn(function() --[[ Line: 305 ]]
                -- upvalues: v28 (copy), v27 (copy), v26 (copy)
                local l_TweenService_6 = game:GetService("TweenService");
                local v46 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                l_TweenService_6:Create(v28, v46, {
                    ImageTransparency = 0
                }):Play();
                v28:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                wait(0.75);
                if not v28.Parent then
                    return;
                else
                    v28:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                    l_TweenService_6:Create(v28, v46, {
                        ImageTransparency = 1
                    }):Play();
                    wait(0.2);
                    if not v27 then
                        v26.Parent:Destroy();
                        return;
                    else
                        v28:Destroy();
                        return;
                    end;
                end;
            end);
            return v28;
        end;
    end;
end;
return v0;