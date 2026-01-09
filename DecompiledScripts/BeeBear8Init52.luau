local function _(v0) --[[ Line: 3 ]] --[[ Name: taskHelpBears ]]
    return {
        Type = "Have Items", 
        Amount = v0, 
        Item = "Xmas2025Tracker", 
        DescriptionOverride = "Help " .. v0 .. " Characters Prepare for Beesmas.\n"
    };
end;
local function _(v2) --[[ Line: 13 ]] --[[ Name: taskOpenGifts ]]
    local v3 = "Gift Box";
    if v2 ~= 1 then
        v3 = v3 .. "es";
    end;
    return {
        Type = "Have Items", 
        Amount = v2, 
        Item = "Xmas2024GiftBox", 
        DescriptionOverride = "Open " .. v2 .. " " .. v3 .. " around the map."
    };
end;
local function _(v5) --[[ Line: 31 ]] --[[ Name: taskPurchaseBundles ]]
    return {
        Type = "Purchase Bee Bear's Catalog Items", 
        Amount = v5
    };
end;
return function(v7) --[[ Line: 44 ]] --[[ Name: init ]]
    local l_Value_0 = game.ReplicatedStorage.Xmas2024BDeadline.Value;
    v7.DisplayName = "Bee Bear";
    v7.Expiration = l_Value_0;
    local v9 = 0;
    local function _(v10) --[[ Line: 56 ]] --[[ Name: pushEvent ]]
        -- upvalues: v9 (ref), l_Value_0 (copy), v7 (copy)
        if v10.Quest then
            v9 = v9 + 1;
            v10.Quest.Name = "BeeBear24B_" .. v9;
            v10.Quest.Expiration = l_Value_0;
            v10.Quest.Theme = "Xmas";
        end;
        v7:AddEvent(v10);
    end;
    v7:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "Ho ho ho ho hooo! Beesmas is HERE...\nor is it.", 
                "Onett is \"soft launching\" this update while he goes to dinner with his family.", 
                "That means the other bears are ready for you! And the Gift Boxes and my generous Bee Bear's Catalog is as well.", 
                "But poor little ol Bee Bear himself is sadly not... you will have to come back tomorrow for MY jolly quests!", 
                "And do be sure to come back Saturday, because that's when the x2 Honeyday Event starts!", 
                "Ho hoooo! GET READY FOR MAGIC!"
            }
        }
    });
end;