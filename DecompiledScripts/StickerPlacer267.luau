local v0 = {};
local v1 = require(script.Parent.StickerFile);
local v2 = nil;
local v3 = nil;
v0.FileToPart = {};
v0.ClientInit = function() --[[ Line: 38 ]] --[[ Name: ClientInit ]]
    -- upvalues: v2 (ref)
    if v2 then
        return;
    else
        v2 = {};
        return;
    end;
end;
v0.Init = function() --[[ Line: 45 ]] --[[ Name: Init ]]

end;
v0.LoadHive = function() --[[ Line: 51 ]] --[[ Name: LoadHive ]]

end;
v0.SelectSticker = function() --[[ Line: 57 ]] --[[ Name: SelectSticker ]]

end;
v0.GetClickableStickers = function(v4) --[[ Line: 64 ]] --[[ Name: GetClickableStickers ]]
    if v4 then
        return {
            workspace.PublicStickers, 
            v4.Stickers
        };
    else
        return {
            workspace.PublicStickers
        };
    end;
end;
v0.RayToSticker = function(v5, v6) --[[ Line: 82 ]] --[[ Name: RayToSticker ]]
    local l_Stickers_0 = v6:FindFirstChild("Stickers");
    if not l_Stickers_0 then
        return nil;
    else
        local v8 = RaycastParams.new();
        v8.FilterType = Enum.RaycastFilterType.Include;
        v8.FilterDescendantsInstances = {
            l_Stickers_0
        };
        v8.IgnoreWater = true;
        local v9 = workspace:Raycast(v5.Origin, v5.Direction * 200, v8);
        if not v9 then
            return nil;
        else
            local l_Instance_0 = v9.Instance;
            local l_StickerIds_0 = l_Instance_0:FindFirstChild("StickerIds");
            if not l_StickerIds_0 then
                return nil;
            else
                local v12 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if not v12 then
                    return nil;
                else
                    local v13 = nil;
                    local l_Value_0 = l_StickerIds_0.Id1.Value;
                    local l_Value_1 = l_StickerIds_0.Id2.Value;
                    for _, v17 in ipairs(v12.Stickers.Book) do
                        if v17[1] == l_Value_0 and v17[2] == l_Value_1 then
                            v13 = v17;
                            break;
                        end;
                    end;
                    if not v13 then
                        return nil;
                    else
                        return l_Instance_0, v13;
                    end;
                end;
            end;
        end;
    end;
end;
v0.RayToCanvasPoint = function(v18, v19) --[[ Line: 138 ]] --[[ Name: RayToCanvasPoint ]]
    -- upvalues: v0 (copy)
    local v20 = v0.GetPlaceableCanvases(v19);
    if #v20 <= 0 then
        return nil;
    else
        local v21 = RaycastParams.new();
        v21.FilterType = Enum.RaycastFilterType.Include;
        v21.FilterDescendantsInstances = v20;
        v21.IgnoreWater = true;
        local v22 = workspace:Raycast(v18.Origin, v18.Direction * 200, v21);
        if not v22 then
            return nil;
        else
            local l_Instance_1 = v22.Instance;
            if l_Instance_1:FindFirstChild("Negation") and l_Instance_1.Negation.Value then
                return nil;
            else
                local l_TrueCanvas_0 = l_Instance_1:FindFirstChild("TrueCanvas");
                if not l_TrueCanvas_0 or not l_TrueCanvas_0.Value then
                    return nil;
                else
                    l_TrueCanvas_0 = l_TrueCanvas_0.Value;
                    local v25 = l_TrueCanvas_0.CFrame:PointToObjectSpace(v22.Position);
                    return v22, v25.X, v25.Y, l_TrueCanvas_0;
                end;
            end;
        end;
    end;
end;
v0.GetMouseRay = function() --[[ Line: 217 ]] --[[ Name: GetMouseRay ]]
    local l_Mouse_0 = game:GetService("Players").LocalPlayer:GetMouse();
    if l_Mouse_0 == nil then
        return nil;
    else
        return l_Mouse_0.UnitRay;
    end;
end;
v0.GetCanvasTouchPoint = function(v27) --[[ Line: 228 ]] --[[ Name: GetCanvasTouchPoint ]]
    -- upvalues: v0 (copy)
    local l_Mouse_1 = game:GetService("Players").LocalPlayer:GetMouse();
    if l_Mouse_1 == nil then
        return nil;
    else
        local l_UnitRay_0 = l_Mouse_1.UnitRay;
        return v0.RayToCanvasPoint(l_UnitRay_0, v27);
    end;
