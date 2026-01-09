local v0 = {
    60, 
    120, 
    200, 
    250, 
    400, 
    600, 
    900, 
    1100, 
    1300, 
    1500, 
    1800, 
    2000, 
    2200, 
    2500, 
    2800, 
    3000, 
    3200, 
    3400, 
    3700, 
    4000, 
    4200, 
    4400, 
    4600, 
    4800, 
    5000, 
    5200, 
    5400, 
    5600
};
local function v2(v1) --[[ Line: 217 ]] --[[ Name: lvlToHealth ]]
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
        LevelBonuses = {
            Health = v2, 
            Defense = function(v3) --[[ Line: 244 ]] --[[ Name: lvlToArmor ]]
                if v3 < 10 then
                    return 0;
                elseif v3 < 20 then
                    return 1;
                else
                    return 2;
                end;
            end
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