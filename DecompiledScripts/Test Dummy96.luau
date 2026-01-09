local function v1(_) --[[ Line: 4 ]] --[[ Name: lvlToHealth ]]
    return 5000;
end;
return {
    NoAi = true, 
    Stats = {
        Health = v1, 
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
            Health = v1
        }
    }, 
    Timeout = 3600, 
    ShowTimer = false, 
    HideKillAlert = true, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};