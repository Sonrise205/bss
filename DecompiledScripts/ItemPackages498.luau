local v0 = {};
local _ = require(game.ReplicatedStorage.Events);
local v2 = game:GetService("Players").LocalPlayer == nil;
local v3 = nil;
if v2 then
    v3 = {};
end;
local v4 = {};
local l_script_Children_0 = script:GetChildren();
local v6 = {
    "Exists", 
    "PlayerHas", 
    "GetCost", 
    "CanGive", 
    "Give", 
    "Take", 
    "PurchaseRequirements", 
    "PurchaseEffect", 
    "Equippable", 
    "PlayerHasEquipped", 
    "Equip", 
    "Unequip", 
    "Title", 
    "Description", 
    "Icon", 
    "CanPurchase", 
    "PurchaseExpiration", 
    "NumericDescription", 
    "CountAmountPlayerHas"
};
local v7 = {
    CanPurchase = function() --[[ Line: 75 ]] --[[ Name: CanPurchase ]]
        return true;
    end, 
    PurchaseRequirements = function() --[[ Line: 76 ]] --[[ Name: PurchaseRequirements ]]
        return nil;
    end, 
    PurchaseExpiration = function() --[[ Line: 77 ]] --[[ Name: PurchaseExpiration ]]
        return nil;
    end
};
local function v8() --[[ Line: 80 ]] --[[ Name: nilCall ]]
    return nil;
end;
for _, v10 in ipairs(l_script_Children_0) do
    local v11 = require(v10);
    v11.Name = v10.Name;
    for _, v13 in ipairs(v6) do
        if v11[v13] == nil then
            v11[v13] = v7[v13] or v8;
        end;
    end;
    v4[v10.Name] = v11;
end;
local function _(v14) --[[ Line: 101 ]] --[[ Name: packCat ]]
    -- upvalues: v4 (copy)
    local l_Category_0 = v14.Category;
    if l_Category_0 == nil then
        return nil;
    else
        return v4[l_Category_0];
    end;
end;
for _, v18 in ipairs(v6) do
    v0[v18] = function(v19, v20, v21) --[[ Line: 108 ]]
        -- upvalues: v4 (copy), v18 (copy)
        local l_Category_1 = v19.Category;
        local v23 = if l_Category_1 == nil then nil else v4[l_Category_1];
        if v23 == nil then
            return nil;
        else
            return v23[v18](v19, v20, v21);
        end;
    end;
end;
local l_Give_0 = v0.Give;
v0.Give = function(v25, v26, v27) --[[ Line: 147 ]]
    -- upvalues: l_Give_0 (copy)
    local l_GiveMsg_0 = v25.GiveMsg;
    v25.GiveMsg = nil;
    local v29 = {
        l_Give_0(v25, v26, v27)
    };
    if l_GiveMsg_0 then
        require(game.ServerStorage.PlayerTools).Alert(v27, l_GiveMsg_0);
    end;
    return unpack(v29);
end;
v0.FastGive = function(v30, v31, v32) --[[ Line: 171 ]]
    -- upvalues: v4 (copy)
    local l_Category_2 = v30.Category;
    return (if l_Category_2 == nil then nil else v4[l_Category_2]).Give(v30, v31, v32);
end;
v0.Run = function(v34, v35, v36, v37) --[[ Line: 181 ]] --[[ Name: Run ]]
    -- upvalues: v4 (copy), v0 (copy)
    local l_Category_3 = v35.Category;
    local v39 = if l_Category_3 == nil then nil else v4[l_Category_3];
    if v39 == nil then
        return nil;
    else
        l_Category_3 = v39[v34];
        if l_Category_3 == nil then
            if v34 == "Purchase" then
                return v0.Purchase(v35, v36, v37);
            else
                return nil;
            end;
        else
            return l_Category_3(v35, v36, v37);
        end;
    end;
end;
v0.Purchase = function(v40, v41, v42) --[[ Line: 200 ]] --[[ Name: Purchase ]]
    -- upvalues: v0 (copy)
    if v40.Amount and v40.Amount ~= v40.Amount then
        return false;
    elseif not v0.CanPurchase(v40, v41, v42) then
        print("Player can't purchase");
        return false;
    else
        local v43 = v0.GetCost(v40, v41, v42);
        if not v43 then
            return false;
        else
            if not v43[1] then
                v43 = {
                    v43
                };
            end;
            for _, v45 in ipairs(v43) do
                if not v0.PlayerHas(v45, v41, v42) then
                    return false;
                end;
            end;
            if not v0.CanGive(v40, v41, v42) then
                return false;
            else
                for _, v47 in ipairs(v43) do
                    if v47.Category == "Honey" then
                        v47.Alert = false;
                        v47.Logged = false;
                    end;
                    v0.Take(v47, v41, v42);
                end;
                v0.Give(v40, v41, v42);
                v0.PurchaseEffect(v40, v41, v42);
                return true;
            end;
        end;
    end;
end;
v0.Clone = function(v48) --[[ Line: 272 ]] --[[ Name: Clone ]]
    local v49 = {};
    for v50, v51 in pairs(v48) do
        v49[v50] = v51;
    end;
    return v49;
end;
v0.GiveArray = function(v52, v53, v54, v55) --[[ Line: 282 ]] --[[ Name: GiveArray ]]
    -- upvalues: v0 (copy)
    for _, v57 in ipairs(v52) do
        local v58 = v0.Clone(v57);
        if v55 then
            v58.Alert = true;
        end;
        v0.Give(v58, v53, v54);
    end;
end;
return v0;