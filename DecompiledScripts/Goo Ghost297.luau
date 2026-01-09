return {
    NoAi = true, 
    NoTimeout = true, 
    Stats = {
        Health = 2000, 
        WalkSpeed = 10, 
        AttackPower = 40, 
        AttackRadius = 4.5, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 4 ]] --[[ Name: lvlDec ]]
                return math.floor(math.floor(math.pow(v0, 1.6) * 100) / 100) * 500;
            end
        }
    }, 
    HideKillAlert = true, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};