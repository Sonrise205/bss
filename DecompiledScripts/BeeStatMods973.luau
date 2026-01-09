local v0 = {};
local v1 = require(game.ReplicatedStorage.NumberCommas);
local v2 = require(game.ReplicatedStorage.FlowerZoneTools);
local _ = function(v3) --[[ Line: 20 ]] --[[ Name: _numStrMulStat ]]
    local _ = nil;
    if v3 >= 1 then
        return (math.floor((v3 - 1) * 100 + 0.5));
    else
        return (math.floor(v3 * 100 + 0.5));
    end;
end;
local _ = function(v6, v7) --[[ Line: 31 ]] --[[ Name: _addStatDesc ]]
    -- upvalues: v1 (copy)
    return function(v8, _) --[[ Line: 33 ]]
        -- upvalues: v1 (ref), v7 (copy), v6 (copy)
        local v10 = v8.Value or 0;
        local v11 = nil;
        local v12 = nil;
        local v13 = nil;
        if v10 >= 0 then
            v11 = v1(v10);
            v12 = "+";
            v13 = true;
        else
            v11 = v1((math.abs(v10)));
            v12 = "-";
            v13 = false;
        end;
        if v7 then
            v13 = not v13;
        end;
        local _ = nil;
        local v15 = v12 .. v11 .. (v8.Reqs and " " or " ") .. v6;
        if v8.FromUpgrade and v8.FromUpgrade > 0 then
            v15 = v15 .. " (" .. tostring((math.floor(v10 - v8.FromUpgrade + 0.5))) .. "+" .. tostring(v8.FromUpgrade) .. ")";
        end;
        return v15, v13;
    end;
end;
local _ = function(v17, v18) --[[ Line: 84 ]] --[[ Name: _addPercentStatDesc ]]
    -- upvalues: v1 (copy)
    return function(v19, _) --[[ Line: 86 ]]
        -- upvalues: v1 (ref), v18 (copy), v17 (copy)
        local v21 = v19.Value or 0;
        local l_v21_0 = v21;
        v21 = math.floor(v21 * 100 + 0.5);
        local v23 = nil;
        local v24 = nil;
        local v25 = nil;
        if v21 >= 0 then
            v23 = v1(v21);
            v24 = "+";
            v25 = true;
        else
            v23 = v1((math.abs(v21)));
            v24 = "-";
            v25 = false;
        end;
        if v18 then
            v25 = not v25;
        end;
        local _ = nil;
        local v27 = v24 .. v23 .. "%" .. (v19.Reqs and " " or " ") .. v17;
        if v19.FromUpgrade and v19.FromUpgrade > 0 then
            local v28 = l_v21_0 - v19.FromUpgrade;
            local v29 = nil;
            local v30 = if v28 >= 1 then math.floor((v28 - 1) * 100 + 0.5) else math.floor(v28 * 100 + 0.5);
            v29 = v19.FromUpgrade;
            local _ = nil;
            v27 = v27 .. " (" .. v30 .. "+" .. (if v29 >= 1 then math.floor((v29 - 1) * 100 + 0.5) else math.floor(v29 * 100 + 0.5)) .. ")";
        end;
        return v27, v25;
    end;
end;
local _ = function(v33, v34) --[[ Line: 143 ]] --[[ Name: _mulStatDesc ]]
    return function(v35, _) --[[ Line: 145 ]]
        -- upvalues: v34 (copy), v33 (copy)
        local v37 = v35.Value or 0;
        local v38 = nil;
        local v39 = nil;
        local v40 = nil;
        if v37 >= 1 then
            v38 = math.floor((v37 - 1) * 100 + 0.5);
            v39 = "+";
            v40 = true;
        else
            v38 = math.floor((1 - v37) * 100 + 0.5);
            v39 = "-";
            v40 = false;
        end;
        if v34 then
            v40 = not v40;
        end;
        local v41 = v39 .. v38 .. "%";
        local _ = nil;
        v41 = v41 .. (v35.Reqs and " " or " ") .. v33;
        if v35.FromUpgrade and v35.FromUpgrade > 0 then
            local v43 = v37 - v35.FromUpgrade;
            local v44 = nil;
            local v45 = if v43 >= 1 then math.floor((v43 - 1) * 100 + 0.5) else math.floor(v43 * 100 + 0.5);
            v44 = v35.FromUpgrade;
            local _ = nil;
            v41 = v41 .. " (" .. v45 .. "+" .. (if v44 >= 1 then math.floor((v44 - 1) * 100 + 0.5) else math.floor(v44 * 100 + 0.5)) .. ")";
        end;
        return v41, v40;
    end;
