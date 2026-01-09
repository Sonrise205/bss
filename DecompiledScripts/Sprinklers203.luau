local v0 = {};
local v1 = {
    ["Basic Sprinkler"] = {
        Cost = 1111111, 
        Count = 1, 
        Radius = 7, 
        ActivationDelay = 6, 
        Rate = 5, 
        Power = 7, 
        Requirements = {
            {
                Type = "Earn Badges", 
                Amount = 10, 
                Tier = 1
            }
        }, 
        Description = "When planted in the ground, causes nearby flowers to regrow faster!"
    }, 
    ["Silver Soakers"] = {
        Cost = 22222222, 
        Count = 2, 
        Radius = 7, 
        ActivationDelay = 5, 
        Rate = 4.5, 
        Power = 7, 
        Requirements = {
            {
                Type = "Earn Badges", 
                Amount = 10, 
                Tier = 2
            }
        }, 
        Description = "Two sprinklers which fire faster!"
    }, 
    ["Golden Gushers"] = {
        Cost = 333333333, 
        Count = 3, 
        Radius = 8, 
        ActivationDelay = 5, 
        Rate = 4.5, 
        Power = 8, 
        Requirements = {
            {
                Type = "Earn Badges", 
                Amount = 10, 
                Tier = 3
            }
        }, 
        Description = "Three gorgeous sprinklers with enormous range."
    }, 
    ["Diamond Drenchers"] = {
        Cost = 4444444444, 
        Count = 4, 
        ActivationDelay = 4, 
        Radius = 8, 
        Rate = 4, 
        Power = 9, 
        Requirements = {
            {
                Type = "Earn Badges", 
                Amount = 10, 
                Tier = 4
            }
        }, 
        Description = "Four enhanced sprinklers made of durable artificial diamond!"
    }, 
    ["The Supreme Saturator"] = {
        Cost = 55555555555, 
        Count = 1, 
        ActivationDelay = 3, 
        Radius = 16, 
        Rate = 1, 
        Power = 10, 
        Requirements = {
            {
                Type = "Earn Badges", 
                Amount = 10, 
                Tier = 5
            }
        }, 
        Description = "The ultimate sprinkler. Nobody knows how it works or where it came from."
    }
};
for v2, v3 in pairs(v1) do
    v3.Name = v2;
    v3.Model = script.Models:FindFirstChild(v2);
    if not v3.Model then
        v3.Model = script.Models["Basic Sprinkler"];
    end;
    local v4 = "Count: " .. v3.Count .. "\nRadius: " .. v3.Radius .. "\nPower: " .. v3.Power .. "\nRate: " .. v3.Rate .. " Seconds\nSetup: " .. v3.ActivationDelay .. " Seconds";
    if v3.Description then
        v4 = v3.Description .. "\n\n" .. v4;
    end;
    v3.Description = v4;
end;
v0.Exists = function(v5) --[[ Line: 86 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    return v1[v5] ~= nil;
end;
v0.Get = function(v6) --[[ Line: 90 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v6];
end;
v0.GetStat = function(v7, v8) --[[ Line: 94 ]] --[[ Name: GetStat ]]
    -- upvalues: v1 (copy)
    local v9 = v1[v7];
    if not v9 then
        return nil;
    else
        return v9[v8];
    end;
end;
return v0;