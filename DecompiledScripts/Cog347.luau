local v0 = {};
local l_Icon_0 = script:WaitForChild("Icon");
local _ = l_Icon_0.Texture;
local _ = l_Icon_0.Color3;
v0.Validate = function(v4) --[[ Line: 10 ]] --[[ Name: Validate ]]
    return v4.Type == "Cog";
end;
v0.Sound = function(_) --[[ Line: 14 ]] --[[ Name: Sound ]]
    return script.Sound:Clone();
end;
v0.Effect = function(_, v7) --[[ Line: 20 ]] --[[ Name: Effect ]]
    require(game.ServerStorage.CogGame).PlayerCollect(v7.Player);
end;
v0.Description = function(_) --[[ Line: 33 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(_) --[[ Line: 39 ]] --[[ Name: Visuals ]]
    return Color3.fromRGB(27, 211, 52), "rbxassetid://183390139", (Color3.fromRGB(14, 109, 30));
end;
return v0;