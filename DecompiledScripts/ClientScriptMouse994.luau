local v0 = require(game.ReplicatedStorage.Collectors.LocalCollect);
local l_UserInputService_0 = game:GetService("UserInputService");
while not l_UserInputService_0.MouseEnabled do
    wait(0.25);
end;
local v2 = require(game.ReplicatedStorage.Collectors);
local l_Parent_0 = script.Parent;
local l_Name_0 = l_Parent_0.Name;
local v5 = v2.GetStat(l_Name_0, "Cooldown");
local l_StringValue_0 = Instance.new("StringValue");
l_StringValue_0.Name = "toolanim";
l_StringValue_0.Value = "Slash";
local v7 = false;
local v8 = 0;
local v9 = require(game.ReplicatedStorage.ClientStatCache);
local function _() --[[ Line: 36 ]] --[[ Name: getSwingSpeedMultiplier ]]
    -- upvalues: v9 (copy)
    return v9:Get().Transient.CollectorSpeed or 1;
end;
collectStart = function(_) --[[ Line: 47 ]] --[[ Name: collectStart ]]
    -- upvalues: v7 (ref), v8 (ref), l_StringValue_0 (copy), l_Parent_0 (copy), v0 (copy), v5 (copy), v9 (copy), l_UserInputService_0 (copy)
    if v7 then
        return;
    else
        v7 = true;
        local v12 = v8 + 1;
        v8 = v12;
        while true do
            if v8 == v12 and v7 then
                l_StringValue_0:Clone().Parent = l_Parent_0;
                v0.Run(l_Parent_0);
                local l_v5_0 = v5;
                local v14 = v9:Get().Transient.CollectorSpeed or 1;
                if v14 ~= 1 then
                    l_v5_0 = l_v5_0 / v14;
                end;
                wait(l_v5_0);
                if not l_UserInputService_0:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                    v7 = false;
                    return;
                end;
            else
                return;
            end;
        end;
    end;
end;
local v15 = nil;
onEquippedLocal = function(v16) --[[ Line: 93 ]] --[[ Name: onEquippedLocal ]]
    -- upvalues: v15 (ref)
    if v16 == nil then
        print("Mouse not found");
        return;
    else
        v15 = v16.Button1Down:connect(function() --[[ Line: 100 ]]
            -- upvalues: v16 (copy)
            collectStart(v16);
        end);
        return;
    end;
end;
local function v22() --[[ Line: 129 ]] --[[ Name: onUnequip ]]
    -- upvalues: v15 (ref), l_Name_0 (copy), l_Parent_0 (copy)
    if v15 then
        v15:Disconnect();
        v15 = nil;
    end;
    wait(0.1);
    local v17 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v17 then
        return;
    else
        local v18 = {
            Category = "Collector", 
            Type = l_Name_0
        };
        if not require(game.ReplicatedStorage.ItemPackages).PlayerHasEquipped(v18, v17) then
            return;
        else
            if l_Parent_0.Parent then
                local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
                if l_LocalPlayer_0 then
                    local l_Character_0 = l_LocalPlayer_0.Character;
                    if l_Character_0 then
                        local l_Humanoid_0 = l_Character_0:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_0 then
                            l_Humanoid_0:EquipTool(l_Parent_0);
                        end;
                    end;
                end;
            end;
            return;
        end;
    end;
end;
l_Parent_0.Equipped:connect(onEquippedLocal);
l_Parent_0.Unequipped:connect(v22);