return {
    Behavior = "ChickLoop", 
    AttackAllPlayers = true, 
    Stats = {
        Health = math.floor(1.5 * 0.1 + 0.5) + 5, 
        WalkSpeed = 16, 
        AttackPower = 0, 
        AttackRadius = 4.5, 
        AttackDelay = 4, 
        AimingPeriod = 3, 
        LungePower = 50, 
        LungeBackDelay = 0.55, 
        LungeAttackDuration = 1.1, 
        TargetingDistance = 20, 
        RespawnCooldown = 3, 
        LevelBonuses = {
            Health = function(v0) --[[ Line: 3 ]] --[[ Name: lvlToHp ]]
                return math.floor(math.floor(math.floor(math.pow(v0, 3) * 5) / 5) * 1.5 * 0.1 + 0.5) + 5;
            end, 
            WalkSpeed = 0.8
        }
    }, 
    DefeatMessage = "\240\159\144\163 Captured Spotted Chick! \240\159\144\163", 
    DefeatMessageColor = "EggHunt", 
    Timeout = 14400, 
    TimeoutMsg = "\240\159\144\163 The Spotted Chick got away! \240\159\144\163", 
    EggTextureID = "rbxassetid://2871822219", 
    GuiMaxDistance = 100, 
    OnTimeout = function(v1) --[[ Line: 70 ]] --[[ Name: OnTimeout ]]
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(v1);
    end, 
    OnDeath = function(v2, _, v4) --[[ Line: 78 ]] --[[ Name: OnDeath ]]
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(v2, v4);
    end, 
    BattlePoints = 0, 
    Bond = 0, 
    LootGlobal = true
};