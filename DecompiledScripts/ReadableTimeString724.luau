return function(v0, v1, v2) --[[ Line: 3 ]] --[[ Name: digitalNotation ]]
    v1 = true;
    local v3 = tonumber(v0);
    if v3 <= 0 then
        return "";
    else
        local v4 = math.floor(v3 / 86400);
        local v5 = math.floor(v3 / 3600 - v4 * 24);
        local v6 = math.floor(v3 / 60 - v4 * 1440 - v5 * 60);
        local v7 = math.floor(v3 - v4 * 86400 - v5 * 3600 - v6 * 60);
        local v8 = "";
        local v9 = nil;
        local v10 = nil;
        local v11 = nil;
        local v12 = nil;
        if v1 then
            v9 = " Day";
            v10 = " Hour";
            v12 = " Min";
            v11 = " Second";
        else
            v9 = ":";
            v10 = ":";
            v12 = ":";
            v11 = "";
        end;
        if v4 > 0 then
            v8 = v4 .. v9;
            if v1 and v4 > 1 then
                v8 = v8 .. "s";
            end;
            if v5 > 0 then
                v8 = v8 .. " " .. v5 .. v10;
                if v1 and v5 > 1 then
                    v8 = v8 .. "s";
                end;
            end;
        elseif v5 > 0 then
            v8 = v5 .. v10;
            if v1 and v5 > 1 then
                v8 = v8 .. "s";
            end;
        end;
        if v6 > 0 then
            if v4 > 0 or v5 > 0 then
                v8 = v8 .. " " .. v6 .. v12;
            elseif v6 > 0 then
                v8 = v6 .. v12;
            end;
            if v1 and v6 > 1 then
                v8 = v8 .. "s";
            end;
        end;
        if v2 then
            return v8;
        else
            if v7 > 0 then
                v8 = if not (v4 <= 0 and v5 <= 0) or v6 > 0 then v8 .. " " .. v7 .. v11 else v7 .. v11;
                if v1 and v7 > 1 then
                    v8 = v8 .. "s";
                end;
            end;
            return v8;
        end;
    end;
end;