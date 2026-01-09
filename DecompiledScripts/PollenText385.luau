local v0 = {};
local _ = 1 / math.sqrt(199, 0.25);
local _ = require(game.ReplicatedStorage.NumberCommas);
local v3 = require(game.ReplicatedStorage.Utils.MoneyLib);
local v4 = Color3.fromRGB(253, 95, 52);
local v5 = Color3.fromRGB(77, 156, 255);
local v6 = require(game.ReplicatedStorage.Utils.SteppedScaler);
local v7 = v6.new({
    {
        1000, 
        2, 
        1
    }, 
    {
        25000, 
        2, 
        1
    }, 
    {
        100000, 
        2, 
        1
    }, 
    {
        1000000, 
        2, 
        1
    }, 
    {
        10000000, 
        3, 
        1
    }, 
    {
        100000000, 
        4, 
        1
    }, 
    {
        1000000000, 
        5, 
        1
    }, 
    {
        10000000000, 
        5, 
        1
    }, 
    {
        1000000000000, 
        5, 
        1
    }, 
    {
        10000000000000, 
        5, 
        1
    }
});
local v8 = v6.new({
    {
        100, 
        0.3, 
        1
    }, 
    {
        1000, 
        0.3, 
        3
    }, 
    {
        10000, 
        0.3, 
        1
    }, 
    {
        100000, 
        0.3, 
        1
    }, 
    {
        1000000, 
        0.3, 
        1
    }, 
    {
        10000000, 
        0.3, 
        1
    }, 
    {
        100000000, 
        0.5, 
        1
    }, 
    {
        1000000000, 
        0.6, 
        1
    }
});
v0.MakeAbbreviatedText = function(v9) --[[ Line: 89 ]] --[[ Name: MakeAbbreviatedText ]]
    -- upvalues: v7 (copy), v4 (copy), v5 (copy), v8 (copy), v3 (copy)
    local l_Pos_0 = v9.Pos;
    if not l_Pos_0 then
        return;
    else
        local v11 = nil;
        v11 = if v9.RawAmount then v9.RawAmount else v9.Amount;
        local v12 = v7:Transform(v11);
        l_Pos_0 = Vector3.new(l_Pos_0.X, l_Pos_0.Y + 2 + v12, l_Pos_0.Z);
        local v13 = nil;
        if v9.Color ~= nil then
            if v9.Color == "Red" then
                v13 = v4;
            elseif v9.Color == "Blue" then
                v13 = v5;
            end;
        end;
        local l_v11_0 = v11;
        if l_v11_0 < 1 then
            l_v11_0 = 1;
        end;
        local v15 = 0.4 + (0.5 + v8:Transform(l_v11_0) + math.floor((math.log10(v11))) * 0.25);
        local v16 = "+" .. v3.NumToString(v11);
        local v17 = 1;
        local v18 = nil;
        if v9.Crit then
            if v9.SuperCrit then
                v17 = 1.5;
                v18 = {
                    "SuperCrit"
                };
            else
                v17 = 1.25;
                v18 = {
                    "Crit"
                };
            end;
        end;
        local v19 = require(script.Parent):MakeText(l_Pos_0, v16, v13, v15, v17, v18);
        if v9.Crit or v9.SuperCrit then
            v19.TextLabel.Font = "SourceSansBold";
        end;
        return v19;
    end;
end;
return v0;