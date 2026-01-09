local v0 = {};
local v1 = require(game.ReplicatedStorage.Backpacks);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.AlertBoxes);
local v4 = require(game.ReplicatedStorage.NumberCommas);
local v5 = require(game.ReplicatedStorage.ParticleTools);
local v6 = require(game.ReplicatedStorage.StatTools);
local v7 = require(game.ReplicatedStorage.Utils.KeyCompressor).New({
    Category = "C", 
    Amount = "A", 
    RawAmount = "R", 
    Goo = "G", 
    Color = "L", 
    Crit = "I", 
    SuperCrit = "!", 
    Pos = "P", 
    StrideIndex = "X", 
    Zone = "Z", 
    Alert = "T", 
    Logged = "D", 
    Source = "S", 
    CachedAmount = "H", 
    VisibleAmount = "v", 
    OldStride = "O", 
    Tags = "t", 
    Tag = "g", 
    BufferMsg = "B", 
    Converted = "c", 
    BoostingChallenge = "n"
});
local function _(v8) --[[ Line: 83 ]] --[[ Name: statsBackpack ]]
    return v8.EquippedBackpack;
end;
local function _(v10) --[[ Line: 90 ]] --[[ Name: statsCapacity ]]
    -- upvalues: v1 (copy)
    local l_EquippedBackpack_0 = v10.EquippedBackpack;
    if not v1.Exists(l_EquippedBackpack_0) then
        return 0;
    else
        return v1.GetStat(l_EquippedBackpack_0, "Capacity");
    end;
end;
v0.Exists = function(v13, _) --[[ Line: 119 ]] --[[ Name: Exists ]]
    local l_Amount_0 = v13.Amount;
    return l_Amount_0 and l_Amount_0 >= 0;
