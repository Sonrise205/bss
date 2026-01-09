local v0 = {};
local v1 = require(game.ReplicatedStorage.ClientStatCache);
local v2 = require(game.ReplicatedStorage.HCCellTypes);
local _ = require(game.ReplicatedStorage.CellTools);
local v4 = require(game.ReplicatedStorage.Events);
local v5 = require(game.ReplicatedStorage.EggTypes);
local _ = v2:NameToID("Empty");
local _ = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;
v0.GetUnlockedCellCount = function() --[[ Line: 24 ]] --[[ Name: GetUnlockedCellCount ]]
    return 25;
end;
v0.GetSizeX = function() --[[ Line: 28 ]] --[[ Name: GetSizeX ]]
    return 5;
end;
v0.GetSizeY = function() --[[ Line: 29 ]] --[[ Name: GetSizeY ]]
    return 10;
end;
v0.GetLocalPlayerHoneycomb = function() --[[ Line: 32 ]] --[[ Name: GetLocalPlayerHoneycomb ]]
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    if l_LocalPlayer_0 == nil then
        return nil;
    else
        local l_Honeycomb_0 = l_LocalPlayer_0:FindFirstChild("Honeycomb");
        if l_Honeycomb_0 == nil then
            return nil;
        else
            return l_Honeycomb_0.Value;
        end;
    end;
end;
local function _(v10, v11) --[[ Line: 46 ]] --[[ Name: cellTag ]]
    return "C" .. v10 .. "," .. v11 .. "";
end;
v0.PartToCellModel = function(v13, v14) --[[ Line: 50 ]] --[[ Name: PartToCellModel ]]
    -- upvalues: v0 (copy)
    if not v14 then
        v14 = v0.GetLocalPlayerHoneycomb();
    end;
    if not v14 then
        return nil;
    elseif v13 == nil then
        return nil;
    else
        local l_Parent_0 = v13.Parent;
        if l_Parent_0 == nil then
            return nil;
        else
            local l_Parent_1 = l_Parent_0.Parent;
            if l_Parent_1 == nil then
                return nil;
            elseif l_Parent_1 == v14.Cells then
                if l_Parent_0.CellLocked.Value then
                    return nil;
                else
                    return l_Parent_0;
                end;
            else
                return nil;
            end;
        end;
    end;
