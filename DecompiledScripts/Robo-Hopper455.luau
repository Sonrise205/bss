return {
    Stats = {
        Health = 1000, 
        WalkSpeed = 16, 
        AttackPower = 20, 
        AttackRadius = 15, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 40, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 16, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 4 ]] --[[ Name: lvlToHp ]]
                return 500 + math.floor((math.pow(v0 - 1, 2))) * 500;
            end
        }
    }, 
    AttackAllPlayers = true, 
    BattlePoints = 1, 
    Bond = 10, 
    Behavior = "FieldHopper", 
    Loot = {}
};