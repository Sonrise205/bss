local function _(v0) --[[ Line: 3 ]] --[[ Name: lvlToHp ]]
    return (math.floor(math.floor(math.pow(v0, 3) * 5) / 5) * 2 + 10) * 75 + 50000;
end;
return {
    Behavior = "MondoChickLoop", 
    AttackAllPlayers = true, 
    Stats = {
        Health = 300000, 
        WalkSpeed = 12, 
        AttackPower = 75, 
        AttackRadius = 16, 
        Defense = 0, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 3, 
        LevelBonuses = {
            Health = 0, 
            WalkSpeed = 1
        }
    }, 
    Boss = true, 
    HealthDPS = 333, 
    Timeout = 900, 
    ShowTimer = true, 
    ImmuneDuringRBC = true, 
    TimeoutMsg = "\240\159\144\163 The Mondo Chick got away! \240\159\144\163", 
    LootDropType = "FieldScatter", 
    LootGlobal = true, 
    TrackTypeKillTime = true, 
    OnTimeout = function(v2) --[[ Line: 75 ]] --[[ Name: OnTimeout ]]
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(v2);
    end, 
    OnDeath = function(v3, _, v5) --[[ Line: 83 ]] --[[ Name: OnDeath ]]
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(v3, v5);
    end, 
    AggroDist = 60, 
    BattlePoints = 0, 
    Bond = 0
};