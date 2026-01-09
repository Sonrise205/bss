return {
    Behavior = "ChickLoop", 
    AttackAllPlayers = true, 
    Stats = {
        Health = 12, 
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
                return math.floor(math.floor(math.pow(v0, 3) * 5) / 5) * 2 + 10;
            end, 
            WalkSpeed = 1
        }
    }, 
    DefeatMessage = "\240\159\144\163 Captured Hostage Chick! \240\159\144\163", 
    Timeout = 30, 
    ShowTimer = true, 
    TimeoutMsg = "\240\159\144\163 The Hostage Chick got away! \240\159\144\163", 
    OnTimeout = function(v1) --[[ Line: 67 ]] --[[ Name: OnTimeout ]]
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(v1);
    end, 
    OnDeath = function(v2, _, v4) --[[ Line: 75 ]] --[[ Name: OnDeath ]]
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(v2, v4);
    end, 
    BattlePoints = 0, 
    Bond = 0
};