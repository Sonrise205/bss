return function(v0, v1) --[[ Line: 3 ]] --[[ Name: digitalNotation ]]
    local v2 = tonumber(v0);
    if v2 <= 0 then
        return "";
    else
        local v3 = math.floor(v2 / 86400);
        local v4 = math.floor(v2 / 3600 - v3 * 24);
        local v5 = math.floor(v2 / 60 - v3 * 1440 - v4 * 60);
        local v6 = math.floor(v2 - v3 * 86400 - v4 * 3600 - v5 * 60);
        local v7 = nil;
        local v8 = nil;
        local v9 = nil;
        local v10 = nil;
        local v11 = nil;
        if v1 then
            v8 = "d";
            v9 = "h";
            v11 = "m";
            v10 = "s";
        else
            v8 = ":";
            v9 = ":";
            v11 = ":";
            v10 = "";
        end;
        if v3 > 0 then
            v7 = v3 .. v8;
            if v4 <= 9 then
                v7 = v7 .. "0";
            end;
            v7 = v7 .. v4 .. v9;
        else
            v7 = v4 .. v9;
        end;
        if v3 > 0 or v4 > 0 then
            if v5 <= 9 then
                v7 = v7 .. "0";
            end;
            v7 = v7 .. v5 .. v11;
        elseif v5 > 0 then
            v7 = v5 .. v11;
        end;
        if v3 > 0 or v4 > 0 or v5 > 0 then
            if v6 <= 9 then
                v7 = v7 .. "0";
            end;
            return v7 .. v6 .. v10;
        else
            return v6 .. "s";
        end;
    end;
end;