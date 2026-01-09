local v0 = {};
local v1 = {};
local function _() --[[ Line: 10 ]] --[[ Name: getTime ]]
    return workspace:GetServerTimeNow();
end;
v0.ClientInit = function() --[[ Line: 14 ]] --[[ Name: ClientInit ]]
    -- upvalues: v0 (copy)
    local v3 = 0;
    game:GetService("RunService").Stepped:Connect(function(_, v5) --[[ Line: 20 ]]
        -- upvalues: v3 (ref), v0 (ref)
        v3 = v3 + v5;
        if v3 > 0.06666666666666667 then
            v3 = 0;
            v0.UpdateGuis();
        end;
    end);
end;
v0.UpdateGuis = function() --[[ Line: 32 ]] --[[ Name: UpdateGuis ]]
    -- upvalues: v1 (copy), v0 (copy)
    local _ = {};
    local v7 = 0;
    for _, v9 in pairs(v1) do
        v0.Update(v9);
        v7 = v7 + 1;
    end;
end;
v0.CacheChanges = function(v10) --[[ Line: 48 ]] --[[ Name: CacheChanges ]]
    -- upvalues: v1 (copy)
    local v11 = v1[v10.ID];
    if not v11 then
        return;
    else
        for v12, v13 in pairs(v10) do
            v11[v12] = v13;
        end;
        v11.Dirty = true;
        return;
    end;
