local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeTypes);
local v2 = require(game.ReplicatedStorage.HCCellTypes);
local v3 = require(game.ReplicatedFirst.PlaceInfo);
local v4 = {};
local v5 = {};
local v6 = {
    Common = 8.333333333333333E-5, 
    Rare = 1.25E-4, 
    Epic = 1.0E-4, 
    Legendary = 8.333333333333333E-5, 
    Mythic = 4.1666666666666665E-5
};
local function _() --[[ Line: 60 ]] --[[ Name: getNilRarityRates ]]
    return {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0, 
        Event = 0
    };
end;
local function v12(v8, v9) --[[ Line: 92 ]] --[[ Name: useBuffItem ]]
    local v10, v11 = require(game.ServerStorage.GameEffectsServer).Run({
        Type = "ItemBuff", 
        Player = v8, 
        Buff = v9
    });
    return v10, v11;
end;
local v13 = {};
local function v14(v15, v16, v17) --[[ Line: 109 ]] --[[ Name: pushType ]]
    -- upvalues: v12 (copy), v1 (copy), v5 (copy), v4 (copy), v3 (copy), v13 (copy), v14 (copy)
    if v16 == nil then
        v16 = v15;
        v15 = nil;
    end;
    local v18 = nil;
    if v16.Buff then
        local l_Buff_0 = v16.Buff;
        local l_l_Buff_0_0 = l_Buff_0 --[[ copy: 4 -> 9 ]];
        v16.UseEffect = function(v21) --[[ Line: 134 ]]
            -- upvalues: v12 (ref), l_l_Buff_0_0 (copy)
            return v12(v21, l_l_Buff_0_0);
        end;
    end;
    if v16.BeeType and not v16.Transform and not v17 then
        local l_BeeType_0 = v16.BeeType;
        local v23 = v1:Get(v16.BeeType);
        if not v23 then
            error("invalid bee type specified for egg type " .. v15);
        end;
        v16.Unique = v23.Unique;
        v16.TrueEgg = true;
        v16.RestrictedBeeTypes = {
            l_BeeType_0
        };
        v15 = l_BeeType_0 .. "Bee";
        if v23.PromoDescription then
            v16.PromoDescription = v23.PromoDescription;
        end;
        if v23.PurchaseDeadline then
            v16.PurchaseDeadline = v23.PurchaseDeadline;
        end;
        if v23.Sale then
            v16.Sale = v23.Sale;
        end;
        v16.DisplayName = l_BeeType_0 .. " Bee Egg";
        v16.Description = "Always hatches into a " .. l_BeeType_0 .. " Bee!";
        if v23.TicketCost then
            v16.TicketCost = v23.TicketCost;
        end;
        local v24 = "";
        if v23.Unique then
            v24 = " You can only have 1 " .. l_BeeType_0 .. " Bee at a time.";
            v16.Description = v16.Description .. v24;
            v16.Unique = v23.Permanent;
            v16.GiveOnHatch = {
                {
                    Category = "Eggs", 
                    Type = l_BeeType_0 .. "BeeJelly", 
                    Amount = 1, 
                    Alert = true
                }
            };
        end;
        v16.CellType = require(game.ReplicatedStorage.HCCellTypes):GetByBeeType(l_BeeType_0);
        v18 = {};
        local v25 = nil;
        v25 = if v23.Permanent then "A permanent item that always transforms bees into a " .. l_BeeType_0 .. " Bee!" .. v24 else "Always transforms a bee into a " .. l_BeeType_0 .. " Bee!" .. v24;
        table.insert(v18, {
            Name = l_BeeType_0 .. "BeeJelly", 
            DisplayName = l_BeeType_0 .. " Bee Jelly", 
            Description = v25, 
            Transform = true, 
            BeeType = v16.BeeType, 
            CellType = v16.CellType, 
            Permanent = v23.Permanent, 
            RestrictedBeeTypes = {
                l_BeeType_0
            }, 
            Unique = v23.Unique
        });
        table.insert(v18, {
            Name = "Gifted" .. l_BeeType_0 .. "Bee", 
            DisplayName = "Gifted " .. l_BeeType_0 .. " Bee Egg", 
            Description = "Always hatches into a Gifted " .. l_BeeType_0 .. " Bee!", 
            TrueEgg = true, 
            BeeType = v16.BeeType, 
            CellType = v16.CellType, 
            Permanent = v23.Permanent, 
            RestrictedBeeTypes = {
                l_BeeType_0
            }, 
            RestrictOnlyIfGifted = true, 
            Unique = v23.Unique, 
            TraitRates = {
                Gifted = 1
            }
        });
    end;
    if not v15 then
        v15 = v16.Name;
    end;
    v16.Name = v15;
    if v16.RarityRates == nil then
        v16.RarityRates = {
            Common = 0, 
            Rare = 0, 
            Epic = 0, 
            Legendary = 0, 
            Event = 0
        };
    end;
    v16.Order = #v5 + 1;
    v5[v16.Order] = v16.Name;
    v4[v15] = v16;
    if not v16.PluralDisplayName then
        v16.PluralDisplayName = v16.DisplayName .. "s";
    end;
    if v16.RBCDisable and v16.UseEffect then
        local l_UseEffect_0 = v16.UseEffect;
        v16.UseEffect = function(v27) --[[ Line: 281 ]]
            -- upvalues: l_UseEffect_0 (copy)
            if require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(v27) then
                return false, "Can't be used during a Robo Bear Challenge Round";
            else
                return l_UseEffect_0(v27);
            end;
        end;
    end;
    if v3.PlaceType == "Classic Minigame" and (v16.TrueEgg or v16.BeeType or v16.Transform or v16.TreatValue or v16.WaxEffect) then
        v16.Draggable = false;
        v16.Pressable = false;
    end;
    if v16.ClassicTool then
        v16.Unhatchable = true;
        v16.Currency = true;
        v16.DonatableToWindShrine = false;
        v16.RetroChallenge = true;
        v16.Usable = true;
        v16.HideCooldown = true;
        v16.HideQuantity = true;
        v16.UseCooldown = 1;
        v16.FreeUse = true;
        v16.UseEffect = function(v28) --[[ Line: 313 ]]
            -- upvalues: v16 (ref)
            require(game.ServerStorage.ClassicToolManager).PlayerEquip(v28, v16.ClassicTool);
            return true, nil, true;
        end;
        v16.UseAction = function() --[[ Line: 319 ]]
            -- upvalues: v16 (ref)
            local v29 = require(game.ReplicatedStorage.ClientStatTools).GetCache();
            if not v29 then
                return "error";
            elseif v29.EquippedClassicTool == v16.ClassicTool then
                return "Unequip " .. v16.DisplayName .. "?";
            else
                return "Equip " .. v16.DisplayName .. "?";
            end;
        end;
        v16.OnGive = function(_, _, v32) --[[ Line: 335 ]]
            -- upvalues: v16 (ref)
            if not v32 then
                return;
            else
                require(game.ServerStorage.ClassicToolManager).PlayerEquip(v32, v16.ClassicTool);
                return;
            end;
        end;
    end;
    if v16.RetroChallenge then
        table.insert(v13, v16.Name);
    end;
    if not v17 and v18 then
        for _, v34 in ipairs(v18) do
            v14(v34.Name, v34, true);
        end;
    end;
