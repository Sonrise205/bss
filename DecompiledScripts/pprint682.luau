local v0 = {
    VERSION = "0.1"
};
local v1 = 1;
v0.defaults = {
    depth_limit = false, 
    show_nil = true, 
    show_boolean = true, 
    show_number = true, 
    show_string = true, 
    show_table = true, 
    show_function = false, 
    show_thread = false, 
    show_userdata = false, 
    show_metatable = false, 
    show_all = false, 
    use_tostring = false, 
    filter_function = nil, 
    object_cache = "local", 
    indent_size = 2, 
    level_width = 80, 
    wrap_string = true, 
    wrap_array = false, 
    sort_keys = true
};
local v2 = {
    ["nil"] = 1, 
    boolean = 2, 
    number = 3, 
    string = 4, 
    table = 5, 
    ["function"] = 6, 
    thread = 7, 
    userdata = 8
};
local v3 = {
    ["\a"] = "\\a", 
    ["\b"] = "\\b", 
    ["\f"] = "\\f", 
    ["\n"] = "\\n", 
    ["\r"] = "\\r", 
    ["\t"] = "\\t", 
    ["\v"] = "\\v", 
    ["\\"] = "\\\\"
};
local function _(v4) --[[ Line: 45 ]] --[[ Name: escape ]]
    -- upvalues: v3 (copy)
    v4 = v4:gsub("([%c\\])", v3);
    local v5 = v4:find("\"");
    local v6 = v4:find("'");
    if v5 and v6 then
        return v4:gsub("\"", "\\\""), "\"";
    elseif v6 then
        return v4, "\"";
    else
        return v4, "'";
    end;
end;
local function _(v8) --[[ Line: 58 ]] --[[ Name: is_plain_key ]]
    local v9 = false;
    if type(v8) == "string" then
        v9 = v8:match("^[%a_][%a%d_]*$");
    end;
    return v9;
end;
local v11 = {
    table = true, 
    ["function"] = true, 
    thread = true, 
    userdata = true
};
local function v12(v13, v14, v15) --[[ Line: 73 ]] --[[ Name: cache_apperance ]]
    -- upvalues: v2 (copy), v11 (copy), v12 (copy)
    if not v14.visited_tables then
        v14.visited_tables = setmetatable({}, {
            __mode = "k"
        });
    end;
    local v16 = type(v13);
    if not v2[v16] and not v15.show_table or v2[v16] and not v15["show_" .. v16] then
        return;
    else
        if v11[v16] or v2[v16] == nil then
            if not v14[v16] then
                v14[v16] = setmetatable({}, {
                    __mode = "k"
                });
                v14[v16]._cnt = 0;
            end;
            if not v14[v16][v13] then
                v14[v16]._cnt = v14[v16]._cnt + 1;
                v14[v16][v13] = v14[v16]._cnt;
            end;
        end;
        if v16 == "table" or v2[v16] == nil then
            if v14.visited_tables[v13] == false then
                return;
            elseif v14.visited_tables[v13] == nil then
                v14.visited_tables[v13] = 1;
                for v17, v18 in pairs(v13) do
                    v12(v17, v14, v15);
                    v12(v18, v14, v15);
                end;
                local v19 = getmetatable(v13);
                if v19 and v15.show_metatable then
                    v12(v19, v14, v15);
                end;
            else
                v14.visited_tables[v13] = v14.visited_tables[v13] + 1;
                return;
            end;
        end;
        return;
    end;
end;
local function v30(v20, v21) --[[ Line: 120 ]] --[[ Name: str_natural_cmp ]]
    while true do
        if #v20 > 0 and #v21 > 0 then
            local v22, v23 = v20:find("%d+");
            local v24, v25 = v21:find("%d+");
            if not v22 or not v24 then
                return v20 < v21;
            else
                local v26 = v20:sub(1, v22 - 1);
                local v27 = v21:sub(1, v24 - 1);
                if v26 ~= v27 then
                    return v26 < v27;
                else
                    local v28 = tonumber(v20:sub(v22, v23));
                    local v29 = tonumber(v21:sub(v24, v25));
                    if v28 ~= v29 then
                        return v28 < v29;
                    else
                        v20 = v20:sub(v23 + 1);
                        v21 = v21:sub(v25 + 1);
                    end;
                end;
            end;
        else
            return v20 < v21;
        end;
    end;