end;
v0.GetLocalPlayerCell = function(v17, v18) --[[ Line: 84 ]] --[[ Name: GetLocalPlayerCell ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v19 = v0.GetLocalPlayerHoneycomb();
    if v19 == nil then
        return nil;
    else
        local v20 = v1:Get("Honeycomb");
        local _ = game.Workspace:WaitForChild("Bees");
        local l_FirstChild_0 = v19.Cells:FindFirstChild("C" .. v17 .. "," .. v18 .. "");
        if l_FirstChild_0 == nil then
            return nil;
        else
            local v23 = v20["x" .. v17];
            if v23 ~= nil then
                v23 = v23["y" .. v18];
            end;
            local v24 = nil;
            v24 = if v23 then v23.Type .. "Bee" else "Empty";
            return {
                Body = l_FirstChild_0, 
                Type = v24, 
                File = v23, 
                X = v17, 
                Y = v18, 
                Locked = l_FirstChild_0.CellLocked.Value
            };
        end;
    end;
end;
v0.ForEachLocalCell = function(v25, v26) --[[ Line: 120 ]] --[[ Name: ForEachLocalCell ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v27 = v0.GetLocalPlayerHoneycomb();
    if v27 == nil then
        return;
    else
        local v28 = v1:Get("Honeycomb");
        if not v28 then
            return;
        else
            for v29 = 1, 5 do
                for v30 = 1, 10 do
                    local l_FirstChild_1 = v27.Cells:FindFirstChild("C" .. v29 .. "," .. v30 .. "");
                    if l_FirstChild_1 == nil then
                        return nil;
                    else
                        local v32 = v28["x" .. v29];
                        if v32 ~= nil then
                            v32 = v32["y" .. v30];
                        end;
                        local v33 = nil;
                        v33 = if v32 then v32.Type .. "Bee" else "Empty";
                        v25({
                            Body = l_FirstChild_1, 
                            Type = v33, 
                            File = v32, 
                            X = v29, 
                            Y = v30, 
                            Locked = l_FirstChild_1.CellLocked.Value
                        });
                        if v26 and v26.Break then
                            return;
                        end;
                    end;
                end;
            end;
            return;
        end;
    end;
end;
v0.RevertLocalHiveAppearance = function() --[[ Line: 160 ]] --[[ Name: RevertLocalHiveAppearance ]]
    -- upvalues: v0 (copy), v2 (copy)
    v0.ForEachLocalCell(function(v34) --[[ Line: 163 ]]
        -- upvalues: v2 (ref)
        if not v34.Locked then
            local l_Value_0 = v34.Body.CellType.Value;
            v34.Body.Backplate.Material = "Plastic";
            v34.Body.Backplate.Transparency = v2:GetTransparency(l_Value_0);
            v34.Body.Backplate.Color = v2:GetColor(l_Value_0);
        end;
    end);
end;
v0.BuildEditor = function(v36, v37) --[[ Line: 173 ]] --[[ Name: BuildEditor ]]
    -- upvalues: v0 (copy), v5 (copy), v1 (copy), v2 (copy), v4 (copy)
    local v38 = v0.GetLocalPlayerHoneycomb();
    local v39 = v5.Get(v36);
    local v40 = v1:Get("Honeycomb");
    local l_Bees_1 = game.Workspace:WaitForChild("Bees");
    local function _() --[[ Line: 189 ]] --[[ Name: getStats ]]
        -- upvalues: v1 (ref)
        return v1:Get();
    end;
    local function v48(v43, v44) --[[ Line: 196 ]] --[[ Name: getCell ]]
        -- upvalues: v38 (copy), v40 (copy)
        local l_FirstChild_2 = v38.Cells:FindFirstChild("C" .. v43 .. "," .. v44 .. "");
        if l_FirstChild_2 == nil then
            return nil;
        else
            local v46 = v40["x" .. v43];
            if v46 ~= nil then
                v46 = v46["y" .. v44];
            end;
            local v47 = nil;
            v47 = if v46 then v46.Type .. "Bee" else "Empty";
            return {
                Body = l_FirstChild_2, 
                Type = v47, 
                X = v43, 
                Y = v44, 
                Locked = l_FirstChild_2.CellLocked.Value
            };
        end;
    end;
    local function v63(v49, v50) --[[ Line: 217 ]] --[[ Name: getNeighbors ]]
        -- upvalues: v48 (copy)
        local v51 = {};
        local function _(v52, v53) --[[ Line: 220 ]] --[[ Name: pushNeighbor ]]
            -- upvalues: v49 (copy), v50 (copy), v48 (ref), v51 (copy)
            local v54 = v49 + v52;
            local v55 = v50 + v53;
            local v56 = v48(v54, v55);
            if v56 ~= nil then
                table.insert(v51, v56);
            end;
        end;
        local v58 = v49 + 0;
        local v59 = v50 + 1;
        local v60 = v48(v58, v59);
        if v60 ~= nil then
            table.insert(v51, v60);
        end;
        v58 = v49 + 0;
        v59 = v50 + -1;
        v60 = v48(v58, v59);
        if v60 ~= nil then
            table.insert(v51, v60);
        end;
        v58 = v49 + -1;
        v59 = v50 + 0;
        v60 = v48(v58, v59);
        if v60 ~= nil then
            table.insert(v51, v60);
        end;
        v58 = v49 + 1;
        v59 = v50 + 0;
        v60 = v48(v58, v59);
        if v60 ~= nil then
            table.insert(v51, v60);
        end;
        v58 = -1;
        if (v49 - 1) % 2 == 1 then
            v58 = 1;
        end;
        v59 = v58;
        v60 = v49 + -1;
        local v61 = v50 + v59;
        local v62 = v48(v60, v61);
        if v62 ~= nil then
            table.insert(v51, v62);
        end;
        v59 = v58;
        v60 = v49 + 1;
        v61 = v50 + v59;
        v62 = v48(v60, v61);
        if v62 ~= nil then
            table.insert(v51, v62);
        end;
        return v51;
    end;
    local _ = function(v64, v65) --[[ Line: 243 ]] --[[ Name: cellIsRooted ]]
        -- upvalues: v63 (copy)
        if v65 == 1 then
            return true;
        else
            local v66 = v63(v64, v65);
            for _, v68 in ipairs(v66) do
                if v68.Type ~= "Empty" then
                    return true;
                end;
            end;
            return false;
        end;
    end;
    local v70 = nil;
    if v39.Transform or v39.TreatValue then
        v70 = function(v71, _, _) --[[ Line: 256 ]]
            -- upvalues: v39 (copy)
            if v39.ValidBees then
                local v74 = false;
                for _, v76 in ipairs(v39.ValidBees) do
                    if v76 .. "Bee" == v71 then
                        return true;
                    end;
                end;
                return v74;
            else
                return v71 ~= "Empty";
            end;
        end;
    elseif v39.WaxEffect then
        local v77 = require(game.ReplicatedStorage.BeeStats);
        local l_v77_0 = v77 --[[ copy: 11 -> 20 ]];
        v70 = function(v79, v80, v81) --[[ Line: 279 ]]
            -- upvalues: v40 (copy), l_v77_0 (copy)
            if v79 == "Empty" then
                return false;
            else
                local v82 = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(v40, v80, v81);
                return l_v77_0.GetBeequip(v82) ~= nil;
            end;
        end;
    else
        v70 = v39.TrueEgg and function(v83, v84, v85) --[[ Line: 302 ]]
            -- upvalues: v63 (copy)
            local v86 = false;
            local v87 = false;
            local v88;
            if v83 == "Empty" then
                if v85 == 1 then
                    v88 = true;
                else
                    local v89 = v63(v84, v85);
                    for _, v91 in ipairs(v89) do
                        if v91.Type ~= "Empty" then
                            v88 = true;
                            v87 = true;
                        end;
                        if v87 then
                            break;
                        end;
                    end;
                    if not v87 then
                        v88 = false;
                    end;
                end;
                v87 = false;
                v86 = v88;
            end;
            if not v86 then
                v88 = v83 ~= "Empty";
            end;
            v86 = false;
            return v88;
        end or function(v92, v93, v94) --[[ Line: 307 ]]
            -- upvalues: v63 (copy)
            local v95 = false;
            if v92 == "Empty" then
                if v94 == 1 then
                    return true;
                else
                    local v96 = v63(v93, v94);
                    for _, v98 in ipairs(v96) do
                        if v98.Type ~= "Empty" then
                            return true;
                        end;
                    end;
                    v95 = false;
                end;
            end;
            return v95;
        end;
    end;
    if v39.RestrictedBeeTypes then
        local l_v70_0 = v70;
        local l_l_v70_0_0 = l_v70_0 --[[ copy: 11 -> 19 ]];
        v70 = function(v101, v102, v103) --[[ Line: 314 ]]
            -- upvalues: l_l_v70_0_0 (copy), v39 (copy), v40 (copy)
            if not l_l_v70_0_0(v101, v102, v103) then
                return false;
            else
                for _, v105 in ipairs(v39.RestrictedBeeTypes) do
                    if v101 == v105 .. "Bee" then
                        if v39.RestrictOnlyIfGifted then
                            local v106 = v40["x" .. v102]["y" .. v103];
                            if v106.Traits then
                                for _, v108 in ipairs(v106.Traits) do
                                    if v108 == "Gifted" then
                                        return false;
                                    end;
                                end;
                            end;
                        else
                            return false;
                        end;
                    end;
                end;
                return true;
            end;
        end;
    end;
    local v109 = {
        DragStartTime = 0
    };
    local v110 = nil;
    local v111 = nil;
    local v112 = nil;
    local v113 = nil;
    local v114 = true;
    local function _() --[[ Line: 368 ]] --[[ Name: uncolorTargetCell ]]
        -- upvalues: v110 (ref), v112 (ref), v113 (ref)
        if not v110 then
            return;
        else
            v110.Body.Backplate.Transparency = v112;
            v110.Body.Backplate.Color = v113;
            return;
        end;
    end;
    v109.EggDragStart = function(_) --[[ Line: 378 ]] --[[ Name: EggDragStart ]]
        -- upvalues: v109 (copy), v39 (copy), v38 (copy), v48 (copy), v70 (ref)
        v109.DragStartTime = os.clock();
        if v39.PlayerActive then
            local v117 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
            if v117 then
                v117:Highlight();
            end;
            return;
        else
            if not v39.Unhatchable then
                if v38 == nil then
                    return;
                else
                    for v118 = 1, 5 do
                        for v119 = 1, 10 do
                            local v120 = v48(v118, v119);
                            if not v120.Locked and v70(v120.Type, v118, v119) then
                                v120.Body.Backplate.Transparency = 0;
                                v120.Body.Backplate.Material = "Neon";
                                v120.Body.Backplate.Color = BrickColor.Green().Color;
                            end;
                        end;
                    end;
                end;
            end;
            return;
        end;
    end;
    local v121 = require(game.ReplicatedStorage.Gui.PlayerActivesGui.PAGuiGrid);
    v109.EggDragUpdate = function() --[[ Line: 446 ]] --[[ Name: EggDragUpdate ]]
        -- upvalues: v37 (copy), v114 (ref), v121 (copy), v39 (copy), v111 (ref), v110 (ref), v112 (ref), v113 (ref), v38 (copy), l_Bees_1 (copy), v0 (ref), v70 (ref)
        local l_Mouse_0 = game:GetService("Players").LocalPlayer:GetMouse();
        if l_Mouse_0 == nil then
            return;
        else
            local l_X_0 = l_Mouse_0.X;
            local l_Y_0 = l_Mouse_0.Y;
            local l_AbsolutePosition_0 = v37.AbsolutePosition;
            local v126 = l_AbsolutePosition_0 + v37.AbsoluteSize;
            local v127 = false;
            if l_AbsolutePosition_0.X < l_X_0 then
                v127 = false;
                if l_X_0 < v126.X then
                    v127 = false;
                    if l_AbsolutePosition_0.Y < l_Y_0 then
                        v127 = l_Y_0 < v126.Y;
                    end;
                end;
            end;
            v114 = v127;
            v127 = v121.GetActive();
            if v127 then
                local v128 = v127:CheckDepositSlot(v39.PlayerActive, l_Mouse_0.X, l_Mouse_0.Y);
                local _, _, _, _ = v127:GetBoundingBox();
                if v128 then
                    v111 = v128;
                    if v110 then
                        v110.Body.Backplate.Transparency = v112;
                        v110.Body.Backplate.Color = v113;
                    end;
                    v110 = nil;
                    return;
                end;
            end;
            v111 = nil;
            if v38 == nil then
                return;
            else
                l_Mouse_0.TargetFilter = l_Bees_1;
                local l_Target_0 = l_Mouse_0.Target;
                l_Target_0 = v0.PartToCellModel(l_Target_0, v38);
                if v110 ~= nil and l_Target_0 ~= v110.Body and v110 then
                    v110.Body.Backplate.Transparency = v112;
                    v110.Body.Backplate.Color = v113;
                end;
                if l_Target_0 ~= nil then
                    if v110 == nil or v110.Body ~= l_Target_0 then
                        v112 = l_Target_0.Backplate.Transparency;
                        v113 = l_Target_0.Backplate.Color;
                        local l_Value_1 = l_Target_0.CellX.Value;
                        local l_Value_2 = l_Target_0.CellY.Value;
                        local l_Value_3 = l_Target_0.CellType.Value;
                        local v137 = false;
                        if v70(l_Value_3, l_Value_1, l_Value_2) then
                            l_Target_0.Backplate.Color = BrickColor.White().Color;
                            v137 = true;
                        else
                            l_Target_0.Backplate.Color = BrickColor.Red().Color;
                        end;
                        l_Target_0.Backplate.Transparency = 0;
                        v110 = {
                            Body = l_Target_0, 
                            Type = l_Value_3, 
                            X = l_Value_1, 
                            Y = l_Value_2, 
                            Eligable = v137
                        };
                        return;
                    end;
                else
                    v110 = nil;
                end;
                return;
            end;
        end;
    end;
    v109.ConstructCell = function(v138, v139, v140, v141) --[[ Line: 547 ]] --[[ Name: ConstructCell ]]
        -- upvalues: v5 (ref), v1 (ref), v2 (ref), v4 (ref), v40 (copy), v0 (ref)
        local v142 = v5.Get(v138);
        if not v142 then
            return nil;
        else
            local v143 = v1:Get();
            local v144 = v143.Eggs[v138] or 0;
            local v145 = 1;
            local v146 = false;
            if v142.TreatValue then
                local l_v2_BeeType_0 = v2:GetBeeType(v141.Type);
                if v142.AlwaysUse1 or v144 == 1 then
                    local v148 = "Give " .. v142.DisplayName .. " to " .. l_v2_BeeType_0 .. " Bee?";
                    v145 = require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v148) and 1 or 0;
                else
                    local v149 = "How many " .. v142.PluralDisplayName .. " will you feed to " .. l_v2_BeeType_0 .. " Bee?";
                    local v150 = nil;
                    local v151 = nil;
                    local v152, v153 = v4.ClientCall("GetBondToLevel", v139, v140);
                    local v154 = not v152 or v152 <= 0;
                    local v155 = false;
                    local _ = v142.TreatValue;
                    local v157 = require(game.ReplicatedStorage.BeeTypes):Get(l_v2_BeeType_0);
                    if v157 and v157.Tastes and v157.Tastes.Treats and v157.Tastes.Treats.Likes then
                        for _, v159 in ipairs(v157.Tastes.Treats.Likes) do
                            if v159 == v138 then
                                v155 = true;
                                break;
                            end;
                        end;
                    end;
                    local v160 = v155 or v142.TraitRates and v142.TraitRates.Gifted and v142.TraitRates.Gifted < 1;
                    if v160 then
                        local v161 = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(v40, v139, v140);
                        if require(game.ReplicatedStorage.BeeStats).HasTrait(v161, "Gifted") then
                            v160 = false;
                        end;
                    end;
                    if not v154 then
                        local l_TreatValue_1 = v142.TreatValue;
                        if v155 then
                            l_TreatValue_1 = l_TreatValue_1 * 2;
                        end;
                        v150 = math.ceil(v152 / (l_TreatValue_1 * v153));
                        if v144 < v150 then
                            v154 = true;
                        else
                            v151 = "  Lvl Up (" .. v150 .. ")  ";
                        end;
                    end;
                    if v154 then
                        v151 = "  All (" .. v144 .. ")  ";
                        v150 = v144;
                    end;
                    local _ = false;
                    while true do
                        local v164, v165 = require(game.ReplicatedStorage.Gui.QuantityBox).Ask(v149, v150, v151, v160, v144);
                        v145 = v164;
                        v146 = v165;
                        if v146 then
                            v164 = nil;
                            v164 = v145 == 1 and "\226\154\160\239\184\143 Feeding until gifted is not guaranteed to work and may use ALL your treats. Continue? \226\154\160\239\184\143" or "\226\154\160\239\184\143 Feeding until gifted is not guaranteed to work and may use all " .. require(game.ReplicatedStorage.NumberCommas)(v145) .. " treats. Continue? \226\154\160\239\184\143";
                            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v164, true) then
                                break;
                            end;
                        else
                            break;
                        end;
                    end;
                    if not v145 then
                        v145 = 0;
                    end;
                end;
                if v145 <= 0 then
                    return v144, false;
                end;
            end;
            if v142.WaxEffect then
                v145 = 0;
                local v166 = v0.GetLocalPlayerCell(v139, v140);
                if v166 and v166.File then
                    local v167 = require(game.ReplicatedStorage.BeeStats).GetBeequip(v166.File);
                    if v167 then
                        setmetatable(v167, (require(game.ReplicatedStorage.Beequips.BeequipFile)));
                        local l_v167_TypeDef_0 = v167:GetTypeDef();
                        if l_v167_TypeDef_0 then
                            local v169 = "Use the " .. v142.DisplayName .. " on " .. tostring(v166.File.Type) .. " Bee's " .. tostring(l_v167_TypeDef_0.DisplayName) .. "?";
                            v145 = require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v169) and 1 or 0;
                        end;
                    end;
                end;
            end;
            local v170 = nil;
            if v142.TrueEgg or v142.Transform then
                local v171 = require(game.ReplicatedStorage.StatTools);
                local v172 = "Hatch " .. v142.DisplayName .. "?";
                if v141.Type then
                    local l_v2_BeeType_1 = v2:GetBeeType(v141.Type);
                    if l_v2_BeeType_1 then
                        v172 = (v142.CellType == "Empty" and "Remove " or "Transform ") .. l_v2_BeeType_1 .. " Bee?";
                    end;
                end;
                local v174 = false;
                local v175 = v142.AutoJelly and (v171.GetSetting(v143, "RollToLegendary") or v171.GetSetting(v143, "RollToGifted") or v171.GetSetting(v143, "RollToMythic") or v171.GetSetting(v143, "RollToMutation"));
                if v175 then
                    if v171.GetSetting(v143, "RollToMythic") and (v171.GetSetting(v143, "RollToGifted") or v171.GetSetting(v143, "RollToMutation")) then
                        v174 = true;
                    end;
                    v172 = v172 .. " (Auto-Jelly is ON)";
                end;
                if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v172) then
                    return v144, false;
                elseif v171.CheckIfRoboBearChallengeIsActive(v143) and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("\226\154\160\239\184\143 Hatching or transforming a bee will end your Robo Bear Challenge. Continue?\226\154\160\239\184\143", true) then
                    return v144, false;
                else
                    local v176 = v142.Name == "StarJelly";
                    if v175 and v176 and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("\226\154\160\239\184\143You are about to Auto-Jelly using Star Jellies. Continue?\226\154\160\239\184\143", true) then
                        return v144, false;
                    elseif v174 and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("\226\154\160\239\184\143The Auto-Jelly settings you have selected are extremely rare. Continue?\226\154\160\239\184\143", true) then
                        return v144, false;
                    elseif v142.RarityChoice and v142.RarityChoice == "Mythic" then
                        v170 = require(game.ReplicatedStorage.Gui.ChooseAMythicGui).Open();
                    end;
                end;
            end;
            local v177, v178, v179, v180, v181 = v4.ClientCall("ConstructHiveCellFromEgg", v139, v140, v138, v145, v146, v170);
            if v178 then
                v1:Set({
                    "Eggs", 
                    v138
                }, v177);
                v1:Set("DiscoveredBees", v180);
                v1:Set("Honeycomb", v179);
                v1:Set({
                    "Totals", 
                    "EggUses"
                }, v181);
                require(game.ReplicatedStorage.GateManager).UpdateGateColors();
            end;
            return v177, v178;
        end;
    end;
    v109.EggDragEnd = function(v182) --[[ Line: 863 ]] --[[ Name: EggDragEnd ]]
        -- upvalues: v109 (copy), v5 (ref), v121 (copy), v111 (ref), v114 (ref), v38 (copy), v48 (copy), v2 (ref), v110 (ref)
        v109.EggDragUpdate();
        local v183 = v5.Get(v182);
        if not v183 then
            return;
        else
            local v184 = v121.GetActive();
            v184:Unhighlight();
            if v111 then
                if v183.PlayerActive then
                    if not v184 then
                        return;
                    else
                        v184:AddPlayerActive(v183.PlayerActive, v111);
                        v184:ClientSave();
                    end;
                end;
                v111 = nil;
                return;
            else
                if v183.Usable then
                    local v185 = false;
                    local v186 = false;
                    if not v114 then
                        v185 = true;
                        v186 = v183.CarefulUsage;
                    elseif os.clock() - v109.DragStartTime < 0.2 then
                        v185 = true;
                        v186 = true;
                    end;
                    if v183.BannedPlaceTypes then
                        local l_PlaceType_0 = require(game.ReplicatedFirst.PlaceInfo).PlaceType;
                        if v183.BannedPlaceTypes[l_PlaceType_0] then
                            v185 = false;
                            local v188 = "Cannot use " .. v183.DisplayName .. " in ";
                            v188 = if l_PlaceType_0 == "HiveHub" then v188 .. "the Hive Hub" else v188 .. "this challenge";
                            require(game.ReplicatedStorage.AlertBoxes):Push(v188, nil, "Red");
                        end;
                    end;
                    if v185 then
                        if v186 then
                            local v189 = require(game.ReplicatedStorage.Gui.QuestionBox);
                            local v190 = v183.UseAction or "Use";
                            if type(v190) == "function" then
                                local v191 = v190();
                                v185 = v189.Ask(v191);
                            else
                                v185 = v189.Ask(v190 .. " " .. v183.DisplayName .. "?");
                            end;
                        end;
                        if v185 then
                            v183.PlayerActive:ClientActivate();
                        end;
                    end;
                end;
                if v38 == nil then
                    return nil, false;
                else
                    for v192 = 1, 5 do
                        for v193 = 1, 10 do
                            local v194 = v48(v192, v193);
                            if not v194.Locked then
                                local l_Value_4 = v194.Body.CellType.Value;
                                v194.Body.Backplate.Material = "Plastic";
                                v194.Body.Backplate.Transparency = v2:GetTransparency(l_Value_4);
                                v194.Body.Backplate.Color = v2:GetColor(l_Value_4);
                            end;
                        end;
                    end;
                    local v196 = false;
                    if v110 ~= nil and v110.Eligable then
                        local l_X_1 = v110.X;
                        local l_Y_1 = v110.Y;
                        local _ = nil;
                        local v200, v201 = v109.ConstructCell(v182, l_X_1, l_Y_1, v110);
                        return v200, v201;
                    else
                        return nil, v196;
                    end;
                end;
            end;
        end;
    end;
    return v109;
