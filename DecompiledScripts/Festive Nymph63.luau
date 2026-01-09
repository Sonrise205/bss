return {
    NoAi = true, 
    AttackAllPlayers = true, 
    Stats = {
        Health = 50, 
        WalkSpeed = 7, 
        AttackPower = 10, 
        AttackRadius = 4.5, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 4 ]] --[[ Name: lvlToHp ]]
                return 50 + math.floor((math.pow(v0 - 1, 1.7))) * 20;
            end, 
            WalkSpeed = 1, 
            AttackPower = 2
        }
    }, 
    HideKillAlert = true, 
    ImmuneDuringRBC = true, 
    BattlePoints = 0, 
    Bond = 250, 
    LootGlobal = true, 
    LootExact = true, 
    LootHeightOffet = -1
};