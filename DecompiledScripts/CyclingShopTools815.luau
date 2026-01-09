local v0 = {};
local v1 = {};
v0.Cache = v1;
v0.GetCache = function() --[[ Line: 14 ]] --[[ Name: GetCache ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.ClientInit = function() --[[ Line: 19 ]] --[[ Name: ClientInit ]]
    -- upvalues: v1 (copy), v0 (copy)
    local v2 = require(game.ReplicatedStorage.Events);
    v2.ClientListen("CyclingShopEvent", function(v3) --[[ Line: 24 ]]
        -- upvalues: v1 (ref), v0 (ref)
        for v4, v5 in pairs(v3) do
            local _ = v1[v4];
            v1[v4] = v5;
            v0.RefreshPhysicalVisualsForBundle(v4, v5);
        end;
    end);
    v2.ClientCall("CyclingShopEvent");
end;
v0.RefreshPhysicalVisualsForBundle = function(v7, v8) --[[ Line: 67 ]] --[[ Name: RefreshPhysicalVisualsForBundle ]]
    local l_Shops_0 = game.Workspace.Shops;
    for _, v11 in ipairs(l_Shops_0:GetChildren()) do
        local l_Items_0 = v11:FindFirstChild("Items");
        if not l_Items_0 then
            print("no items in shop " .. v11.Name);
        end;
        for _, v14 in ipairs(l_Items_0:GetChildren()) do
            if v14.ItemType.Value == v7 and v14.ItemCategory.Value == "Bundle" then
                local l_ImageLabel_0 = v14.SurfaceGui.ImageLabel;
                if v8.Icon then
                    l_ImageLabel_0.Image = v8.Icon;
                end;
                if v8.IconCount then
                    local v16 = require(game.ReplicatedStorage.NumberCommas);
                    l_ImageLabel_0.AmountLabel.Text = "x" .. v16(v8.IconCount);
                    l_ImageLabel_0.AmountLabel.Visible = true;
                else
                    l_ImageLabel_0.AmountLabel.Visible = false;
                end;
            end;
        end;
    end;
end;
v0.ClientRefresh = function() --[[ Line: 112 ]] --[[ Name: ClientRefresh ]]

end;
v0.GetBundleInfo = function(v17, v18) --[[ Line: 120 ]] --[[ Name: GetBundleInfo ]]
    -- upvalues: v1 (copy)
    if require(game.ReplicatedStorage.IsClient) then
        return v1[v17];
    else
        return require(game.ServerStorage.ServerCyclingShopTools).GetBundleInfo(v17, v18);
    end;
end;
return v0;