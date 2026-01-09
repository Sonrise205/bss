return function(v0) --[[ Line: 1 ]] --[[ Name: percentStr ]]
    local v1 = math.floor(math.abs(v0) * 10000 + 0.5) / 100;
    if v0 < 0 then
        return "-" .. v1 .. "%";
    else
        return "+" .. v1 .. "%";
    end;
end;