end;
v0.PlaceSticker = function(v30, v31, v32, v33, v34, v35) --[[ Line: 241 ]] --[[ Name: PlaceSticker ]]
    -- upvalues: v0 (copy)
    local l_X_0 = v31.Size.X;
    local l_Y_0 = v31.Size.Y;
    local v38 = (v32 + l_X_0 / 2) / l_X_0;
    local v39 = (v33 + l_Y_0 / 2) / l_Y_0;
    local v40 = v0.PartToCanvasID(v31);
    if not v40 then
        return nil, false;
    elseif not v34 then
        local v41 = require(game.ReplicatedStorage.Stickers);
        if v41.CANVAS_ID_PUBLIC <= v40 then
            v0.DisablePreviewParts();
            local v42 = require(game.ReplicatedStorage.PublicStickerBoard).ConfirmClientPlacement(v30, v35);
            v0.DestroyStickerPart(v30);
            v0.EnablePreviewParts();
            if not v42 then
                return nil, false;
            end;
        elseif v30:GetCosmeticType() == "Sticker" then
            local v43 = require(game.ReplicatedStorage.ClientStatCache):Get();
            if v41.CountStickersOnHive(v43) >= 50 then
                if v35 then
                    v35.HiddenForPopUp = true;
                    v35.Obj.Visible = false;
                end;
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You may only place up to 50 Stickers on the Hive at a time");
                return nil, false;
            end;
        end;
        v30.CanvasID = v40;
        v30:SetNormalizedX(v38);
        v30:SetNormalizedY(v39);
        require(game.ReplicatedStorage.Events).ClientCall("StickerPlacement", v30, v40, v38, v39);
        return nil, true;
    else
        local v44 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v44 then
            return nil, false;
        else
            local v45 = v30:Clone();
            v45.CanvasID = v40;
            v45:SetNormalizedX(v38);
            v45:SetNormalizedY(v39);
            return v0.UpdateStickerPart(v45, v31, v44, nil, v34);
        end;
    end;
end;
v0.LocalToWorldPos = function(v46, v47, v48) --[[ Line: 349 ]] --[[ Name: LocalToWorldPos ]]
    local v49 = Vector3.new(v47, v48, v46.Size.Z * -0.5);
    return (v46.CFrame:PointToWorldSpace(v49));
end;
v0.PlaceStickerAtCanvasTouchPoint = function(v50, v51) --[[ Line: 363 ]] --[[ Name: PlaceStickerAtCanvasTouchPoint ]]
    -- upvalues: v0 (copy)
    local v52, v53, v54, v55 = v0.GetCanvasTouchPoint(v51);
    if not v52 then
        return nil;
    else
        v0.PlaceSticker(v50, v55, v53, v54);
        return;
    end;
end;
v0.GetLocalPlayerCanvasSet = function() --[[ Line: 379 ]] --[[ Name: GetLocalPlayerCanvasSet ]]
    -- upvalues: v3 (ref), v0 (copy)
    if v3 then
        return v3;
    else
        local v56 = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
        if not v56 then
            return nil;
        else
            local l_Value_2 = v56.StickerCanvas.Value;
            v3 = l_Value_2;
            v3.Stickers.ChildAdded:Connect(function(v58) --[[ Line: 397 ]]
                -- upvalues: v0 (ref)
                if not v58:IsA("BasePart") then
                    return;
                elseif v58:FindFirstChild("LP") then
                    return;
                else
                    local l_Name_0 = v58.Name;
                    local v60 = v0.FileToPart[l_Name_0];
                    if v60 then
                        v60:Destroy();
                        v0.FileToPart[l_Name_0] = nil;
                    end;
                    return;
                end;
            end);
            return l_Value_2;
        end;
    end;
end;
v0.GetPublicCanvases = function() --[[ Line: 423 ]] --[[ Name: GetPublicCanvases ]]
    local v61 = {};
    if require(game.ReplicatedFirst.PlaceInfo).IsHiveHub then
        table.insert(v61, workspace.HiveHub["Public Sticker Board"].StickerCanvas);
    end;
    return v61;
end;
v0.GetPlaceableCanvases = function(v62) --[[ Line: 433 ]] --[[ Name: GetPlaceableCanvases ]]
    -- upvalues: v0 (copy)
    local v63 = v0.GetPublicCanvases();
    local v64 = v62 or v0.GetLocalPlayerCanvasSet();
    if v64 then
        for _, v66 in ipairs(v64.PlaceableSurfaces:GetChildren()) do
            table.insert(v63, v66);
        end;
    end;
    return v63;
end;
v0.PartToCanvasID = function(v67) --[[ Line: 445 ]] --[[ Name: PartToCanvasID ]]
    -- upvalues: v0 (copy)
    if v67:FindFirstChild("CanvasID") then
        return v67.CanvasID.Value, v67;
    else
        local l_TrueCanvas_1 = v67:FindFirstChild("TrueCanvas");
        if l_TrueCanvas_1 then
            return v0.PartToCanvasID(l_TrueCanvas_1.Value);
        else
            return nil;
        end;
    end;
