local function _(v0) --[[ Line: 3 ]] --[[ Name: activeShopRef ]]
    return v0.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop;
end;
return {
    Search = function(v2) --[[ Line: 11 ]] --[[ Name: Search ]]
        local l_Character_0 = v2.Character;
        if l_Character_0 == nil then
            return nil;
        else
            local l_ActiveShop_0 = v2.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop;
            if l_ActiveShop_0.Value then
                return l_ActiveShop_0.Value;
            else
                local l_Position_0 = l_Character_0.PrimaryPart.Position;
                local l_X_0 = l_Position_0.X;
                local l_Y_0 = l_Position_0.Y;
                local l_Z_0 = l_Position_0.Z;
                local l_PlaceType_0 = require(game.ReplicatedFirst.PlaceInfo).PlaceType;
                local v10 = nil;
                local l_Children_0 = game.Workspace.Shops:GetChildren();
                for _, v13 in ipairs(l_Children_0) do
                    if (if v13:FindFirstChild("PlaceType") then v13.PlaceType.Value else "Main") == l_PlaceType_0 then
                        local l_Floor_0 = v13:FindFirstChild("Floor");
                        if l_Floor_0 ~= nil then
                            local l_Value_0 = l_Floor_0.Value;
                            if l_Value_0 then
                                local l_Position_1 = l_Value_0.Position;
                                local v17 = l_Value_0.Size / 2;
                                local v18 = l_Position_1 - v17;
                                local v19 = l_Position_1 + v17 + Vector3.new(0, 14, 0, 0);
                                if v18.X <= l_X_0 and v18.Y <= l_Y_0 and v18.Z <= l_Z_0 and l_X_0 < v19.X and l_Y_0 < v19.Y and l_Z_0 < v19.Z then
                                    return v13;
                                end;
                            end;
                        end;
                        local l_Terrain_0 = v13:FindFirstChild("Terrain");
                        if l_Terrain_0 ~= nil then
                            if l_Terrain_0:IsA("ObjectValue") then
                                l_Terrain_0 = l_Terrain_0.Value;
                            end;
                            if require(game.ReplicatedStorage.Utils.PointIsInPart)(l_Position_0, l_Terrain_0) then
                                return v13;
                            end;
                        end;
                    end;
                end;
                return v10;
            end;
        end;
    end, 
    ButtonText = function(v21, v22) --[[ Line: 122 ]] --[[ Name: ButtonText ]]
        if v21.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop.Value ~= v22 then
            return "Open Shop";
        else
            return nil;
        end;
    end, 
    ButtonEffect = function(v23, v24) --[[ Line: 129 ]] --[[ Name: ButtonEffect ]]
        v23.PlayerGui.Camera.CamState.Value = "Shop";
        if v24 == v23.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop.Value then
            v23.PlayerGui.Camera.Controllers.Shop.ActiveShop.Value = nil;
            return;
        else
            v23.PlayerGui.Camera.Controllers.Shop.ActiveShop.Value = v24;
            return;
        end;
    end
};