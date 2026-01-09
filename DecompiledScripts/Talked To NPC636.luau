return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        return v2.NPCs[v1.NPC] ~= nil;
    end
};