return {
    NoAi = true, 
    NoTimeout = true, 
    Stats = {
        Health = 1250, 
        WalkSpeed = 30, 
        AttackPower = 20, 
        AttackRadius = 15, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 4 ]] --[[ Name: lvlToHp ]]
                return math.floor(math.floor(math.pow(v0, 2.5) * 100) / 100) * 750 + 500;
            end, 
            AttackPower = 2, 
            WalkSpeed = 4
        }
    }, 
    Boss = true, 
    AttackAllPlayers = true, 
    ImmuneDuringRBC = true, 
    HideKillAlert = true, 
    AggroDist = 50, 
    BattlePoints = 0, 
    Bond = 0
};