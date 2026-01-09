return {
    SelectFromMap = function(v0, v1, v2) --[[ Line: 4 ]] --[[ Name: SelectFromMap ]]
        if not v1 then
            v1 = math.random;
        end;
        if not v2 then
            v2 = 0;
            for _, v4 in pairs(v0) do
                v2 = v2 + v4;
            end;
        end;
        local v5 = v1() * v2;
        for v6, v7 in pairs(v0) do
            v5 = v5 - v7;
            if v5 <= 0 then
                return v6;
            end;
        end;
        for v8, _ in pairs(v0) do
            return v8;
        end;
    end, 
    SelectFromOrderedList = function(v10, v11, v12) --[[ Line: 44 ]] --[[ Name: SelectFromOrderedList ]]
        if not v11 then
            v11 = math.random;
        end;
        if not v12 then
            v12 = 0;
            for _, v14 in ipairs(v10) do
                v12 = v12 + v14[2];
            end;
        end;
        local v15 = v11() * v12;
        for _, v17 in ipairs(v10) do
            v15 = v15 - v17[2];
            if v15 <= 0 then
                return v17[1];
            end;
        end;
        return v10[1][1];
    end
};