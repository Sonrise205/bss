local function v1(v0) --[[ Line: 4 ]] --[[ Name: lvlDec ]]
    return math.floor(math.floor(math.pow(v0, 1.7) * 100) / 100) * 1000 * 2;
end;
return {
    NoAi = true, 
    NoTimeout = true, 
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
    Boss = true, 
    HideKillAlert = true, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};