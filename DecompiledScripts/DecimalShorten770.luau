local _ = {};
return function(v1, v2) --[[ Line: 3 ]]
    if not v2 then
        v2 = 100;
    end;
    return math.round(v1 * v2) / v2;
end;