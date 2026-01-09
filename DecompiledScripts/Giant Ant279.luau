return {
    NoAi = true, 
    Stats = {
        Health = 600, 
        WalkSpeed = 8, 
        AttackPower = 60, 
        AttackRadius = 12, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 2 ]] --[[ Name: lvlToHp ]]
                return 400 + math.floor((math.pow(v0 - 1, 1.65))) * 100;
            end
        }
    }, 
    HideKillAlert = true, 
    ImmuneDuringRBC = true, 
    BattlePoints = 0, 
    Bond = 3, 
    Loot = {}
};