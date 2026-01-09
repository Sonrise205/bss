local v0 = {
    mt = {}
};
v0.new = function(v1) --[[ Line: 55 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v2 = {};
    setmetatable(v2, v0.mt);
    v0.change(v2, v1);
    return v2;
end;
v0.mt.sub = function(v3, v4) --[[ Line: 64 ]] --[[ Name: sub ]]
    -- upvalues: v0 (copy)
    local v5 = v0.new();
    local v6 = v0.new(v3);
    local v7 = v0.new(v4);
    v0.sub(v6, v7, v5);
    return v5;
end;
v0.mt.add = function(v8, v9) --[[ Line: 73 ]] --[[ Name: add ]]
    -- upvalues: v0 (copy)
    local v10 = v0.new();
    local v11 = v0.new(v8);
    local v12 = v0.new(v9);
    v0.add(v11, v12, v10);
    return v10;
end;
v0.mt.mul = function(v13, v14) --[[ Line: 82 ]] --[[ Name: mul ]]
    -- upvalues: v0 (copy)
    local v15 = v0.new();
    local v16 = v0.new(v13);
    local v17 = v0.new(v14);
    v0.mul(v16, v17, v15);
    return v15;
end;
v0.mt.div = function(v18, v19) --[[ Line: 91 ]] --[[ Name: div ]]
    -- upvalues: v0 (copy)
    local v20 = {};
    local v21 = {};
    local v22 = v0.new();
    local v23 = v0.new();
    v20 = v0.new(v18);
    v21 = v0.new(v19);
    v0.div(v20, v21, v22, v23);
    return v22, v23;
end;
v0.mt.tostring = function(v24) --[[ Line: 103 ]] --[[ Name: tostring ]]
    local v25 = "";
    if v24 == nil then
        return "nil";
    elseif v24.len > 0 then
        for v26 = v24.len - 2, 0, -1 do
            for _ = 0, 7 - string.len(v24[v26]) - 1 do
                v25 = v25 .. "0";
            end;
            v25 = v25 .. v24[v26];
        end;
        v25 = v24[v24.len - 1] .. v25;
        if v24.signal == "-" then
            v25 = v24.signal .. v25;
        end;
        return v25;
    else
        return "";
    end;
end;
v0.mt.pow = function(v28, v29) --[[ Line: 128 ]] --[[ Name: pow ]]
    -- upvalues: v0 (copy)
    local v30 = v0.new(v28);
    local v31 = v0.new(v29);
    return v0.pow(v30, v31);
end;
v0.mt.eq = function(v32, v33) --[[ Line: 135 ]] --[[ Name: eq ]]
    -- upvalues: v0 (copy)
    local v34 = v0.new(v32);
    local v35 = v0.new(v33);
    return v0.eq(v34, v35);
end;
v0.mt.lt = function(v36, v37) --[[ Line: 142 ]] --[[ Name: lt ]]
    -- upvalues: v0 (copy)
    local v38 = v0.new(v36);
    local v39 = v0.new(v37);
    return v0.lt(v38, v39);
end;
v0.mt.le = function(v40, v41) --[[ Line: 149 ]] --[[ Name: le ]]
    -- upvalues: v0 (copy)
    local v42 = v0.new(v40);
    local v43 = v0.new(v41);
    return v0.le(v42, v43);
end;
v0.mt.unm = function(v44) --[[ Line: 156 ]] --[[ Name: unm ]]
    -- upvalues: v0 (copy)
    local v45 = v0.new(v44);
    if v45.signal == "+" then
        v45.signal = "-";
        return v45;
    else
        v45.signal = "+";
        return v45;
    end;
end;
v0.mt.__metatable = "hidden";
v0.mt.__tostring = v0.mt.tostring;
v0.mt.__add = v0.mt.add;
v0.mt.__sub = v0.mt.sub;
v0.mt.__mul = v0.mt.mul;
v0.mt.__div = v0.mt.div;
v0.mt.__pow = v0.mt.pow;
v0.mt.__unm = v0.mt.unm;
v0.mt.__eq = v0.mt.eq;
v0.mt.__le = v0.mt.le;
v0.mt.__lt = v0.mt.lt;
setmetatable(v0.mt, {
    __index = "inexistent field", 
    __newindex = "not available", 
    __metatable = "hidden"
});
v0.add = function(v46, v47, v48) --[[ Line: 209 ]] --[[ Name: add ]]
    -- upvalues: v0 (copy)
    local v49 = 0;
    local v50 = 0;
    local v51 = "+";
    local v52 = 0;
    if v46 == nil or v47 == nil or v48 == nil then
        error("Function BigNum.add: parameter nil");
    elseif v46.signal == "-" and v47.signal == "+" then
        v46.signal = "+";
        v0.sub(v47, v46, v48);
        if not rawequal(v46, v48) then
            v46.signal = "-";
        end;
        return 0;
    elseif v46.signal == "+" and v47.signal == "-" then
        v47.signal = "+";
        v0.sub(v46, v47, v48);
        if not rawequal(v47, v48) then
            v47.signal = "-";
        end;
        return 0;
    elseif v46.signal == "-" and v47.signal == "-" then
        v51 = "-";
    end;
    v52 = v48.len;
    if v46.len > v47.len then
        v49 = v46.len;
    else
        v49 = v47.len;
        local l_v47_0 = v47;
        v47 = v46;
        v46 = l_v47_0;
    end;
    for v54 = 0, v49 - 1 do
        if v47[v54] ~= nil then
            v48[v54] = v46[v54] + v47[v54] + v50;
        else
            v48[v54] = v46[v54] + v50;
        end;
        if v48[v54] >= 10000000 then
            v48[v54] = v48[v54] - 10000000;
            v50 = 1;
        else
            v50 = 0;
        end;
    end;
    if v50 == 1 then
        v48[v49] = 1;
    end;
    v48.len = v49 + v50;
    v48.signal = v51;
    for v55 = v48.len, v52 do
        v48[v55] = nil;
    end;
    return 0;
end;
v0.sub = function(v56, v57, v58) --[[ Line: 291 ]] --[[ Name: sub ]]
    -- upvalues: v0 (copy)
    local v59 = 0;
    local v60 = 0;
    local v61 = 0;
    if v56 == nil or v57 == nil or v58 == nil then
        error("Function BigNum.sub: parameter nil");
    elseif v56.signal == "-" and v57.signal == "+" then
        v56.signal = "+";
        v0.add(v56, v57, v58);
        v58.signal = "-";
        if not rawequal(v56, v58) then
            v56.signal = "-";
        end;
        return 0;
    elseif v56.signal == "-" and v57.signal == "-" then
        v56.signal = "+";
        v57.signal = "+";
        v0.sub(v57, v56, v58);
        if not rawequal(v56, v58) then
            v56.signal = "-";
        end;
        if not rawequal(v57, v58) then
            v57.signal = "-";
        end;
        return 0;
    elseif v56.signal == "+" and v57.signal == "-" then
        v57.signal = "+";
        v0.add(v56, v57, v58);
        if not rawequal(v57, v58) then
            v57.signal = "-";
        end;
        return 0;
    end;
    if v0.compareAbs(v56, v57) == 2 then
        v0.sub(v57, v56, v58);
        v58.signal = "-";
        return 0;
    else
        v59 = v56.len;
        v61 = v58.len;
        v58.len = 0;
        for v62 = 0, v59 - 1 do
            if v57[v62] ~= nil then
                v58[v62] = v56[v62] - v57[v62] - v60;
            else
                v58[v62] = v56[v62] - v60;
            end;
            if v58[v62] < 0 then
                v58[v62] = 10000000 + v58[v62];
                v60 = 1;
            else
                v60 = 0;
            end;
            if v58[v62] ~= 0 then
                v58.len = v62 + 1;
            end;
        end;
        v58.signal = "+";
        if v58.len == 0 then
            v58.len = 1;
            v58[0] = 0;
        end;
        if v60 == 1 then
            error("Error in function sub");
        end;
        for v63 = v58.len, max(v61, v59 - 1) do
            v58[v63] = nil;
        end;
        return 0;
    end;
end;
v0.mul = function(v64, v65, v66) --[[ Line: 392 ]] --[[ Name: mul ]]
    -- upvalues: v0 (copy)
    j = 0;
    local _ = v0.new();
    local v68 = 0;
    local v69 = 0;
    local l_len_0 = v66.len;
    if v64 == nil or v65 == nil or v66 == nil then
        error("Function BigNum.mul: parameter nil");
    elseif v64.signal ~= v65.signal then
        v0.mul(v64, -v65, v66);
        v66.signal = "-";
        return 0;
    end;
    v66.len = v64.len + v65.len;
    for v71 = 1, v66.len do
        v66[v71 - 1] = 0;
    end;
    for v72 = v66.len, l_len_0 do
        v66[v72] = nil;
    end;
    for v73 = 0, v64.len - 1 do
        for v74 = 0, v65.len - 1 do
            v69 = v64[v73] * v65[v74] + v69 + v66[v73 + v74];
            v66[v73 + v74] = math.mod(v69, 10000000);
            v68 = v66[v73 + v74];
            v69 = math.floor(v69 / 10000000);
        end;
        if v69 ~= 0 then
            v66[v73 + v65.len] = v69;
        end;
        v69 = 0;
    end;
    for v75 = v66.len - 1, 1, -1 do
        if v66[v75] == nil or v66[v75] == 0 then
            v66[v75] = nil;
            v66.len = v66.len - 1;
        else
            break;
        end;
    end;
    return 0;
end;
v0.div = function(v76, v77, v78, v79) --[[ Line: 465 ]] --[[ Name: div ]]
    -- upvalues: v0 (copy)
    local v80 = v0.new();
    local _ = v0.new();
    local v82 = v0.new("1");
    local v83 = v0.new("0");
    if v0.compareAbs(v77, v83) == 0 then
        error("Function BigNum.div: Division by zero");
    end;
    if v76 == nil or v77 == nil or v78 == nil or v79 == nil then
        error("Function BigNum.div: parameter nil");
    elseif v76.signal == "+" and v77.signal == "-" then
        v77.signal = "+";
        v0.div(v76, v77, v78, v79);
        v77.signal = "-";
        v78.signal = "-";
        return 0;
    elseif v76.signal == "-" and v77.signal == "+" then
        v76.signal = "+";
        v0.div(v76, v77, v78, v79);
        v76.signal = "-";
        if v79 < v83 then
            v0.add(v78, v82, v78);
            v0.sub(v77, v79, v79);
        end;
        v78.signal = "-";
        return 0;
    elseif v76.signal == "-" and v77.signal == "-" then
        v76.signal = "+";
        v77.signal = "+";
        v0.div(v76, v77, v78, v79);
        v76.signal = "-";
        if v79 < v83 then
            v0.add(v78, v82, v78);
            v0.sub(v77, v79, v79);
        end;
        v77.signal = "-";
        return 0;
    end;
    v80.len = v76.len - v77.len - 1;
    v0.change(v78, "0");
    v0.change(v79, "0");
    v0.copy(v76, v79);
    while v0.compareAbs(v79, v77) ~= 2 do
        if v79[v79.len - 1] >= v77[v77.len - 1] then
            v0.put(v80, math.floor(v79[v79.len - 1] / v77[v77.len - 1]), v79.len - v77.len);
            v80.len = v79.len - v77.len + 1;
        else
            v0.put(v80, math.floor((v79[v79.len - 1] * 10000000 + v79[v79.len - 2]) / v77[v77.len - 1]), v79.len - v77.len - 1);
            v80.len = v79.len - v77.len;
        end;
        if v79.signal ~= v77.signal then
            v80.signal = "-";
        else
            v80.signal = "+";
        end;
        v0.add(v80, v78, v78);
        v80 = v80 * v77;
        v0.sub(v79, v80, v79);
    end;
    if v79.signal == "-" then
        decr(v78);
        v0.add(v77, v79, v79);
    end;
    return 0;
end;
v0.pow = function(v84, v85) --[[ Line: 560 ]] --[[ Name: pow ]]
    -- upvalues: v0 (copy)
    local v86 = false;
    local v87 = v0.new(v85);
    local v88 = v0.new(1);
    local v89 = v0.new(v84);
    local v90 = v0.new("0");
    if v85 < v90 then
        error("Function BigNum.exp: domain error");
    elseif v85 == v90 then
        return v88;
    end;
    while true do
        if math.mod(v87[0], 2) == 0 then
            v87 = v87 / 2;
            v86 = true;
        end;
        if not v86 then
            v87 = v87 / 2;
            v88 = v89 * v88;
            if v87 == v90 then
                break;
            end;
        end;
        v86 = false;
        v89 = v89 * v89;
    end;
    return v88;
end;
v0.exp = v0.pow;
v0.gcd = function(v91, v92) --[[ Line: 602 ]] --[[ Name: gcd ]]
    -- upvalues: v0 (copy)
    local v93 = {};
    local v94 = {};
    local v95 = {};
    local v96 = {};
    local v97 = {};
    v97 = v0.new("0");
    if v91 == v97 or v92 == v97 then
        return v0.new("1");
    else
        v93 = v0.new(v91);
        v94 = v0.new(v92);
        v93.signal = "+";
        v94.signal = "+";
        v95 = v0.new();
        v96 = v0.new();
        while v97 < v94 do
            v0.div(v93, v94, v95, v96);
            local l_v94_0 = v94;
            v94 = v96;
            v96 = v93;
            v93 = l_v94_0;
        end;
        return v93;
    end;
end;
v0.mmc = v0.gcd;
v0.eq = function(v99, v100) --[[ Line: 645 ]] --[[ Name: eq ]]
    -- upvalues: v0 (copy)
    if v0.compare(v99, v100) == 0 then
        return true;
    else
        return false;
    end;
end;
v0.lt = function(v101, v102) --[[ Line: 669 ]] --[[ Name: lt ]]
    -- upvalues: v0 (copy)
    if v0.compare(v101, v102) == 2 then
        return true;
    else
        return false;
    end;
end;
v0.le = function(v103, v104) --[[ Line: 694 ]] --[[ Name: le ]]
    -- upvalues: v0 (copy)
    local v105 = -1;
    v105 = v0.compare(v103, v104);
    if v105 == 0 or v105 == 2 then
        return true;
    else
        return false;
    end;
end;
v0.compareAbs = function(v106, v107) --[[ Line: 722 ]] --[[ Name: compareAbs ]]
    if v106 == nil or v107 == nil then
        error("Function compare: parameter nil");
    elseif v106.len > v107.len then
        return 1;
    elseif v106.len < v107.len then
        return 2;
    else
        for v108 = v106.len - 1, 0, -1 do
            if v106[v108] > v107[v108] then
                return 1;
            elseif v106[v108] < v107[v108] then
                return 2;
            end;
        end;
    end;
    return 0;
end;
v0.compare = function(v109, v110) --[[ Line: 761 ]] --[[ Name: compare ]]
    local v111 = 0;
    if v109 == nil or v110 == nil then
        error("Funtion BigNum.compare: parameter nil");
    elseif v109.signal == "+" and v110.signal == "-" then
        return 1;
    elseif v109.signal == "-" and v110.signal == "+" then
        return 2;
    elseif v109.signal == "-" and v110.signal == "-" then
        v111 = 1;
    end;
    if v109.len > v110.len then
        return v111 + 1;
    elseif v109.len < v110.len then
        return 2 - v111;
    else
        for v112 = v109.len - 1, 0, -1 do
            if v109[v112] > v110[v112] then
                return v111 + 1;
            elseif v109[v112] < v110[v112] then
                return 2 - v111;
            end;
        end;
        return 0;
    end;
end;
v0.copy = function(v113, v114) --[[ Line: 793 ]] --[[ Name: copy ]]
    if v113 ~= nil and v114 ~= nil then
        for v115 = 0, v113.len - 1 do
            v114[v115] = v113[v115];
        end;
        v114.len = v113.len;
        return;
    else
        error("Function BigNum.copy: parameter nil");
        return;
    end;
end;
v0.change = function(v116, v117) --[[ Line: 824 ]] --[[ Name: change ]]
    local v118 = 0;
    local v119 = 0;
    local l_v117_0 = v117;
    local v121 = nil;
    local v122 = 0;
    if v116 == nil then
        error("BigNum.change: parameter nil");
    elseif type(v116) ~= "table" then
        error("BigNum.change: parameter error, type unexpected");
    elseif l_v117_0 == nil then
        v116.len = 1;
        v116[0] = 0;
        v116.signal = "+";
    elseif type(l_v117_0) == "table" and l_v117_0.len ~= nil then
        for v123 = 0, l_v117_0.len do
            v116[v123] = l_v117_0[v123];
        end;
        if l_v117_0.signal ~= "-" and l_v117_0.signal ~= "+" then
            v116.signal = "+";
        else
            v116.signal = l_v117_0.signal;
        end;
        v122 = v116.len;
        v116.len = l_v117_0.len;
    elseif type(l_v117_0) == "string" or type(l_v117_0) == "number" then
        if string.sub(l_v117_0, 1, 1) == "+" or string.sub(l_v117_0, 1, 1) == "-" then
            v116.signal = string.sub(l_v117_0, 1, 1);
            l_v117_0 = string.sub(l_v117_0, 2);
        else
            v116.signal = "+";
        end;
        l_v117_0 = string.gsub(l_v117_0, " ", "");
        local v124 = string.find(l_v117_0, "e");
        if v124 ~= nil then
            l_v117_0 = string.gsub(l_v117_0, "%.", "");
            local v125 = tonumber((string.sub(l_v117_0, v124 + 1)));
            if v125 ~= nil and v125 > 0 then
                v125 = tonumber(v125);
            else
                error("Function BigNum.change: string is not a valid number");
            end;
            l_v117_0 = string.sub(l_v117_0, 1, v124 - 2);
            for _ = string.len(l_v117_0), v125 do
                l_v117_0 = l_v117_0 .. "0";
            end;
        else
            v124 = string.find(l_v117_0, "%.");
            if v124 ~= nil then
                l_v117_0 = string.sub(l_v117_0, 1, v124 - 1);
            end;
        end;
        v121 = string.len(l_v117_0);
        v122 = v116.len;
        if v121 > 7 then
            local v127 = v121 - math.floor(v121 / 7) * 7;
            for v128 = 1, v121 - v127, 7 do
                v116[v118] = tonumber((string.sub(l_v117_0, -(v128 + 7 - 1), -v128)));
                if v116[v118] == nil then
                    error("Function BigNum.change: string is not a valid number");
                    v116.len = 0;
                    return 1;
                else
                    v118 = v118 + 1;
                    v119 = v119 + 1;
                end;
            end;
            if v127 ~= 0 then
                v116[v118] = tonumber((string.sub(l_v117_0, 1, v127)));
                v116.len = v119 + 1;
            else
                v116.len = v119;
            end;
            for v129 = v116.len - 1, 1, -1 do
                if v116[v129] == 0 then
                    v116[v129] = nil;
                    v116.len = v116.len - 1;
                else
                    break;
                end;
            end;
        else
            v116[v118] = tonumber(l_v117_0);
            v116.len = 1;
        end;
    else
        error("Function BigNum.change: parameter error, type unexpected");
    end;
    if v122 ~= nil then
        for v130 = v116.len, v122 do
            v116[v130] = nil;
        end;
    end;
    return 0;
end;
v0.put = function(v131, v132, v133) --[[ Line: 933 ]] --[[ Name: put ]]
    if v131 == nil then
        error("Function BigNum.put: parameter nil");
    end;
    for v134 = 0, v133 - 1 do
        v131[v134] = 0;
    end;
    v131[v133] = v132;
    for v135 = v133 + 1, v131.len do
        v131[v135] = nil;
    end;
    v131.len = v133;
    return 0;
end;
printraw = function(v136) --[[ Line: 950 ]] --[[ Name: printraw ]]
    local v137 = 0;
    if v136 == nil then
        error("Function printraw: parameter nil");
    end;
    while v136[v137] ~= nil do
        io.write("r" .. v136[v137]);
        v137 = v137 + 1;
    end;
    io.write(" len " .. v136.len);
    if v137 ~= v136.len then
        io.write(" ERRO!!!!!!!!");
    end;
    io.write("\n");
    return 0;
end;
max = function(v138, v139) --[[ Line: 969 ]] --[[ Name: max ]]
    if v139 < v138 then
        return v138;
    else
        return v139;
    end;
end;
decr = function(v140) --[[ Line: 978 ]] --[[ Name: decr ]]
    -- upvalues: v0 (copy)
    local v141 = {};
    v141 = v0.new("1");
    v0.sub(v140, v141, v140);
    return 0;
end;
return v0;