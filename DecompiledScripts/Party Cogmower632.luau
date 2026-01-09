local v0 = {
    750, 
    1100, 
    1400, 
    2000, 
    2300, 
    2700, 
    3200, 
    3700, 
    4200, 
    4700, 
    5500, 
    6000, 
    6700, 
    7500, 
    8500, 
    9500, 
    10000, 
    11500, 
    12000, 
    15000, 
    16000, 
    17000, 
    18000, 
    19000, 
    20000, 
    20500, 
    21000, 
    21500
};
local function v2(v1) --[[ Line: 43 ]] --[[ Name: lvlToHealth ]]
    -- upvalues: v0 (copy)
    return v0[math.min(v1, #v0)];
end;
return {
    NoAi = true, 
    Solo = true, 
    Stats = {
        Health = v2, 
        AttackPower = 30, 
        AttackRadius = 4.25, 
        CritReduction = 0.5, 
        LevelBonuses = {
            Health = v2, 
            Defense = function(v3) --[[ Line: 48 ]] --[[ Name: lvlToArmor ]]
                if v3 < 10 then
                    return 1;
                elseif v3 < 20 then
                    return 2;
                else
                    return 3;
                end;
            end, 
            AttackPower = 5
        }
    }, 
    Timeout = 3600, 
    ShowTimer = false, 
    HideKillAlert = true, 
    AggroDist = 28, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}, 
    LVL_TO_HP = v0
};