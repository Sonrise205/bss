return {
    Behavior = "ChickLoop", 
    AttackAllPlayers = true, 
    Stats = {
        Health = ({
            ["1"] = 5, 
            ["2"] = 10, 
            ["3"] = 15, 
            ["4"] = 20, 
            ["5"] = 50
        })["" .. 1] or 7, 
        WalkSpeed = 18, 
        AttackPower = 0, 
        AttackRadius = 4.5, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 3, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 3 ]] --[[ Name: lvlToHp ]]
                local v1 = ({
                    ["1"] = 5, 
                    ["2"] = 10, 
                    ["3"] = 15, 
                    ["4"] = 20, 
                    ["5"] = 50
                })["" .. v0];
                if v1 then
                    return v1;
                else
                    return math.floor(math.floor(math.pow(v0, 3) * 5) / 5) * 2 + 5;
                end;
            end, 
            WalkSpeed = 1
        }
    }, 
    DefeatMessage = "\240\159\144\163 Captured Chick! \240\159\144\163", 
    DefeatMessageColor = "EggHunt", 
    Timeout = 30, 
    ShowTimer = true, 
    TimeoutMsg = "\240\159\144\163 The Chick got away! \240\159\144\163", 
    OnTimeout = function(v2) --[[ Line: 79 ]] --[[ Name: OnTimeout ]]
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(v2);
    end, 
    OnDeath = function(v3, _, v5) --[[ Line: 87 ]] --[[ Name: OnDeath ]]
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(v3, v5);
    end, 
    BattlePoints = 0, 
    Bond = 0
};