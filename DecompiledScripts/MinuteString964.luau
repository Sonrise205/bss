return function(v0) --[[ Line: 3 ]] --[[ Name: digitalNotation ]]
    local v1 = tonumber(v0);
    if v1 <= 0 then
        return "0";
    else
        local v2 = math.floor(v1 / 86400);
        local v3 = math.floor(v1 / 3600 - v2 * 24);
        local v4 = math.floor(v1 / 60 - v2 * 1440 - v3 * 60);
        local v5 = nil;
        if v2 > 0 then
            v5 = v2 .. ":";
            if v3 <= 9 then
                v5 = v5 .. "0";
            end;
            v5 = v5 .. v3 .. ":";
        else
            v5 = v3 .. ":";
        end;
        if v2 > 0 or v3 > 0 then
            if v4 <= 9 then
                v5 = v5 .. "0";
            end;
            return v5 .. v4;
        else
            if v4 > 0 then
                v5 = v4 .. "m";
            end;
            return v5;
        end;
    end;
end;