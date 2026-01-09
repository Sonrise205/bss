return {
    Behavior = "WeevilLoop", 
    AttackAllPlayers = true, 
    NpcActorAiRoot = "WeevilRoot", 
    NpcActorInit = function(_) --[[ Line: 9 ]] --[[ Name: NpcActorInit ]]

    end, 
    Stats = {
        Health = 1000, 
        WalkSpeed = 16, 
        AttackPower = 15, 
        AttackRadius = 10, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 40, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 16, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = 8
        }
    }, 
    HostageChickChance = 0.01, 
    BattlePoints = 1, 
    Bond = 5
};