end;
v0.GetCanvasPart = function(v69, v70) --[[ Line: 464 ]] --[[ Name: GetCanvasPart ]]
    -- upvalues: v0 (copy)
    local v71 = v0.GetPlaceableCanvases(v70);
    for _, v73 in ipairs(v71) do
        if v0.PartToCanvasID(v73) == v69 then
            return v73;
        end;
    end;
    return nil;
end;
v0.GetCanvasPartMap = function(v74) --[[ Line: 477 ]] --[[ Name: GetCanvasPartMap ]]
    -- upvalues: v0 (copy)
    local v75 = v0.GetPlaceableCanvases(v74);
    local v76 = {};
    for _, v78 in ipairs(v75) do
        local v79, v80 = v0.PartToCanvasID(v78);
        if v79 then
            v76[v79] = v80;
        end;
    end;
    return v76;
end;
v0.ResolveCanvasTouch = function(v81) --[[ Line: 504 ]] --[[ Name: ResolveCanvasTouch ]]
    -- upvalues: v0 (copy)
    local v82, _, _, _ = v0.GetCanvasTouchPoint(v81);
    if not v82 then
        return nil;
    else
        return;
    end;
end;
v0.AttemptPlacement = function(v86, v87, v88) --[[ Line: 512 ]] --[[ Name: AttemptPlacement ]]
    -- upvalues: v0 (copy)
    local v89 = v0.GetLocalPlayerCanvasSet();
    if not v87 then
        v87 = v0.GetMouseRay();
    end;
    local v90, v91, v92, v93 = v0.RayToCanvasPoint(v87, v89);
    if v90 then
        return v0.PlaceSticker(v86, v93, v91, v92, false, v88);
    else
        return false;
    end;
end;
local v94 = -1;
local v95 = nil;
v0.ResolveMouseClick = function(v96) --[[ Line: 537 ]] --[[ Name: ResolveMouseClick ]]
    -- upvalues: v0 (copy), v95 (ref), v94 (ref)
    local v97 = v0.GetLocalPlayerCanvasSet();
    if not v97 then
        return nil;
    else
        if not v96 then
            v96 = v0.GetMouseRay();
        end;
        local _, v99 = v0.RayToSticker(v96, v97);
        if not v99 then
            v95 = nil;
            return;
        elseif v95 ~= v99 then
            v95 = v99;
            v94 = time();
            return;
        else
            local v100 = time();
            local v101 = v100 - v94;
            v94 = v100;
            if v101 > 0.4 then
                return;
            else
                require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).OpenToInspectSticker(v99);
                return;
            end;
        end;
    end;
end;
local v102 = true;
v0.DisablePreviewParts = function() --[[ Line: 585 ]] --[[ Name: DisablePreviewParts ]]
    -- upvalues: v102 (ref)
    v102 = false;
end;
v0.EnablePreviewParts = function() --[[ Line: 590 ]] --[[ Name: EnablePreviewParts ]]
    -- upvalues: v102 (ref)
    v102 = true;
end;
v0.PreviewPart = function(v103, v104, v105) --[[ Line: 594 ]] --[[ Name: PreviewPart ]]
    -- upvalues: v102 (ref), v0 (copy)
    if not v102 then
        return nil, false;
    else
        local v106 = v0.GetLocalPlayerCanvasSet();
        local v107 = game.Workspace.CurrentCamera:ScreenPointToRay(v104.X, v104.Y, 0);
        local v108, v109, v110, v111 = v0.RayToCanvasPoint(v107, v106);
        if v108 then
            local v112, v113 = v0.PlaceSticker(v103, v111, v109, v110, true, v105);
            return v112, v113;
        else
            v0.DestroyStickerPart(v103);
            return nil, false;
        end;
    end;
end;
v0.CanvasSpaceToWorldSpace = function(v114, v115, v116, v117) --[[ Line: 648 ]] --[[ Name: CanvasSpaceToWorldSpace ]]
    local v118 = Vector3.new(v115 * v114.Size.X - v114.Size.X / 2, v116 * v114.Size.Y - v114.Size.Y / 2, -(0.01 + v117 * 0.001));
    return (v114.CFrame:PointToWorldSpace(v118));
end;
v0.PartToStickerFile = function(v119) --[[ Line: 667 ]] --[[ Name: PartToStickerFile ]]
    -- upvalues: v1 (copy)
    local l_StickerIds_1 = v119:FindFirstChild("StickerIds");
    if not l_StickerIds_1 then
        return nil;
    else
        local v121 = {
            l_StickerIds_1.Id1.Value, 
            l_StickerIds_1.Id2.Value, 
            l_StickerIds_1.Id3.Value, 
            0
        };
        return (v1.FromData(v121));
    end;
