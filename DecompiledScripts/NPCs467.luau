local v0 = require(game.ReplicatedStorage.NPCs);
return {
    Search = function(v1) --[[ Line: 5 ]] --[[ Name: Search ]]
        -- upvalues: v0 (copy)
        if game.ReplicatedStorage.NPCs.IgnoreNPCs.Value then
            return nil;
        else
            local l_Character_0 = v1.Character;
            if l_Character_0 == nil then
                return nil;
            else
                local l_Position_0 = l_Character_0.PrimaryPart.Position;
                local l_X_0 = l_Position_0.X;
                local l_Y_0 = l_Position_0.Y;
                local l_Z_0 = l_Position_0.Z;
                local l_Children_0 = game.Workspace.NPCs:GetChildren();
                local _ = require(game.ReplicatedStorage.NPCs);
                for _, v10 in ipairs(l_Children_0) do
                    if not v10:FindFirstChild("Available") or v10.Available.Value then
                        local l_Platform_0 = v10:FindFirstChild("Platform");
                        if l_Platform_0 then
                            local l_Position_1 = l_Platform_0.Position;
                            if l_Position_1.Y <= l_Y_0 and l_Y_0 < l_Position_1.Y + 10 and (Vector2.new(l_Position_1.X, l_Position_1.Z) - Vector2.new(l_X_0, l_Z_0)).Magnitude <= 10 then
                                local v13 = v0.Get(v10.NPC.Value);
                                if v13 and v13.TalkReqs and not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v13.TalkReqs) then
                                    return nil;
                                else
                                    return v10;
                                end;
                            end;
                        end;
                    end;
                end;
                return nil;
            end;
        end;
    end, 
    ButtonText = function(v14, v15) --[[ Line: 58 ]] --[[ Name: ButtonText ]]
        -- upvalues: v0 (copy)
        if v15 == nil or v15.Parent == nil then
            return nil;
        elseif v14.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value ~= v15 then
            local v16 = nil;
            v16 = if v15:FindFirstChild("ActionPrefix") then v15.ActionPrefix.Value else "Talk to";
            local v17 = v0.Get(v15.NPC.Value);
            if not v17 then
                return nil;
            else
                local _ = nil;
                return v16 .. " " .. if v17.DisplayName then v17.DisplayName else v15.NPC.Value;
            end;
        else
            return nil;
        end;
    end, 
    ButtonEffect = function(v19, v20) --[[ Line: 90 ]] --[[ Name: ButtonEffect ]]
        if game.ReplicatedStorage.NPCs.IgnoreNPCs.Value then
            return nil;
        elseif v20 == nil or v20.Parent == nil then
            return;
        else
            v19.PlayerGui.Camera.CamState.Value = "NPC";
            if v20 == v19.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value then
                v19.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value = nil;
                return;
            else
                v19.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value = v20;
                return;
            end;
        end;
    end
};