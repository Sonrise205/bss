local function _(v0, v1) --[[ Line: 2 ]] --[[ Name: adjustHueSpeed ]]
    if v0 < 0.15 or v0 >= 0.65 and v0 < 0.85 then
        return v1 * 0.5;
    else
        return v1;
    end;
end;
local v3 = time();
local v4 = 0;
local function _() --[[ Line: 20 ]] --[[ Name: checkReduceStrobing ]]
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
end;
local v6 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false) and 0.2 or 0.8;
while wait() do
    local v7 = time();
    local v8 = v7 - v3;
    v3 = v7;
    v4 = (v4 + v8 * v6) % 1;
    script.Parent.BackgroundColor3 = Color3.fromHSV(v4, 0.6, 1);
end;