end;
v0.RetroChallengeTypes = v13;
v14("Brick", {
    DisplayName = "Brick", 
    PluralDisplayName = "Bricks", 
    Description = "Used for purchases during the Retro Challenge.", 
    Unhatchable = true, 
    Currency = true, 
    DonatableToWindShrine = false, 
    CollectSound = "rbxassetid://12222054", 
    OnGive = function(v35, _, v37) --[[ Line: 429 ]] --[[ Name: OnGive ]]
        if v37 then
            return;
        else
            require(game.ReplicatedStorage.Gui.RetroChallengeGui).UpdateBrickDisplay(v35.Eggs.Brick or 0);
            return;
        end;
    end, 
    OnTake = function(v38, _, v40) --[[ Line: 436 ]] --[[ Name: OnTake ]]
        if v40 then
            return;
        else
            require(game.ReplicatedStorage.Gui.RetroChallengeGui).UpdateBrickDisplay(v38.Eggs.Brick or 0);
            return;
        end;
    end, 
    RetroChallenge = true
});
v14("ClassicSword", {
    DisplayName = "Sword", 
    PluralDisplayName = "Swords", 
    Description = "Swing to deal damage to monsters.", 
    ClassicTool = "ClassicSword"
});
v14("ClassicFirebrand", {
    DisplayName = "Firebrand", 
    PluralDisplayName = "Firebrands", 
    Description = "Swing to deal heavy damage to monsters.", 
    ClassicTool = "ClassicFirebrand"
});
v14("ClassicIllumina", {
    DisplayName = "Illumina", 
    PluralDisplayName = "Illumina", 
    Description = "Swing to deal damage to monsters. Always crits!", 
    ClassicTool = "ClassicIllumina"
});
v14("ClassicTrowel", {
    DisplayName = "Trowel", 
    PluralDisplayName = "Trowel", 
    Description = "Spend a Brick to build a wall that lasts up to 5 minutes.", 
    ClassicTool = "ClassicTrowel"
});
v14("ClassicSlingshot", {
    DisplayName = "Slingshot", 
    PluralDisplayName = "Slingshots", 
    Description = "Shoot to deal damage to monsters from a distance.", 
    ClassicTool = "ClassicSlingshot"
});
v14("ClassicTimebomb", {
    DisplayName = "Timebomb", 
    PluralDisplayName = "Timebombs", 
    Description = "Explodes to deal 100 damage to all enemies in an area.", 
    Unhatchable = true, 
    DonatableToWindShrine = false, 
    RetroChallenge = true, 
    BrickCost = 100
});
v14("ClassicRocketLauncher", {
    DisplayName = "Rocket Launcher", 
    PluralDisplayName = "Rocket Launchers", 
    Description = "Shoot to deal 250 damage to monsters from a distance.", 
    ClassicTool = "ClassicRocketLauncher"
});
v14("Cog", {
    DisplayName = "Cog", 
    PluralDisplayName = "Cogs", 
    Description = "Used for purchases during Robo Bear's Challenge. Removed when the challenge ends.", 
    Unhatchable = true, 
    Currency = true, 
    DonatableToWindShrine = false, 
    OnGive = function(v41, v42, _) --[[ Line: 515 ]] --[[ Name: OnGive ]]
        local v44 = require(game.ReplicatedStorage.StatTools).GetActiveRoboBearChallenge(v41);
        if not v44 then
            return;
        else
            v44.TotalCogs = (v44.TotalCogs or 0) + (v42 or 1);
            return;
        end;
    end
});
v14("Ticket", {
    DisplayName = "Ticket", 
    Description = "Used to activate and purchase special things!", 
    Unhatchable = true, 
    Currency = true, 
    PurchaseLimit = 100000, 
    DonatableToWindShrine = true
});
v14("SprinklerBuilder", {
    DisplayName = "Sprinkler Builder", 
    Description = "Use while standing in flowers to place a Sprinkler.", 
    Unhatchable = true, 
    Permanent = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    }, 
    DonatableToWindShrine = false, 
    Usable = true, 
    HideCooldown = true, 
    HideQuantity = true, 
    UseCooldown = 1, 
    FreeUse = true, 
    UseEffect = function(v45) --[[ Line: 563 ]] --[[ Name: UseEffect ]]
        require(game.ServerStorage.SprinklerManager).Rig(v45);
        return true, nil, true;
    end
});
v14("BeequipCase", {
    DisplayName = "Beequip Case", 
    Description = "Holds accessories for your bees to wear!", 
    Unhatchable = true, 
    Permanent = true, 
    DonatableToWindShrine = false, 
    HideRow = true, 
    HideCooldown = true, 
    HideQuantity = true, 
    UseCooldown = 1, 
    FreeUse = true, 
    Usable = false, 
    Pressable = true, 
    PressEffect = function() --[[ Line: 605 ]] --[[ Name: PressEffect ]]
        require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case"):Open();
    end, 
    OnGive = function(v46) --[[ Line: 613 ]] --[[ Name: OnGive ]]
        local l_Beequips_0 = v46.Beequips;
        l_Beequips_0.CaseSize = l_Beequips_0.CaseSize + 5;
    end
});
v14("BeequipCaseSlot", {
    DisplayName = "Beequip Case Slot", 
    Description = "Expands the capacity of your Beequip Case by 1.", 
    Unhatchable = true, 
    HideRow = true, 
    DonatableToWindShrine = false, 
    Usable = false, 
    OnGive = function(v48, v49) --[[ Line: 634 ]] --[[ Name: OnGive ]]
        local v50 = require(game.ReplicatedStorage.Beequips);
        local v51 = v48.Beequips.CaseSize + v49;
        v48.Beequips.CaseSize = math.min(v51, v50.STORAGE_SIZE_MAX);
    end
});
v14("BeequipStorageSlot", {
    DisplayName = "Beequip Storage Slot", 
    Description = "Expands the capacity of your Beequip Storage by 1.", 
    Unhatchable = true, 
    HideRow = true, 
    DonatableToWindShrine = false, 
    Usable = false, 
    OnGive = function(v52, v53) --[[ Line: 659 ]] --[[ Name: OnGive ]]
        local l_Beequips_1 = v52.Beequips;
        l_Beequips_1.StorageSize = l_Beequips_1.StorageSize + v53;
    end
});
v14("PlasticEgg", {
    DisplayName = "Plastic Egg", 
    Description = "Turn in 3 to Brown Bear for a prize!", 
    Capacity = 3, 
    Unhatchable = true, 
    Currency = true, 
    Hidden = true
});
v14("Gumdrops", {
    DisplayName = "Gumdrops", 
    PluralDisplayName = "Gumdrops", 
    Description = "Use while standing in a field to cover flowers in goo. Goo grants bonus honey.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 2, 
    CanAutoPress = true, 
    HideCooldown = true, 
    DonatableToWindShrine = true, 
    UseEffect = function(v55, _) --[[ Line: 698 ]] --[[ Name: UseEffect ]]
        local l_Character_0 = v55.Character;
        if not l_Character_0 then
            return false;
        else
            local l_p_0 = l_Character_0:GetPrimaryPartCFrame().p;
            local v59 = require(game.ServerStorage.PlayerTools);
            local v60 = v59.GetStats(v55);
            if v60 and v60.Transient.GummyBeeTouchTime and tick() - v60.Transient.GummyBeeTouchTime < 2 then
                local v61 = (v60.Totals.GumdropsFedToStatue or 0) + 1;
                v60.Totals.GumdropsFedToStatue = v61;
                if v61 >= 1 then
                    l_Character_0:SetPrimaryPartCFrame(game.Workspace.GummyBox.PortPos.CFrame);
                elseif v61 == 0 then
                    v59.Alert(v55, "The Gummy Bee wants Gumdrops", "Teal");
                else
                    v59.Alert(v55, "The Gummy Bee wants " .. 1 - v61 .. " Gumdrops", "Teal");
                end;
                v60.Transient.GummyBeeTouchTime = nil;
                return true;
            else
                spawn(function() --[[ Line: 762 ]]
                    -- upvalues: l_p_0 (copy)
                    require(game.ServerStorage.FlowerGoo).GummyStorm(l_p_0, 5, 5, 16);
                end);
                local v62 = require(game.ServerStorage.StatModManager).Get(v55, "FreeGumdrops");
                local v63 = false;
                if v62 ~= nil then
                    v63 = v62 > 0;
                end;
                v62 = v63;
                v63 = not v62;
                return true, nil, v62;
            end;
        end;
    end
});
v14("Coconut", {
    DisplayName = "Coconut", 
    PluralDisplayName = "Coconuts", 
    Description = "Drops a huge Coconut into the field. Catch it to convert Pollen to Honey Tokens.", 
    DonatableToWindShrine = true, 
    Capacity = 500, 
    Unhatchable = true, 
    HideCooldown = true, 
    Usable = true, 
    UseCooldown = 10, 
    CanAutoPress = true, 
    UseEffect = function(v64) --[[ Line: 812 ]] --[[ Name: UseEffect ]]
        local v65, v66 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "FallingCoconut", 
            Player = v64
        });
        if not v65 then
            v66 = "Must be standing in a field to use a Coconut.";
        end;
        return v65, v66;
    end
});
v14("Stinger", {
    DisplayName = "Stinger", 
    Description = "Grants your bees x1.5 attack for 30 seconds.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    TicketCost = 10, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    }, 
    Buff = "Stinger", 
    DonatableToWindShrine = true
});
v14("Snowflake", {
    DisplayName = "Snowflake", 
    Description = "Sends a cool, soothing breeze to all players on the server. (Melts after Beesmas!)", 
    Unhatchable = true, 
    Usable = true, 
    CollectSound = "rbxassetid://6088233918", 
    UseCooldown = 3, 
    CanAutoPress = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    }, 
    DonatableToWindShrine = false, 
    UseEffect = function(v67) --[[ Line: 889 ]] --[[ Name: UseEffect ]]
        if game.ReplicatedFirst.IsBeesmas.Value then
            local v68 = {
                Type = "SnowflakeBreeze", 
                Player = v67, 
                Stacks = 1
            };
            return require(game.ReplicatedStorage.GameEffects).Run(v68);
        else
            require(game.ServerStorage.PlayerTools).Alert(v67, "The Snowflake melts immediately...", "Red");
            return true;
        end;
    end
});
v14("Micro-Converter", {
    DisplayName = "Micro-Converter", 
    Description = "Instantly converts all Pollen in your bag to Honey.", 
    Unhatchable = true, 
    Usable = true, 
    HideCooldown = true, 
    UseCooldown = 4, 
    Capacity = 15, 
    DonatableToWindShrine = true, 
    UseEffect = function(v69) --[[ Line: 923 ]] --[[ Name: UseEffect ]]
        -- upvalues: v3 (copy)
        local v70 = require(game.ServerStorage.PlayerTools);
        local v71 = v70.GetStats(v69);
        if not v71 then
            return false;
        else
            local v72 = require(game.ReplicatedStorage.StatReqs);
            if not v72.Check(v71, {
                Type = "Have Pollen"
            }) then
                v70.Alert(v69, "You need Pollen to use a Micro-Converter", "Red");
                return false;
            else
                spawn(function() --[[ Line: 937 ]]
                    -- upvalues: v69 (copy), v70 (copy), v72 (copy), v3 (ref)
                    if not v69.Parent or not v69.Character or not v69.Character.PrimaryPart then
                        return;
                    else
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.SoundId = "rbxassetid://2828170553";
                        l_Sound_0.Parent = v69.Character.PrimaryPart;
                        l_Sound_0.EmitterSize = 10;
                        l_Sound_0.MaxDistance = 3000;
                        l_Sound_0.PlaybackSpeed = 0.9;
                        l_Sound_0.Volume = 0.1;
                        l_Sound_0:Play();
                        wait(0.5);
                        if not v69.Parent or not v69.Character or not v69.Character.PrimaryPart then
                            return;
                        else
                            local l_Sound_1 = Instance.new("Sound");
                            l_Sound_1.SoundId = "rbxassetid://359623376";
                            l_Sound_1.Parent = v69.Character.PrimaryPart;
                            l_Sound_1.EmitterSize = 10;
                            l_Sound_1.MaxDistance = 3000;
                            l_Sound_1.Volume = 1;
                            l_Sound_1.PlaybackSpeed = 1.25;
                            l_Sound_1:Play();
                            local v75 = v70.GetStats(v69);
                            if v72.Check(v75, {
                                Type = "Have Pollen"
                            }) then
                                require(game.ServerStorage.PollenTools).InstantConvert(v69, nil, "Micro-Converter");
                            end;
                            if v3.IsHiveHub then
                                pcall(function() --[[ Line: 973 ]]
                                    -- upvalues: v69 (ref)
                                    local v76 = require(game.ServerStorage.GameEffectsServer);
                                    v76.Run({
                                        Type = "StickerTokenEvent", 
                                        Chance = 0.002, 
                                        Sticker = "Panicked Science Bear", 
                                        Target = v69, 
                                        Zone = "Hub Field", 
                                        Dur = 30, 
                                        Source = "Micro-Converter", 
                                        Msg = "Oh! That Micro-Converter had something on it."
                                    });
                                    v76.Run({
                                        Type = "StickerTokenEvent", 
                                        Chance = 4.0E-4, 
                                        Sticker = "Robot Head", 
                                        Target = v69, 
                                        Zone = "Hub Field", 
                                        Dur = 30, 
                                        Source = "Micro-Converter", 
                                        Msg = "Oh! That Micro-Converter had something on it."
                                    });
                                end);
                            end;
                            wait(4);
                            l_Sound_0:Destroy();
                            l_Sound_1:Destroy();
                            return;
                        end;
                    end;
                end);
                return true;
            end;
        end;
    end
});
v14("Honeysuckle", {
    DisplayName = "Honeysuckle", 
    Description = "Makes bees instantly convert some Pollen into Honey when your bag becomes full. (Cooldown: 30s)", 
    Unhatchable = true, 
    Usable = true, 
    HideCooldown = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    DisplaySetting = "HoneysuckleOn", 
    Draggable = false, 
    Pressable = true, 
    PressEffect = function(v77) --[[ Line: 1042 ]] --[[ Name: PressEffect ]]
        local v78 = require(game.ReplicatedStorage.ClientStatTools);
        local v79 = not v78.GetSetting("HoneysuckleOn", true);
        v78.SetSetting("HoneysuckleOn", v79);
        if v77 and v77.UpdateSettingDisplay then
            v77.UpdateSettingDisplay();
        end;
        return true, nil, true;
    end
});
v14("Whirligig", {
    DisplayName = "Whirligig", 
    Description = "Teleports you and your bees back to your hive and briefly increases Convert Rate. (Cooldown: 3m)", 
    Unhatchable = true, 
    Usable = true, 
    HideCooldown = true, 
    UseCooldown = 180, 
    Capacity = 100, 
    DonatableToWindShrine = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    }, 
    UseEffect = function(v80) --[[ Line: 1095 ]] --[[ Name: UseEffect ]]
        return require(game.ServerStorage.GameEffectsServer).Run({
            Type = "Whirligig", 
            Player = v80
        });
    end
});
v14("FieldDice", {
    DisplayName = "Field Dice", 
    PluralDisplayName = "Field Dice", 
    Description = "Boosts a random field, granting +100% pollen for 15 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    HideCooldown = true, 
    DonatableToWindShrine = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v81) --[[ Line: 1133 ]] --[[ Name: UseEffect ]]
        local v82 = {
            Type = "FieldDice", 
            DiceType = "Normal", 
            Player = v81
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v82);
    end
});
v14("SmoothDice", {
    DisplayName = "Smooth Dice", 
    PluralDisplayName = "Smooth Dice", 
    Description = "Boosts 2 random fields with +200% pollen for 15 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 2, 
    HideCooldown = true, 
    DonatableToWindShrine = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v83) --[[ Line: 1165 ]] --[[ Name: UseEffect ]]
        local v84 = {
            Type = "FieldDice", 
            DiceType = "Smooth", 
            Player = v83
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v84);
    end
});
v14("LoadedDice", {
    DisplayName = "Loaded Dice", 
    PluralDisplayName = "Loaded Dice", 
    Description = "Boosts 3 random fields with +300% pollen for 15m. A bit biased towards the field you're in...", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 25, 
    UseCooldown = 2, 
    HideCooldown = true, 
    DonatableToWindShrine = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v85) --[[ Line: 1200 ]] --[[ Name: UseEffect ]]
        local v86 = {
            Type = "FieldDice", 
            DiceType = "Loaded", 
            Player = v85
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v86);
    end
});
v14("JellyBeans", {
    DisplayName = "Jelly Beans", 
    PluralDisplayName = "Jelly Beans", 
    Capacity = 100, 
    Description = "Scatters various buff-granting beans on nearby flowers. Works best when shared.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 30, 
    DonatableToWindShrine = true, 
    UseEffect = function(v87) --[[ Line: 1232 ]] --[[ Name: UseEffect ]]
        local v88 = {
            Type = "JellyBeans", 
            Player = v87
        };
        require(game.ReplicatedStorage.GameEffects).Run(v88);
        return true;
    end
});
v14("RedExtract", {
    DisplayName = "Red Extract", 
    Description = "Grants x1.25 Red Pollen for 10 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Red Extract"
});
v14("BlueExtract", {
    DisplayName = "Blue Extract", 
    Description = "Grants x1.25 Blue Pollen for 10 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Blue Extract"
});
v14("Glitter", {
    DisplayName = "Glitter", 
    Description = "Boosts the field you're standing in, granting +100% pollen for 15 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 905, 
    DonatableToWindShrine = true, 
    UseEffect = function(v89) --[[ Line: 1301 ]] --[[ Name: UseEffect ]]
        local v90, v91 = require(game.ServerStorage.FlowerTools).ApplyBuffToPlayerField(v89, 1, true);
        if v90 == false then
            require(game.ServerStorage.PlayerTools).Alert(v89, v91, "Red");
            return false;
        else
            spawn(function() --[[ Line: 1320 ]]
                -- upvalues: v89 (copy)
                local l_Sound_2 = Instance.new("Sound");
                l_Sound_2.SoundId = "rbxassetid://3943792292";
                l_Sound_2.Parent = v89.Character.PrimaryPart;
                l_Sound_2.EmitterSize = 200;
                l_Sound_2.MaxDistance = 20000;
                l_Sound_2.Volume = 1.5;
                l_Sound_2:Play();
                wait(4);
                l_Sound_2:Destroy();
            end);
            return true;
        end;
    end
});
v14("Glue", {
    DisplayName = "Glue", 
    Description = "Grants x1.25 Pollen From Bee Gathering and Tools for 10 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Glue"
});
v14("Oil", {
    DisplayName = "Oil", 
    Description = "Grants x1.2 Bee and Player Movespeed for 10 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Oil"
});
v14("Enzymes", {
    DisplayName = "Enzymes", 
    PluralDisplayName = "Enzymes", 
    Description = "Grants +10% Instant Conversion and x1.25 Convert Rate for 10 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Enzymes"
});
v14("TropicalDrink", {
    DisplayName = "Tropical Drink", 
    PluralDisplayName = "Tropical Drinks", 
    Description = "Grants x1.25 White Pollen, +10% Instant Conversion, and +5% Critical Chance for 10 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Tropical Drink"
});
v14("PurplePotion", {
    DisplayName = "Purple Potion", 
    Description = "Grants x1.25 capacity and the improved boosts of Red and Blue Extracts and Glue for 15m.", 
    Usable = true, 
    Unhatchable = true, 
    UseCooldown = 1, 
    DonatableToWindShrine = true, 
    Buff = "Purple Potion"
});
v14("SuperSmoothie", {
    DisplayName = "Super Smoothie", 
    PluralDisplayName = "Super Smoothies", 
    Description = "Grants the improved boosts of many consumable items combined for 20 minutes!", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    Buff = "Super Smoothie"
});
v14("NectarTester", {
    DisplayName = "Nectar Tester", 
    Description = "This test item grants 24 hours of all Nectars.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 10, 
    UseEffect = function(v93) --[[ Line: 1491 ]] --[[ Name: UseEffect ]]
        local v94 = require(game.ServerStorage.PlayerTools);
        if not v94.GetPosition(v93) then
            local _ = Vector3.new(0, 0, 0, 0);
        end;
        local v96 = require(game.ReplicatedStorage.NectarTypes);
        spawn(function() --[[ Line: 1501 ]]
            -- upvalues: v96 (copy), v94 (copy), v93 (copy)
            for v97, _ in pairs(v96.GetTypes()) do
                if v94.IsActive(v93) then
                    local v99 = v94.GetPosition(v93) or Vector3.new(0, 0, 0, 0);
                    v94.GiveNectar(v93, v97, 172800, v99);
                    wait(1.5);
                else
                    break;
                end;
            end;
        end);
        return true;
    end
});
v14("MarshmallowBee", {
    DisplayName = "Marshmallow Bee", 
    Description = "+50% White Pollen, +50% Capacity, and +250% Convert Rate for 30 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    UseAction = "Eat", 
    DonatableToWindShrine = true, 
    Capacity = 25, 
    Buff = "Marshmallow Bee"
});
v14("MagicBean", {
    DisplayName = "Magic Bean", 
    Description = "Plants a random Sprout in the field you're standing in.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 5, 
    DonatableToWindShrine = true, 
    TicketCost = 20, 
    RBCDisable = true, 
    BannedPlaceTypes = {
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v100) --[[ Line: 1571 ]] --[[ Name: UseEffect ]]
        return require(game.ServerStorage.Happenings.SproutManager).UseMagicBean(v100);
    end
});
v14("FestiveBean", {
    DisplayName = "Festive Bean", 
    Description = "Plants a Festive Sprout in the field you're standing in.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 7200, 
    CarefulUsage = true, 
    DonatableToWindShrine = true, 
    RBCDisable = true, 
    SaveOnUse = true, 
    BannedPlaceTypes = {
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v101) --[[ Line: 1595 ]] --[[ Name: UseEffect ]]
        return require(game.ServerStorage.Happenings.SproutManager).UseMagicBean(v101, "Festive");
    end
});
v14("CloudVial", {
    DisplayName = "Cloud Vial", 
    Description = "Summons a Cloud in the field you're standing in. Lasts for 3 minutes.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    Capacity = 10, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    }, 
    DonatableToWindShrine = true, 
    UseEffect = function(v102) --[[ Line: 1619 ]] --[[ Name: UseEffect ]]
        return require(game.ServerStorage.CloudManager).UseCloudVial(v102);
    end
});
v14("BloomShaker", {
    DisplayName = "Bloom Shaker", 
    Description = "Grows Blooms in the field you're standing in. Catch their Petals for Honey and boosts.", 
    Capacity = 100, 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 180, 
    DonatableToWindShrine = false, 
    UseEffect = function(v103) --[[ Line: 1639 ]] --[[ Name: UseEffect ]]
        local l_v103_Attribute_0 = v103:GetAttribute("CurrentZone");
        local v105 = require(game.ServerStorage.PlayerTools);
        if not l_v103_Attribute_0 then
            v105.Alert(v103, "You must be standing in a field to use a Bloom Shaker", "Red");
            return false;
        elseif not require(game.ServerStorage.Happenings.NaturalBloomManager).UseBloomShaker(l_v103_Attribute_0) then
            v105.Alert(v103, "There are too many Blooms in this field", "Red");
            return false;
        else
            return true;
        end;
    end
});
v14("Amber", {
    DisplayName = "Amber", 
    Description = "A rare shard of fossilized resin. It has a brilliant, honey-colored shine.", 
    Unhatchable = true, 
    Usable = false, 
    Hidden = true, 
    DonatableToWindShrine = false, 
    UseEffect = function(_) --[[ Line: 1682 ]] --[[ Name: UseEffect ]]

    end
});
v14("NightBell", {
    DisplayName = "Night Bell", 
    Description = "Summons nighttime. A Moon Sprout and Vicious Bee are guaranteed to appear.", 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 1, 
    CarefulUsage = true, 
    DonatableToWindShrine = true, 
    RBCDisable = true, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    SaveOnUse = true, 
    UseEffect = function(v107) --[[ Line: 1714 ]] --[[ Name: UseEffect ]]
        return require(game.ServerStorage.GameEffectsServer).Run({
            Type = "NightBell", 
            Player = v107
        });
    end
});
v14("Box-O-Frogs", {
    DisplayName = "Box-O-Frogs", 
    PluralDisplayName = "Box-O-Frogs", 
    Description = "Summons 3 Frogs that last for 3 minutes.", 
    Capacity = 15, 
    Unhatchable = true, 
    Usable = true, 
    UseCooldown = 180, 
    RBCDisable = true, 
    DonatableToWindShrine = true, 
    UseEffect = function(v108) --[[ Line: 1752 ]] --[[ Name: UseEffect ]]
        local v109 = require(game.ServerStorage.PlayerTools);
        spawn(function() --[[ Line: 1757 ]]
            -- upvalues: v109 (copy), v108 (copy)
            local v110 = require(game.ReplicatedStorage.GameEffects);
            for _ = 1, 3 do
                local v112 = v109.GetPosition(v108);
                if v112 then
                    local v113 = Vector3.new(v112.X + (6 - math.random() * 12), v112.Y + 8, v112.Z + (6 - math.random() * 12));
                    v110.Run({
                        Type = "SpawnFrog", 
                        Owner = v108, 
                        Gifted = true, 
                        Lifespan = 180 + math.random() * 4, 
                        Pos = v113
                    });
                end;
                wait(0.25);
            end;
        end);
        return true;
    end
});
v14("AntPass", {
    DisplayName = "Ant Pass", 
    PluralDisplayName = "Ant Passes", 
    Description = "Grants you 1 admission to the Ant Challenge.", 
    Unhatchable = true, 
    Currency = true, 
    DonatableToWindShrine = true, 
    Capacity = 10
});
v14("7ProngedCog", {
    DisplayName = "7-Pronged Cog", 
    PluralDisplayName = "7-Pronged Cogs", 
    Description = "A component used in mysterious electronics.", 
    Unhatchable = true, 
    Currency = true, 
    DonatableToWindShrine = false
});
v14("BrokenDrive", {
    DisplayName = "Broken Drive", 
    Description = "Looks like a poorly preserved computer part. Maybe someone can fix it...", 
    Unhatchable = true, 
    Currency = true, 
    DonatableToWindShrine = false
});
v14("RoboPass", {
    DisplayName = "Robo Pass", 
    PluralDisplayName = "Robo Passes", 
    Description = "Used to activate Robo Bear's Challenge.", 
    Unhatchable = true, 
    Currency = true, 
    DonatableToWindShrine = false, 
    Capacity = 10
});
v14("Translator", {
    DisplayName = "Translator", 
    Description = "A device used to decipher languages you don't understand.", 
    Unhatchable = true, 
    Currency = true
});
v14("SpiritPetal", {
    DisplayName = "Spirit Petal", 
    Description = "A delicate flower petal used in rituals.", 
    Unhatchable = true, 
    DonatableToWindShrine = true, 
    Currency = true
});
v14("Present", {
    DisplayName = "Present", 
    Description = "A festively wrapped gift. Exchange it with an NPC for prizes!", 
    Unhatchable = true, 
    Hidden = not game.ReplicatedFirst.IsBeesmas.Value, 
    Currency = true
});
v14("Treat", {
    DisplayName = "Treat", 
    Description = "Increases your bond with a\nbee by 10.", 
    TreatValue = 10, 
    DonatableToWindShrine = true, 
    HoneyCost = 10000
});
v14("StarTreat", {
    DisplayName = "Star Treat", 
    Description = "Turns a bee into a Gifted bee!", 
    DonatableToWindShrine = true, 
    PromoDescription = "Turns a bee into a Gifted Bee! Gifted Bees have many perks, including increased stats and bonuses for your entire swarm.", 
    TreatValue = 1000, 
    TicketCost = 1000, 
    AlwaysUse1 = true, 
    TraitRates = {
        Gifted = 1
    }
});
v14("AtomicTreat", {
    DisplayName = "Atomic Treat", 
    Description = "Always causes a random Mutation in a bee! Mutations grant bonus stats.", 
    DonatableToWindShrine = true, 
    RadioactiveRate = 0, 
    PersistentMutationRate = 1, 
    MutationRate = 1, 
    AlwaysUse1 = true, 
    TreatValue = 1000
});
v14("SunflowerSeed", {
    DisplayName = "Sunflower Seed", 
    Description = "Increases your bond with a\nbee by " .. 25 .. ".", 
    TreatValue = 25, 
    DonatableToWindShrine = true, 
    MutationRate = 4.0E-5, 
    FavoriteTraitRates = {
        Gifted = v6
    }
});
v14("Strawberry", {
    DisplayName = "Strawberry", 
    PluralDisplayName = "Strawberries", 
    Description = "Increases your bond with a\nbee by " .. 25 .. ".", 
    TreatValue = 25, 
    DonatableToWindShrine = true, 
    MutationRate = 4.0E-5, 
    FavoriteTraitRates = {
        Gifted = v6
    }
});
v14("Pineapple", {
    DisplayName = "Pineapple", 
    Description = "Increases your bond with a\nbee by " .. 25 .. ".", 
    TreatValue = 25, 
    DonatableToWindShrine = true, 
    MutationRate = 4.0E-5, 
    FavoriteTraitRates = {
        Gifted = v6
    }
});
v14("Blueberry", {
    DisplayName = "Blueberry", 
    PluralDisplayName = "Blueberries", 
    Description = "Increases your bond with a\nbee by " .. 25 .. ".", 
    TreatValue = 25, 
    DonatableToWindShrine = true, 
    MutationRate = 4.0E-5, 
    FavoriteTraitRates = {
        Gifted = v6
    }
});
v14("Bitterberry", {
    DisplayName = "Bitterberry", 
    PluralDisplayName = "Bitterberries", 
    Description = "Increases bond with a bee by 100. Small chance to cause Mutations.", 
    DonatableToWindShrine = true, 
    MutationRate = 0.01, 
    PersistentMutationRate = 0.001, 
    TreatValue = 100
});
v14("Neonberry", {
    DisplayName = "Neonberry", 
    PluralDisplayName = "Neonberries", 
    Description = "Increases bond with a bee by 500 and makes it Radioactive for a while.", 
    DonatableToWindShrine = true, 
    RadioactiveRate = 1, 
    TreatValue = 500
});
v14("MoonCharm", {
    DisplayName = "Moon Charm", 
    Description = "Increases your bond with a\nbee by 250.", 
    DonatableToWindShrine = true, 
    MutationRate = 4.0E-4, 
    TreatValue = 250
});
v14("GingerbreadBear", {
    DisplayName = "Gingerbread Bear", 
    Description = "A cookie shaped like a bear!\nGrants 250 bond and has a 1% chance to turn a bee Gifted.", 
    DonatableToWindShrine = false, 
    TreatValue = 250, 
    TraitRates = {
        Gifted = 0.01
    }
});
v14("AgedGingerbreadBear", {
    DisplayName = "Aged Gingerbread Bear", 
    Description = "This cookie has aged by a year or more!\nGrants 500 bond and has a 1.1% chance to turn a bee Gifted.", 
    DonatableToWindShrine = false, 
    TreatValue = 500, 
    TraitRates = {
        Gifted = 0.011
    }
});
v14("WhiteDrive", {
    DisplayName = "White Drive", 
    Description = "Boosts White pollen, capacity, and attack for a round of Robo Bear's Challenge.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 5, 
    UseCooldown = 1, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v114) --[[ Line: 2110 ]] --[[ Name: UseEffect ]]
        local v115, v116 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem", 
            Player = v114, 
            Color = "White"
        });
        return v115, v116;
    end
});
v14("RedDrive", {
    DisplayName = "Red Drive", 
    Description = "Boosts Red pollen, capacity, and attack for a round of Robo Bear's Challenge.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 5, 
    UseCooldown = 1, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v117) --[[ Line: 2139 ]] --[[ Name: UseEffect ]]
        local v118, v119 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem", 
            Player = v117, 
            Color = "Red"
        });
        return v118, v119;
    end
});
v14("BlueDrive", {
    DisplayName = "Blue Drive", 
    Description = "Boosts Blue pollen, capacity, and attack for a round of Robo Bear's Challenge.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 5, 
    UseCooldown = 1, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v120) --[[ Line: 2165 ]] --[[ Name: UseEffect ]]
        local v121, v122 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem", 
            Player = v120, 
            Color = "Blue"
        });
        return v121, v122;
    end
});
v14("GlitchedDrive", {
    DisplayName = "Glitched Drive", 
    Description = "Boosts pollen, capacity, and attack for a round of Robo Bear's Challenge.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 5, 
    UseCooldown = 1, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v123) --[[ Line: 2192 ]] --[[ Name: UseEffect ]]
        local v124, v125 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem", 
            Player = v123, 
            Color = "Glitched"
        });
        return v124, v125;
    end
});
v14("ComfortingVial", {
    DisplayName = "Comforting Vial", 
    Description = "Grants 4 hours of Comforting Nectar. (Boosts: Blue Pollen, Convert Rate, Convert Rate at Hive)", 
    DonatableToWindShrine = false, 
    Capacity = 10, 
    Usable = true, 
    UseCooldown = 1, 
    UseEffect = function(v126) --[[ Line: 2211 ]] --[[ Name: UseEffect ]]
        local v127 = require(game.ServerStorage.PlayerTools);
        if not v127.IsActive(v126) then
            return false;
        else
            local v128 = v127.GetPosition(v126) or Vector3.new(0, 0, 0, 0);
            v127.GiveNectar(v126, "Comforting", 14400, v128);
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "ItemBuff", 
                Player = v126
            });
            return true;
        end;
    end
});
v14("InvigoratingVial", {
    DisplayName = "Invigorating Vial", 
    Description = "Grants 4 hours of Invigorating Nectar. (Boosts: Red Pollen, Convert Rate, Bee Attack)", 
    DonatableToWindShrine = false, 
    Capacity = 10, 
    Usable = true, 
    UseCooldown = 1, 
    UseEffect = function(v129) --[[ Line: 2238 ]] --[[ Name: UseEffect ]]
        local v130 = require(game.ServerStorage.PlayerTools);
        if not v130.IsActive(v129) then
            return false;
        else
            local v131 = v130.GetPosition(v129) or Vector3.new(0, 0, 0, 0);
            v130.GiveNectar(v129, "Invigorating", 14400, v131);
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "ItemBuff", 
                Player = v129
            });
            return true;
        end;
    end
});
v14("MotivatingVial", {
    DisplayName = "Motivating Vial", 
    Description = "Grants 4 hours of Motivating Nectar. (Boosts: Blue Pollen, Convert Rate, Bee Ability Rate)", 
    DonatableToWindShrine = false, 
    Capacity = 10, 
    Usable = true, 
    UseCooldown = 1, 
    UseEffect = function(v132) --[[ Line: 2263 ]] --[[ Name: UseEffect ]]
        local v133 = require(game.ServerStorage.PlayerTools);
        if not v133.IsActive(v132) then
            return false;
        else
            local v134 = v133.GetPosition(v132) or Vector3.new(0, 0, 0, 0);
            v133.GiveNectar(v132, "Motivating", 14400, v134);
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "ItemBuff", 
                Player = v132
            });
            return true;
        end;
    end
});
v14("RefreshingVial", {
    DisplayName = "Refreshing Vial", 
    Description = "Grants 4 hours of Refreshing Nectar. (Boosts: Red Pollen, Blue Convert Rate, Unique Instant Conversion)", 
    DonatableToWindShrine = false, 
    Capacity = 10, 
    Usable = true, 
    UseCooldown = 1, 
    UseEffect = function(v135) --[[ Line: 2289 ]] --[[ Name: UseEffect ]]
        local v136 = require(game.ServerStorage.PlayerTools);
        if not v136.IsActive(v135) then
            return false;
        else
            local v137 = v136.GetPosition(v135) or Vector3.new(0, 0, 0, 0);
            v136.GiveNectar(v135, "Refreshing", 14400, v137);
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "ItemBuff", 
                Player = v135
            });
            return true;
        end;
    end
});
v14("SatisfyingVial", {
    DisplayName = "Satisfying Vial", 
    Description = "Grants 4 hours of Satisfying Nectar. (Boosts: White Pollen, Red Convert Rate, Honey at Hive)", 
    DonatableToWindShrine = false, 
    Capacity = 10, 
    Usable = true, 
    UseCooldown = 1, 
    UseEffect = function(v138) --[[ Line: 2314 ]] --[[ Name: UseEffect ]]
        local v139 = require(game.ServerStorage.PlayerTools);
        if not v139.IsActive(v138) then
            return false;
        else
            local v140 = v139.GetPosition(v138) or Vector3.new(0, 0, 0, 0);
            v139.GiveNectar(v138, "Satisfying", 14400, v140);
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "ItemBuff", 
                Player = v138
            });
            return true;
        end;
    end
});
v14("NectarShowerVial", {
    DisplayName = "Nectar Shower Vial", 
    Description = "Grants 4 hours of all Nectar types to every player in the server!", 
    DonatableToWindShrine = false, 
    Capacity = 10, 
    Usable = true, 
    UseCooldown = 5, 
    UseEffect = function(v141) --[[ Line: 2340 ]] --[[ Name: UseEffect ]]
        local v142 = require(game.ServerStorage.PlayerTools);
        if not v142.IsActive(v141) then
            return false;
        else
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "ItemBuff", 
                Player = v141
            });
            v142.AlertAll(v141.Name .. " popped open a Nectar Shower Vial!", "Rainbow");
            local v143 = require(game.ReplicatedStorage.NectarTypes).GetTypes();
            local v144 = v142.GetPlayers();
            for _, v146 in pairs(v144) do
                task.spawn(function() --[[ Line: 2363 ]]
                    -- upvalues: v143 (copy), v142 (copy), v146 (copy)
                    for v147, _ in pairs(v143) do
                        if v142.IsActive(v146) then
                            local v149 = v142.GetPosition(v146) or Vector3.new(0, 0, 0, 0);
                            v142.GiveNectar(v146, v147, 14400, v149, nil, "Nectar Shower Vial");
                            wait(1.25);
                        else
                            break;
                        end;
                    end;
                end);
            end;
            return true;
        end;
    end
});
v14("PinkBalloon", {
    DisplayName = "Pink Balloon", 
    Description = "Floats on the field for 3 minutes, storing and doubling pollen you collect beneath it. Then it floats to your hive!", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 25, 
    UseCooldown = 300, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v150) --[[ Line: 2406 ]] --[[ Name: UseEffect ]]
        local v151 = {
            Type = "BalloonItem", 
            BalloonType = "Pink", 
            Player = v150
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v151);
    end
});
v14("RedBalloon", {
    DisplayName = "Red Balloon", 
    Description = "Floats over the field for 3 minutes. Stores up to 5x your capacity and works best with Red flowers.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 25, 
    UseCooldown = 300, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v152) --[[ Line: 2435 ]] --[[ Name: UseEffect ]]
        local v153 = {
            Type = "BalloonItem", 
            BalloonType = "Red", 
            Player = v152
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v153);
    end
});
v14("WhiteBalloon", {
    DisplayName = "White Balloon", 
    Description = "Floats over the field for 5m. Stores up to 10x your capacity and works best with White flowers.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 25, 
    UseCooldown = 600, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v154) --[[ Line: 2465 ]] --[[ Name: UseEffect ]]
        local v155 = {
            Type = "BalloonItem", 
            BalloonType = "White", 
            Player = v154
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v155);
    end
});
v14("BlackBalloon", {
    DisplayName = "Black Balloon", 
    Description = "Floats over the field for 5m. Stores up to 25x your capacity and increases pollen inside x4.", 
    Unhatchable = true, 
    Usable = true, 
    Capacity = 25, 
    UseCooldown = 900, 
    DonatableToWindShrine = false, 
    HiveHubDisable = true, 
    BannedPlaceTypes = {
        ["Hive Hub"] = true, 
        ["Classic Minigame"] = true
    }, 
    UseEffect = function(v156) --[[ Line: 2495 ]] --[[ Name: UseEffect ]]
        local v157 = {
            Type = "BalloonItem", 
            BalloonType = "Black", 
            Player = v156
        };
        return require(game.ReplicatedStorage.GameEffects).Run(v157);
    end
});
v14("SoftWax", {
    DisplayName = "Soft Wax", 
    PluralDisplayName = "Soft Waxes", 
    Description = "A squishy hunk of beeswax. Has a 100% chance to slightly improve a bee's Beequip.", 
    DonatableToWindShrine = true, 
    WaxEffect = function(v158, v159) --[[ Line: 2510 ]] --[[ Name: WaxEffect ]]
        local v160 = require(game.ReplicatedStorage.WaxTypes).Get("Soft");
        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(v158, v159, v160.ID, v160.Upgrades, v160.SuccessRate, v160.DestroyOnFail);
    end
});
v14("HardWax", {
    DisplayName = "Hard Wax", 
    PluralDisplayName = "Hard Waxes", 
    Description = "A firm hunk of beeswax. Has a 60% chance to improve a bee's Beequip.", 
    DonatableToWindShrine = true, 
    WaxEffect = function(v161, v162) --[[ Line: 2525 ]] --[[ Name: WaxEffect ]]
        local v163 = require(game.ReplicatedStorage.WaxTypes).Get("Hard");
        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(v161, v162, v163.ID, v163.Upgrades, v163.SuccessRate, v163.DestroyOnFail);
    end
});
v14("CausticWax", {
    DisplayName = "Caustic Wax", 
    PluralDisplayName = "Caustic Waxes", 
    Description = "A glowing hunk of beeswax. Has a 25% chance to greatly improve a Beequip - but a 75% chance to DESTROY it!", 
    DonatableToWindShrine = true, 
    WaxEffect = function(v164, v165) --[[ Line: 2540 ]] --[[ Name: WaxEffect ]]
        local v166 = require(game.ReplicatedStorage.WaxTypes).Get("Caustic");
        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(v164, v165, v166.ID, v166.Upgrades, v166.SuccessRate, v166.DestroyOnFail);
    end
});
v14("DebugWax", {
    DisplayName = "Debug Wax", 
    PluralDisplayName = "Debug Waxes", 
    Description = "100% chance to greatly improve a Beequip.", 
    DonatableToWindShrine = true, 
    WaxEffect = function(v167, v168) --[[ Line: 2556 ]] --[[ Name: WaxEffect ]]
        local v169 = require(game.ReplicatedStorage.WaxTypes).Get("Debug");
        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(v167, v168, v169.ID, v169.Upgrades, v169.SuccessRate, v169.DestroyOnFail);
    end
});
v14("SwirledWax", {
    DisplayName = "Swirled Wax", 
    PluralDisplayName = "Swirled Waxes", 
    Description = "A spiraled hunk of beeswax. Used to redetermine the stats of a bee's Beequip.", 
    DonatableToWindShrine = true, 
    WaxEffect = function(v170, v171) --[[ Line: 2573 ]] --[[ Name: WaxEffect ]]
        return require(game.ServerStorage.BeequipManager).SwirledWaxEffect(v170, v171);
    end
});
v14("Turpentine", {
    DisplayName = "Turpentine", 
    Description = "A strong solvent that can remove all Waxes from a bee's Beequip.", 
    DonatableToWindShrine = true, 
    Capacity = 25, 
    WaxEffect = function(v172, v173) --[[ Line: 2584 ]] --[[ Name: WaxEffect ]]
        return require(game.ServerStorage.BeequipManager).RemoveWaxes(v172, v173);
    end
});
local v174 = require(game.ReplicatedStorage.PlanterTypes);
for _, v176 in pairs(v174.INVENTORY_ORDER) do
    local v177 = v174.Get(v176);
    local v178 = nil;
    v178 = v177.Reusable and 1 or v177.InventoryCapacity or 10;
    v14(v176 .. "Planter", {
        DisplayName = v177.DisplayName, 
        Title = v177.DisplayName, 
        PlanterTypeDef = v177, 
        PurchaseLimit = v177.PurchaseLimit or 0, 
        PurchaseRequirements = v177.PurchaseRequirements, 
        Ingredients = v177.Cost, 
        HiveHubDisable = true, 
        BannedPlaceTypes = {
            ["Hive Hub"] = true, 
            ["Classic Minigame"] = true
        }, 
        Description = v177.Description or "Planter test.", 
        PromoDescription = v177.PromoDescription or v177.Description or "Planter test", 
        Unhatchable = true, 
        Usable = true, 
        CarefulUsage = true, 
        UseAction = "Place", 
        UseCooldown = 3, 
        Capacity = v178, 
        DonatableToWindShrine = false, 
        UseEffect = function(v179) --[[ Line: 2633 ]] --[[ Name: UseEffect ]]
            -- upvalues: v176 (copy)
            return require(game.ServerStorage.Planters.PlanterManager).PlayerUsePlanterType(v179, v176);
        end
    });
