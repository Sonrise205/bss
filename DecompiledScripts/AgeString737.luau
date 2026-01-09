return function(v0, v1) --[[ Line: 3 ]] --[[ Name: digitalNotation ]]
    local v2 = tonumber(v0);
    local v3 = math.floor(v2 / 86400);
    local v4 = math.floor(v2 / 3600 - v3 * 24);
    if v3 < 1 then
        if v4 < 1 then
            if not v1 then
                return "Newborn";
            else
                local v5 = math.floor(v2 / 60 + 0.5);
                if v5 == 1 then
                    return "1 Minute";
                else
                    return v5 .. " Minutes";
                end;
            end;
        elseif v4 == 1 then
            if not v1 then
                return "1 Hour";
            else
                local v6 = math.floor(v2 / 60 + 0.5) - 60;
                if v6 > 0 then
                    local _ = nil;
                    return "1 Hour, " .. (v6 == 1 and "1 Minute" or v6 .. " Minutes");
                else
                    return "1 Hour";
                end;
            end;
        else
            local v8 = v4 .. " Hours";
            if not v1 then
                return v8;
            else
                local v9 = math.floor(v2 / 60 + 0.5) - v4 * 60;
                if v9 > 0 then
                    local _ = nil;
                    return v8 .. ", " .. (v9 == 1 and "1 Minute" or v9 .. " Minutes");
                else
                    return v8;
                end;
            end;
        end;
    else
        local v11 = math.floor(v3 / 7);
        if v11 < 1 then
            local v12 = v3 .. " Day";
            if v3 > 1 then
                v12 = v12 .. "s";
            end;
            if v4 > 0 then
                if v4 == 1 then
                    return v12 .. ", 1 Hour";
                else
                    return v12 .. ", " .. v4 .. " Hours";
                end;
            end;
        end;
        local v13 = v11 .. " Week";
        if v11 > 1 then
            v13 = v13 .. "s";
        end;
        local v14 = math.floor(v11 / 4);
        if v14 < 1 then
            local v15 = v3 - v11 * 7;
            if v15 > 0 then
                if v15 == 1 then
                    return v13 .. ", 1 Day";
                else
                    return v13 .. ", " .. v15 .. " Days";
                end;
            elseif v4 > 0 then
                if v4 == 1 then
                    return v13 .. ", 1 Hour";
                else
                    return v13 .. ", " .. v4 .. " Hours";
                end;
            else
                return v13;
            end;
        else
            local v16 = v14 .. " Month";
            if v14 > 1 then
                v16 = v16 .. "s";
            end;
            local v17 = math.floor(v14 / 12);
            if v17 < 1 then
                local v18 = v11 - v14 * 4;
                if v18 > 0 then
                    if v18 == 1 then
                        return v16 .. ", 1 Week";
                    else
                        return v16 .. ", " .. v18 .. " Weeks";
                    end;
                else
                    return v16;
                end;
            else
                local v19 = v14 - v17 * 12;
                local v20 = v17 .. " Year";
                if v17 > 1 then
                    v20 = v20 .. "s";
                end;
                if v19 > 0 then
                    if v19 == 1 then
                        return v20 .. ", 1 Month";
                    else
                        return v20 .. ", " .. v19 .. " Months";
                    end;
                else
                    return v20;
                end;
            end;
        end;
    end;
end;