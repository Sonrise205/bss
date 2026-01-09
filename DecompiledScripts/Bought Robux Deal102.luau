return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        return (v2.RobuxPurchases[v1.Name] or 0) > 0;
    end
};