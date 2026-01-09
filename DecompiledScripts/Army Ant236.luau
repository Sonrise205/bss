return {
    Stats = {
        Health = 50, 
        WalkSpeed = 9.5, 
        Defense = 3, 
        AttackPower = 40, 
        AttackRadius = 7, 
        AttackDelay = 1.8, 
        AimingPeriod = 1.3, 
        LungePower = 30, 
        LungeBackDelay = 0.25, 
        LungeAttackDuration = 0.5, 
        TargetingDistance = 12, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 2 ]] --[[ Name: lvlToHp ]]
                return 50 + math.floor((math.pow(v0 - 1, 1.55))) * 10;
            end, 
            Defense = 1
        }
    }, 
    HideKillAlert = true, 
    BattlePoints = 0, 
    ImmuneDuringRBC = true, 
    Bond = 1, 
    Loot = {}
};