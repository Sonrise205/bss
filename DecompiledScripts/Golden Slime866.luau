local v0 = {
    100, 
    200, 
    300, 
    400, 
    500, 
    600, 
    700, 
    800, 
    900, 
    1000, 
    1250, 
    1500, 
    1750, 
    2000, 
    2500, 
    3000, 
    4000, 
    6000, 
    9000, 
    10000, 
    12000, 
    14000, 
    16000, 
    18000, 
    20000, 
    17500, 
    20000, 
    22500, 
    25000, 
    30000
};
local function v2(v1) --[[ Line: 259 ]] --[[ Name: lvlToHealth ]]
    -- upvalues: v0 (copy)
    return v0[math.min(v1, #v0)] * 2;
end;
return {
    NoAi = true, 
    AttackAllPlayers = true, 
    CollisionGroup = "ClassicSlime", 
    Stats = {
        Health = v2, 
        AttackPower = 30, 
        AttackRadius = 4.5, 
        CritReduction = 0.3333, 
        LevelBonuses = {
            Health = v2, 
            Defense = function(_) --[[ Line: 271 ]] --[[ Name: lvlToArmor ]]
                return 0;
            end
        }
    }, 
    Timeout = 3600, 
    ImmuneDuringRBC = true, 
    ShowTimer = false, 
    HideKillAlert = true, 
    AggroDist = function(v4) --[[ Line: 343 ]] --[[ Name: AggroDist ]]
        return math.clamp(v4 / 25, 0, 1) * 20 + 40;
    end, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};