end;
v14("Basic", {
    DisplayName = "Basic Egg", 
    Description = "An ordinary bee egg. Usually hatches into a Basic Bee.", 
    TrueEgg = true, 
    RestrictedBeeTypes = {
        "Basic"
    }, 
    RarityRates = {
        Common = 0.87, 
        Rare = 0.1, 
        Epic = 0.025, 
        Legendary = 0.005, 
        Mythic = 0, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 0.004
    }, 
    DonatableToWindShrine = true
});
v14("Silver", {
    DisplayName = "Silver Egg", 
    Description = "Hatches into a Rare, Epic, Legendary or Mythic Bee!", 
    PromoDescription = "Usually hatches into a Rare Bee (64.9% chance). May be Epic (30%), Legendary (5%), or Mythic (0.1%).", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    TicketCost = 50, 
    RarityRates = {
        Common = 0, 
        Rare = 0.649, 
        Epic = 0.3, 
        Legendary = 0.05, 
        Mythic = 0.001, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 0.004
    }
});
v14("Gold", {
    DisplayName = "Gold Egg", 
    Description = "Hatches into an Epic, Legendary, or Mythic bee!", 
    PromoDescription = "Usually hatches into an Epic Bee (79% chance). May be Legendary (20%) or Mythic (1%).", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    TicketCost = 100, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0.79, 
        Legendary = 0.2, 
        Mythic = 0.01, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 0.004
    }
});
v14("Diamond", {
    DisplayName = "Diamond Egg", 
    Description = "Hatches into a Legendary or Mythic bee!", 
    PromoDescription = "Usually hatches into a Legendary Bee (95% chance). Has a 5% chance to be Mythic.", 
    DonatableToWindShrine = true, 
    TicketCost = 400, 
    TrueEgg = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0.95, 
        Mythic = 0.05, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 0.004
    }
});
v14("Mythic", {
    DisplayName = "Mythic Egg", 
    Description = "Always hatches into a Mythic Bee!", 
    DonatableToWindShrine = true, 
    TicketCost = 2500, 
    TrueEgg = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0, 
        Mythic = 1, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 0.004
    }
});
v14("Star", {
    DisplayName = "Star Egg", 
    Description = "Hatches into a Gifted bee you don't currently have in your hive!", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    UnownedGifted = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0, 
        Mythic = 0, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 1
    }
});
v14("GiftedSilver", {
    DisplayName = "Gifted Silver Egg", 
    Description = "Always hatches into a Gifted Rare, Epic, Legendary or Mythic bee!", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0.649, 
        Epic = 0.3, 
        Legendary = 0.05, 
        Mythic = 0.001, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 1
    }
});
v14("GiftedGold", {
    DisplayName = "Gifted Gold Egg", 
    Description = "Always hatches into a Gifted Epic, Legendary, or Mythic bee!", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0.79, 
        Legendary = 0.2, 
        Mythic = 0.01, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 1
    }
});
v14("GiftedDiamond", {
    DisplayName = "Gifted Diamond Egg", 
    Description = "Always hatches into a Gifted Legendary or Mythic bee!", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0.95, 
        Mythic = 0.05, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 1
    }
});
v14("GiftedMythic", {
    DisplayName = "Gifted Mythic Egg", 
    Description = "Always hatches into a Gifted Mythic bee!", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0, 
        Mythic = 1, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 1
    }
});
v14("Choose-A-Mythic", {
    DisplayName = "Choose-A-Mythic Egg", 
    Description = "Always hatches into a Mythic Bee of your choice!", 
    DonatableToWindShrine = true, 
    TrueEgg = true, 
    RarityChoice = "Mythic", 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0, 
        Mythic = 1, 
        Event = 0
    }, 
    TraitRates = {
        Gifted = 0.004
    }
});
v14("RoyalJelly", {
    DisplayName = "Royal Jelly", 
    PluralDisplayName = "Royal Jellies", 
    Description = "Transforms a bee into a random Rare, Epic, or Legendary.", 
    DonatableToWindShrine = true, 
    Transform = true, 
    CanReroll = true, 
    AutoJelly = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0.6999599999999999, 
        Epic = 0.27, 
        Legendary = 0.03, 
        Mythic = 4.0E-5, 
        Event = 0
    }, 
    MutationRate = 0.01, 
    PersistentMutationRate = 2.0E-4, 
    TraitRates = {
        Gifted = 0.004
    }
});
v14("StarJelly", {
    DisplayName = "Star Jelly", 
    PluralDisplayName = "Star Jellies", 
    Description = "Transforms a bee into a random Gifted Rare, Epic, or Legendary.", 
    DonatableToWindShrine = true, 
    Transform = true, 
    CanReroll = true, 
    AutoJelly = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0.6999599999999999, 
        Epic = 0.27, 
        Legendary = 0.03, 
        Mythic = 4.0E-5, 
        Event = 0
    }, 
    MutationRate = 0.01, 
    PersistentMutationRate = 2.0E-4, 
    TraitRates = {
        Gifted = 1
    }, 
    OnUse = function(v180, v181) --[[ Line: 3047 ]] --[[ Name: OnUse ]]
        pcall(function() --[[ Line: 3048 ]]
            -- upvalues: v181 (ref), v180 (copy)
            v181 = v181 * game.ReplicatedStorage.StickerChanceMultiplier.Value;
            local v182 = 0.001;
            if v181 and v181 > 1 then
                v182 = 1 - math.pow(1 - v182, v181);
            end;
            if math.random() < v182 then
                local v183 = require(game.ReplicatedStorage.Utils.DateToStarSign)();
                local v184 = require(game.ServerStorage.PlayerTools);
                v184.Alert(v180, "Oh! Something was in that Star Jelly.", "Gold");
                v184.GiveItem(v180, {
                    Category = "Sticker", 
                    Type = v183 .. " Star Sign", 
                    Amount = 1, 
                    Source = "Star Jelly", 
                    VisibleSource = "Star Jelly"
                });
            end;
        end);
    end
});
v14("MythicJelly", {
    DisplayName = "Mythic Jelly", 
    PluralDisplayName = "Mythic Jellies", 
    Description = "Always transforms a bee into a random Mythic!", 
    DonatableToWindShrine = true, 
    Transform = true, 
    CanReroll = true, 
    RarityRates = {
        Common = 0, 
        Rare = 0, 
        Epic = 0, 
        Legendary = 0, 
        Mythic = 1, 
        Event = 0
    }, 
    MutationRate = 0.01, 
    PersistentMutationRate = 2.0E-4, 
    TraitRates = {
        Gifted = 0.004
    }
});
local l_v1_Sorted_0 = v1:GetSorted();
for _, v187 in ipairs(l_v1_Sorted_0) do
    local v188 = {
        BeeType = v187
    };
    if v187 == "Honey" then
        v188.DonatableToWindShrine = true;
    end;
    v14(v188);
