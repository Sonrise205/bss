local v0 = {};
local v1 = {};
v0.ClientInit = function() --[[ Line: 6 ]] --[[ Name: ClientInit ]]
    -- upvalues: v1 (copy), v0 (copy)
    local v2 = require(game.ReplicatedStorage.Events);
    v2.ClientListen("HiddenStickerEvent", function(v3) --[[ Line: 11 ]]
        -- upvalues: v1 (ref), v0 (ref), v2 (copy)
        local l_ID_0 = v3.ID;
        local l_CFrame_0 = v3.CFrame;
        if not l_CFrame_0 then
            for v6, v7 in ipairs(v1) do
                if v7.ID == l_ID_0 then
                    v7.Part:Destroy();
                    table.remove(v1, v6);
                    return;
                end;
            end;
            return;
        else
            local l_Type_0 = v3.Type;
            local v9 = require(game.ReplicatedStorage.Stickers.StickerTypes).Get(l_Type_0);
            for _, v11 in ipairs(v1) do
                if v11.ID == l_ID_0 then
                    local l_Part_0 = v11.Part;
                    l_Part_0.CFrame = l_CFrame_0;
                    l_Part_0.Decal.Texture = v9.Image;
                    l_Part_0.Position = l_CFrame_0.Position;
                    local l_ClickDetector_0 = l_Part_0:FindFirstChild("ClickDetector");
                    if l_ClickDetector_0 and l_Type_0 == "Seeker" then
                        if not v0.HasStickerSeekerEquipped() then
                            l_ClickDetector_0.MaxActivationDistance = 0;
                            l_Part_0.Decal.Transparency = 1;
                            return;
                        else
                            l_ClickDetector_0.MaxActivationDistance = 50;
                            l_Part_0.Decal.Transparency = 0;
                        end;
                    end;
                    return;
                end;
            end;
            local v14 = script.HiddenStickerPart:Clone();
            v14.Parent = workspace.HiddenStickers;
            v14.CFrame = l_CFrame_0;
            v14.Decal.Texture = v9.Image;
            v14.Position = l_CFrame_0.Position;
            local l_ClickDetector_1 = Instance.new("ClickDetector");
            l_ClickDetector_1.Name = "ClickDetector";
            l_ClickDetector_1.Parent = v14;
            l_ClickDetector_1.MaxActivationDistance = 50;
            l_ClickDetector_1.MouseClick:Connect(function() --[[ Line: 80 ]]
                -- upvalues: v2 (ref), l_ID_0 (copy)
                v2.ClientCall("HiddenStickerEvent", l_ID_0);
            end);
            if l_Type_0 == "Seeker" and not v0.HasStickerSeekerEquipped() then
                l_ClickDetector_1.MaxActivationDistance = 0;
                v14.Decal.Transparency = 1;
            end;
            local v16 = {
                Type = l_Type_0, 
                ID = l_ID_0, 
                Part = v14
            };
            table.insert(v1, v16);
            return;
        end;
    end);
end;
v0.HasStickerSeekerEquipped = function() --[[ Line: 111 ]] --[[ Name: HasStickerSeekerEquipped ]]
    local v17 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v17 then
        return false;
    else
        return v17.EquippedCollector == "Sticker-Seeker";
    end;
end;
v0.ShowSeekerStickers = function() --[[ Line: 121 ]] --[[ Name: ShowSeekerStickers ]]
    -- upvalues: v1 (copy)
    for _, v19 in ipairs(v1) do
        if v19.Type == "Seeker" and v19.Part then
            v19.Part.Decal.Transparency = 0;
            local l_ClickDetector_2 = v19.Part:FindFirstChild("ClickDetector");
            if l_ClickDetector_2 then
                l_ClickDetector_2.MaxActivationDistance = 50;
            end;
        end;
    end;
end;
v0.HideSeekerStickers = function() --[[ Line: 135 ]] --[[ Name: HideSeekerStickers ]]
    -- upvalues: v1 (copy)
    for _, v22 in ipairs(v1) do
        if v22.Type == "Seeker" and v22.Part then
            v22.Part.Decal.Transparency = 1;
            local l_ClickDetector_3 = v22.Part:FindFirstChild("ClickDetector");
            if l_ClickDetector_3 then
                l_ClickDetector_3.MaxActivationDistance = 0;
            end;
        end;
    end;
end;
return v0;