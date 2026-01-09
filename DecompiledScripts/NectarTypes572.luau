local v0 = {};
local v1 = {
    Refreshing = {
        Icon = nil, 
        Color = Color3.fromRGB(172, 255, 167), 
        Mods = {
            {
                Type = "PollenValue", 
                MinValue = 1.01, 
                MaxValue = 1.05, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 1.2, 
                MaxValue = 2, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 1.1, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenPreserved", 
                MinValue = 0.95, 
                MaxValue = 0.8, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }
        }, 
        Fields = {
            "Blue Flower Field", 
            "Strawberry Field", 
            "Coconut Field"
        }
    }, 
    Invigorating = {
        Icon = nil, 
        Color = Color3.fromRGB(255, 128, 116), 
        Mods = {
            {
                Type = "PollenValue", 
                MinValue = 1.01, 
                MaxValue = 1.05, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 1.1, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 1.1, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "BeeAttackMultiplier", 
                MinValue = 1.02, 
                MaxValue = 1.1, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }
        }, 
        Fields = {
            "Clover Field", 
            "Cactus Field", 
            "Mountain Top Field", 
            "Pepper Patch", 
            "Ant Field"
        }
    }, 
    Motivating = {
        Icon = nil, 
        Color = Color3.fromRGB(210, 178, 255), 
        Mods = {
            {
                Type = "PollenValue", 
                MinValue = 1.01, 
                MaxValue = 1.05, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 1.1, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 1.1, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "BeeAbilityRate", 
                MinValue = 0.01, 
                MaxValue = 0.05, 
                ScalingPower = 0.7, 
                Op = "Add"
            }
        }, 
        Fields = {
            "Mushroom Field", 
            "Spider Field", 
            "Stump Field", 
            "Rose Field"
        }
    }, 
    Satisfying = {
        Icon = nil, 
        Color = Color3.fromRGB(255, 217, 238), 
        Mods = {
            {
                Type = "PollenValue", 
                MinValue = 1.01, 
                MaxValue = 1.05, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 1.2, 
                MaxValue = 2, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 1.2, 
                MaxValue = 2, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "HoneyAtHive", 
                MinValue = 1.05, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }
        }, 
        Fields = {
            "Sunflower Field", 
            "Pineapple Patch", 
            "Pumpkin Patch"
        }
    }, 
    Comforting = {
        Icon = nil, 
        Color = Color3.fromRGB(180, 225, 255), 
        Mods = {
            {
                Type = "PollenValue", 
                MinValue = 1.01, 
                MaxValue = 1.05, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 1.2, 
                MaxValue = 2, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Colorless"
                }
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 1.1, 
                MaxValue = 1.5, 
                ScalingPower = 0.7, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                MinValue = 1.1, 
                MaxValue = 2, 
                ScalingPower = 0.7, 
                Op = "Mul"
            }
        }, 
        Fields = {
            "Dandelion Field", 
            "Bamboo Field", 
            "Pine Tree Forest", 
            "Hub Field"
        }
    }
};
local v2 = {};
local v3 = {};
for v4, v5 in pairs(v1) do
    v5.Name = v4;
    v5.Icon = script:FindFirstChild(v4).Texture;
    table.insert(v2, v5);
    table.insert(v3, v4);
end;
local v6 = {};
local function v12(v7, v8) --[[ Line: 148 ]] --[[ Name: _initType ]]
    -- upvalues: v6 (copy)
    v8.Name = v7;
    for _, v10 in ipairs(v8.Fields) do
        local v11 = v6[v10];
        if not v11 then
            v11 = {};
            v6[v10] = v11;
        end;
        table.insert(v11, v7);
    end;
end;
for v13, v14 in pairs(v1) do
    v12(v13, v14);
end;
v0.GetTypes = function() --[[ Line: 174 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.GetType = function(v15) --[[ Line: 178 ]] --[[ Name: GetType ]]
    -- upvalues: v1 (copy)
    return v1[v15];
end;
v0.GetRandomType = function() --[[ Line: 182 ]] --[[ Name: GetRandomType ]]
    -- upvalues: v2 (copy)
    return v2[math.random(#v2)];
end;
v0.GetRandomTypeName = function() --[[ Line: 187 ]] --[[ Name: GetRandomTypeName ]]
    -- upvalues: v3 (copy)
    return v3[math.random(#v3)];
end;
v0.TypesForField = function(v16) --[[ Line: 192 ]] --[[ Name: TypesForField ]]
    -- upvalues: v6 (copy)
    local v17 = v6[v16];
    if not v16 then
        return nil;
    else
        return v17;
    end;
end;
v0.PickForField = function(v18) --[[ Line: 199 ]] --[[ Name: PickForField ]]
    -- upvalues: v6 (copy)
    local v19 = v6[v18];
    if not v18 then
        return "Refreshing";
    else
        return v19[math.random(#v19)];
    end;
end;
return v0;