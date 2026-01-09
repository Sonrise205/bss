local v0 = {};
v0.__index = v0;
local v1 = require(script.Parent.GuiTile);
setmetatable(v0, v1);
local v2 = require(game.ReplicatedStorage.Badges);
v0.new = function(v3) --[[ Line: 20 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v3 then
        v3 = {};
    end;
    local v4 = v1.new(v3);
    setmetatable(v4, v0);
    local _ = v3.BadgeSet or "Dandelion";
    local _ = v3.BadgeTier or 1;
    local l_v4_Content_0 = v4:GetContent();
    local l_ObjImage_0 = l_v4_Content_0:FindFirstChild("ObjImage");
    l_ObjImage_0.ImageColor3 = Color3.fromRGB(255, 255, 255);
    l_ObjImage_0.Size = UDim2.new(1, 0, 1, 0);
    l_ObjImage_0.Name = "ObjSubject";
    v4.ObjSubject = l_ObjImage_0;
    local v9 = l_ObjImage_0:Clone();
    v9.Name = "ObjRim";
    v9.Parent = l_v4_Content_0;
    v4.ObjRim = v9;
    v4:GetBorder().ImageTransparency = 1;
    v4:GetCard().ImageTransparency = 1;
    v4.Connections = nil;
    return v4;
end;
v0.SetBadge = function(v10, v11, v12) --[[ Line: 68 ]] --[[ Name: SetBadge ]]
    -- upvalues: v2 (copy)
    if v11 == v10.BadgeSet and v12 == v10.BadgeTier then
        return;
    else
        v10.BadgeSet = v11;
        v10.BadgeTier = v12;
        local v13, v14 = v2.GetImages(v11, v12);
        if v13 then
            v10.ObjRim.Image = v13;
        end;
        if v14 then
            v10.ObjSubject.Image = v14;
        end;
        local v15 = v2.GetName(v11, v12 + 1);
        local v16 = require(game.ReplicatedStorage.ClientStatTools);
        local function v17() --[[ Line: 89 ]]
            -- upvalues: v16 (copy), v11 (copy), v12 (copy), v15 (copy)
            if v16.HasBadge(v11, v12) then
                return " You have the " .. v15 .. "! (+1 Chance)";
            else
                return " You don't have the " .. v15;
            end;
        end;
        v10.Button.Visible = true;
        if v10.Connections then
            for _, v19 in ipairs(v10.Connections) do
                v19:Disconnect();
            end;
        end;
        v10.Connections = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v10.Button, v17);
        return;
    end;
end;
v0.ShowInactive = function(v20, v21) --[[ Line: 119 ]] --[[ Name: ShowInactive ]]
    if not v21 then
        v21 = Color3.fromRGB(100, 100, 100);
    end;
    v20.ObjSubject.ImageColor3 = v21;
    v20.ObjRim.ImageColor3 = v21;
end;
v0.ShowActive = function(v22) --[[ Line: 130 ]] --[[ Name: ShowActive ]]
    local v23 = Color3.fromRGB(255, 255, 255);
    v22.ObjSubject.ImageColor3 = v23;
    v22.ObjRim.ImageColor3 = v23;
end;
v0.Destroy = function(v24) --[[ Line: 142 ]] --[[ Name: Destroy ]]
    -- upvalues: v1 (copy)
    if v24.Connections then
        for _, v26 in ipairs(v24.Connections) do
            v26:Disconnect();
        end;
        v24.Connections = nil;
    end;
    v1.Destroy(v24);
end;
return v0;