end;
v0.Update = function(v14) --[[ Line: 61 ]] --[[ Name: Update ]]
    -- upvalues: v1 (copy)
    if v14.FlyingEntityID then
        local v15 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(v14.FlyingEntityID);
        if not v15 or not v15:IsActive() then
            v14.Alive = false;
        end;
    end;
    if not v14.Alive then
        if v14.Gui then
            v14.Gui:Destroy();
        end;
        v1[v14.ID] = nil;
        return;
    elseif not (v14.Dirty or v14.ShowTime) then
        return;
    else
        v14.Dirty = nil;
        local v16 = true;
        if v14.HideHP then
            v16 = false;
        end;
        local l_Gui_0 = v14.Gui;
        if v14.Visible ~= v16 then
            if v16 then
                l_Gui_0.Size = v14.GuiSize;
            else
                l_Gui_0.Size = UDim2.new(0, 0, 0, 0);
            end;
            v14.Visible = v16;
        end;
        for _, v19 in ipairs(v14.Rows) do
            if v19.Update then
                v14.ChangeActive = v19:Update() or v14.ChangeActive;
            end;
        end;
        if v14.ChangeActive then
            local v20 = 0;
            for _, v22 in ipairs(v14.Rows) do
                if v22.Active then
                    v22.Frame:TweenPosition(UDim2.new(0, 0, 1 - v20, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.25, true, nil);
                    v20 = v20 + v22.Frame.Size.Y.Scale * 0.8;
                end;
            end;
            v14.ChangeActive = false;
        end;
        return;
    end;
end;
v0.Create = function(v23) --[[ Line: 132 ]] --[[ Name: Create ]]
    -- upvalues: v1 (copy), v0 (copy)
    v1[v23.ID] = v23;
    local v24 = script.MonsterGui:Clone();
    local v25 = v24.Size:Lerp(UDim2.new(0, 0, 0, 0), 0.5);
    v23.GuiSize = v25;
    v24.Size = v25;
    if v23.FlyingEntityID then
        local v26 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(v23.FlyingEntityID);
        if v26 and v26.Part then
            local l_Attachment_0 = Instance.new("Attachment");
            l_Attachment_0.Position = Vector3.new(0, 2, 0, 0);
            v24.Parent = l_Attachment_0;
            l_Attachment_0.Parent = v26.Part;
        end;
    end;
    local l_Type_0 = v23.Type;
    local v29 = require(game.ReplicatedStorage.MonsterTypes).Get(l_Type_0);
    local v30 = l_Type_0 .. " (Lvl " .. v23.Lvl .. ")";
    if v29.SaveHP then
        v30 = v30 .. " (HP Saves)";
    end;
    v24.NameRow.TextLabel.Text = v30;
    local v31 = v24.BarRow:Clone();
    v24.BarRow.Visible = false;
    local v32 = require(game.ReplicatedStorage.NumberCommas);
    local _ = function(_, v34, v35, v36) --[[ Line: 221 ]] --[[ Name: makeBarFrame ]]
        -- upvalues: v31 (copy), v24 (copy)
        local v37 = v31:Clone();
        v37.Visible = v36;
        v37.Parent = v24;
        v37.Bar.BackgroundColor3 = v35;
        v37.Bar.FillBar.BackgroundColor3 = v34;
        return v37;
    end;
    local function v46(v39, v40) --[[ Line: 235 ]] --[[ Name: updateBar ]]
        -- upvalues: v32 (copy)
        local l_Bar_0 = v39.Frame.Bar;
        local l_FillBar_0 = l_Bar_0.FillBar;
        local v43, v44 = v39.ValueFetcher();
        if v43 <= 0 then
            return false;
        else
            if not v40 then
                v40 = v32;
            end;
            l_Bar_0.NumberLabel.Text = v39.Prefix .. " " .. v40(v43);
            local v45 = math.clamp(v43 / v44, 0, 1);
            l_FillBar_0.Size = UDim2.new(v45, 0, 1, 0);
            return true;
        end;
    end;
    local v47 = UDim2.new(1, 0, 0.125, 0);
    local function v51(v48) --[[ Line: 256 ]] --[[ Name: updateBarChanged ]]
        -- upvalues: v46 (copy), v47 (copy)
        local v49 = v46(v48, v48.ToString);
        local v50 = v49 ~= v48.Active;
        if v50 then
            v48.Active = v49;
            v48.Frame.Visible = v49;
            if v49 then
                v48.Frame.Size = UDim2.new(0, 0, 0.125, 0);
                v48.Frame:TweenSize(v47, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.25, true, nil);
            end;
        end;
        return v50;
    end;
    local v52 = {};
    local v53 = {
        Name = "Health", 
        Active = true, 
        Prefix = "HP:"
    };
    local v54 = Color3.fromRGB(31, 231, 68);
    local v55 = Color3.fromRGB(107, 19, 26);
    local v56 = v31:Clone();
    v56.Visible = true;
    v56.Parent = v24;
    v56.Bar.BackgroundColor3 = v55;
    v56.Bar.FillBar.BackgroundColor3 = v54;
    v53.Frame = v56;
    v53.ValueFetcher = function() --[[ Line: 282 ]] --[[ Name: ValueFetcher ]]
        -- upvalues: v23 (copy)
        return v23.Health, v23.MaxHealth;
    end;
    v53.Update = v51;
    table.insert(v52, v53);
    if v29.ShowTimer then
        v23.ShowTime = true;
        local v57 = {
            Name = "Timer", 
            Active = true, 
            Prefix = "Time:"
        };
        v53 = Color3.fromRGB(157, 114, 73);
        local v58 = Color3.fromRGB(83, 62, 41);
        v54 = v31:Clone();
        v54.Visible = true;
        v54.Parent = v24;
        v54.Bar.BackgroundColor3 = v58;
        v54.Bar.FillBar.BackgroundColor3 = v53;
        v57.Frame = v54;
        v57.ValueFetcher = function() --[[ Line: 324 ]] --[[ Name: ValueFetcher ]]
            -- upvalues: v23 (copy), v29 (copy)
            local l_Timeout_0 = v23.Timeout;
            return v23.StartTime + l_Timeout_0 - workspace:GetServerTimeNow(), v29.Timeout;
        end;
        v57.ToString = function(v60) --[[ Line: 332 ]] --[[ Name: ToString ]]
            return require(game.ReplicatedStorage.TimeString)(math.floor(v60) + 1);
        end;
        v57.Update = v51;
        table.insert(v52, v57);
    end;
    table.insert(v52, {
        Name = "Name", 
        Active = true, 
        Frame = v24.NameRow
    });
    v23.Rows = v52;
    v23.Gui = v24;
    v23.IsVisible = false;
    v23.ChangeActive = true;
    v23.Visible = false;
    v23.Dirty = true;
    v0.Update(v23);
end;
v0.Destroy = function(v61) --[[ Line: 365 ]] --[[ Name: Destroy ]]
    -- upvalues: v1 (copy)
    local v62 = v1[v61];
    if not v62 then
        return;
    else
        v62.Alive = nil;
        v62.Gui:Destroy();
        v1[v61] = nil;
        return;
    end;
end;
return v0;