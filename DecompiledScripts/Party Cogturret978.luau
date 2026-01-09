local v0 = {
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
    25000, 
    25500, 
    26000, 
    26500
};
local function v2(v1) --[[ Line: 42 ]] --[[ Name: lvlToHealth ]]
    -- upvalues: v0 (copy)
    return v0[math.min(v1, #v0)];
end;
local function v4(v3) --[[ Line: 60 ]] --[[ Name: lvlToArmor ]]
    return (math.floor(3 + v3 * 0.2 + 0.5));
end;
return {
    NoAi = true, 
    Solo = true, 
    Stats = {
        Health = v2, 
        Defense = v4, 
        AttackPower = 25, 
        AttackRadius = 4.25, 
        LevelBonuses = {
            Health = v2, 
            Defense = v4, 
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