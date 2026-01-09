local v0 = {};
local _ = require(game.ReplicatedStorage.Backpacks);
local _ = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.AlertBoxes);
local _ = require(game.ReplicatedStorage.ParticleTools);
local v5 = require(game.ReplicatedStorage.Buffs);
v0.Exists = function(v6) --[[ Line: 13 ]] --[[ Name: Exists ]]
    -- upvalues: v5 (copy)
    if not v6.Type then
        return false;
    else
        return v5.Exists(v6.Type);
    end;
end;
v0.PlayerHas = function(v7, v8) --[[ Line: 19 ]] --[[ Name: PlayerHas ]]
    local v9 = require(game.ReplicatedStorage.StatReqs);
    local v10 = {
        Type = "Has Buff", 
        Buff = v7.Type, 
        Stacks = v7.Amount or v7.Stacks
    };
    return v9.Check(v8, v10);
end;
v0.CanGive = function(_, _) --[[ Line: 38 ]] --[[ Name: CanGive ]]
    return true;
end;
v0.GetCost = function(_, _) --[[ Line: 42 ]] --[[ Name: GetCost ]]
    return {
        Category = "Honey", 
        Amount = 100
    };
end;
v0.CanPurchase = function(_) --[[ Line: 47 ]] --[[ Name: CanPurchase ]]
    return false;
end;
v0.Title = function(v16) --[[ Line: 52 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v16) then
        return nil;
    else
        return v16.Type;
    end;
end;
v0.Description = function(_) --[[ Line: 57 ]] --[[ Name: Description ]]
    return "A purchaseable buff.";
end;
v0.Give = function(v18, v19, v20) --[[ Line: 62 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v5 (copy)
    if v20 == nil or v19 == nil then
        return false;
    elseif not v0.Exists(v18) then
        return false;
    else
        local v21 = v18.Amount or 1;
        local v22 = true;
        local v23 = 0;
        while v23 < v21 do
            v22 = v22 and v5.Apply(v18.Type, v20);
            v23 = v23 + 1;
        end;
        if v22 and not v18.Mute then
            local v24 = v5.Get(v18.Type);
            if not v24.Mute then
                local v25 = nil;
                if v24.Stack == "Extend" then
                    local v26 = v24.Dur * v21;
                    v25 = "Activated \"" .. v18.Type .. "\" (Duration: " .. require(game.ReplicatedStorage.TimeString)(v26) .. ")";
                else
                    v25 = "Activated \"" .. v18.Type .. "\"";
                    if v21 > 1 then
                        v25 = v25 .. " x " .. v21;
                    end;
                end;
                local v27 = true;
                if v18.Logged ~= nil then
                    v27 = v18.Logged;
                end;
                require(game.ReplicatedStorage.Events).ServerCall("ReceiveAlert", v20, v25, nil, not v27);
            end;
        end;
        return v22;
    end;
end;
v0.Icon = function(v28, _, _) --[[ Line: 126 ]] --[[ Name: Icon ]]
    -- upvalues: v0 (copy), v5 (copy)
    if not v0.Exists(v28) then
        return nil;
    else
        return v5.Get(v28.Type).Icon;
    end;
end;
v0.Take = function(v31, v32, v33) --[[ Line: 136 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v5 (copy)
    if v33 == nil or v32 == nil then
        return false;
    elseif not v0.Exists(v31) then
        return false;
    else
        return (v5.RemoveByName(v31.Type, v33, v31.Amount, v31.Immediate));
    end;
end;
return v0;