end;
v0.BuildBeequipEquipEditor = function(v202) --[[ Line: 1072 ]] --[[ Name: BuildBeequipEquipEditor ]]
    -- upvalues: v0 (copy), v4 (copy)
    local l_v202_TypeDef_0 = v202:GetTypeDef();
    local v204 = v0.GetLocalPlayerHoneycomb();
    if not v204 then
        return nil;
    else
        local l_Bees_2 = game.Workspace:WaitForChild("Bees");
        local v206 = {
            Active = true, 
            DragStartTime = 0
        };
        local v207 = nil;
        local v208 = nil;
        local v209 = nil;
        local function _() --[[ Line: 1096 ]] --[[ Name: uncolorTargetCell ]]
            -- upvalues: v207 (ref), v208 (ref), v209 (ref)
            if not v207 then
                return;
            else
                v207.Body.Backplate.Transparency = v208;
                v207.Body.Backplate.Color = v209;
                return;
            end;
        end;
        v206.DragStart = function(_) --[[ Line: 1104 ]] --[[ Name: DragStart ]]
            -- upvalues: v206 (copy), v0 (ref), l_v202_TypeDef_0 (copy)
            if not v206.Active then
                return;
            else
                v206.DragStartTime = os.clock();
                v0.ForEachLocalCell(function(v212) --[[ Line: 1111 ]]
                    -- upvalues: l_v202_TypeDef_0 (ref)
                    if l_v202_TypeDef_0:CheckReqs(v212.File) then
                        v212.Body.Backplate.Transparency = 0;
                        v212.Body.Backplate.Material = "Neon";
                        v212.Body.Backplate.Color = BrickColor.Green().Color;
                        return;
                    else
                        if v212.File then
                            v212.Body.Backplate.Transparency = 0;
                            v212.Body.Backplate.Material = "Neon";
                            v212.Body.Backplate.Color = Color3.fromRGB(161, 18, 20);
                        end;
                        return;
                    end;
                end);
                return;
            end;
        end;
        v206.DragUpdate = function() --[[ Line: 1130 ]] --[[ Name: DragUpdate ]]
            -- upvalues: v206 (copy), l_Bees_2 (copy), v0 (ref), v204 (copy), v207 (ref), v208 (ref), v209 (ref), l_v202_TypeDef_0 (copy)
            if not v206.Active then
                return;
            else
                local l_Mouse_1 = game:GetService("Players").LocalPlayer:GetMouse();
                if l_Mouse_1 == nil then
                    return;
                else
                    l_Mouse_1.TargetFilter = l_Bees_2;
                    local l_Target_1 = l_Mouse_1.Target;
                    l_Target_1 = v0.PartToCellModel(l_Target_1, v204);
                    if v207 ~= nil and l_Target_1 ~= v207.Body and v207 then
                        v207.Body.Backplate.Transparency = v208;
                        v207.Body.Backplate.Color = v209;
                    end;
                    if l_Target_1 ~= nil then
                        if v207 == nil or v207.Body ~= l_Target_1 then
                            v208 = l_Target_1.Backplate.Transparency;
                            v209 = l_Target_1.Backplate.Color;
                            local v215 = v0.GetLocalPlayerCell(l_Target_1.CellX.Value, l_Target_1.CellY.Value);
                            if l_v202_TypeDef_0:CheckReqs(v215.File) then
                                l_Target_1.Backplate.Color = BrickColor.White().Color;
                                v215.Eligable = true;
                            else
                                l_Target_1.Backplate.Color = BrickColor.Red().Color;
                                v215.Eligable = false;
                            end;
                            l_Target_1.Backplate.Transparency = 0;
                            v207 = v215;
                            return;
                        end;
                    else
                        v207 = nil;
                    end;
                    return;
                end;
            end;
        end;
        v206.DragEnd = function() --[[ Line: 1201 ]] --[[ Name: DragEnd ]]
            -- upvalues: v206 (copy), v0 (ref), v207 (ref), v4 (ref), v202 (copy)
            if not v206.Active then
                return;
            else
                v206.DragUpdate();
                v206.Active = false;
                v0.RevertLocalHiveAppearance();
                if not v207 or not v207.Eligable then
                    return false;
                else
                    local _ = require(game.ReplicatedStorage.Beequips);
                    local v217, v218 = v4.ClientCall("BeequipEvent", "Equip", {
                        BeequipIDs = v202.IDs, 
                        X = v207.X, 
                        Y = v207.Y
                    });
                    return v217, v218;
                end;
            end;
        end;
        return v206;
    end;
end;
return v0;