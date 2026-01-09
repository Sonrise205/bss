round = function(v0, v1) --[[ Line: 1 ]] --[[ Name: round ]]
    if v1 and v1 > 0 then
        local v2 = 10 ^ v1;
        return math.floor(v0 * v2 + 0.5) / v2;
    else
        return (math.floor(v0 + 0.5));
    end;
end;
return round;