end;
v14("Eviction", {
    DisplayName = "Eviction", 
    Description = "Removes a bee from the hive.", 
    Transform = true, 
    Hidden = true, 
    RBCDisable = true, 
    CellType = "Empty"
});
v14("CheaterFlag", {
    DisplayName = "Cheater Flag", 
    Description = "This account has been marked for cheating. If you feel this was a false flag please message Onett.", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("AccountWipe", {
    DisplayName = "Account Wipe", 
    Description = "This account has been wiped for cheating. If you feel this was a false flag please message Onett.", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("SysHoney", {
    DisplayName = "Honey", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2020Tracker", {
    DisplayName = "Xmas 2020 Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2020GiftBox", {
    DisplayName = "Xmas 2020 Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2020BundleTrack", {
    DisplayName = "Xmas 2020 Bundle Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2021Tracker", {
    DisplayName = "Xmas 2021 Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2021GiftBox", {
    DisplayName = "Xmas 2021 Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2021BundleTrack", {
    DisplayName = "Xmas 2021 Bundle Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2022Tracker", {
    DisplayName = "Xmas 2021 Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2022GiftBox", {
    DisplayName = "Xmas 2022 Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2022BundleTrack", {
    DisplayName = "Xmas 2021 Bundle Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2024Tracker", {
    DisplayName = "Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2024GiftBox", {
    DisplayName = "Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2024BundleTrack", {
    DisplayName = "Bundle Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2024BTracker", {
    DisplayName = "Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("Xmas2025Tracker", {
    DisplayName = "Quest Tracker", 
    Description = "", 
    Hidden = true, 
    System = true, 
    Unhatchable = true
});
v14("GamesEventSilver", {
    DisplayName = "\"The Games\" Silver", 
    HideRow = true, 
    System = true, 
    Unhatchable = true, 
    OnGive = function(v189, _, v191) --[[ Line: 3368 ]] --[[ Name: OnGive ]]
        if not v191 then
            return;
        else
            require(game.ServerStorage.PlayerTools).Alert(v191, "\226\155\179 You've earned a ROBLOX \"The Games\" Silver! \240\159\143\134");
            local v192 = {
                2.405942858278797E15, 
                2.319866042256962E15, 
                1.542941371970028E15
            };
            local v193 = v189.Eggs.GamesEventSilver or 0;
            if v193 < 1 or #v192 < v193 then
                return;
            else
                local l_BadgeService_0 = game:GetService("BadgeService");
                local _, _ = pcall(function() --[[ Line: 3387 ]]
                    -- upvalues: l_BadgeService_0 (copy), v191 (copy), v192 (copy), v193 (copy)
                    l_BadgeService_0:AwardBadge(v191.userId, v192[v193]);
                end);
                warn("should award badge", v192[v193]);
                return;
            end;
        end;
    end
});
v14("GamesEventShine", {
    DisplayName = "ROBLOX \"The Games\" Shine", 
    HideRow = true, 
    System = true, 
    Unhatchable = true, 
    TokenColor = Color3.fromRGB(138, 138, 138), 
    OnGive = function(v197, _, v199) --[[ Line: 3404 ]] --[[ Name: OnGive ]]
        if not v199 then
            return;
        else
            local v200 = {
                3.192957900724803E15, 
                832007155053848, 
                818810142005219, 
                734800433228557, 
                1.781056303372269E15
            };
            local v201 = v197.Eggs.GamesEventShine or 0;
            if v201 < 1 or #v200 < v201 then
                return;
            else
                local l_BadgeService_1 = game:GetService("BadgeService");
                local _, _ = pcall(function() --[[ Line: 3425 ]]
                    -- upvalues: l_BadgeService_1 (copy), v199 (copy), v200 (copy), v201 (copy)
                    l_BadgeService_1:AwardBadge(v199.userId, v200[v201]);
                end);
                print("should award badge", v200[v201]);
                return;
            end;
        end;
    end
});
v14("HolidayEventToken", {
    DisplayName = "Roblox Winter Spotlight Standard Token", 
    HideRow = true, 
    System = true, 
    Unhatchable = true, 
    TokenColor = Color3.fromRGB(138, 138, 138), 
    OnGive = function(_, _, v207) --[[ Line: 3442 ]] --[[ Name: OnGive ]]
        task.spawn(function() --[[ Line: 3444 ]]
            -- upvalues: v207 (copy)
            if not v207 then
                return;
            else
                local l_BadgeService_2 = game:GetService("BadgeService");
                local _, _ = pcall(function() --[[ Line: 3452 ]]
                    -- upvalues: l_BadgeService_2 (copy), v207 (ref)
                    l_BadgeService_2:AwardBadge(v207.userId, 1059976926838216);
                end);
                return;
            end;
        end);
    end
});
for v211, v212 in pairs(v4) do
    v212.Name = v211;
    local l_script_FirstChild_0 = script:FindFirstChild(v211 .. "Icon");
    if l_script_FirstChild_0 then
        v212.Icon = l_script_FirstChild_0.Texture;
    elseif v212.Transform then
        v212.Icon = "rbxassetid://1471882621";
    else
        v212.Icon = "rbxassetid://1471846464";
    end;
    local l_script_FirstChild_1 = script:FindFirstChild(v211 .. "IconSquare");
    if l_script_FirstChild_1 then
        v212.ProportionateIcon = v212.Icon;
        v212.Icon = l_script_FirstChild_1.Texture;
    else
        v212.ProportionateIcon = v212.Icon;
    end;
end;
local v215 = require(game.ReplicatedStorage.PlayerActives);
local l_RunService_0 = game:GetService("RunService");
for v217, v218 in pairs(v4) do
    if v218.Usable then
        local v219 = nil;
        if v218.UseEffect and l_RunService_0:IsServer() then
            v219 = function(v220) --[[ Line: 3506 ]]
                -- upvalues: v217 (copy)
                local v221, v222, v223 = require(game.ServerStorage.ItemUseUtil).PlayerUse(v220, v217);
                return v221, v222, v223;
            end;
        end;
        local v224 = nil;
        if not v218.FreeUse then
            v224 = if v218.UseCost then v218.UseCost else {
                Category = "Eggs", 
                Type = v217, 
                Amount = 1, 
                Alert = false, 
                Logged = false
            };
        end;
        local v225 = v215.new({
            Name = v218.DisplayName, 
            Cooldown = v218.UseCooldown, 
            CanAutoPress = v218.CanAutoPress, 
            Action = v219, 
            Cost = v224, 
            SaveOnUse = v218.SaveOnUse, 
            HiveHubDisable = v218.HiveHubDisable, 
            BannedPlaceTypes = v218.BannedPlaceTypes, 
            Icon = v218.Icon
        });
        if v218.ClientUseEffect then
            v225.ClientEffect = v218.ClientUseEffect;
        end;
        v218.PlayerActive = v225;
    end;
end;
v0.GetOrderedNames = function(_) --[[ Line: 3566 ]] --[[ Name: GetOrderedNames ]]
    -- upvalues: v5 (copy)
    return v5;
end;
v0.PickRandomCellType = function(_, v228, _, v230) --[[ Line: 3570 ]] --[[ Name: PickRandomCellType ]]
    -- upvalues: v4 (copy), v2 (copy)
    local v231 = v4[v228];
    if not v231 then
        return nil;
    elseif v231.CellType then
        return v231.CellType;
    else
        local l_v230_0 = v230;
        if not l_v230_0 then
            local l_RarityRates_0 = v231.RarityRates;
            local v234 = math.random();
            l_v230_0 = "Legendary";
            for v235, v236 in pairs(l_RarityRates_0) do
                if v236 > 0 then
                    v234 = v234 - v236;
                    if v234 <= 0 then
                        l_v230_0 = v235;
                        break;
                    end;
                end;
            end;
        end;
        local l_v2_RarityPool_0 = v2:GetRarityPool(l_v230_0);
        return l_v2_RarityPool_0[math.random(1, #l_v2_RarityPool_0)];
    end;
end;
local _ = function() --[[ Line: 3643 ]] --[[ Name: mockRarityTest ]]
    local v238 = {};
    local function v244() --[[ Line: 3647 ]] --[[ Name: rarityTest ]]
        -- upvalues: v238 (copy)
        local v239 = {
            Common = 0, 
            Rare = 0.6999599999999999, 
            Epic = 0.27, 
            Legendary = 0.03, 
            Mythic = 4.0E-5, 
            Event = 0
        };
        local v240 = math.random();
        local v241 = "Legendary";
        for v242, v243 in pairs(v239) do
            if v243 > 0 then
                v240 = v240 - v243;
                if v240 <= 0 then
                    v241 = v242;
                    break;
                end;
            end;
        end;
        v238[v241] = (v238[v241] or 0) + 1;
    end;
    for _ = 1, 10000000 do
        v244();
    end;
    for v246, v247 in pairs(v238) do
        local v248 = v247 / 10000000;
        print(v246 .. ": 1 in " .. tostring(1 / v248));
    end;
end;
v0.GetTypes = function(_) --[[ Line: 3715 ]] --[[ Name: GetTypes ]]
    -- upvalues: v4 (copy)
    return v4;
end;
v0.GetType = function(_, v252) --[[ Line: 3717 ]] --[[ Name: GetType ]]
    -- upvalues: v4 (copy)
    return v4[v252];
end;
v0.Get = function(v253) --[[ Line: 3719 ]] --[[ Name: Get ]]
    -- upvalues: v4 (copy)
    return v4[v253];
end;
v0.Exists = function(v254) --[[ Line: 3721 ]] --[[ Name: Exists ]]
    -- upvalues: v4 (copy)
    return v4[v254] ~= nil;
end;
return v0;