end;
local v48 = {
    AttackAdd = {
        DisplayName = "Attack", 
        Op = "Add", 
        Tag = "AA"
    }, 
    AttackMul = {
        DisplayName = "Attack", 
        Op = "Mul", 
        Tag = "AM"
    }, 
    AbilityPollen = {
        DisplayName = "Ability Pollen", 
        Op = "Mul", 
        Tag = "ABP"
    }
};
local v49 = {
    DisplayName = "Critical Chance", 
    Op = "Add", 
    Tag = "CRC"
};
local v50 = nil;
local v51 = "Critical Chance";
local l_v50_0 = v50 --[[ copy: 11 -> 16 ]];
local l_v51_0 = v51 --[[ copy: 12 -> 17 ]];
v49.Desc = function(v54, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_0 (copy), l_v51_0 (copy)
    local v56 = v54.Value or 0;
    local l_v56_0 = v56;
    v56 = math.floor(v56 * 100 + 0.5);
    local v58 = nil;
    local v59 = nil;
    local v60 = nil;
    if v56 >= 0 then
        v58 = v1(v56);
        v59 = "+";
        v60 = true;
    else
        v58 = v1((math.abs(v56)));
        v59 = "-";
        v60 = false;
    end;
    if l_v50_0 then
        v60 = not v60;
    end;
    local _ = nil;
    local v62 = v59 .. v58 .. "%" .. (v54.Reqs and " " or " ") .. l_v51_0;
    if v54.FromUpgrade and v54.FromUpgrade > 0 then
        local v63 = l_v56_0 - v54.FromUpgrade;
        local v64 = nil;
        local v65 = if v63 >= 1 then math.floor((v63 - 1) * 100 + 0.5) else math.floor(v63 * 100 + 0.5);
        v64 = v54.FromUpgrade;
        local _ = nil;
        v62 = v62 .. " (" .. v65 .. "+" .. (if v64 >= 1 then math.floor((v64 - 1) * 100 + 0.5) else math.floor(v64 * 100 + 0.5)) .. ")";
    end;
    return v62, v60;
end;
v48.CriticalChance = v49;
v49 = {
    DisplayName = "Super-Crit Chance", 
    Op = "Add", 
    Tag = "SCC"
};
v50 = nil;
v51 = "Super-Crit Chance";
local l_v50_1 = v50 --[[ copy: 11 -> 18 ]];
local l_v51_1 = v51 --[[ copy: 12 -> 19 ]];
v49.Desc = function(v69, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_1 (copy), l_v51_1 (copy)
    local v71 = v69.Value or 0;
    local l_v71_0 = v71;
    v71 = math.floor(v71 * 100 + 0.5);
    local v73 = nil;
    local v74 = nil;
    local v75 = nil;
    if v71 >= 0 then
        v73 = v1(v71);
        v74 = "+";
        v75 = true;
    else
        v73 = v1((math.abs(v71)));
        v74 = "-";
        v75 = false;
    end;
    if l_v50_1 then
        v75 = not v75;
    end;
    local _ = nil;
    local v77 = v74 .. v73 .. "%" .. (v69.Reqs and " " or " ") .. l_v51_1;
    if v69.FromUpgrade and v69.FromUpgrade > 0 then
        local v78 = l_v71_0 - v69.FromUpgrade;
        local v79 = nil;
        local v80 = if v78 >= 1 then math.floor((v78 - 1) * 100 + 0.5) else math.floor(v78 * 100 + 0.5);
        v79 = v69.FromUpgrade;
        local _ = nil;
        v77 = v77 .. " (" .. v80 .. "+" .. (if v79 >= 1 then math.floor((v79 - 1) * 100 + 0.5) else math.floor(v79 * 100 + 0.5)) .. ")";
    end;
    return v77, v75;
end;
v48.SuperCritChance = v49;
v49 = {
    DisplayName = "Super-Crit Power", 
    Op = "Add", 
    Tag = "SCP"
};
v50 = nil;
v51 = "Super-Crit Power";
local l_v50_2 = v50 --[[ copy: 11 -> 20 ]];
local l_v51_2 = v51 --[[ copy: 12 -> 21 ]];
v49.Desc = function(v84, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_2 (copy), l_v51_2 (copy)
    local v86 = v84.Value or 0;
    local l_v86_0 = v86;
    v86 = math.floor(v86 * 100 + 0.5);
    local v88 = nil;
    local v89 = nil;
    local v90 = nil;
    if v86 >= 0 then
        v88 = v1(v86);
        v89 = "+";
        v90 = true;
    else
        v88 = v1((math.abs(v86)));
        v89 = "-";
        v90 = false;
    end;
    if l_v50_2 then
        v90 = not v90;
    end;
    local _ = nil;
    local v92 = v89 .. v88 .. "%" .. (v84.Reqs and " " or " ") .. l_v51_2;
    if v84.FromUpgrade and v84.FromUpgrade > 0 then
        local v93 = l_v86_0 - v84.FromUpgrade;
        local v94 = nil;
        local v95 = if v93 >= 1 then math.floor((v93 - 1) * 100 + 0.5) else math.floor(v93 * 100 + 0.5);
        v94 = v84.FromUpgrade;
        local _ = nil;
        v92 = v92 .. " (" .. v95 .. "+" .. (if v94 >= 1 then math.floor((v94 - 1) * 100 + 0.5) else math.floor(v94 * 100 + 0.5)) .. ")";
    end;
    return v92, v90;
end;
v48.SuperCritPower = v49;
v49 = {
    DisplayName = "Critical Power", 
    Op = "Add", 
    Tag = "CRP"
};
v50 = nil;
v51 = "Critical Power";
local l_v50_3 = v50 --[[ copy: 11 -> 22 ]];
local l_v51_3 = v51 --[[ copy: 12 -> 23 ]];
v49.Desc = function(v99, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_3 (copy), l_v51_3 (copy)
    local v101 = v99.Value or 0;
    local l_v101_0 = v101;
    v101 = math.floor(v101 * 100 + 0.5);
    local v103 = nil;
    local v104 = nil;
    local v105 = nil;
    if v101 >= 0 then
        v103 = v1(v101);
        v104 = "+";
        v105 = true;
    else
        v103 = v1((math.abs(v101)));
        v104 = "-";
        v105 = false;
    end;
    if l_v50_3 then
        v105 = not v105;
    end;
    local _ = nil;
    local v107 = v104 .. v103 .. "%" .. (v99.Reqs and " " or " ") .. l_v51_3;
    if v99.FromUpgrade and v99.FromUpgrade > 0 then
        local v108 = l_v101_0 - v99.FromUpgrade;
        local v109 = nil;
        local v110 = if v108 >= 1 then math.floor((v108 - 1) * 100 + 0.5) else math.floor(v108 * 100 + 0.5);
        v109 = v99.FromUpgrade;
        local _ = nil;
        v107 = v107 .. " (" .. v110 .. "+" .. (if v109 >= 1 then math.floor((v109 - 1) * 100 + 0.5) else math.floor(v109 * 100 + 0.5)) .. ")";
    end;
    return v107, v105;
end;
v48.CriticalPower = v49;
v48.Nectar = {
    DisplayName = "Nectar From Sips", 
    Op = "Mul", 
    Tag = "NM"
};
v48.GatherAdd = {
    DisplayName = "Gather Amount", 
    Op = "Add", 
    Tag = "GA"
};
v48.GatherMul = {
    DisplayName = "Gather Amount", 
    Op = "Mul", 
    Tag = "GM"
};
v48.GatherRedAdd = {
    DisplayName = "Red Gather Amount", 
    Op = "Add", 
    Tag = "GRA"
};
v48.GatherRedMul = {
    DisplayName = "Red Gather Amount", 
    Op = "Mul", 
    Tag = "GRM"
};
v48.GatherBlueAdd = {
    DisplayName = "Blue Gather Amount", 
    Op = "Add", 
    Tag = "GBA"
};
v48.GatherBlueMul = {
    DisplayName = "Blue Gather Amount", 
    Op = "Mul", 
    Tag = "GBM"
};
v48.GatherWhiteAdd = {
    DisplayName = "White Gather Amount", 
    Op = "Add", 
    Tag = "GWA"
};
v48.GatherWhiteMul = {
    DisplayName = "White Gather Amount", 
    Op = "Mul", 
    Tag = "GWM"
};
v48.ConvertAdd = {
    DisplayName = "Convert Amount", 
    Op = "Add", 
    Tag = "CA"
};
v48.ConvertMul = {
    DisplayName = "Convert Amount", 
    Op = "Mul", 
    Tag = "CM"
};
v48.ConvertAtHiveAdd = {
    DisplayName = "Convert At Hive", 
    Op = "Add", 
    Tag = "CAHA"
};
v48.ConvertAtHiveMul = {
    DisplayName = "Convert At Hive", 
    Op = "Mul", 
    Tag = "CAHM"
};
v49 = {
    DisplayName = "Instant Conversion", 
    Op = "Add", 
    Tag = "IC"
};
v50 = nil;
v51 = "Instant Conversion";
local l_v50_4 = v50 --[[ copy: 11 -> 24 ]];
local l_v51_4 = v51 --[[ copy: 12 -> 25 ]];
v49.Desc = function(v114, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_4 (copy), l_v51_4 (copy)
    local v116 = v114.Value or 0;
    local l_v116_0 = v116;
    v116 = math.floor(v116 * 100 + 0.5);
    local v118 = nil;
    local v119 = nil;
    local v120 = nil;
    if v116 >= 0 then
        v118 = v1(v116);
        v119 = "+";
        v120 = true;
    else
        v118 = v1((math.abs(v116)));
        v119 = "-";
        v120 = false;
    end;
    if l_v50_4 then
        v120 = not v120;
    end;
    local _ = nil;
    local v122 = v119 .. v118 .. "%" .. (v114.Reqs and " " or " ") .. l_v51_4;
    if v114.FromUpgrade and v114.FromUpgrade > 0 then
        local v123 = l_v116_0 - v114.FromUpgrade;
        local v124 = nil;
        local v125 = if v123 >= 1 then math.floor((v123 - 1) * 100 + 0.5) else math.floor(v123 * 100 + 0.5);
        v124 = v114.FromUpgrade;
        local _ = nil;
        v122 = v122 .. " (" .. v125 .. "+" .. (if v124 >= 1 then math.floor((v124 - 1) * 100 + 0.5) else math.floor(v124 * 100 + 0.5)) .. ")";
    end;
    return v122, v120;
end;
v48.InstantConversion = v49;
v48.EnergyAdd = {
    DisplayName = "Energy", 
    Op = "Add", 
    Tag = "EA"
};
v48.EnergyMul = {
    DisplayName = "Energy", 
    Op = "Mul", 
    Tag = "EM"
};
v48.MovespeedAdd = {
    DisplayName = "Movespeed", 
    Op = "Add", 
    Tag = "MA"
};
v48.MovespeedMul = {
    DisplayName = "Movespeed", 
    Op = "Mul", 
    Tag = "MM"
};
v48.AbilityRate = {
    DisplayName = "Ability Rate", 
    Op = "Mul", 
    Tag = "AR"
};
v48.BombPollen = {
    DisplayName = "Bomb Pollen", 
    Op = "Mul", 
    Tag = "BP"
};
v48.RedBombPollen = {
    DisplayName = "Red Bomb Pollen", 
    Op = "Mul", 
    Tag = "BPR"
};
v48.BlueBombPollen = {
    DisplayName = "Blue Bomb Pollen", 
    Op = "Mul", 
    Tag = "BPB"
};
v48.BuzzBombPollen = {
    DisplayName = "Buzz Bomb Pollen", 
    Op = "Mul", 
    Tag = "BPZ"
};
v48.MarkDur = {
    DisplayName = "Mark Duration", 
    Op = "Mul", 
    Tag = "MD"
};
v48.BubblePollen = {
    DisplayName = "Bubble Pollen", 
    Op = "Mul", 
    Tag = "BUP"
};
v49 = {
    DisplayName = "Gathering Bubbles Chance", 
    Op = "Add", 
    Tag = "BUC"
};
v50 = nil;
v51 = "Gathering Bubbles Chance";
local l_v50_5 = v50 --[[ copy: 11 -> 26 ]];
local l_v51_5 = v51 --[[ copy: 12 -> 27 ]];
v49.Desc = function(v129, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_5 (copy), l_v51_5 (copy)
    local v131 = v129.Value or 0;
    local l_v131_0 = v131;
    v131 = math.floor(v131 * 100 + 0.5);
    local v133 = nil;
    local v134 = nil;
    local v135 = nil;
    if v131 >= 0 then
        v133 = v1(v131);
        v134 = "+";
        v135 = true;
    else
        v133 = v1((math.abs(v131)));
        v134 = "-";
        v135 = false;
    end;
    if l_v50_5 then
        v135 = not v135;
    end;
    local _ = nil;
    local v137 = v134 .. v133 .. "%" .. (v129.Reqs and " " or " ") .. l_v51_5;
    if v129.FromUpgrade and v129.FromUpgrade > 0 then
        local v138 = l_v131_0 - v129.FromUpgrade;
        local v139 = nil;
        local v140 = if v138 >= 1 then math.floor((v138 - 1) * 100 + 0.5) else math.floor(v138 * 100 + 0.5);
        v139 = v129.FromUpgrade;
        local _ = nil;
        v137 = v137 .. " (" .. v140 .. "+" .. (if v139 >= 1 then math.floor((v139 - 1) * 100 + 0.5) else math.floor(v139 * 100 + 0.5)) .. ")";
    end;
    return v137, v135;
end;
v48.BubbleChance = v49;
v48.FlamePollen = {
    DisplayName = "Flames Pollen", 
    Op = "Mul", 
    Tag = "FLP"
};
v49 = {
    DisplayName = "Gathering Flames Chance", 
    Op = "Add", 
    Tag = "FLC"
};
v50 = nil;
v51 = "Gathering Flames Chance";
local l_v50_6 = v50 --[[ copy: 11 -> 28 ]];
local l_v51_6 = v51 --[[ copy: 12 -> 29 ]];
v49.Desc = function(v144, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), l_v50_6 (copy), l_v51_6 (copy)
    local v146 = v144.Value or 0;
    local l_v146_0 = v146;
    v146 = math.floor(v146 * 100 + 0.5);
    local v148 = nil;
    local v149 = nil;
    local v150 = nil;
    if v146 >= 0 then
        v148 = v1(v146);
        v149 = "+";
        v150 = true;
    else
        v148 = v1((math.abs(v146)));
        v149 = "-";
        v150 = false;
    end;
    if l_v50_6 then
        v150 = not v150;
    end;
    local _ = nil;
    local v152 = v149 .. v148 .. "%" .. (v144.Reqs and " " or " ") .. l_v51_6;
    if v144.FromUpgrade and v144.FromUpgrade > 0 then
        local v153 = l_v146_0 - v144.FromUpgrade;
        local v154 = nil;
        local v155 = if v153 >= 1 then math.floor((v153 - 1) * 100 + 0.5) else math.floor(v153 * 100 + 0.5);
        v154 = v144.FromUpgrade;
        local _ = nil;
        v152 = v152 .. " (" .. v155 .. "+" .. (if v154 >= 1 then math.floor((v154 - 1) * 100 + 0.5) else math.floor(v154 * 100 + 0.5)) .. ")";
    end;
    return v152, v150;
end;
v48.FlameChance = v49;
v49 = {
    DisplayName = "Gather Pollination Chance", 
    Op = "Add", 
    Tag = "GPC"
};
v50 = nil;
v51 = "Gather Pollination Chance";
v49.Desc = function(v157, _) --[[ Line: 86 ]]
    -- upvalues: v1 (copy), v50 (copy), v51 (copy)
    local v159 = v157.Value or 0;
    local l_v159_0 = v159;
    v159 = math.floor(v159 * 100 + 0.5);
    local v161 = nil;
    local v162 = nil;
    local v163 = nil;
    if v159 >= 0 then
        v161 = v1(v159);
        v162 = "+";
        v163 = true;
    else
        v161 = v1((math.abs(v159)));
        v162 = "-";
        v163 = false;
    end;
    if v50 then
        v163 = not v163;
    end;
    local _ = nil;
    local v165 = v162 .. v161 .. "%" .. (v157.Reqs and " " or " ") .. v51;
    if v157.FromUpgrade and v157.FromUpgrade > 0 then
        local v166 = l_v159_0 - v157.FromUpgrade;
        local v167 = nil;
        local v168 = if v166 >= 1 then math.floor((v166 - 1) * 100 + 0.5) else math.floor(v166 * 100 + 0.5);
        v167 = v157.FromUpgrade;
        local _ = nil;
        v165 = v165 .. " (" .. v168 .. "+" .. (if v167 >= 1 then math.floor((v167 - 1) * 100 + 0.5) else math.floor(v167 * 100 + 0.5)) .. ")";
    end;
    return v165, v163;
end;
v48.GatherPollinationChance = v49;
v49 = {};
local v170 = {};
local function v197(v171, v172) --[[ Line: 514 ]] --[[ Name: initStatType ]]
    -- upvalues: v1 (copy), v170 (copy)
    v172.Name = v171;
    if not v172.DisplayName then
        v172.DisplayName = v171;
    end;
    local l_DisplayName_0 = v172.DisplayName;
    local l_Op_0 = v172.Op;
    if not v172.Desc then
        if l_Op_0 == "Add" then
            local v175 = nil;
            v172.Desc = function(v176, _) --[[ Line: 33 ]]
                -- upvalues: v1 (ref), v175 (copy), l_DisplayName_0 (copy)
                local v178 = v176.Value or 0;
                local v179 = nil;
                local v180 = nil;
                local v181 = nil;
                if v178 >= 0 then
                    v179 = v1(v178);
                    v180 = "+";
                    v181 = true;
                else
                    v179 = v1((math.abs(v178)));
                    v180 = "-";
                    v181 = false;
                end;
                if v175 then
                    v181 = not v181;
                end;
                local _ = nil;
                local v183 = v180 .. v179 .. (v176.Reqs and " " or " ") .. l_DisplayName_0;
                if v176.FromUpgrade and v176.FromUpgrade > 0 then
                    v183 = v183 .. " (" .. tostring((math.floor(v178 - v176.FromUpgrade + 0.5))) .. "+" .. tostring(v176.FromUpgrade) .. ")";
                end;
                return v183, v181;
            end;
        elseif l_Op_0 == "Mul" then
            local v184 = nil;
            v172.Desc = function(v185, _) --[[ Line: 145 ]]
                -- upvalues: v184 (copy), l_DisplayName_0 (copy)
                local v187 = v185.Value or 0;
                local v188 = nil;
                local v189 = nil;
                local v190 = nil;
                if v187 >= 1 then
                    v188 = math.floor((v187 - 1) * 100 + 0.5);
                    v189 = "+";
                    v190 = true;
                else
                    v188 = math.floor((1 - v187) * 100 + 0.5);
                    v189 = "-";
                    v190 = false;
                end;
                if v184 then
                    v190 = not v190;
                end;
                local v191 = v189 .. v188 .. "%";
                local _ = nil;
                v191 = v191 .. (v185.Reqs and " " or " ") .. l_DisplayName_0;
                if v185.FromUpgrade and v185.FromUpgrade > 0 then
                    local v193 = v187 - v185.FromUpgrade;
                    local v194 = nil;
                    local v195 = if v193 >= 1 then math.floor((v193 - 1) * 100 + 0.5) else math.floor(v193 * 100 + 0.5);
                    v194 = v185.FromUpgrade;
                    local _ = nil;
                    v191 = v191 .. " (" .. v195 .. "+" .. (if v194 >= 1 then math.floor((v194 - 1) * 100 + 0.5) else math.floor(v194 * 100 + 0.5)) .. ")";
                end;
                return v191, v190;
            end;
        elseif l_Op_0 == "Set" then
            v172.Desc = v172.Desc;
        end;
    end;
    if not v172.Base then
        if l_Op_0 == "Add" then
            v172.Base = 0;
        elseif l_Op_0 == "Mul" then
            v172.Base = 1;
        end;
    end;
    v170[v172.Tag] = v172;
end;
for v198, v199 in pairs(v48) do
    v197(v198, v199);
    if v49[v199.Tag] then
        error("there are BeeStatMods with tag " .. v199.Tag);
    end;
    v49[v199.Tag] = v198;
end;
v0.GetTypes = function() --[[ Line: 557 ]] --[[ Name: GetTypes ]]
    -- upvalues: v48 (copy)
    return v48;
end;
v0.GetTags = function(v200, v201) --[[ Line: 562 ]] --[[ Name: GetTags ]]
    -- upvalues: v48 (copy), v2 (copy)
    local v202 = v48[v200];
    if not v202 then
        return nil;
    else
        local l_Tag_0 = v202.Tag;
        if not v201 then
            return {
                l_Tag_0
            };
        else
            if v201.Color then
                l_Tag_0 = l_Tag_0 .. "_C" .. string.sub(v201.Color, 1, 1);
            end;
            local l_Zones_0 = v201.Zones;
            if v201.Zone then
                if not l_Zones_0 then
                    l_Zones_0 = {
                        v201.Zone
                    };
                else
                    table.insert(v201.Zone);
                end;
            end;
            local v205 = nil;
            if #l_Zones_0 > 0 then
                local v206 = {};
                for _, v208 in ipairs(l_Zones_0) do
                    local v209 = v2.GetZone(v208);
                    if not v209 then
                        warn("no zone definition for zone name " .. v208);
                        return nil;
                    else
                        table.insert(v206, v209.ID);
                    end;
                end;
                if #l_Zones_0 > 1 then
                    table.sort(v206, function(v210, v211) --[[ Line: 603 ]]
                        return v210 < v211;
                    end);
                end;
                v205 = {};
                for _, v213 in ipairs(v206) do
                    table.insert(v205, l_Tag_0 .. "_Z" .. v213);
                end;
                return v205;
            else
                return {
                    l_Tag_0
                };
            end;
        end;
    end;
end;
v0.GetType = function(v214) --[[ Line: 624 ]] --[[ Name: GetType ]]
    -- upvalues: v48 (copy)
    return v48[v214];
end;
v0.TagToName = function(v215) --[[ Line: 629 ]] --[[ Name: TagToName ]]
    -- upvalues: v49 (copy)
    return v49[v215];
end;
v0.TagToStatMod = function(v216) --[[ Line: 634 ]] --[[ Name: TagToStatMod ]]
    -- upvalues: v170 (copy)
    local _ = nil;
    local v218 = string.find(v216, "_");
    return v170[if not v218 then v216 else string.sub(v216, 1, v218 - 1)];
end;
return v0;