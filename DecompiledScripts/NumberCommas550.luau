local function v1(v0) --[[ Line: 7 ]] --[[ Name: strCommas ]]
    return #v0 % 3 == 0 and v0:reverse():gsub("(%d%d%d)", "%1,"):reverse():sub(2) or v0:reverse():gsub("(%d%d%d)", "%1,"):reverse();
end;
return function(v2) --[[ Line: 13 ]] --[[ Name: addComas ]]
    -- upvalues: v1 (copy)
    if type(v2) == "number" then
        v2 = if v2 > 99999999999999 then tostring((require(game.ReplicatedStorage.Utils.BigNum).new(v2))) else "" .. math.floor(v2 + 0.5);
    end;
    if string.len(v2) > 1 and string.byte(v2) == 45 then
        v2 = string.sub(v2, 2);
        return "-" .. v1(v2);
    else
        return (v1(v2));
    end;
end;