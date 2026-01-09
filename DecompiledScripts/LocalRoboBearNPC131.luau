local v0 = {};
local v1 = nil;
local v2 = Color3.fromRGB(87, 180, 25);
local v3 = Color3.fromRGB(64, 89, 0);
v0.Init = function() --[[ Line: 12 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v3 (copy), v0 (copy)
    if v1 then
        return;
    else
        local v4 = workspace:WaitForChild("NPCs"):WaitForChild("Robo Bear");
        v4:WaitForChild("Robo Bear"):Destroy();
        local v5 = script["Robo Bear"];
        require(game.ReplicatedStorage.CollisionTools):SetGroup(v5, "Players");
        v5.Parent = v4;
        v1 = v5;
        v1.Head.FaceGui.ImageLabel.Image = "rbxassetid://11908892923";
        v1.Head.AntennaBall.Color = v3;
        require(game.ReplicatedStorage.Events).ClientListen("RoboBearAnimEvent", function(v6) --[[ Line: 47 ]]
            -- upvalues: v0 (ref)
            if v6 then
                v0.Animate();
            end;
        end);
        v0.SetSpinCogs(false);
        local v7 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v7 then
            return;
        else
            local v8 = {
                Type = "Completed Quests", 
                Name = "Robo1"
            };
            if require(game.ReplicatedStorage.StatTools).CheckReqs(v7, v8) then
                v0.Animate();
                return;
            else
                return;
            end;
        end;
    end;
end;
v0.SetSpinCogs = function(v9) --[[ Line: 82 ]] --[[ Name: SetSpinCogs ]]
    -- upvalues: v1 (ref)
    v1:FindFirstChild("CogShoulderLeft"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = v9 and 1e999 or 0;
    v1:FindFirstChild("CogShoulderRight"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = v9 and 1e999 or 0;
    v1:FindFirstChild("Head"):FindFirstChild("CogEarLeft"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = v9 and 1e999 or 0;
    v1:FindFirstChild("Head"):FindFirstChild("CogEarRight"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = v9 and 1e999 or 0;
    v1:FindFirstChild("CogShoulderLeft"):FindFirstChild("HingeConstraint").MotorMaxTorque = v9 and 1e999 or 0;
    v1:FindFirstChild("CogShoulderRight"):FindFirstChild("HingeConstraint").MotorMaxTorque = v9 and 1e999 or 0;
    v1:FindFirstChild("Head"):FindFirstChild("CogEarLeft"):FindFirstChild("HingeConstraint").MotorMaxTorque = v9 and 1e999 or 0;
    v1:FindFirstChild("Head"):FindFirstChild("CogEarRight"):FindFirstChild("HingeConstraint").MotorMaxTorque = v9 and 1e999 or 0;
    if not v9 then
        v1:FindFirstChild("CogShoulderLeft").AssemblyAngularVelocity = Vector3.new(0, 0, 0, 0);
        v1:FindFirstChild("CogShoulderRight").AssemblyAngularVelocity = Vector3.new(0, 0, 0, 0);
        v1:FindFirstChild("Head"):FindFirstChild("CogEarLeft").AssemblyAngularVelocity = Vector3.new(0, 0, 0, 0);
        v1:FindFirstChild("Head"):FindFirstChild("CogEarRight").AssemblyAngularVelocity = Vector3.new(0, 0, 0, 0);
    end;
    local v10 = not v9;
    v1:FindFirstChild("CogShoulderLeft").Anchored = v10;
    v1:FindFirstChild("CogShoulderRight").Anchored = v10;
    v1:FindFirstChild("Head"):FindFirstChild("CogEarLeft").Anchored = v10;
    v1:FindFirstChild("Head"):FindFirstChild("CogEarRight").Anchored = v10;
end;
v0.Animate = function() --[[ Line: 111 ]] --[[ Name: Animate ]]
    -- upvalues: v1 (ref), v2 (copy), v0 (copy)
    v1.Head.AntennaBall.Color = v2;
    v0.SetSpinCogs(true);
    v1.Head.FaceGui.ImageLabel.Image = "rbxassetid://11908843437";
    v0.Init();
    local v11 = require(script.LocalRBAnimation);
    spawn(function() --[[ Line: 118 ]]
        -- upvalues: v11 (copy), v1 (ref)
        v11.Init(v1);
    end);
end;
return v0;