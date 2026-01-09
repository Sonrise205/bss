return {
    Stats = {
        Health = 20, 
        WalkSpeed = 16, 
        AttackPower = 40, 
        AttackRadius = 7, 
        AttackDelay = 3.5, 
        AimingPeriod = 2.8, 
        LungePower = 45, 
        LungeBackDelay = 0.8, 
        LungeAttackDuration = 1.8, 
        TargetingDistance = 20, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 2 ]] --[[ Name: lvlToHp ]]
                return 20 + math.floor((math.pow(v0 - 1, 1.5))) * 5;
            end
        }
    }, 
    HideKillAlert = true, 
    ImmuneDuringRBC = true, 
    BattlePoints = 0, 
    Bond = 1, 
    Loot = {}
};