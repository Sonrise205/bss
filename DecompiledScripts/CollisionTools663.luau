local v0 = {};
local _ = game:GetService("PhysicsService");
local _ = {
    Players = {
        Uncollidables = {
            "Players", 
            "PlayerLike", 
            "Monsters", 
            "MonsterBarriers"
        }
    }, 
    PlayerLike = {
        Uncollidables = {
            "Players", 
            "PlayerLike", 
            "Monsters", 
            "MonsterBarriers"
        }
    }, 
    Monsters = {
        Uncollidables = {
            "Monsters", 
            "PlayerLike", 
            "Players", 
            "PlayerBarriers"
        }
    }, 
    PlayerBarriers = {
        Uncollidables = {
            "Monsters", 
            "MonsterBarriers"
        }
    }, 
    MonsterBarriers = {
        Uncollidables = {
            "Players", 
            "PlayerLike", 
            "PlayerBarriers"
        }
    }, 
    Flowers = {
        Uncollidables = {
            "Players", 
            "PlayerLike", 
            "Monsters", 
            "PlayerBarriers", 
            "MonsterBarriers", 
            "Default"
        }
    }, 
    Ghost = {
        Uncollidables = {
            "GlobalBarriers", 
            "PlayerLike", 
            "Players", 
            "Monsters", 
            "PlayerBarriers", 
            "MonsterBarriers", 
            "Default", 
            "Ghost"
        }
    }, 
    GlobalBarriers = {
        Uncollidables = {}
    }, 
    GlobalBarrierColliderOnly = {
        Uncollidables = {
            "GlobalBarrierColliderOnly", 
            "Players", 
            "PlayerLike", 
            "Monsters", 
            "PlayerBarriers", 
            "Default"
        }
    }
};
local function v3(v4, v5) --[[ Line: 66 ]] --[[ Name: setCollisionGroup ]]
    -- upvalues: v3 (copy)
    if v4:IsA("BasePart") then
        v4.CollisionGroup = v5;
    end;
    for _, v7 in ipairs(v4:GetChildren()) do
        v3(v7, v5);
    end;
end;
local function v8(v9, v10) --[[ Line: 76 ]] --[[ Name: disableCollisions ]]
    -- upvalues: v8 (copy)
    if v9:IsA("BasePart") then
        v9.CanCollide = false;
        if v10 then
            v9.Anchored = true;
        end;
    end;
    for _, v12 in ipairs(v9:GetChildren()) do
        v8(v12, v10);
    end;
end;
local function v13(v14, v15) --[[ Line: 94 ]] --[[ Name: unanchor ]]
    -- upvalues: v13 (copy)
    if v14:IsA("BasePart") then
        v14.CanCollide = false;
        v14.Anchored = false;
        if v15 then
            v14.Anchored = true;
        end;
    end;
    for _, v17 in ipairs(v14:GetChildren()) do
        v13(v17, v15);
    end;
end;
v0.SetGroup = function(_, v19, v20) --[[ Line: 106 ]] --[[ Name: SetGroup ]]
    -- upvalues: v3 (copy)
    v3(v19, v20);
end;
v0.Disable = function(_, v22, v23) --[[ Line: 114 ]] --[[ Name: Disable ]]
    -- upvalues: v8 (copy)
    if v23 == nil then
        v23 = true;
    end;
    v8(v22, v23);
    v22.DescendantAdded:Connect(v8);
    v22.DescendantRemoving:Connect(v8);
end;
v0.Unanchor = function(_, v25) --[[ Line: 125 ]] --[[ Name: Unanchor ]]
    -- upvalues: v13 (copy)
    v13(v25);
    v25.DescendantAdded:Connect(v13);
    v25.DescendantRemoving:Connect(v13);
end;
return v0;