local v0 = {};
local v1 = require(game.ReplicatedStorage.ItemPackages);
local v2 = require(game.ReplicatedStorage.JellyBeanTypes);
v0.Validate = function(v3) --[[ Line: 21 ]] --[[ Name: Validate ]]
    return v3.Type == "Jelly Bean";
end;
v0.Effect = function(v4, v5) --[[ Line: 27 ]] --[[ Name: Effect ]]
    -- upvalues: v1 (copy)
    local l_JellyBean_0 = v4.JellyBean;
    local function _() --[[ Line: 46 ]] --[[ Name: getItem ]]
        -- upvalues: l_JellyBean_0 (copy)
        return {
            Category = "Buff", 
            Type = l_JellyBean_0.Color .. " Jelly Bean", 
            Amount = 1, 
            Logged = false
        };
    end;
    local v8 = require(game.ServerStorage.PlayerStatManager);
    v1.Give({
        Category = "Buff", 
        Type = l_JellyBean_0.Color .. " Jelly Bean", 
        Amount = 1, 
        Logged = false
    }, v5.Stats, v5.Player);
    if l_JellyBean_0.SourcePlayer and l_JellyBean_0.SourcePlayer ~= v5.Player then
        local v9 = v8.GetStats(l_JellyBean_0.SourcePlayer);
        if v9 then
            v1.Give({
                Category = "Buff", 
                Type = l_JellyBean_0.Color .. " Jelly Bean", 
                Amount = 1, 
                Logged = false
            }, v9, l_JellyBean_0.SourcePlayer);
            local v10 = {
                Category = "Buff", 
                Type = "Jelly Bean Sharing Bonus", 
                Amount = 1, 
                Mute = true
            };
            v1.Give(v10, v9, l_JellyBean_0.SourcePlayer);
            local v11 = v9.Totals.SharedJellyBeans or 0;
            v9.Totals.SharedJellyBeans = v11 + 1;
            require(game.ServerStorage.PlayerTools).CacheResetStat(l_JellyBean_0.SourcePlayer, {
                "Totals", 
                "SharedJellyBeans"
            }, {
                UpdateQuestMenu = true
            });
        end;
    end;
end;
v0.Description = function(_) --[[ Line: 95 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(v13, _) --[[ Line: 99 ]] --[[ Name: Visuals ]]
    -- upvalues: v2 (copy)
    local l_Color_0 = v2.GetType(v13.JellyBean.Color).Color;
    return l_Color_0:Lerp(Color3.fromRGB(255, 255, 255), 0.5), "rbxassetid://3080529618", l_Color_0;
end;
local _ = {
    "rbxassetid://3081469216", 
    "rbxassetid://3081464022", 
    "rbxassetid://3081472818", 
    "rbxassetid://3081472987", 
    "rbxassetid://3081469216", 
    "rbxassetid://3081464022", 
    "rbxassetid://3081472818", 
    "rbxassetid://3081472987", 
    "rbxassetid://3081473780"
};
v0.Sound = function(v17, _) --[[ Line: 145 ]] --[[ Name: Sound ]]
    -- upvalues: v2 (copy)
    return v2.GetType(v17.JellyBean.Color).Sound, 1, 3;
end;
return v0;