return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 13 ]] --[[ Name: Check ]]
        if not v2 or not v1 then
            return false;
        else
            local l_EquippedCollector_0 = v2.EquippedCollector;
            if not l_EquippedCollector_0 then
                return false;
            else
                local v4 = v1.Collectors or {
                    v1.Collector
                };
                for _, v6 in ipairs(v4) do
                    if v6 == l_EquippedCollector_0 then
                        return true;
                    end;
                end;
                return false;
            end;
        end;
    end
};