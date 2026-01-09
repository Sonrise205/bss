return {
    Stats = {
        Health = 250000, 
        WalkSpeed = 25, 
        AttackPower = 180, 
        AttackRadius = 25, 
        Defense = 5, 
        AttackDelay = 3.5, 
        AimingPeriod = 2.8, 
        LungePower = 40, 
        LungeBackDelay = 0.6, 
        LungeAttackDuration = 1.2, 
        TargetingDistance = 16, 
        RespawnCooldown = 129600
    }, 
    BattlePoints = 400, 
    Bond = 2500, 
    Behavior = "CoconutCrabLoop", 
    Timeout = 7200, 
    ShowTimer = true, 
    Boss = true, 
    Solo = true, 
    ImmuneDuringRBC = true, 
    AggroDist = 100, 
    UpdateGatesOnKill = true, 
    LootDropType = "FieldScatter", 
    OnDeath = function(v0, v1, _) --[[ Line: 54 ]] --[[ Name: OnDeath ]]
        local v3 = require(game.ServerStorage.PlayerTools);
        local v4 = v3.GetStats(v0);
        if not v4 then
            return;
        else
            if not v4.Challenges then
                v4.Challenges = {};
            end;
            local v5 = require(game.ReplicatedStorage.ChallengeTools);
            local v6 = v5.GetScore(v4, "CoconutCrab", nil, nil, true);
            local v7 = require(game.ReplicatedStorage.TimeString);
            local v8 = "You defeated Coconut Crab in " .. v7(v1);
            if v6 then
                if v1 < v6 then
                    v8 = v8 .. " (New record!)";
                    v6 = v1;
                else
                    v8 = v8 .. " (Record: " .. v7(v6) .. ")";
                end;
            else
                v6 = v1;
                v8 = v8 .. " (New record!)";
            end;
            v5.RegisterScore(v4, "CoconutCrab", v6, v0, true);
            local v9 = require(game.ReplicatedStorage.Events);
            local v10 = require(game.ServerStorage.StatObfuscater)(v4);
            v9.ServerCall("ServerSystemEvent", v0, "CacheReset", v10);
            v3.Alert(v0, v8);
            return;
        end;
    end
};