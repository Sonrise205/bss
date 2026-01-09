local function v2(v0) --[[ Line: 2 ]] --[[ Name: lvlToHp ]]
    local v1 = {
        500, 
        1500, 
        3000, 
        6000, 
        10000, 
        20000, 
        40000, 
        50000, 
        70000, 
        100000, 
        105000, 
        110000, 
        115000, 
        120000, 
        125000, 
        130000, 
        135000, 
        140000, 
        145000, 
        150000, 
        155000, 
        160000, 
        165000, 
        170000, 
        175000, 
        180000, 
        185000, 
        190000, 
        195000, 
        200000
    };
    if #v1 < v0 then
        v0 = #v1;
    end;
    return v1[v0];
end;
return {
    Stats = {
        Health = v2(1), 
        WalkSpeed = 25, 
        AttackPower = 35, 
        AttackRadius = 13, 
        AttackDelay = 2.75, 
        AimingPeriod = 1.75, 
        LungeBackDelay = 0.4, 
        LungeAttackDuration = 0.8, 
        LungePower = 55, 
        TargetingDistance = 30, 
        RespawnCooldown = 3600, 
        LevelBonuses = {
            Health = v2
        }
    }, 
    Boss = true, 
    NoAi = true, 
    HideKillAlert = true, 
    AttackAllPlayers = true, 
    SkipGlobalRegisterKill = true, 
    ForceGlobalLootIfNoTarget = true, 
    ImmuneDuringRBC = true, 
    BattlePoints = 25, 
    Bond = function(v3) --[[ Line: 199 ]] --[[ Name: Bond ]]
        return math.floor((50 + 25 * v3 + math.pow(v3 - 1, 3) * 5) / 25 + 0.5) * 25;
    end, 
    LootHeightOffset = 0.5, 
    LootHeightByFlowers = true, 
    Timeout = 60, 
    ShowTimer = true, 
    AggroDist = 24, 
    TimeoutMsg = "\226\152\131\239\184\143 Too late! The Snow Bear melted... \240\159\152\158", 
    OnTimeout = function(_) --[[ Line: 213 ]] --[[ Name: OnTimeout ]]

    end
};