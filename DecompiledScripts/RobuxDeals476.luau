local _ = {};
local v1 = require(game.ReplicatedStorage.EggTypes);
local l_Texture_0 = script:FindFirstChild("HoneyIcon").Texture;
local v3 = 0;
local v4 = {};
local _ = function(v5) --[[ Line: 16 ]] --[[ Name: push ]]
    -- upvalues: v3 (ref), v4 (copy)
    v5.Order = v3 + 1;
    v3 = v5.Order;
    if not v5.DisplayName then
        v5.DisplayName = v5.Name;
    end;
    if type(v5.Items) ~= "function" then
        for _, v7 in ipairs(v5.Items) do
            v7.Unfarmed = true;
        end;
    end;
    v4[v5.Name] = v5;
end;
local v9 = {
    Name = "Merry Mythic Mondo-Haul", 
    Cost = 4500, 
    Unique = true, 
    Expiration = game.ReplicatedStorage.Xmas2025Deadline.Value, 
    ForceScaledTitle = true, 
    RowType = "LargeNew", 
    ProductID = 3488695932, 
    Icon = "rbxassetid://133693560086922", 
    Description = "1 Choose-A-Mythic Egg, 1 Star Treat, 1 Turpentine, 1 Toy Drum, 10 Ticket Vouchers, 25 Bloom Shakers, 25 Swirled and Caustic Waxes, 100 Gingerbread Bears", 
    Subtext = "(Limit 1. Offer ends March 31st.)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Choose-A-Mythic", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "StarTreat", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Turpentine", 
            Amount = 1
        }, 
        {
            Category = "Beequip", 
            Type = "Toy Drum", 
            Amount = 1, 
            Quality = {
                0.75, 
                1
            }, 
            OpenMenu = false
        }, 
        {
            Category = "Sticker", 
            Type = "Ticket Voucher", 
            Amount = 10, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "BloomShaker", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 100
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v11 in ipairs(v9.Items) do
        v11.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Seasonal Slumber Special", 
    Cost = 1700, 
    Unique = true, 
    Expiration = game.ReplicatedStorage.Xmas2025Deadline.Value, 
    ForceScaledTitle = true, 
    RowType = "LargeNew", 
    ProductID = 3488695603, 
    PaidRandom = true, 
    Icon = "rbxassetid://123352067794554", 
    Description = "1 Star Egg, 1 Offline Voucher, 10 Black Balloons and Night Bells, 100 Enzymes and Neonberries, 1,000 Gumdrops and Snowflakes", 
    Subtext = "(Limit 1. Offer ends March 31st.)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Star", 
            Amount = 1
        }, 
        {
            Category = "Sticker", 
            Type = "Offline Voucher", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "BlackBalloon", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "NightBell", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "Enzymes", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "Neonberry", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "Gumdrops", 
            Amount = 1000
        }, 
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 1000
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v13 in ipairs(v9.Items) do
        v13.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Feelin' Festive Pack", 
    Cost = 800, 
    Unique = true, 
    Expiration = game.ReplicatedStorage.Xmas2025Deadline.Value, 
    ForceScaledTitle = true, 
    RowType = "LargeNew", 
    ProductID = 3488695435, 
    PaidRandom = true, 
    Icon = "rbxassetid://105267749505546", 
    Description = "1 Gifted Gold Egg, 1 Toy Horn,  5 Festive Beans, 5 Festive Planters, 5 Nectar Shower Vials, 25 Gingerbread Bears, 500 Tickets", 
    Subtext = "(Limit 1. Offer ends March 31st.)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "GiftedGold", 
            Amount = 1
        }, 
        {
            Category = "Beequip", 
            Type = "Horn Ornament", 
            Amount = 1, 
            Quality = {
                0.75, 
                1
            }, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "FestivePlanter", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "NectarShowerVial", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 500
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v15 in ipairs(v9.Items) do
        v15.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Stocking-Stuffer Stuff", 
    Cost = 400, 
    Unique = true, 
    Expiration = game.ReplicatedStorage.Xmas2025Deadline.Value, 
    ForceScaledTitle = true, 
    RowType = "LargeNew", 
    ProductID = 3488694518, 
    PaidRandom = true, 
    Icon = "rbxassetid://110623938862136", 
    Description = "1 Diamond Egg, 1 Critter In A Stocking Sticker, 1 Atomic Treat, 10 Loaded Dice, 25 Glitters, 25 Glues, 500 Snowflakes", 
    Subtext = "(Limit 1. Offer ends March 31st.)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Diamond", 
            Amount = 1
        }, 
        {
            Category = "Sticker", 
            Type = "Critter In A Stocking", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "AtomicTreat", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "LoadedDice", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Glue", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 500
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v17 in ipairs(v9.Items) do
        v17.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Bear Bee Voucher", 
    Cost = 800, 
    ProductID = 1849679574, 
    Tradable = true, 
    Count = "", 
    RowType = "BearBeeVoucherRow", 
    ImmutableRow = true, 
    Icon = script.BearBeeIcon.Texture, 
    Items = {
        {
            Category = "Sticker", 
            Type = "Bear Bee Voucher", 
            Amount = 1, 
            Alert = true, 
            Logged = true, 
            OpenMenu = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v19 in ipairs(v9.Items) do
        v19.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Cub Buddy Voucher", 
    Cost = 600, 
    ProductID = 954621698, 
    Tradable = true, 
    RowType = "CubBuddyVoucherRow", 
    ImmutableRow = true, 
    Items = {
        {
            Category = "Sticker", 
            Type = "Cub Buddy Voucher", 
            Amount = 1, 
            Alert = true, 
            Logged = true, 
            OpenMenu = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v21 in ipairs(v9.Items) do
        v21.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "x2 Bee Gather Voucher", 
    Cost = 400, 
    ProductID = 1849679938, 
    Tradable = true, 
    Description = "Bees collect twice as much pollen when gathering.", 
    Subtext = "(Grants a tradable voucher that can redeemed once per account)", 
    Count = "", 
    RowType = "BeeGatherVoucherRow", 
    ImmutableRow = true, 
    Icon = "rbxassetid://1537260771", 
    Items = {
        {
            Category = "Sticker", 
            Type = "x2 Bee Gather Voucher", 
            Amount = 1, 
            Alert = true, 
            Logged = true, 
            OpenMenu = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v23 in ipairs(v9.Items) do
        v23.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "x2 Convert Speed Voucher", 
    Cost = 250, 
    ProductID = 1849681325, 
    RowType = "ConvertVoucherRow", 
    ImmutableRow = true, 
    Description = "Bees convert pollen in half the time.", 
    Subtext = "(Grants a tradable voucher that can redeemed once per account)", 
    Tradable = true, 
    Count = "", 
    Icon = "rbxassetid://1537235536", 
    Items = {
        {
            Category = "Sticker", 
            Type = "x2 Convert Speed Voucher", 
            Amount = 1, 
            Alert = true, 
            Logged = true, 
            OpenMenu = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v25 in ipairs(v9.Items) do
        v25.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "x2 Bee Gather Pollen Pass", 
    Cost = 400, 
    PassID = 4231126, 
    Hidden = true, 
    Icon = "rbxassetid://1537260771", 
    Description = "Bees collect twice as much pollen when gathering.", 
    Subtext = "(Permanent one time purchase)", 
    Count = "", 
    Items = {
        {
            Category = "Buff", 
            Type = "x2 Bee Gather Voucher", 
            Alert = false, 
            Logged = false
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v27 in ipairs(v9.Items) do
        v27.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "x2 Honey Speed Pass", 
    Cost = 250, 
    PassID = 4231119, 
    Hidden = true, 
    Icon = "rbxassetid://1537235536", 
    Description = "Bees convert pollen into honey twice as fast.", 
    Subtext = "(Permanent one time purchase)", 
    Count = "", 
    Items = {
        {
            Category = "Buff", 
            Type = "x2 Convert Speed Voucher", 
            Alert = false, 
            Logged = false
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v29 in ipairs(v9.Items) do
        v29.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Silver Egg", 
    Cost = 100, 
    NoChina = true, 
    PaidRandom = true, 
    ProductID = 170762750, 
    Icon = v1.Get("Silver").Icon, 
    Description = "Hatches into a special bee!", 
    Subtext = "(64.9% Rare, 30% Epic, 5% Legendary, 0.1% Mythic)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Silver", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v31 in ipairs(v9.Items) do
        v31.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Gold Egg", 
    Cost = 200, 
    NoChina = true, 
    PaidRandom = true, 
    ProductID = 170762945, 
    Icon = v1.Get("Gold").Icon, 
    Description = "Always hatches into\nan Epic, Legendary or Mythic bee!", 
    Subtext = "(79% Epic, 20% Legendary, 1% Mythic)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Gold", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v33 in ipairs(v9.Items) do
        v33.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Diamond Egg", 
    Cost = 400, 
    NoChina = true, 
    PaidRandom = true, 
    ProductID = 170763077, 
    Icon = v1.Get("Diamond").Icon, 
    Description = "Always hatches into\na Legendary or Mythic bee!", 
    Subtext = "(95% Legendary, 5% Mythic)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Diamond", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v35 in ipairs(v9.Items) do
        v35.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Star Egg", 
    Cost = 800, 
    NoChina = true, 
    ProductID = 303245304, 
    Icon = v1.Get("Star").Icon, 
    Limit = 5, 
    PaidRandom = true, 
    Description = "Always hatches into a\nGifted bee you don't currently have in your hive!", 
    Subtext = "(Excludes Event bees. Limit 5 per player.)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Star", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v37 in ipairs(v9.Items) do
        v37.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Mythic Egg", 
    Cost = 1200, 
    NoChina = true, 
    ProductID = 970942413, 
    Icon = v1.Get("Mythic").Icon, 
    PaidRandom = true, 
    Limit = 3, 
    Description = "Always hatches into a\nrandom Mythic Bee!", 
    Subtext = "(Limit 3 per player.)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Mythic", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v39 in ipairs(v9.Items) do
        v39.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Ticket", 
    Cost = 10, 
    ProductID = 202461905, 
    Icon = v1.Get("Ticket").Icon, 
    Description = "Used to activate and purchase various things in the game.", 
    Subtext = "", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v41 in ipairs(v9.Items) do
        v41.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "100 Tickets", 
    Cost = 400, 
    ProductID = 202465438, 
    Icon = v1.Get("Ticket").Icon, 
    Description = "A value pack of tickets!", 
    Subtext = "(x2.5 Value. 4\238\128\130 Per Ticket.)", 
    Count = "x100", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 100
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v43 in ipairs(v9.Items) do
        v43.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "510 Tickets", 
    Cost = 1700, 
    ProductID = 227847161, 
    Icon = v1.Get("Ticket").Icon, 
    Description = "A value pack of tickets!", 
    Subtext = "(x3 Value. 3\226\133\147\238\128\130 Per Ticket.)", 
    Count = "x510", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 510
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v45 in ipairs(v9.Items) do
        v45.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "1800 Tickets", 
    Cost = 4500, 
    ProductID = 415655099, 
    Icon = v1.Get("Ticket").Icon, 
    Description = "A value pack of tickets!", 
    Subtext = "(x4 Value. 2.5\238\128\130 Per Ticket.)", 
    Count = "x1800", 
    Items = {
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 1800
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v47 in ipairs(v9.Items) do
        v47.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Ticket Voucher", 
    Cost = 400, 
    ProductID = 3488694052, 
    Icon = "rbxassetid://75051295977155", 
    Description = "Can be redeemed for 100 Tickets. Only 1 may be redeemed per day.", 
    Subtext = "(This is a tradable voucher.)", 
    Count = "", 
    Items = {
        {
            Category = "Sticker", 
            Type = "Ticket Voucher", 
            Amount = 1, 
            OpenMenu = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v49 in ipairs(v9.Items) do
        v49.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Royal Jelly", 
    Cost = 45, 
    Order = 4, 
    NoChina = true, 
    PaidRandom = true, 
    ProductID = 170765883, 
    Icon = v1.Get("RoyalJelly").Icon, 
    Description = "Transforms a bee's type.", 
    Subtext = "(70% Rare, 27% Epic, 3% Legendary)", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v51 in ipairs(v9.Items) do
        v51.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "10 Royal Jellies", 
    Cost = 300, 
    NoChina = true, 
    PaidRandom = true, 
    Order = 5, 
    ProductID = 170766068, 
    Icon = v1.Get("RoyalJelly").Icon, 
    Description = "A value pack of Royal Jellies.", 
    Subtext = "(33% Discount)", 
    Count = "x10", 
    Items = {
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 10
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v53 in ipairs(v9.Items) do
        v53.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Magic Bean", 
    Cost = 30, 
    ProductID = 415654788, 
    PaidRandom = true, 
    Icon = v1.Get("MagicBean").Icon, 
    Description = "Activate to plant a random Sprout in a field. Collect pollen to make it grow - once it's done you win prizes!", 
    Subtext = "", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v55 in ipairs(v9.Items) do
        v55.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "10 Magic Beans", 
    Cost = 200, 
    ProductID = 765937696, 
    PaidRandom = true, 
    Icon = v1.Get("MagicBean").Icon, 
    Description = "A value pack of Magic Beans.", 
    Subtext = "(33% Discount)", 
    Count = "x10", 
    Items = {
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 10
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v57 in ipairs(v9.Items) do
        v57.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Sticker Planter", 
    Cost = 100, 
    ProductID = 1728457167, 
    Icon = v1.Get("StickerPlanter").Icon, 
    PaidRandom = true, 
    Tradable = true, 
    Description = "Grows in around 3 hours playtime. Grants Nectar, Stickers (at least 5), and more. Always spawns a Rare Puffshroom (or better)!", 
    Subtext = "(Requires 20 bees to purchase. Limit 10.)", 
    StatReqs = {
        {
            Type = "Have Bees", 
            Amount = 20
        }
    }, 
    StatReqsMsg = "You must have 20 or more bees to purchase a Sticker Planter.", 
    Limit = 10, 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "StickerPlanter", 
            Amount = 1, 
            IgnoreCap = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v59 in ipairs(v9.Items) do
        v59.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Night Bell", 
    Cost = 80, 
    ProductID = 438400001, 
    Icon = v1.Get("NightBell").Icon, 
    Description = "Summons nighttime. A Moon Sprout and a wild Vicious Bee are guaranteed to appear.", 
    Subtext = "", 
    Count = "", 
    Items = {
        {
            Category = "Eggs", 
            Type = "NightBell", 
            Amount = 1
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v61 in ipairs(v9.Items) do
        v61.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Honey Pouch", 
    Cost = 25, 
    ProductID = 170763462, 
    Icon = l_Texture_0, 
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    }, 
    Description = "Instantly gain 10,000 Honey.", 
    Subtext = "", 
    Count = "x10,000", 
    Items = {
        {
            Category = "Honey", 
            Amount = 10000, 
            Alert = true, 
            Logged = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v63 in ipairs(v9.Items) do
        v63.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Honey Sack", 
    Cost = 300, 
    ProductID = 170763818, 
    Icon = l_Texture_0, 
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    }, 
    Description = "Instantly gain 250,000 Honey.", 
    Subtext = "", 
    Count = "x250,000", 
    Items = {
        {
            Category = "Honey", 
            Amount = 250000, 
            Alert = true, 
            Logged = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v65 in ipairs(v9.Items) do
        v65.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Honey Chest", 
    Cost = 800, 
    ProductID = 170764451, 
    Icon = l_Texture_0, 
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    }, 
    Description = "Instantly gain 1,000,000 Honey.", 
    Subtext = "", 
    Count = "x1,000,000", 
    Items = {
        {
            Category = "Honey", 
            Amount = 1000000, 
            Alert = true, 
            Logged = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v67 in ipairs(v9.Items) do
        v67.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = {
    Name = "Honey Vault", 
    Cost = 1700, 
    ProductID = 170765430, 
    Icon = l_Texture_0, 
    InvalidPlaceTypes = {
        ["Classic Minigame"] = true
    }, 
    Description = "Instantly gain 5,000,000 Honey.", 
    Subtext = "", 
    Count = "x5,000,000", 
    Items = {
        {
            Category = "Honey", 
            Amount = 5000000, 
            Alert = true, 
            Logged = true
        }
    }, 
    Order = v3 + 1
};
v3 = v9.Order;
if not v9.DisplayName then
    v9.DisplayName = v9.Name;
end;
if type(v9.Items) ~= "function" then
    for _, v69 in ipairs(v9.Items) do
        v69.Unfarmed = true;
    end;
end;
v4[v9.Name] = v9;
v9 = game:GetService("PolicyService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v71 = nil;
local v72 = nil;
if l_LocalPlayer_0 then
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 3426 ]]
        -- upvalues: v9 (copy), l_LocalPlayer_0 (copy)
        return v9:GetPolicyInfoForPlayerAsync(l_LocalPlayer_0);
    end);
    if not l_status_0 then
        warn("PolicyService error: " .. l_result_0);
        v71 = true;
        v72 = true;
    else
        if l_result_0.ArePaidRandomItemsRestricted then
            v71 = true;
        end;
        if not l_result_0.IsPaidItemTradingAllowed then
            v72 = true;
        end;
    end;
end;
local l_PlaceType_0 = require(game.ReplicatedFirst.PlaceInfo).PlaceType;
for v76, v77 in pairs(v4) do
    v77.Name = v76;
    if v77.PassId then
        v77.PassID = v77.PassId;
    end;
    if v77.ProductId then
        v77.ProductID = v77.ProductId;
    end;
    v77.PassId = v77.PassID;
    v77.ProductId = v77.ProductID;
    if v77.PassID then
        v77.Unique = true;
    end;
    if v77.InvalidPlaceTypes and v77.InvalidPlaceTypes[l_PlaceType_0] then
        v77.ProductID = 0;
        v77.PassId = 0;
    end;
    if v71 and v77.PaidRandom then
        v77.Hidden = true;
    end;
    if v72 and v77.Tradable then
        v77.Hidden = true;
    end;
end;
return v4;