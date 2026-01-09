return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    local v1 = require(game.ReplicatedStorage.ClientStatTools);
    if not v1.CheckReqs(v0) then
        return "Is this unsightly scaffolding supposed to be celebrating something?", "Red", true, true;
    else
        local v2 = v1.GetCache();
        local v3 = 1;
        if v2.MiscInfo.RoboInvasions then
            local l_RoboPartyInvasion_0 = v2.MiscInfo.RoboInvasions.RoboPartyInvasion;
            if l_RoboPartyInvasion_0 then
                v3 = l_RoboPartyInvasion_0.Rank or 1;
            end;
        end;
        return "Serve up a Robo Party\n(Rank " .. v3 .. ")", nil, nil, false;
    end;
end;