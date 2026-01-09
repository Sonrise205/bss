local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.AlertBoxes);
local v3 = require(game.ReplicatedStorage.StatTools);
local v4 = require(game.ReplicatedStorage.ParticleTools);
local v5 = require(game.ReplicatedStorage.Utils.KeyCompressor).New({
    Category = "C", 
    Amount = "A", 
    Pos = "P", 
    Part = "T", 
    Mute = "M", 
    Source = "S", 
    VisibleSource = "V", 
    BufferMsg = "B", 
    Conversion = "N", 
    Alert = "R", 
    Logged = "L", 
    Unfarmed = "f", 
    BoostingChallenge = "g"
});
v0.Exists = function(v6) --[[ Line: 38 ]] --[[ Name: Exists ]]
    return v6.Amount >= 0;
end;
v0.PlayerHas = function(v7, v8) --[[ Line: 43 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v7) then
        return false;
    else
        return v8.Honey >= v7.Amount;
    end;
end;
v0.CanGive = function(_, _) --[[ Line: 50 ]] --[[ Name: CanGive ]]
    return true;
end;
v0.GetCost = function(_, _) --[[ Line: 54 ]] --[[ Name: GetCost ]]
    return nil;
end;
v0.CanPurchase = function(_) --[[ Line: 58 ]] --[[ Name: CanPurchase ]]
    return false;
end;
v0.Title = function(v14) --[[ Line: 62 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v14) then
        return nil;
    else
        return v14.Amount .. " Honey";
    end;
end;
v0.Description = function(v15) --[[ Line: 68 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v15) then
        return nil;
    else
        local l_Amount_0 = v15.Amount;
        local v17 = nil;
        if l_Amount_0 < 999999999 then
            v17 = "" .. l_Amount_0;
            v17 = require(game.ReplicatedStorage.NumberCommas)(v17);
        else
            v17 = require(game.ReplicatedStorage.Utils.MoneyLib).NumToString(l_Amount_0);
        end;
        return v17 .. " Honey";
    end;
end;
v0.NumericDescription = function(v18) --[[ Line: 94 ]] --[[ Name: NumericDescription ]]
    -- upvalues: v0 (copy)
    return v0.Description(v18);
end;
local function _(v19, v20) --[[ Line: 103 ]] --[[ Name: updateLeaderstat ]]
    if v20 ~= nil then
        local v21 = v20:WaitForChild("CoreStats", 2);
        if not v21 then
            return;
        else
            local l_Honey_0 = v21:FindFirstChild("Honey");
            if l_Honey_0 ~= nil then
                l_Honey_0.Value = math.floor(v19.Honey);
            end;
        end;
    end;
end;
v0.Give = function(v24, v25, v26) --[[ Line: 116 ]] --[[ Name: Give ]]
    -- upvalues: v5 (copy), v0 (copy), v3 (copy), v1 (copy), v4 (copy), v2 (copy)
    if not v26 then
        v24 = v5:Uncompress(v24);
    end;
    if not v0.Exists(v24) then
        return false;
    else
        local v27 = true;
        if not v24.IgnoreTotals then
            v25.Totals.Honey = v25.Totals.Honey + v24.Amount;
            if not v24.Unfarmed then
                local v28 = nil;
                if v24.BoostingChallenge then
                    v28 = true;
                    v27 = false;
                else
                    local v29 = false;
                    local v30, v31 = v3.IsInBoostingChallenge(v25);
                    v28 = v30;
                    v29 = v31;
                    if v28 then
                        v27 = v29;
                    end;
                end;
                if v24.BoostingChallenge or v3.IsInBoostingChallenge(v25) then
                    v25.Totals.ChallengeHoney = (v25.Totals.ChallengeHoney or 0) + v24.Amount;
                else
                    local l_Totals_0 = v25.Totals;
                    l_Totals_0.FarmedHoney = l_Totals_0.FarmedHoney + v24.Amount;
                end;
            end;
        end;
        if v27 then
            v25.Honey = v25.Honey + v24.Amount;
        end;
        if not v24.Mute then
            if v26 then
                if v26 ~= nil then
                    local v33 = v26:WaitForChild("CoreStats", 2);
                    if v33 then
                        local l_Honey_1 = v33:FindFirstChild("Honey");
                        if l_Honey_1 ~= nil then
                            l_Honey_1.Value = math.floor(v25.Honey);
                        end;
                    end;
                end;
                local v35 = v5:Compress(v24);
                v1.ServerCall("ServerItemPackEvent", v26, "Give", v35);
            elseif v24.Amount > 0 then
                local l_PollenPopUps_0 = v25.Settings.PollenPopUps;
                if l_PollenPopUps_0 == nil then
                    l_PollenPopUps_0 = true;
                end;
                if l_PollenPopUps_0 then
                    v4:MakeHoneyText(v24);
                end;
                if v24.Alert then
                    local v37 = nil;
                    v37 = v24.Conversion and "\226\135\132" or "+";
                    if v24.BufferMsg then
                        v2:PushBufferedQuantity("Honey", v24.Amount, v24.Source or v24.VisibleSource, v24.Logged, nil, v37);
                    else
                        local l_Amount_1 = v24.Amount;
                        if v24.Amount >= 1000 then
                            l_Amount_1 = require(game.ReplicatedStorage.NumberCommas)(l_Amount_1);
                        end;
                        l_Amount_1 = v37 .. l_Amount_1 .. " Honey";
                        if v24.Source then
                            l_Amount_1 = l_Amount_1 .. " (from " .. v24.Source .. ")";
                        end;
                        v2:Push(l_Amount_1, nil, nil, not v24.Logged);
                    end;
                end;
                require(game.ReplicatedStorage.Gui.BadgeMenu).Update();
            end;
        end;
        return true;
    end;
end;
v0.Icon = function(_) --[[ Line: 268 ]] --[[ Name: Icon ]]
    return script:FindFirstChild("HoneyIcon").Texture;
end;
v0.Take = function(v40, v41, v42) --[[ Line: 274 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v1 (copy), v2 (copy)
    if not v0.PlayerHas(v40, v41) then
        return false;
    else
        local l_Honey_2 = v41.Honey;
        local l_Amount_2 = v40.Amount;
        local v45 = l_Honey_2 - l_Amount_2;
        if l_Honey_2 == v45 and l_Amount_2 > 0 then
            if l_Amount_2 < 1 then
                l_Amount_2 = 1;
            end;
            while l_Honey_2 == v45 do
                l_Amount_2 = l_Amount_2 * 2;
                v45 = l_Honey_2 - l_Amount_2;
            end;
        end;
        v41.Honey = v45;
        if v42 and v42 ~= nil then
            local v46 = v42:WaitForChild("CoreStats", 2);
            if v46 then
                local l_Honey_3 = v46:FindFirstChild("Honey");
                if l_Honey_3 ~= nil then
                    l_Honey_3.Value = math.floor(v41.Honey);
                end;
            end;
        end;
        if not v40.Mute then
            if v42 then
                v1.ServerCall("ServerItemPackEvent", v42, "Take", v40);
            elseif v40.Alert then
                local l_Amount_3 = v40.Amount;
                if v40.Amount >= 1000 then
                    l_Amount_3 = require(game.ReplicatedStorage.NumberCommas)(l_Amount_3);
                end;
                l_Amount_3 = "-" .. l_Amount_3 .. " Honey";
                if v40.Source then
                    l_Amount_3 = l_Amount_3 .. " (from " .. v40.Source .. ")";
                end;
                v2:Push(l_Amount_3, nil, nil, not v40.Logged, false);
            end;
        end;
        return true;
    end;
end;
return v0;