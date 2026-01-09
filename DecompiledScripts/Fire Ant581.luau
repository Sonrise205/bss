return {
    NoAi = true, 
    Stats = {
        Health = 25, 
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
            Health = function(v0) --[[ Line: 3 ]] --[[ Name: lvlToHp ]]
                return 25 + math.floor((math.pow(v0 - 1, 1.5))) * 10;
            end
        }
    }, 
    HideKillAlert = true, 
    ImmuneDuringRBC = true, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};