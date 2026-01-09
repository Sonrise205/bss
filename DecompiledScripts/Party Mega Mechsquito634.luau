local v0 = {
    500, 
    1000, 
    2000, 
    3000, 
    4000, 
    4500, 
    5000, 
    5500, 
    6000, 
    6250, 
    6500, 
    6750, 
    7000, 
    7250, 
    7500, 
    7750, 
    8000, 
    8500, 
    9000, 
    10000, 
    11000, 
    12000, 
    13000, 
    14000, 
    15000, 
    16000, 
    17000, 
    18000
};
local function v2(v1) --[[ Line: 219 ]] --[[ Name: lvlToHealth ]]
    -- upvalues: v0 (copy)
    return v0[math.min(v1, #v0)];
end;
return {
    NoAi = true, 
    Solo = true, 
    Stats = {
        Health = v2, 
        AttackPower = 30, 
        AttackRadius = 4.5, 
        CritReduction = 0.5, 
        LevelBonuses = {
            Health = v2, 
            Defense = function(v3) --[[ Line: 232 ]] --[[ Name: lvlToArmor ]]
                if v3 < 10 then
                    return 3;
                elseif v3 < 20 then
                    return 4;
                else
                    return 5;
                end;
            end
        }
    }, 
    Timeout = 3600, 
    ShowTimer = false, 
    HideKillAlert = true, 
    AggroDist = 36, 
    BattlePoints = 0, 
    Bond = 0, 
    Loot = {}
};