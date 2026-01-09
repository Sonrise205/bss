local v0 = require(game.ReplicatedStorage.Collectors.LocalCollect);
local l_UserInputService_0 = game:GetService("UserInputService");
while not l_UserInputService_0.GamepadEnabled do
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
local function _() --[[ Line: 37 ]] --[[ Name: getSwingSpeedMultiplier ]]
    -- upvalues: v9 (copy)
    return v9:Get().Transient.CollectorSpeed or 1;
end;
local v11 = false;
collectStart = function() --[[ Line: 48 ]] --[[ Name: collectStart ]]
    -- upvalues: v7 (ref), v8 (ref), l_StringValue_0 (copy), l_Parent_0 (copy), v0 (copy), v5 (copy), v9 (copy), v11 (ref)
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
                if not v11 then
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
l_UserInputService_0.Changed:Connect(function(v16) --[[ Line: 90 ]]
    -- upvalues: l_UserInputService_0 (copy), v11 (ref)
    if v16 ~= "GamepadEnabled" then
        return;
    else
        if not l_UserInputService_0.GamepadEnabled then
            v11 = false;
        end;
        return;
    end;
end);
onEquippedLocal = function(_) --[[ Line: 98 ]] --[[ Name: onEquippedLocal ]]
    -- upvalues: v15 (ref), v11 (ref)
    v15 = tostring(script) .. "RTrigger";
    game:GetService("ContextActionService"):BindAction(v15, function(_, v19, _) --[[ Line: 112 ]]
        -- upvalues: v11 (ref)
        if v19 == Enum.UserInputState.Begin then
            v11 = true;
            collectStart();
            return;
        elseif v19 == Enum.UserInputState.End then
            v11 = false;
            return;
        else
            return Enum.ContextActionResult.Pass;
        end;
    end, false, Enum.KeyCode.ButtonR2);
end;
local function v26() --[[ Line: 136 ]] --[[ Name: onUnequip ]]
    -- upvalues: v15 (ref), l_Name_0 (copy), l_Parent_0 (copy)
    if v15 then
        game:GetService("ContextActionService"):UnbindAction(v15);
        v15 = nil;
    end;
    wait(0.1);
    local v21 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v21 then
        return;
    else
        local v22 = {
            Category = "Collector", 
            Type = l_Name_0
        };
        if not require(game.ReplicatedStorage.ItemPackages).PlayerHasEquipped(v22, v21) then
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
l_Parent_0.Unequipped:connect(v26);