return {
    NoAi = true, 
    AttackAllPlayers = true, 
    Stats = {
        Health = 500, 
        WalkSpeed = 10, 
        AttackPower = 30, 
        AttackRadius = 4.5, 
        Defense = 1, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 300, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 4 ]] --[[ Name: lvlToHp ]]
                return math.floor(math.floor(math.pow(v0, 1.5) * 10) / 10) * 300 + 200;
            end, 
            AttackPower = 2
        }
    }, 
    Timeout = 30, 
    ShowTimer = true, 
    BattlePoints = 20, 
    Bond = function(v1) --[[ Line: 128 ]] --[[ Name: Bond ]]
        return math.floor((50 + 50 * v1 + math.pow(v1 - 1, 2.2) * 10) * 1.5 / 50 + 0.5) * 50;
    end, 
    LootGlobal = true, 
    Loot = {}, 
    IncrementTagsOnDefeat = {
        "AphidsDefeated"
    }
};