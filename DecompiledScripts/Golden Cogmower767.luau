local l_LVL_TO_HP_0 = require(script.Parent.Cogmower).LVL_TO_HP;
for v1, v2 in pairs(l_LVL_TO_HP_0) do
    l_LVL_TO_HP_0[v1] = v2 * 2;
end;
local function v4(v3) --[[ Line: 10 ]] --[[ Name: lvlToHealth ]]
    -- upvalues: l_LVL_TO_HP_0 (copy)
    return l_LVL_TO_HP_0[math.min(v3, #l_LVL_TO_HP_0)];
end;
return {
    NoAi = true, 
    Solo = true, 
    Stats = {
        Health = v4, 
        AttackPower = 30, 
        AttackRadius = 4.25, 
        CritReduction = 0.5, 
        LevelBonuses = {
            Health = v4, 
            Defense = function(v5) --[[ Line: 16 ]] --[[ Name: lvlToArmor ]]
                return (math.floor(1 + v5 * 0.15 + 0.5));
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
    Loot = {}
};