end;
v0.PartToIDString = function(v122) --[[ Line: 681 ]] --[[ Name: PartToIDString ]]
    -- upvalues: v0 (copy)
    local v123 = v0.PartToStickerFile(v122);
    if not v123 then
        return nil;
    else
        return v123:GetIDString();
    end;
end;
v0.UpdateStickerPart = function(v124, v125, v126, v127, v128, v129) --[[ Line: 687 ]] --[[ Name: UpdateStickerPart ]]
    -- upvalues: v0 (copy)
    if not v127 then
        if not v126 then
            return;
        else
            v127 = 1;
            local l_CanvasID_0 = v124.CanvasID;
            for _, v132 in ipairs(v126.Stickers.Book) do
                if not v124:Equals(v132) and v132.CanvasID == l_CanvasID_0 then
                    v127 = v127 + 1;
                end;
            end;
            v124.CanvasIndex = v127 % 512;
        end;
    end;
    if v125:FindFirstChild("TrueCanvas") then
        v125 = v125.TrueCanvas.Value;
    end;
    local v133 = v0.CanvasSpaceToWorldSpace(v125, v124:GetNormalizedX(), v124:GetNormalizedY(), v127);
    local l_v124_IDString_0 = v124:GetIDString();
    local v135 = v0.FileToPart[l_v124_IDString_0];
    local v136 = false;
    if not v135 then
        v136 = true;
        v135 = script.StickerPartDecal:Clone();
        v135.Name = l_v124_IDString_0;
        if v124:IsOnHive() and not v124:GetCosmeticTypeDef().HasStickerPart then
            v135.Transparency = 1;
            v135.Decal.Transparency = 1;
            v135.Size = Vector3.new(0, 0, 0, 0);
        end;
        v135.StickerIds.Id1.Value = v124[1];
        v135.StickerIds.Id2.Value = v124[2];
        v135.StickerIds.Id3.Value = v124[3];
        v135.StickerIds.Id4.Value = v124[4];
        if v128 and not v135:FindFirstChild("LP") then
            local l_BoolValue_0 = Instance.new("BoolValue");
            l_BoolValue_0.Name = "LP";
            l_BoolValue_0.Value = true;
            l_BoolValue_0.Parent = v135;
        end;
        v0.FileToPart[l_v124_IDString_0] = v135;
    elseif v129 then
        v135.Parent = workspace;
    end;
    v135.Decal.Texture = v124:GetImage();
    v135.Orientation = v125.Orientation;
    v135.Position = v133;
    local v138 = nil;
    if v125:FindFirstChild("StickerContainer") then
        v138 = v125.StickerContainer.Value;
    else
        print("NO STICKER CONTAINER assigned to canvas", v125.Name, v125);
        v138 = workspace;
    end;
    v135.Parent = v138;
    return v135, v136;
end;
v0.StickerToPart = function(v139) --[[ Line: 791 ]] --[[ Name: StickerToPart ]]
    -- upvalues: v0 (copy)
    local l_v139_IDString_0 = v139:GetIDString();
    return v0.FileToPart[l_v139_IDString_0], l_v139_IDString_0;
end;
v0.DestroyStickerPart = function(v141) --[[ Line: 797 ]] --[[ Name: DestroyStickerPart ]]
    -- upvalues: v0 (copy)
    local v142, v143 = v0.StickerToPart(v141);
    if not v142 then
        return false, v143;
    else
        v142:Destroy();
        v0.FileToPart[v143] = nil;
        return true, v143;
    end;
end;
v0.MakeCanvasSurfacesVisible = function(v144) --[[ Line: 812 ]] --[[ Name: MakeCanvasSurfacesVisible ]]
    -- upvalues: v0 (copy)
    local v145 = v0.GetPlaceableCanvases(v144);
    if #v145 <= 0 then
        return;
    else
        local v146 = Color3.fromRGB(14, 159, 72);
        for _, v148 in ipairs(v145) do
            if not v148:FindFirstChild("Negation") then
                v148.Transparency = 0;
                v148.Color = v146;
            end;
        end;
        return;
    end;
end;
v0.MakeCanvasSurfacesInvisible = function(v149) --[[ Line: 836 ]] --[[ Name: MakeCanvasSurfacesInvisible ]]
    -- upvalues: v0 (copy)
    local v150 = v0.GetPlaceableCanvases(v149);
    if #v150 <= 0 then
        return;
    else
        local _ = Color3.fromRGB(37, 222, 96);
        for _, v153 in ipairs(v150) do
            v153.Transparency = 1;
        end;
        return;
    end;
end;
return v0;