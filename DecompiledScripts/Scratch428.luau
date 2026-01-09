local v0 = {};
local l_Icon_0 = script:WaitForChild("Icon");
local l_Texture_0 = l_Icon_0.Texture;
local l_Color3_0 = l_Icon_0.Color3;
v0.Validate = function(v4) --[[ Line: 12 ]] --[[ Name: Validate ]]
    local v5 = false;
    if v4.Type == "Scratch" then
        v5 = v4.SourcePart;
    end;
    return v5;
end;
v0.Sound = function(_) --[[ Line: 18 ]] --[[ Name: Sound ]]
    return script.Sound:Clone();
end;
local function v40(v7, v8, v9, v10, v11) --[[ Line: 42 ]] --[[ Name: trigger ]]
    local v12 = require(game.ServerStorage.CollectorActions);
    local _ = require(game.ReplicatedStorage.ParticleTools);
    local l_Debris_0 = game:GetService("Debris");
    local v15 = v8.CFrame.p - Vector3.new(0, 2, 0, 0);
    local _ = Color3.fromRGB(241, 253, 10);
    local _ = script.Sound;
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Parent = game.Workspace.Baseplate;
    l_Attachment_0.Position = v15 - game.Workspace.Baseplate.Position;
    local v19 = script.InitSound:Clone();
    v19.TimePosition = 0.2;
    v19.Parent = l_Attachment_0;
    v19:Play();
    l_Debris_0:AddItem(l_Attachment_0, 2.5);
    local l_Character_0 = v7.Character;
    if not l_Character_0 or not l_Character_0.PrimaryPart then
        return;
    else
        local l_lookVector_0 = l_Character_0:GetPrimaryPartCFrame().lookVector;
        local v22 = 0;
        local v23 = 0;
        if math.abs(l_lookVector_0.x) > math.abs(l_lookVector_0.z) then
            v22 = l_lookVector_0.x > 0 and 1 or -1;
        else
            v23 = l_lookVector_0.z > 0 and 1 or -1;
        end;
        local v24 = v9 + Vector3.new(v22 * 12, 0, v23 * 12);
        local v25 = v24 + Vector3.new(v22, 0, v23);
        local v26 = CFrame.new(v24, v25) * CFrame.Angles(0, -1.5707963267948966, 0);
        local v27 = v26 - Vector3.new(v22 * 12, 0, v23 * 12);
        local v28 = script.Claw:Clone();
        v28:SetPrimaryPartCFrame(v26);
        v28.Parent = game.Workspace;
        game:GetService("Debris"):AddItem(v28, 1);
        local l_TweenService_0 = game:GetService("TweenService");
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = v26;
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 128 ]]
            -- upvalues: v28 (copy), l_CFrameValue_0 (copy)
            if not v28 or not v28.Parent then
                return;
            else
                v28:SetPrimaryPartCFrame(l_CFrameValue_0.Value);
                return;
            end;
        end);
        local v31 = l_TweenService_0:Create(l_CFrameValue_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Value = v27
        });
        v31:Play();
        v31.Completed:Connect(function() --[[ Line: 138 ]]
            -- upvalues: l_CFrameValue_0 (copy)
            l_CFrameValue_0:Destroy();
        end);
        local v32 = require(game.ServerStorage.StatModManager).Get(v7, "TabbyPower") or 1;
        local v33 = 7;
        local v34 = false;
        local v35 = nil;
        if v10 and v10.File and v10.File.Lvl then
            v35 = v10.File;
            v33 = v33 + (v10.File.Lvl - 1);
            v34 = require(game.ReplicatedStorage.BeeStats).HasTrait(v35, "Gifted");
        end;
        local v36 = {
            "Scratch", 
            "Bee Ability", 
            "Event Bee Ability"
        };
        if v35 then
            local v37 = require(game.ReplicatedStorage.BeeStats).GetTags(v35);
            for _, v39 in ipairs(v37) do
                table.insert(v36, v39);
            end;
        end;
        if v11 then
            table.insert(v36, "Duped Ability");
        end;
        v12.CollectWithParams({
            Player = v7, 
            Pos = v9 - Vector3.new(0, 2, 0, 0), 
            Stamp = "Scratch", 
            Power = v33, 
            Multiplier = v32, 
            GraphicOffset = Vector3.new(v22 * 4, 8, v23 * 4), 
            Tag = v36, 
            ForceCrit = v34, 
            Bee = v35
        });
        return;
    end;
end;
v0.Effect = function(v41, v42) --[[ Line: 208 ]] --[[ Name: Effect ]]
    -- upvalues: v40 (copy)
    if not v41.SourcePart then
        return;
    else
        spawn(function() --[[ Line: 212 ]]
            -- upvalues: v40 (ref), v42 (copy), v41 (copy)
            v40(v42.Player, v41.SourcePart, v41.Pos, v41.Bee, v41.DupedAbility);
        end);
        return;
    end;
end;
v0.Description = function(_) --[[ Line: 218 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(_) --[[ Line: 224 ]] --[[ Name: Visuals ]]
    -- upvalues: l_Texture_0 (copy), l_Color3_0 (copy)
    return script.BombColor.Value, l_Texture_0, l_Color3_0;
end;
return v0;