local _ = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local v3 = require(game.ReplicatedStorage.Utils.ScaleModel);
local v4 = require(game.ReplicatedStorage.NumberTween);
return function(v5) --[[ Line: 12 ]] --[[ Name: run ]]
    -- upvalues: v3 (copy), v4 (copy)
    local l_Pos_0 = v5.Pos;
    if not l_Pos_0 then
        return;
    else
        local v7 = script.PartyPopperModel:Clone();
        local l_v7_PrimaryPartCFrame_0 = v7:GetPrimaryPartCFrame();
        local v9 = l_v7_PrimaryPartCFrame_0 + (CFrame.new(l_Pos_0).Position - l_v7_PrimaryPartCFrame_0.Position);
        v7.Parent = workspace;
        v7.PartyHat.Sound:Play();
        v7:SetPrimaryPartCFrame(v9);
        local v10 = 0;
        local v11 = 0;
        local function v17(v12) --[[ Line: 49 ]] --[[ Name: setRotation ]]
            -- upvalues: v11 (ref), v10 (ref), v7 (copy)
            v11 = v12;
            local v13 = v12 - v10;
            local l_v7_PrimaryPartCFrame_1 = v7:GetPrimaryPartCFrame();
            local v15 = CFrame.Angles(0, math.rad(v13), 0):ToObjectSpace(l_v7_PrimaryPartCFrame_1);
            local v16 = CFrame.fromMatrix(l_v7_PrimaryPartCFrame_1.Position, v15.XVector, v15.YVector, v15.ZVector);
            v7:SetPrimaryPartCFrame(v16);
            v10 = v12;
        end;
        local v18 = 1;
        local function v21(v19) --[[ Line: 68 ]] --[[ Name: setScale ]]
            -- upvalues: v18 (ref), v3 (ref), v7 (copy)
            local v20 = v19 / v18;
            v3(v7, v20);
            v18 = v19;
        end;
        local v22 = 0.1 / v18;
        v3(v7, v22);
        v18 = 0.1;
        v4.new({
            Dur = 1.75, 
            Start = 0.1, 
            Goal = 2, 
            EasingStyle = Enum.EasingStyle.Quad, 
            EasingDir = Enum.EasingDirection.Out, 
            OnUpdate = v21, 
            OnComplete = function() --[[ Line: 89 ]] --[[ Name: OnComplete ]]
                -- upvalues: v7 (copy), v4 (ref), v18 (ref), v3 (ref), l_Pos_0 (copy)
                for _, v24 in ipairs(v7.PartyHat.Attachment:GetChildren()) do
                    v24.Enabled = false;
                end;
                wait(0.5);
                v4.new({
                    Dur = 0.25, 
                    EasingStyle = Enum.EasingStyle.Cubic, 
                    EasingDir = Enum.EasingDirection.Out, 
                    OnUpdate = function(v25) --[[ Line: 99 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: v18 (ref), v3 (ref), v7 (ref), l_Pos_0 (ref)
                        local v26 = 1 - v25;
                        local v27 = 2 * v26;
                        local v28 = v27 / v18;
                        v3(v7, v28);
                        v18 = v27;
                        v27 = l_Pos_0 + Vector3.new(0, 9.5 * v26 + -4 * v25, 0);
                        v28 = v7:GetPrimaryPartCFrame();
                        v28 = v28 + (v27 - v28.Position);
                        v7:PivotTo(v28);
                    end, 
                    OnComplete = function() --[[ Line: 110 ]] --[[ Name: OnComplete ]]
                        -- upvalues: v7 (ref)
                        v7:Destroy();
                    end
                }):Play();
            end
        }):Play();
        v4.new({
            Dur = 1.75, 
            Start = 0, 
            Goal = 1080, 
            EasingStyle = Enum.EasingStyle.Sine, 
            EasingDir = Enum.EasingDirection.Out, 
            OnUpdate = v17
        }):Play();
        v4.new({
            Dur = 1.155, 
            Start = 0, 
            Goal = 9.5, 
            EasingStyle = Enum.EasingStyle.Quad, 
            EasingDir = Enum.EasingDirection.Out, 
            OnUpdate = function(v29) --[[ Line: 143 ]] --[[ Name: OnUpdate ]]
                -- upvalues: l_Pos_0 (copy), v7 (copy)
                local v30 = l_Pos_0 + Vector3.new(0, v29, 0);
                local l_v7_PrimaryPartCFrame_2 = v7:GetPrimaryPartCFrame();
                l_v7_PrimaryPartCFrame_2 = l_v7_PrimaryPartCFrame_2 + (v30 - l_v7_PrimaryPartCFrame_2.Position);
                v7:PivotTo(l_v7_PrimaryPartCFrame_2);
            end
        }):Play();
        return;
    end;
end;