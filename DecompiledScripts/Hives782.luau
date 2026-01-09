local l_IsHiveHub_0 = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;
local function v9(v1) --[[ Line: 5 ]] --[[ Name: hivePhase ]]
    local l_Honeycomb_0 = v1:FindFirstChild("Honeycomb");
    if not l_Honeycomb_0 or not l_Honeycomb_0.Value then
        return "Hiveless";
    else
        local l_Value_0 = l_Honeycomb_0.Value;
        local v4 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local l_EggUses_0 = v4.Totals.EggUses;
        local v6 = false;
        if l_EggUses_0 then
            for _, v8 in pairs(l_EggUses_0) do
                if v8 > 0 then
                    v6 = true;
                    break;
                end;
            end;
        end;
        if not v6 then
            return "Beeless";
        elseif v4.Pollen <= 0 and not v4.HiveBalloon then
            return "Pollenless";
        else
            return l_Value_0:WaitForChild("Phase").Value;
        end;
    end;
end;
local function v17(v10, v11, v12, v13) --[[ Line: 51 ]] --[[ Name: nearHive ]]
    local l_Platform_0 = v10:FindFirstChild("Platform");
    if not l_Platform_0 then
        return false;
    else
        local l_Position_0 = l_Platform_0.Position;
        if l_Position_0.Y <= v12 and v12 < l_Position_0.Y + 40 then
            local v16 = Vector2.new(l_Position_0.X, l_Position_0.Z) - Vector2.new(v11, v13);
            return v16:Dot(v16) <= 100;
        else
            return false;
        end;
    end;
end;
local function v22(v18, _, _) --[[ Line: 67 ]] --[[ Name: _buttonTextOtherPlayerHive ]]
    local v21 = require(game.ReplicatedStorage.Gui.TradeRequestGui);
    if v21.SentRequestTo(v18) then
        return "Trade Request Sent...", nil, true;
    elseif not v21.PlayerCanTrade(v18) then
        return v18.Name .. " has not Unlocked Trading", "Red", true;
    elseif not v21.PlayerEnabledRequests(v18) then
        return v18.Name .. " has Disabled Trade Requests", "Red", true;
    else
        return "Send Trade Request to " .. v18.Name;
    end;
end;
local function v26(v23, _, _) --[[ Line: 88 ]] --[[ Name: _buttonEffectOtherPlayer ]]
    require(game.ReplicatedStorage.Gui.TradeRequestGui).SendTradeRequest(v23);
end;
return {
    Search = function(v27) --[[ Line: 113 ]] --[[ Name: Search ]]
        -- upvalues: v17 (copy)
        local l_Character_0 = v27.Character;
        if l_Character_0 == nil then
            return nil;
        else
            local l_Position_1 = l_Character_0.PrimaryPart.Position;
            local l_X_0 = l_Position_1.X;
            local l_Y_0 = l_Position_1.Y;
            local l_Z_0 = l_Position_1.Z;
            local l_Children_0 = game.Workspace:WaitForChild("HivePlatforms"):GetChildren();
            for _, v35 in ipairs(l_Children_0) do
                if v17(v35, l_X_0, l_Y_0, l_Z_0) then
                    return v35;
                end;
            end;
            return nil;
        end;
    end, 
    ButtonText = function(v36, v37) --[[ Line: 159 ]] --[[ Name: ButtonText ]]
        -- upvalues: v22 (copy), v9 (copy), l_IsHiveHub_0 (copy)
        local l_PlayerRef_0 = v37:FindFirstChild("PlayerRef");
        if l_PlayerRef_0 and l_PlayerRef_0.Value and l_PlayerRef_0.Value ~= v36 then
            return v22(l_PlayerRef_0.Value, v37, v36);
        else
            local v39 = v9(v36);
            if v39 == "Hiveless" then
                return "Claim Hive";
            elseif l_IsHiveHub_0 then
                return "";
            elseif not l_PlayerRef_0 or l_PlayerRef_0.Value ~= v36 then
                return "";
            elseif v39 == "Beeless" then
                return "Open the Egg Menu and Drag an Egg to the Honeycomb", nil, true;
            elseif v39 == "Pollenless" then
                return "To Make Honey, Collect Pollen From Flower Fields", nil, true;
            elseif v39 == "Idle" then
                return "Make Honey";
            else
                return "Stop Making Honey", "Red";
            end;
        end;
    end, 
    ButtonEffect = function(v40, v41) --[[ Line: 191 ]] --[[ Name: ButtonEffect ]]
        -- upvalues: v26 (copy), v9 (copy), l_IsHiveHub_0 (copy)
        local l_PlayerRef_1 = v41:FindFirstChild("PlayerRef");
        if l_PlayerRef_1 and l_PlayerRef_1.Value and l_PlayerRef_1.Value ~= v40 then
            return v26(l_PlayerRef_1.Value, v41, v40);
        else
            local v43 = v9(v40);
            if v43 == "Beeless" or v43 == "Pollenless" then
                return;
            else
                local l_Value_1 = v41.Hive.Value.HiveID.Value;
                local v45 = require(game.ReplicatedStorage.Events);
                if v43 == "Hiveless" then
                    v45.ClientCall("ClaimHive", l_Value_1);
                    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Main" then
                        print("This is main game");
                        local v46 = require(game.ReplicatedStorage.ClientStatCache):Get();
                        if v46 and not require(game.ReplicatedStorage.StatTools).HasFlag(v46, "Xmas2025Boost") and game.ReplicatedStorage.Xmas2025Deadline.Value > require(game.ReplicatedStorage.OsTime)() then
                            v40.PlayerGui.Camera.CamState.Value = "NPC";
                            v40.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value = game.Workspace.NPCs.Onett;
                        end;
                    end;
                    return;
                elseif l_IsHiveHub_0 then
                    return nil;
                elseif not l_PlayerRef_1 or l_PlayerRef_1.Value ~= v40 then
                    return "";
                else
                    v45.ClientCall("PlayerHiveCommand", "ToggleHoneyMaking");
                    return;
                end;
            end;
        end;
    end
};