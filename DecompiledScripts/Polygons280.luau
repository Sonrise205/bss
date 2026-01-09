return {
    PointWithinArea = function(v0, v1) --[[ Line: 5 ]] --[[ Name: PointWithinArea ]]
        local v2 = nil;
        for v3 = 1, #v1 do
            local v4 = v1[v3];
            local v5 = (v1[v3 == #v1 and 1 or v3 + 1] - v4):Cross(v0 - v4).Y > 0;
            if v2 ~= nil and v5 ~= v2 then
                return false;
            else
                v2 = v5;
            end;
        end;
        return true;
    end, 
    RectFromLine = function(v6, v7, v8) --[[ Line: 21 ]] --[[ Name: RectFromLine ]]
        local v9 = (v7 - v6).Unit:Cross((Vector3.new(0, 1, 0, 0))) * v8 * 0.5;
        return {
            v6 - v9, 
            v6 + v9, 
            v7 + v9, 
            v7 - v9
        };
    end
};