local v0 = require(game.ReplicatedStorage.Collectors.LocalCollect);
local l_UserInputService_0 = game:GetService("UserInputService");
while not l_UserInputService_0.TouchEnabled do
    wait(0.25);
end;
local v2 = require(game.ReplicatedStorage.Collectors);
local l_Parent_0 = script.Parent;
local l_Name_0 = l_Parent_0.Name;
local v5 = v2.GetStat(l_Name_0, "Cooldown");
local v6 = 0;
local l_StringValue_0 = Instance.new("StringValue");
l_StringValue_0.Name = "toolanim";
l_StringValue_0.Value = "Slash";
local v8 = nil;
local v9 = require(game.ReplicatedStorage.ClientStatCache);
local function _() --[[ Line: 40 ]] --[[ Name: getSwingSpeedMultiplier ]]
    -- upvalues: v9 (copy)
    return v9:Get().Transient.CollectorSpeed or 1;
end;
touchStarted = function(v11, v12) --[[ Line: 47 ]] --[[ Name: touchStarted ]]
    -- upvalues: v8 (ref), v5 (copy), v9 (copy), v6 (ref), l_StringValue_0 (copy), l_Parent_0 (copy), v0 (copy)
    if v12 then
        return;
    elseif v8 ~= nil then
        return;
    else
        v8 = v11;
        local l_v11_0 = v11;
        local v14 = nil;
        v14 = v11.Changed:Connect(function(v15) --[[ Line: 58 ]]
            -- upvalues: v11 (copy), l_v11_0 (ref), v8 (ref), v14 (ref)
            if v15 == "UserInputState" and (v11.UserInputState == Enum.UserInputState.End or v11.UserInputState == Enum.UserInputState.Cancel) then
                if l_v11_0 == v8 then
                    v8 = nil;
                end;
                l_v11_0 = nil;
                v14:Disconnect();
            end;
        end);
        while l_v11_0 ~= nil and v8 == l_v11_0 do
            local l_v5_0 = v5;
            local v17 = v9:Get().Transient.CollectorSpeed or 1;
            if v17 ~= 1 then
                l_v5_0 = l_v5_0 / v17;
            end;
            if v6 + l_v5_0 - tick() < 0 then
                l_StringValue_0:Clone().Parent = l_Parent_0;
                v0.Run(l_Parent_0);
                v6 = tick();
            end;
            wait();
        end;
        return;
    end;
end;
releaseAll = function() --[[ Line: 105 ]] --[[ Name: releaseAll ]]
    -- upvalues: v8 (ref)
    v8 = nil;
end;
local v18 = {};
onEquippedLocal = function(_) --[[ Line: 114 ]] --[[ Name: onEquippedLocal ]]
    -- upvalues: v18 (copy), l_UserInputService_0 (copy)
    table.insert(v18, l_UserInputService_0.TouchStarted:Connect(touchStarted));
    table.insert(v18, l_UserInputService_0.WindowFocusReleased:Connect(releaseAll));
end;
local _ = function() --[[ Line: 122 ]] --[[ Name: onUnequip ]]
    -- upvalues: v18 (copy), l_Parent_0 (copy)
    for _, v21 in ipairs(v18) do
        v21:Disconnect();
    end;
    wait();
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
end;
l_Parent_0.Equipped:connect(onEquippedLocal);
l_Parent_0.Unequipped:connect(onEquippedLocal);