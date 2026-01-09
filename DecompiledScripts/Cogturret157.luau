local _ = {
    800, 
    1000, 
    1200, 
    1600, 
    2000, 
    2500, 
    3000, 
    3500, 
    4500, 
    6000, 
    7000, 
    8000, 
    9000, 
    10000, 
    11500, 
    12500, 
    13500, 
    14500, 
    16000, 
    18000, 
    19000, 
    20000, 
    21000, 
    23000, 
    25000
};
local v1 = {
    800, 
    1000, 
    1200, 
    1600, 
    1800, 
    2300, 
    2800, 
    3300, 
    4300, 
    5700, 
    6800, 
    7800, 
    8800, 
    9800, 
    11000, 
    12200, 
    13200, 
    14200, 
    15500, 
    17000, 
    19000, 
    20000, 
    21000, 
    23000, 
    25000
};
local function v3(v2) --[[ Line: 532 ]] --[[ Name: lvlToHealth ]]
    -- upvalues: v1 (copy)
    return v1[math.min(v2, #v1)];
end;
local function v5(v4) --[[ Line: 550 ]] --[[ Name: lvlToArmor ]]
    return (math.floor(3 + v4 * 0.2 + 0.5));
end;
return {
    NoAi = true, 
    Solo = true, 
    Stats = {
        Health = v3, 
        Defense = v5, 
        AttackPower = 25, 
        AttackRadius = 4.25, 
        LevelBonuses = {
            Health = v3, 
            Defense = v5, 
            AttackPower = 5
        }
    }, 
    Timeout = 3600, 
    ShowTimer = false, 
    HideKillAlert = true, 
    AggroDist = 28, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};