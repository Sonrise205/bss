local v0 = {};
local v1 = 79200;
local v2 = 600;
local v3 = require(game.ReplicatedFirst.PlaceInfo);
local v4 = true;
if v3.ExperienceName ~= "Public Test Realm" then
    v4 = v3.ExperienceName == "Buzz";
end;
if v4 then
    v1 = 20;
    v2 = 10;
end;
v0.CLAIM_COOLDOWN = v1;
v0.PLACEMENT_COOLDOWN = v2;
v0.PLACE_CD_TAG = "PubStickerPlace";
v0.CLAIM_CD_TAG = "PubStickerClaim";
v0.CANVAS_ID = 3;
v0.ConfirmClientPlacement = function(v5, v6) --[[ Line: 27 ]] --[[ Name: ConfirmClientPlacement ]]
    -- upvalues: v4 (copy), v2 (ref)
    if v6 then
        v6.HiddenForPopUp = true;
        v6.Obj.Visible = false;
    end;
    if not v4 then
        local v7 = {
            Type = "Earn Badges", 
            Set = "Playtime", 
            Tier = 1
        };
        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v7) then
            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You must have the Playtime Cadet badge to place a Sticker on the board.");
            return false;
        end;
    end;
    local v8, v9 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("PubStickerPlace", v2);
    if not v8 then
        local v10 = require(game.ReplicatedStorage.OsTime)() - v9;
        local v11 = math.max(v2 - v10, 1);
        local v12 = "You must wait to place another Sticker on the board (" .. require(game.ReplicatedStorage.TimeString)(v11) .. " remaining).";
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v12);
        return false;
    elseif v5:GetDupeFlag() then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker is flagged as a duplicate and cannot be given away.");
        return false;
    elseif not v5:GetValidatedFlag() then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker is waiting to be validated by the server. Please try again later.");
        return false;
    elseif v5:IsTradeRestricted() then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker is above its trade limit, and cannot be given away.");
        return false;
    else
        local v13 = "\226\154\160\239\184\143 Stick the " .. v5:GetDisplayName() .. " to the Sticker Board? It will be permanently removed from your inventory. \226\154\160\239\184\143";
        local v14 = require(game.ReplicatedStorage.Gui.QuestionBox);
        if not v14.Ask(v13) then
            return false;
        else
            local l_v5_CosmeticType_0 = v5:GetCosmeticType();
            if l_v5_CosmeticType_0 ~= "Sticker" then
                v13 = "\226\154\160\239\184\143 You are trying to stick a " .. l_v5_CosmeticType_0 .. " to the board. Proceed? \226\154\160\239\184\143";
                if not v14.Ask(v13) then
                    return false;
                else
                    v13 = "\226\154\160\239\184\143 Are you ABSOLUTELY sure? This cannot be undone. Donate " .. v5:GetDisplayName() .. " to the board? \226\154\160\239\184\143";
                    if not v14.Ask(v13) then
                        return false;
                    end;
                end;
            end;
            return true;
        end;
    end;
end;
return v0;