end;
local function v35(v31, v32) --[[ Line: 144 ]] --[[ Name: cmp ]]
    -- upvalues: v30 (copy), v2 (copy)
    local v33 = type(v31);
    local v34 = type(v32);
    if v33 == "number" and v34 == "number" then
        return v31 < v32;
    elseif v33 == "string" and v34 == "string" then
        return (v30(v31, v32));
    elseif v33 == v34 then
        return (v30(tostring(v31), (tostring(v32))));
    else
        return (v2[v33] or 9) < (v2[v34] or 9);
    end;
end;
local function v41(v36) --[[ Line: 158 ]] --[[ Name: make_option ]]
    -- upvalues: v0 (copy), v2 (copy)
    if v36 == nil then
        v36 = {};
    end;
    for v37, v38 in pairs(v0.defaults) do
        if v36[v37] == nil then
            v36[v37] = v38;
        end;
        if v36.show_all then
            for v39, _ in pairs(v2) do
                v36["show_" .. v39] = true;
            end;
            v36.show_metatable = true;
        end;
    end;
    return v36;
end;
v0.setup = function(v42) --[[ Line: 177 ]] --[[ Name: setup ]]
    -- upvalues: v0 (copy), v41 (copy)
    v0.defaults = v41(v42);
end;
v0.pformat = function(v43, v44, v45) --[[ Line: 182 ]] --[[ Name: pformat ]]
    -- upvalues: v41 (copy), v0 (copy), v3 (copy), v1 (ref), v35 (copy), v12 (copy)
    local v46 = false;
    local v47 = false;
    local v48 = false;
    v44 = v41(v44);
    local v49 = {};
    local function v51(v50) --[[ Line: 185 ]] --[[ Name: default_printer ]]
        -- upvalues: v49 (copy)
        table.insert(v49, v50);
    end;
    v45 = v45 or v51;
    local v52 = nil;
    if v44.object_cache == "global" then
        v52 = v0._cache or {};
        v0._cache = nil;
    elseif v44.object_cache == "local" then
        v52 = {};
    end;
    local v53 = "";
    local v54 = {
        indent = "", 
        len = 0
    };
    local function _(v55) --[[ Line: 206 ]]
        -- upvalues: v45 (ref), v53 (ref)
        v45(v53);
        v53 = v55;
    end;
    local function _(v57) --[[ Line: 211 ]] --[[ Name: _indent ]]
        -- upvalues: v54 (copy)
        v54.indent = string.rep(" ", v57 + #v54.indent);
    end;
    local function _(v59) --[[ Line: 215 ]] --[[ Name: _n ]]
        -- upvalues: v45 (ref), v53 (ref), v54 (copy)
        v45(v53);
        v53 = "\n";
        local l_indent_0 = v54.indent;
        v45(v53);
        v53 = l_indent_0;
        if v59 then
            v54.indent = string.rep(" ", v59 + #v54.indent);
        end;
        v54.len = 0;
        return true;
    end;
    local function _(v62, v63) --[[ Line: 225 ]] --[[ Name: _p ]]
        -- upvalues: v54 (copy), v44 (ref), v45 (ref), v53 (ref)
        v54.len = v54.len + #v62;
        if not v63 and v54.len > v44.level_width then
            v45(v53);
            v53 = "\n";
            local l_indent_1 = v54.indent;
            v45(v53);
            v53 = l_indent_1;
            v54.len = 0;
            v45(v53);
            v53 = v62;
            v54.len = #v62;
            return;
        else
            v45(v53);
            v53 = v62;
            return;
        end;
    end;
    local v66 = {};
    local function _(v67) --[[ Line: 237 ]] --[[ Name: format ]]
        -- upvalues: v66 (copy), v44 (ref)
        local v68 = v66[type(v67)] or v66.table;
        if v44.filter_function and v44.filter_function(v67, nil, nil) then
            return "";
        else
            return v68(v67);
        end;
    end;
    local function v71(v70) --[[ Line: 247 ]] --[[ Name: tostring_formatter ]]
        return (tostring(v70));
    end;
    local function v73(v72) --[[ Line: 251 ]] --[[ Name: number_formatter ]]
        if v72 == 1e999 then
            return "[[math.huge]]";
        else
            return (tostring(v72));
        end;
    end;
    local function v75(_) --[[ Line: 255 ]] --[[ Name: nop_formatter ]]
        return "";
    end;
    local _ = function(v76, v77) --[[ Line: 259 ]] --[[ Name: make_fixed_formatter ]]
        -- upvalues: v52 (ref)
        if v77 then
            return function(v78) --[[ Line: 261 ]]
                -- upvalues: v76 (copy), v52 (ref)
                return string.format("[[%s %d]]", v76, v52[v76][v78]);
            end;
        else
            return function(_) --[[ Line: 265 ]]
                -- upvalues: v76 (copy)
                return "[[" .. v76 .. "]]";
            end;
        end;
    end;
    local function v88(v81, v82) --[[ Line: 271 ]] --[[ Name: string_formatter ]]
        -- upvalues: v3 (ref), v54 (copy), v44 (ref), v45 (ref), v53 (ref)
        local v83 = v81:gsub("([%c\\])", v3);
        local v84 = v83:find("\"");
        local v85 = v83:find("'");
        local v86, v87;
        if v84 and v85 then
            v86 = v83:gsub("\"", "\\\"");
            v87 = "\"";
        elseif v85 then
            v86 = v83;
            v87 = "\"";
        else
            v86 = v83;
            v87 = "'";
        end;
        v83 = v82 and 4 or 2;
        if v83 + #v86 + v54.len > v44.level_width then
            v45(v53);
            v53 = "\n";
            v84 = v54.indent;
            v45(v53);
            v53 = v84;
            v54.len = 0;
            if v44.wrap_string and #v86 + v83 > v44.level_width then
                v54.len = v54.len + 2;
                if v54.len > v44.level_width then
                    v45(v53);
                    v53 = "\n";
                    v84 = v54.indent;
                    v45(v53);
                    v53 = v84;
                    v54.len = 0;
                    v45(v53);
                    v53 = "[[";
                    v54.len = 2;
                else
                    v45(v53);
                    v53 = "[[";
                end;
                while #v86 + v54.len >= v44.level_width do
                    v84 = v44.level_width - v54.len;
                    v85 = string.sub(v86, 1, v84);
                    v54.len = v54.len + #v85;
                    v45(v53);
                    v53 = v85;
                    v45(v53);
                    v53 = "\n";
                    v85 = v54.indent;
                    v45(v53);
                    v53 = v85;
                    v54.len = 0;
                    v86 = string.sub(v86, v84 + 1);
                end;
                v84 = v86;
                v54.len = v54.len + #v84;
                if v54.len > v44.level_width then
                    v45(v53);
                    v53 = "\n";
                    v85 = v54.indent;
                    v45(v53);
                    v53 = v85;
                    v54.len = 0;
                    v45(v53);
                    v53 = v84;
                    v54.len = #v84;
                else
                    v45(v53);
                    v53 = v84;
                end;
                return "]]";
            end;
        end;
        return v82 and "[[" .. v86 .. "]]" or v87 .. v86 .. v87;
    end;
    local function v127(v89) --[[ Line: 294 ]] --[[ Name: table_formatter ]]
        -- upvalues: v44 (ref), v88 (copy), v52 (ref), v1 (ref), v54 (copy), v45 (ref), v53 (ref), v66 (copy), v75 (copy), v35 (ref)
        if v44.use_tostring then
            local v90 = getmetatable(v89);
            if v90 and v90.__tostring then
                return (v88(tostring(v89), true));
            end;
        end;
        local v91 = nil;
        local v92 = type(v89);
        if v44.object_cache then
            local v93 = v52.visited_tables[v89];
            local v94 = v52[v92][v89];
            if v93 == false then
                return (v88(string.format("%s %d", v92, v94), true));
            elseif v93 > 1 then
                v91 = v94;
                v52.visited_tables[v89] = false;
            end;
        end;
        local v95 = tonumber(v44.depth_limit);
        if v95 and v95 < v1 then
            if v91 then
                return string.format("[[%s %d]]...", v92, v91);
            else
                return (v88(tostring(v89), true));
            end;
        else
            local v96 = #v89;
            local v97 = false;
            v54.len = v54.len + 1;
            if v54.len > v44.level_width then
                v45(v53);
                v53 = "\n";
                local l_indent_2 = v54.indent;
                v45(v53);
                v53 = l_indent_2;
                v54.len = 0;
                v45(v53);
                v53 = "{";
                v54.len = 1;
            else
                v45(v53);
                v53 = "{";
            end;
            local l_indent_size_0 = v44.indent_size;
            v54.indent = string.rep(" ", l_indent_size_0 + #v54.indent);
            local v100;
            l_indent_size_0, v100 = string.rep(" ", v44.indent_size - 1);
            v54.len = v54.len + #l_indent_size_0;
            if not v100 and v54.len > v44.level_width then
                v45(v53);
                v53 = "\n";
                local l_indent_3 = v54.indent;
                v45(v53);
                v53 = l_indent_3;
                v54.len = 0;
                v45(v53);
                v53 = l_indent_size_0;
                v54.len = #l_indent_size_0;
            else
                v45(v53);
                v53 = l_indent_size_0;
            end;
            if v91 then
                l_indent_size_0, v100 = string.format("--[[%s %d]] ", v92, v91);
                v54.len = v54.len + #l_indent_size_0;
                if not v100 and v54.len > v44.level_width then
                    v45(v53);
                    v53 = "\n";
                    local l_indent_4 = v54.indent;
                    v45(v53);
                    v53 = l_indent_4;
                    v54.len = 0;
                    v45(v53);
                    v53 = l_indent_size_0;
                    v54.len = #l_indent_size_0;
                else
                    v45(v53);
                    v53 = l_indent_size_0;
                end;
            end;
            for v103 = 1, v96 do
                local v104 = v89[v103];
                if v66[type(v104)] ~= v75 and (not v44.filter_function or not v44.filter_function(v104, v103, v89)) then
                    if v44.wrap_array then
                        v45(v53);
                        v53 = "\n";
                        local l_indent_5 = v54.indent;
                        v45(v53);
                        v53 = l_indent_5;
                        v54.len = 0;
                        v97 = true;
                    end;
                    v1 = v1 + 1;
                    local v106 = v66[type(v104)] or v66.table;
                    local v107 = (v44.filter_function and v44.filter_function(v104, nil, nil) and "" or v106(v104)) .. ", ";
                    v54.len = v54.len + #v107;
                    if v54.len > v44.level_width then
                        v45(v53);
                        v53 = "\n";
                        local l_indent_6 = v54.indent;
                        v45(v53);
                        v53 = l_indent_6;
                        v54.len = 0;
                        v45(v53);
                        v53 = v107;
                        v54.len = #v107;
                    else
                        v45(v53);
                        v53 = v107;
                    end;
                    v1 = v1 - 1;
                end;
            end;
            l_indent_size_0 = function(v109) --[[ Line: 353 ]] --[[ Name: is_hash_key ]]
                -- upvalues: v96 (copy)
                local v110 = tonumber(v109);
                if v110 ~= v109 or v96 < v110 then
                    return true;
                else
                    return;
                end;
            end;
            v100 = function(v111, v112, v113) --[[ Line: 360 ]] --[[ Name: print_kv ]]
                -- upvalues: v66 (ref), v75 (ref), v44 (ref), v97 (ref), v45 (ref), v53 (ref), v54 (ref), v1 (ref)
                if v66[type(v112)] == v75 or v66[type(v111)] == v75 or v44.filter_function and v44.filter_function(v112, v111, v113) then
                    return;
                else
                    v45(v53);
                    v53 = "\n";
                    local l_indent_7 = v54.indent;
                    v45(v53);
                    v53 = l_indent_7;
                    v54.len = 0;
                    v97 = true;
                    local v115 = false;
                    if type(v111) == "string" then
                        v115 = v111:match("^[%a_][%a%d_]*$");
                    end;
                    if v115 then
                        v54.len = v54.len + #v111;
                        v45(v53);
                        v53 = v111;
                    else
                        v54.len = v54.len + 1;
                        if v54.len > v44.level_width then
                            v45(v53);
                            v53 = "\n";
                            v115 = v54.indent;
                            v45(v53);
                            v53 = v115;
                            v54.len = 0;
                            v45(v53);
                            v53 = "[";
                            v54.len = 1;
                        else
                            v45(v53);
                            v53 = "[";
                        end;
                        l_indent_7 = v66[type(v111)] or v66.table;
                        v115 = v44.filter_function and v44.filter_function(v111, nil, nil) and "" or l_indent_7(v111);
                        if string.match(v115, "%[%[") then
                            l_indent_7 = " " .. v115 .. " ";
                            v54.len = v54.len + #l_indent_7;
                            v45(v53);
                            v53 = l_indent_7;
                        else
                            v54.len = v54.len + #v115;
                            v45(v53);
                            v53 = v115;
                        end;
                        v54.len = v54.len + 1;
                        if v54.len > v44.level_width then
                            v45(v53);
                            v53 = "\n";
                            l_indent_7 = v54.indent;
                            v45(v53);
                            v53 = l_indent_7;
                            v54.len = 0;
                            v45(v53);
                            v53 = "]";
                            v54.len = 1;
                        else
                            v45(v53);
                            v53 = "]";
                        end;
                    end;
                    v54.len = v54.len + 3;
                    v45(v53);
                    v53 = " = ";
                    v1 = v1 + 1;
                    l_indent_7 = v66[type(v112)] or v66.table;
                    v115 = v44.filter_function and v44.filter_function(v112, nil, nil) and "" or l_indent_7(v112);
                    v54.len = v54.len + #v115;
                    v45(v53);
                    v53 = v115;
                    v1 = v1 - 1;
                    v54.len = v54.len + 1;
                    v45(v53);
                    v53 = ",";
                    return;
                end;
            end;
            if v44.sort_keys then
                local v116 = {};
                for v117, _ in pairs(v89) do
                    local v119 = tonumber(v117);
                    if v119 ~= v117 or v96 < v119 or nil then
                        table.insert(v116, v117);
                    end;
                end;
                table.sort(v116, v35);
                for _, v121 in ipairs(v116) do
                    v100(v121, v89[v121], v89);
                end;
            else
                for v122, v123 in pairs(v89) do
                    local v124 = tonumber(v122);
                    if v124 ~= v122 or v96 < v124 or nil then
                        v100(v122, v123, v89);
                    end;
                end;
            end;
            if v44.show_metatable then
                local v125 = getmetatable(v89);
                if v125 then
                    v100("__metatable", v125, v89);
                end;
            end;
            local v126 = -v44.indent_size;
            v54.indent = string.rep(" ", v126 + #v54.indent);
            v53 = string.gsub(v53, "^ +$", "");
            v53 = string.gsub(v53, ",%s*$", " ");
            if v97 then
                v45(v53);
                v53 = "\n";
                v126 = v54.indent;
                v45(v53);
                v53 = v126;
                v54.len = 0;
            end;
            v54.len = v54.len + 1;
            if v54.len > v44.level_width then
                v45(v53);
                v53 = "\n";
                v126 = v54.indent;
                v45(v53);
                v53 = v126;
                v54.len = 0;
                v45(v53);
                v53 = "}";
                v54.len = 1;
            else
                v45(v53);
                v53 = "}";
            end;
            return "";
        end;
    end;
    v66["nil"] = v44.show_nil and v71 or v75;
    v66.boolean = v44.show_boolean and v71 or v75;
    v66.number = v44.show_number and v73 or v75;
    local v128;
    if v44.show_function then
        if v44.object_cache then
            local v129 = "function";
            local l_v129_0 = v129 --[[ copy: 22 -> 30 ]];
            v128 = function(v131) --[[ Line: 261 ]]
                -- upvalues: l_v129_0 (copy), v52 (ref)
                return string.format("[[%s %d]]", l_v129_0, v52[l_v129_0][v131]);
            end;
        else
            local v132 = "function";
            local l_v132_0 = v132 --[[ copy: 22 -> 29 ]];
            v128 = function(_) --[[ Line: 265 ]]
                -- upvalues: l_v132_0 (copy)
                return "[[" .. l_v132_0 .. "]]";
            end;
        end;
        v46 = v128;
    end;
    if not v46 then
        v128 = v75;
    end;
    v46 = false;
    v66["function"] = v128;
    if v44.show_thread then
        if v44.object_cache then
            local v135 = "thread";
            local l_v135_0 = v135 --[[ copy: 22 -> 28 ]];
            v128 = function(v137) --[[ Line: 261 ]]
                -- upvalues: l_v135_0 (copy), v52 (ref)
                return string.format("[[%s %d]]", l_v135_0, v52[l_v135_0][v137]);
            end;
        else
            local v138 = "thread";
            local l_v138_0 = v138 --[[ copy: 22 -> 27 ]];
            v128 = function(_) --[[ Line: 265 ]]
                -- upvalues: l_v138_0 (copy)
                return "[[" .. l_v138_0 .. "]]";
            end;
        end;
        v47 = v128;
    end;
    if not v47 then
        v128 = v75;
    end;
    v47 = false;
    v66.thread = v128;
    if v44.show_userdata then
        if v44.object_cache then
            local v141 = "userdata";
            local l_v141_0 = v141 --[[ copy: 22 -> 26 ]];
            v128 = function(v143) --[[ Line: 261 ]]
                -- upvalues: l_v141_0 (copy), v52 (ref)
                return string.format("[[%s %d]]", l_v141_0, v52[l_v141_0][v143]);
            end;
        else
            local v144 = "userdata";
            local l_v144_0 = v144 --[[ copy: 22 -> 25 ]];
            v128 = function(_) --[[ Line: 265 ]]
                -- upvalues: l_v144_0 (copy)
                return "[[" .. l_v144_0 .. "]]";
            end;
        end;
        v48 = v128;
    end;
    if not v48 then
        v128 = v75;
    end;
    v48 = false;
    v66.userdata = v128;
    v66.string = v44.show_string and v88 or v75;
    v66.table = v44.show_table and v127 or v75;
    if v44.object_cache then
        v12(v43, v52, v44);
    end;
    local v147 = v66[type(v43)] or v66.table;
    local v148;
    if v44.filter_function and v44.filter_function(v43, nil, nil) then
        v128 = "";
        v148 = nil;
    else
        local v149, v150 = v147(v43);
        v128 = v149;
        v148 = v150;
    end;
    v54.len = v54.len + #v128;
    if not v148 and v54.len > v44.level_width then
        v45(v53);
        v53 = "\n";
        v147 = v54.indent;
        v45(v53);
        v53 = v147;
        v54.len = 0;
        v45(v53);
        v53 = v128;
        v54.len = #v128;
    else
        v45(v53);
        v53 = v128;
    end;
    v45(v53);
    if v44.object_cache == "global" then
        v0._cache = v52;
    end;
    return table.concat(v49);
end;
v0.pprint = function(...) --[[ Line: 454 ]] --[[ Name: pprint ]]
    -- upvalues: v0 (copy)
    local v151 = {
        ...
    };
    for v152 = 1, select("#", ...) do
        v0.pformat(v151[v152], nil, print);
    end;
end;
setmetatable(v0, {
    __call = function(_, ...) --[[ Line: 466 ]] --[[ Name: __call ]]
        -- upvalues: v0 (copy)
        v0.pprint(...);
    end
});
return v0;