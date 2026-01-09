return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    local v1 = {
        v0["Left Leg1"]["Left Leg1"], 
        v0["Left Leg2"]["Left Leg2"], 
        v0["Left Leg3"]["Left Leg3"], 
        v0["Right Leg1"]["Right Leg1"], 
        v0["Right Leg2"]["Right Leg2"], 
        v0["Right Leg3"]["Right Leg3"]
    };
    local v2 = {
        v0["Left Leg1"].Joint1, 
        v0["Left Leg2"].Joint2, 
        v0["Left Leg3"].Joint3, 
        v0["Right Leg1"].Joint4, 
        v0["Right Leg2"].Joint5, 
        v0["Right Leg3"].Joint6
    };
    local l_Humanoid_0 = v0.Parent.Humanoid;
    local l_Head_0 = v0.Parent.Head;
    local l_WalkSpeed_0 = l_Humanoid_0.WalkSpeed;
    local _ = l_WalkSpeed_0 / 100;
    local v7 = v0.Parent:FindFirstChild("Torso") or v0.Parent:FindFirstChild("HumanoidRootPart");
    local v8 = {};
    for v9 = 1, 6 do
        local l_Motor_0 = Instance.new("Motor");
        l_Motor_0.Part0 = v7;
        l_Motor_0.Part1 = v2[v9];
        l_Motor_0.C0 = v7.CFrame:inverse() * v2[v9].CFrame;
        l_Motor_0.Parent = v0;
        table.insert(v8, l_Motor_0);
    end;
    local _ = {};
    for v12 = 1, #v1 do
        for _, v14 in pairs(v2[v12].Parent:GetChildren()) do
            if v14 ~= v2[v12] and v14:IsA("Part") or v14:IsA("WedgePart") then
                local l_Motor_1 = Instance.new("Motor");
                l_Motor_1.Part0 = v1[v12];
                l_Motor_1.Part1 = v14;
                l_Motor_1.C0 = v1[v12].CFrame:inverse() * v14.CFrame;
                l_Motor_1.Parent = v0;
            end;
        end;
    end;
    for _, v17 in pairs(v0.Parent:GetChildren()) do
        if v17:IsA("Part") or v17:IsA("WedgePart") then
            local l_Motor_2 = Instance.new("Motor");
            l_Motor_2.Part0 = v7;
            l_Motor_2.Part1 = v17;
            l_Motor_2.C0 = v7.CFrame:inverse() * v17.CFrame;
            l_Motor_2.Parent = v0;
        end;
    end;
    local v19 = false;
    local v20 = {};
    for v21 = 1, 6 do
        local l_Motor6D_0 = Instance.new("Motor6D");
        l_Motor6D_0.Part0 = v1[v21];
        l_Motor6D_0.Part1 = v2[v21];
        l_Motor6D_0.C0 = v1[v21].CFrame:inverse() * v2[v21].CFrame;
        l_Motor6D_0.Parent = v0;
        l_Motor6D_0.MaxVelocity = 0.1;
        table.insert(v20, l_Motor6D_0);
    end;
    local v23 = {
        v20[1], 
        v20[3], 
        v20[5]
    };
    local v24 = {
        v20[2], 
        v20[4], 
        v20[6]
    };
    local function v27() --[[ Line: 89 ]] --[[ Name: DefaultPose ]]
        -- upvalues: v0 (copy)
        for _, v26 in pairs(v0:GetChildren()) do
            if v26:IsA("Motor6D") then
                v26.DesiredAngle = 0;
            end;
        end;
    end;
    local v28 = false;
    local function v31() --[[ Line: 100 ]] --[[ Name: LungeJump ]]
        -- upvalues: v28 (ref), v27 (copy), v24 (copy), v23 (copy), v8 (copy)
        v28 = true;
        v27();
        v24[1].DesiredAngle = 1.0471975511965976;
        v24[2].DesiredAngle = -1.0471975511965976;
        v24[3].DesiredAngle = -1.0471975511965976;
        v23[1].DesiredAngle = 1.0471975511965976;
        v23[2].DesiredAngle = 1.0471975511965976;
        v23[3].DesiredAngle = -1.0471975511965976;
        for v29 = 0, 1, 0.2 do
            wait();
            v8[1].C0 = v8[1].C0:lerp(v8[1].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v29);
            v8[2].C0 = v8[2].C0:lerp(v8[2].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v29);
            v8[3].C0 = v8[3].C0:lerp(v8[3].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v29);
            v8[4].C0 = v8[4].C0:lerp(v8[4].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v29);
            v8[5].C0 = v8[5].C0:lerp(v8[5].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v29);
            v8[6].C0 = v8[6].C0:lerp(v8[6].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v29);
        end;
        for v30 = 0, 1, 0.2 do
            wait();
            v8[1].C0 = v8[1].C0:lerp(v8[1].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v30);
            v8[2].C0 = v8[2].C0:lerp(v8[2].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v30);
            v8[3].C0 = v8[3].C0:lerp(v8[3].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v30);
            v8[4].C0 = v8[4].C0:lerp(v8[4].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v30);
            v8[5].C0 = v8[5].C0:lerp(v8[5].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v30);
            v8[6].C0 = v8[6].C0:lerp(v8[6].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v30);
        end;
        v27();
        v28 = false;
    end;
    local function v34() --[[ Line: 132 ]] --[[ Name: Jump ]]
        -- upvalues: v28 (ref), v27 (copy), v8 (copy)
        v28 = true;
        v27();
        for v32 = 0, 1, 0.2 do
            wait();
            v8[1].C0 = v8[1].C0:lerp(v8[1].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v32);
            v8[2].C0 = v8[2].C0:lerp(v8[2].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v32);
            v8[3].C0 = v8[3].C0:lerp(v8[3].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v32);
            v8[4].C0 = v8[4].C0:lerp(v8[4].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v32);
            v8[5].C0 = v8[5].C0:lerp(v8[5].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v32);
            v8[6].C0 = v8[6].C0:lerp(v8[6].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), v32);
        end;
        for v33 = 0, 1, 0.2 do
            wait();
            v8[1].C0 = v8[1].C0:lerp(v8[1].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v33);
            v8[2].C0 = v8[2].C0:lerp(v8[2].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v33);
            v8[3].C0 = v8[3].C0:lerp(v8[3].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v33);
            v8[4].C0 = v8[4].C0:lerp(v8[4].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v33);
            v8[5].C0 = v8[5].C0:lerp(v8[5].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v33);
            v8[6].C0 = v8[6].C0:lerp(v8[6].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), v33);
        end;
        v28 = false;
    end;
    local v35 = 0;
    local v36 = false;
    local function v37() --[[ Line: 160 ]] --[[ Name: Walk ]]
        -- upvalues: v0 (copy), v19 (ref), v36 (ref), v28 (ref), v35 (ref), v24 (copy), v23 (copy), v37 (copy), v27 (copy)
        if v0 == nil or v0.Parent == nil then
            return;
        elseif v19 == false or v36 == true or v28 == true then
            return;
        else
            v35 = v35 + 1;
            if v35 > 2000000 then
                return;
            else
                v36 = true;
                local v38 = math.clamp(0.23 - v0.Parent.Humanoid.WalkSpeed / 250, 0.01, 2);
                wait(v38);
                if v28 == true then
                    v36 = false;
                    return;
                else
                    v24[1].DesiredAngle = 0.4487989505128276;
                    v24[2].DesiredAngle = -0.4487989505128276;
                    v24[3].DesiredAngle = -0.4487989505128276;
                    v23[1].DesiredAngle = -0.4487989505128276;
                    v23[2].DesiredAngle = 0;
                    v23[3].DesiredAngle = 0;
                    wait(v38);
                    if v28 == true then
                        v36 = false;
                        return;
                    else
                        v24[2].DesiredAngle = 0.4487989505128276;
                        v24[1].DesiredAngle = 0;
                        v24[3].DesiredAngle = 0;
                        v23[1].DesiredAngle = 0.4487989505128276;
                        v23[2].DesiredAngle = 0.4487989505128276;
                        v23[3].DesiredAngle = -0.4487989505128276;
                        v36 = false;
                        if v19 == true then
                            v37();
                        end;
                        v27();
                        return;
                    end;
                end;
            end;
        end;
    end;
    l_Humanoid_0.Running:connect(function(v39) --[[ Line: 214 ]]
        -- upvalues: v28 (ref), l_Head_0 (copy), l_WalkSpeed_0 (copy), v19 (ref), v37 (copy)
        if v39 > 1 and v28 == false then
            if l_Head_0:FindFirstChild("Running") then
                local l_Running_0 = l_Head_0:FindFirstChild("Running");
                l_Running_0:play();
                l_Running_0.Pitch = l_WalkSpeed_0 / 2.5;
            end;
            v19 = true;
            v37();
            return;
        else
            if l_Head_0:FindFirstChild("Running") then
                l_Head_0:FindFirstChild("Running"):pause();
            end;
            v19 = false;
            return;
        end;
    end);
    l_Humanoid_0.StateChanged:connect(function(_, v42) --[[ Line: 233 ]]
        -- upvalues: v7 (copy), v31 (copy), v34 (copy)
        if v42 == Enum.HumanoidStateType.Jumping then
            if v7.Velocity.magnitude > 5 then
                v31();
                return;
            else
                v34();
            end;
        end;
    end);
end;