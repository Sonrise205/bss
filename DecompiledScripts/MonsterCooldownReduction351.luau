return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, _) --[[ Line: 5 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "-" .. math.floor(l_Value_0 * 100) .. "%";
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = v4 .. " Monster Respawn Time";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, v7, v8, v9) --[[ Line: 27 ]] --[[ Name: Effect ]]
        require(game.ServerStorage.MonsterManager):InitPlayerCooldowns(v7);
        require(game.ReplicatedStorage.Events).ServerCall("ServerMonsterEvent", v7, {
            Action = "RefreshCooldowns", 
            MonsterTimes = v8.MonsterTimes, 
            CooldownReduction = v9
        });
    end
};