end;
v0.PlayerHas = function(v16, v17) --[[ Line: 132 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v16) then
        return false;
    else
        return v17.Pollen >= v16.Amount;
    end;
end;
v0.CanGive = function(v18, _) --[[ Line: 140 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v18) then
        return false;
    else
        return true;
    end;
end;
v0.GetCost = function(_, _) --[[ Line: 151 ]] --[[ Name: GetCost ]]
    return nil;
end;
v0.Title = function(v22) --[[ Line: 156 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy), v4 (copy)
    if not v0.Exists(v22) then
        return nil;
    else
        local v23 = v22.RawAmount or v22.VisibleAmount or v22.Amount or 0;
        local v24 = v4(v23) .. " ";
        if v22.Color then
            v24 = v24 .. v22.Color .. " ";
        end;
        return v24 .. "Pollen";
    end;
end;
v0.Description = function(v25, _) --[[ Line: 175 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v25) then
        return nil;
    else
        return (v25.RawAmount or v25.VisibleAmount or v25.Amount or 0) .. " Pollen";
    end;
end;
local function _(v27, v28) --[[ Line: 182 ]] --[[ Name: updateLeaderstat ]]
    if v28 ~= nil then
        local v29 = v28:WaitForChild("CoreStats", 4);
        if not v29 then
            return;
        else
            local l_Pollen_0 = v29:FindFirstChild("Pollen");
            if l_Pollen_0 then
                l_Pollen_0.Value = v27.Pollen;
            end;
        end;
    end;
end;
local function v46(v32, v33, v34, v35, v36) --[[ Line: 192 ]] --[[ Name: _incrementPollenTotals ]]
    v32.All = v32.All + v35;
    if v36 then
        v33.All = v33.All + v36;
    end;
    if v34.Color ~= nil then
        v32.Colors[v34.Color] = (v32.Colors[v34.Color] or 0) + v35;
        if v36 then
            v33.Colors[v34.Color] = v33.Colors[v34.Color] + v36;
        end;
    end;
    if v34.Zone ~= nil then
        local l_Zone_0 = v34.Zone;
        local v38 = v32.Zones[l_Zone_0];
        if v38 == nil then
            v38 = 0;
        end;
        v32.Zones[l_Zone_0] = v38 + v35;
        if v36 then
            local v39 = v33.Zones[l_Zone_0];
            if v39 == nil then
                v39 = 0;
            end;
            v39 = v39 + v36;
            v33.Zones[l_Zone_0] = v39;
            if l_Zone_0 == "Hub Field" then
                v33.Zones["Hive Hub"] = v39;
            end;
        end;
        if v34.Color ~= nil then
            local v40 = v32.ZoneColors[l_Zone_0];
            if not v40 then
                v40 = {
                    Red = 0, 
                    White = 0, 
                    Blue = 0
                };
                v32.ZoneColors[l_Zone_0] = v40;
            end;
            local v41 = v40[v34.Color];
            v40[v34.Color] = v41 + v35;
        end;
    end;
    local l_ByTag_0 = v32.ByTag;
    local v43 = v34.Tags or v34.Tag;
    if v43 then
        if type(v43) == "string" then
            l_ByTag_0[v43] = (l_ByTag_0[v43] or 0) + v35;
            return;
        else
            for _, v45 in pairs(v43) do
                l_ByTag_0[v45] = (l_ByTag_0[v45] or 0) + v35;
            end;
            return;
        end;
    else
        l_ByTag_0.Tagless = (l_ByTag_0.Tagless or 0) + v35;
        return;
    end;
end;
v0.Give = function(v47, v48, v49) --[[ Line: 268 ]] --[[ Name: Give ]]
    -- upvalues: v7 (copy), v0 (copy), v6 (copy), v46 (copy), v2 (copy), v5 (copy), v3 (copy)
    if not v49 then
        v47 = v7:Uncompress(v47);
    end;
    if not v0.Exists(v47) then
        return false;
    else
        local l_Pollen_1 = v48.Pollen;
        local l_Amount_1 = v47.Amount;
        v48.Pollen = math.max(0, l_Pollen_1 + l_Amount_1);
        if v47.Converted then
            local l_Pollen_2 = v48.Totals.Pollen;
            l_Pollen_2.Converted = l_Pollen_2.Converted + v47.Converted;
            if v47.BoostingChallenge or v6.IsInBoostingChallenge(v48) then
                local l_ChallengePollen_0 = v48.Totals.ChallengePollen;
                l_ChallengePollen_0.Converted = l_ChallengePollen_0.Converted + v47.Converted;
            end;
        end;
        if not v47.IgnoreTotals then
            local v54 = nil;
            v54 = if v47.RawAmount then v47.RawAmount else l_Amount_1;
            local v55 = nil;
            if v47.Goo then
                v55 = v47.Goo;
            end;
            v46(v48.Totals.Pollen, v48.Totals.Goo, v47, v54, v55);
            if v47.BoostingChallenge or v6.IsInBoostingChallenge(v48) then
                v46(v48.Totals.ChallengePollen, v48.Totals.ChallengeGoo, v47, v54, v55);
            end;
        end;
        if not v47.Mute then
            if v49 then
                if v49 ~= nil then
                    local v56 = v49:WaitForChild("CoreStats", 4);
                    if v56 then
                        local l_Pollen_3 = v56:FindFirstChild("Pollen");
                        if l_Pollen_3 then
                            l_Pollen_3.Value = v48.Pollen;
                        end;
                    end;
                end;
                local v58 = v7:Compress(v47);
                v2.ServerCall("ServerItemPackEvent", v49, "Give", v58);
            else
                local l_PollenPopUps_0 = v48.Settings.PollenPopUps;
                if l_PollenPopUps_0 == nil then
                    l_PollenPopUps_0 = true;
                end;
                if l_PollenPopUps_0 then
                    v5:MakePollenText(v47);
                end;
                if v47.Alert then
                    local v60 = true;
                    if v47.Logged ~= nil then
                        v60 = v47.Logged == true;
                    end;
                    local v61 = v47.VisibleSource or v47.Source;
                    if v61 and v47.BufferMsg then
                        v3:PushBufferedQuantity("Pollen", v47.Amount, v61, v60, "Pollen");
                    else
                        local v62 = "+" .. v0.Title(v47);
                        if v61 and not v47.SilenceSource then
                            v62 = v62 .. " (from " .. v61 .. ")";
                        end;
                        v3:Push(v62, nil, nil, not v60, false);
                    end;
                end;
            end;
        end;
        if not v49 then
            require(game.ReplicatedStorage.Gui.QuestMenu).Update();
            require(game.ReplicatedStorage.Gui.BadgeMenu).Update();
        end;
        return true;
    end;
end;
v0.Take = function(v63, v64, v65) --[[ Line: 425 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v0.PlayerHas(v63, v64) then
        return false;
    else
        v64.Pollen = math.max(0, v64.Pollen - v63.Amount);
        if v63.Converted then
            local v66 = v64.Totals.Pollen.Converted + v63.Amount;
            v64.Totals.Pollen.Converted = v66;
            if not v65 then
                require(game.ReplicatedStorage.Gui.QuestMenu).Update();
            end;
        end;
        if v65 and v65 ~= nil then
            local v67 = v65:WaitForChild("CoreStats", 4);
            if v67 then
                local l_Pollen_4 = v67:FindFirstChild("Pollen");
                if l_Pollen_4 then
                    l_Pollen_4.Value = v64.Pollen;
                end;
            end;
        end;
        if not v63.Mute and v65 then
            v2.ServerCall("ServerItemPackEvent", v65, "Take", v63);
        end;
        return true;
    end;
end;
return v0;