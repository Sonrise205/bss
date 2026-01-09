wait();
require(game.ReplicatedStorage.RainbowPartAnimator).Init();
spawn(function() --[[ Line: 12 ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return;
    else
        if require(game.ReplicatedStorage.StatTools).HasFlag(v0, "CutVines") and game.Workspace.Toys:FindFirstChild("Vines") then
            game.Workspace.Toys.Vines.Vines:Destroy();
        end;
        return;
    end;
end);
spawn(function() --[[ Line: 28 ]]
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Main" then
        return;
    else
        local l_Sprouts_0 = workspace.Sprouts;
        local l_WTs_0 = game.Workspace.Particles:WaitForChild("WTs");
        local v3 = {};
        local function _(v4) --[[ Line: 44 ]] --[[ Name: makeInvisible ]]
            v4.Transparency = 1;
            if v4.Name ~= "Sprout" then
                return;
            else
                v4.PointLight.Enabled = false;
                v4.GuiPos.Gui.Enabled = false;
                v4.Sparkles.Enabled = false;
                return;
            end;
        end;
        local function _(v6, v7) --[[ Line: 52 ]] --[[ Name: makeVisible ]]
            v6.Transparency = v7;
            if v6.Name ~= "Sprout" then
                return;
            else
                v6.PointLight.Enabled = true;
                v6.GuiPos.Gui.Enabled = true;
                v6.Sparkles.Enabled = true;
                return;
            end;
        end;
        for _, v10 in ipairs(l_Sprouts_0:GetChildren()) do
            if not v10:FindFirstChild("RainbowTag") then
                v3[v10] = v10.Transparency;
                v10.Transparency = 1;
                if v10.Name == "Sprout" then
                    v10.PointLight.Enabled = false;
                    v10.GuiPos.Gui.Enabled = false;
                    v10.Sparkles.Enabled = false;
                end;
            end;
        end;
        for _, v12 in ipairs(l_WTs_0:GetChildren()) do
            v3[v12] = v12.Transparency;
            v12.Transparency = 1;
            if v12.Name == "Sprout" then
                v12.PointLight.Enabled = false;
                v12.GuiPos.Gui.Enabled = false;
                v12.Sparkles.Enabled = false;
            end;
        end;
        local v13 = tick() + 300;
        while true do
            task.wait(0.05);
            if v13 >= tick() then
                for v14, _ in pairs(v3) do
                    if v14.Parent then
                        v14.Transparency = 1;
                        if v14.Name == "Sprout" then
                            v14.PointLight.Enabled = false;
                            v14.GuiPos.Gui.Enabled = false;
                            v14.Sparkles.Enabled = false;
                        end;
                    end;
                end;
            else
                break;
            end;
        end;
        for v16, v17 in pairs(v3) do
            if v16.Parent then
                v16.Transparency = v17;
                if v16.Name == "Sprout" then
                    v16.PointLight.Enabled = true;
                    v16.GuiPos.Gui.Enabled = true;
                    v16.Sparkles.Enabled = true;
                end;
            end;
        end;
        return;
    end;
end);