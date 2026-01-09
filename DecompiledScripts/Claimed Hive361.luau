return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return "Claim a Hive";
    end, 
    Check = function(_, v2) --[[ Line: 13 ]] --[[ Name: Check ]]
        return v2.Transient and v2.Transient.ClaimedHive;
    end
};