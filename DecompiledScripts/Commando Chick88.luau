local v0 = {
    50, 
    100, 
    150, 
    2000, 
    10000, 
    15000, 
    25000, 
    50000, 
    100000, 
    150000, 
    200000, 
    300000, 
    400000, 
    500000, 
    750000, 
    1000000, 
    2500000, 
    5000000, 
    7500000, 
    10000000
};
local function v2(v1) --[[ Line: 26 ]] --[[ Name: lvlToHp ]]
    -- upvalues: v0 (copy)
    if #v0 < v1 then
        v1 = #v0;
    end;
    return v0[v1];
end;
local v3 = {
    Behavior = "CommandoChickLoop"
};
local v4 = {};
local v5 = 1;
if #v0 < v5 then
    v5 = #v0;
end;
v4.Health = v0[v5];
v4.WalkSpeed = 30;
v4.AttackPower = 20;
v4.AttackRadius = 4.5;
v4.AttackDelay = 4;
v4.AimingPeriod = 3;
v4.LungePower = 50;
v4.LungeBackDelay = 0.55;
v4.LungeAttackDuration = 1.1;
v4.TargetingDistance = 20;
v4.RespawnCooldown = 1800;
v4.LevelBonuses = {
    Health = v2, 
    WalkSpeed = 0.5
};
v3.Stats = v4;
v3.DefeatMessage = "\240\159\144\163 Captured Commando Chick! \240\159\144\163";
v3.DefeatMessageColor = "EggHunt";
v3.ImmuneDuringRBC = true;
v3.Boss = true;
v3.SaveHP = true;
v3.TimeoutMsg = "\240\159\144\163 Commando Chick got away! \240\159\144\163";
v3.OnTimeout = function(v6) --[[ Line: 98 ]] --[[ Name: OnTimeout ]]
    require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(v6);
end;
v3.OnDeath = function(v7, _, v9) --[[ Line: 106 ]] --[[ Name: OnDeath ]]
    require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(v7, v9);
end;
v3.BattlePoints = 0;
v3.Bond = 0;
return v3;