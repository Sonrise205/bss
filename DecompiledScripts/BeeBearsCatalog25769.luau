local v0 = {};
local l_Value_0 = game.ReplicatedStorage.Xmas2025Deadline.Value;
local v2 = require(game.ReplicatedStorage.Stickers.StickerTypes);
local _ = {
    "Xmas Present 25", 
    "Xmas Cloud Bundle 25", 
    "Xmas Bean Soup Bundle 25", 
    "Xmas White Beesmas Bundle 25", 
    "Xmas Festive Floral Bundle 25", 
    "Xmas Night-Before Bundle 25", 
    "Xmas Super Snowman Bundle 25", 
    "Xmas Festive Fun Pack 25", 
    "Xmas Poinsettia Bundle 25", 
    "Xmas Saintly Puff Pack 25", 
    "Xmas Pinecone Pack 25", 
    "Xmas Season's Sharing Bundle 25", 
    "Xmas Radioactive Bundle 25", 
    "Xmas Snow Queen Bundle 25", 
    "Xmas Rapid Reindeer Bundle 25", 
    "Xmas Tempting Ticket Pack 25", 
    "Xmas Triumphant Turp Pack 25", 
    "Xmas Silver Egg 25", 
    "Xmas Gold Egg 25", 
    "Xmas Diamond Egg 25", 
    "Xmas Mythic Egg 25", 
    "Xmas Gifted Silver Egg 25", 
    "Xmas Gifted Gold Egg 25", 
    "Xmas Gifted Diamond Egg 25", 
    "Xmas Gifted Mythic Egg 25", 
    "Xmas Star Treat 25", 
    "Xmas Super Smoothies 25", 
    "Xmas Wavy Festive Hive Skin 25", 
    "Xmas Flying Festive Bee Sticker 25"
};
v0["Xmas Present 25"] = {
    Tag = "XM25_P", 
    Expiration = l_Value_0, 
    DisplayName = "Present", 
    Icon = game.ReplicatedStorage.EggTypes.PresentIcon.Texture, 
    Desc = "A festively wrapped gift. Exchange it with an NPC for prizes!", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Present", 
            Amount = 1, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 250
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 10
        }
    }, 
    Limit = 1
};
v0["Xmas Cloud Bundle 25"] = {
    Tag = "XM25_ClB", 
    Expiration = l_Value_0, 
    DisplayName = "Winter Winds Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.CloudVialIcon.Texture, 
    Desc = "3 Cloud Vials, 3 Whirligigs, 33 Gumdrops", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "CloudVial", 
            Amount = 3, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Whirligig", 
            Amount = 3, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Gumdrops", 
            Amount = 33, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 33
        }
    }, 
    Limit = 1
};
v0["Xmas Bean Soup Bundle 25"] = {
    Tag = "XM25_BoBB", 
    Expiration = l_Value_0, 
    DisplayName = "Bowl-Of-Beans Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.MagicBeanIcon.Texture, 
    Desc = "5 Magic Beans, 5 Royal Jellies, 10 Jelly Beans, 50 Bitterberries", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Bitterberry", 
            Amount = 50, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 250
        }
    }, 
    Limit = 1
};
v0["Xmas White Beesmas Bundle 25"] = {
    Tag = "XM25_WBB", 
    Expiration = l_Value_0, 
    DisplayName = "White Beesmas Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.WhiteBalloonIcon.Texture, 
    Desc = "2 White Balloons, 3 Glitters, 4 Soft Wax, 5 Royal Jellies", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "WhiteBalloon", 
            Amount = 2, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 3, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 4, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 5, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 3
        }
    }, 
    Limit = 1
};
v0["Xmas Festive Floral Bundle 25"] = {
    Tag = "XM25_FFlB", 
    Expiration = l_Value_0, 
    DisplayName = "Festive Floral Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.BloomShakerIcon.Texture, 
    Desc = "1 Bloom Shaker, 10 Oils, 10 Field Dice, 40 Honeysuckles", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "BloomShaker", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Oil", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "FieldDice", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Honeysuckle", 
            Amount = 40, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 400
        }
    }, 
    Limit = 1
};
v0["Xmas Night-Before Bundle 25"] = {
    Tag = "XM25_NBB", 
    Expiration = l_Value_0, 
    DisplayName = "Night-Before Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.NightBellIcon.Texture, 
    Desc = "1 Night Bell, 10 Enzymes, 50 Moon Charms, 1 Gifted Exhausted Bee Egg", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "NightBell", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Enzymes", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "MoonCharm", 
            Amount = 50, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "GiftedExhaustedBee", 
            Amount = 1, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 10
        }
    }, 
    Limit = 1
};
v0["Xmas Super Snowman Bundle 25"] = {
    Tag = "XM25_SSMB", 
    Expiration = l_Value_0, 
    DisplayName = "Super Snowman Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Snowglobe.Texture, 
    Desc = "1 Snowglobe Beequip, 25 Blue Extracts, 25 Stingers, 1 Gifted Frosty Bee Egg", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Snowglobe", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 25, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Stinger", 
            Amount = 25, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "GiftedFrostyBee", 
            Amount = 1, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 800
        }
    }, 
    Limit = 1
};
v0["Xmas Festive Fun Pack 25"] = {
    Tag = "XM25_PlPP", 
    Expiration = l_Value_0, 
    DisplayName = "Festive Fun Pack", 
    Icon = game.ReplicatedStorage.EggTypes.FestivePlanterIcon.Texture, 
    Desc = "1 Festive Planter, 1 Red Balloon, 5 Hard Wax, 5 Loaded Dice", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "FestivePlanter", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "RedBalloon", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "HardWax", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "LoadedDice", 
            Amount = 5, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 1000
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 5
        }
    }, 
    Limit = 1
};
v0["Xmas Poinsettia Bundle 25"] = {
    Tag = "XM25_PnB", 
    Expiration = l_Value_0, 
    DisplayName = "Poinsettia Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Poinsettia.Texture, 
    Desc = "1 Poinsettia Beequip, 5 Ant Passes, 25 Red Extract, 250 Pineapples", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Poinsettia", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "AntPass", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "RedExtract", 
            Amount = 25, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Pineapple", 
            Amount = 250, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 250
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 25
        }
    }, 
    Limit = 1
};
v0["Xmas Saintly Puff Pack 25"] = {
    Tag = "XM25_SnPP", 
    Expiration = l_Value_0, 
    DisplayName = "Saint Puff's Pack", 
    Icon = v2.Get("Festive Pufferfish").Image, 
    Desc = "1 Festive Pufferfish Sticker, 1 Star Jelly, 1 Black Balloon, 1 Sticker Planter, 10 Glues", 
    Packs = {
        {
            Category = "Sticker", 
            Type = "Festive Pufferfish", 
            Amount = 1, 
            IgnoreCap = true, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "StarJelly", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "BlackBalloon", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "StickerPlanter", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Glue", 
            Amount = 10, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 50
        }
    }, 
    Limit = 1
};
v0["Xmas Pinecone Pack 25"] = {
    Tag = "XM25_PncP", 
    Expiration = l_Value_0, 
    DisplayName = "Frozen Forest Pack", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Pinecone.Texture, 
    Desc = "1 Pinecone Beequip, 1 Comforting Vial, 5 Swirled Wax, 50 Whirligigs, 500 Sunflower Seeds", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Pinecone", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "ComfortingVial", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Whirligig", 
            Amount = 50, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "SunflowerSeed", 
            Amount = 500, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 1200
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 40
        }
    }, 
    Limit = 1
};
v0["Xmas Season's Sharing Bundle 25"] = {
    Tag = "XM25_SnShB", 
    Expiration = l_Value_0, 
    DisplayName = "Season's Sharing Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.NectarShowerVialIcon.Texture, 
    Desc = "1 Nectar Shower Vial, 25 Magic Beans, 50 Jelly Beans, 1,000 Gumdrops", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "NectarShowerVial", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 25, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 50, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Gumdrops", 
            Amount = 1000, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 600
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 60
        }
    }, 
    Limit = 1
};
v0["Xmas Radioactive Bundle 25"] = {
    Tag = "XM25_RdaB", 
    Expiration = l_Value_0, 
    DisplayName = "Radioactive Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Beesmas Tree Hat"].Texture, 
    Desc = "1 Beesmas Tree Hat, 5 Atomic Treats, 10 Caustic Waxes, 15 Micro-Converters, 50 Neonberries", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Beesmas Tree Hat", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "AtomicTreat", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Micro-Converter", 
            Amount = 15, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Neonberry", 
            Amount = 50, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 150
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 150
        }
    }, 
    Limit = 1
};
v0["Xmas Snow Queen Bundle 25"] = {
    Tag = "XM25_SQB", 
    Expiration = l_Value_0, 
    DisplayName = "Snow Queen Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Snow Tiara"].Texture, 
    Desc = "1 Snow Tiara, 1 Festive Bean, 5 Swirled Wax, 25 Blue Extracts, 1 Gifted Diamond Bee Egg", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Snow Tiara", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "GiftedDiamondBee", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 11111
        }
    }, 
    Limit = 1
};
v0["Xmas Rapid Reindeer Bundle 25"] = {
    Tag = "XM25_RndB", 
    Expiration = l_Value_0, 
    DisplayName = "Reindeer Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Reindeer Antlers"].Texture, 
    Desc = "1 Puppy Bee's Reindeer Antlers, 1 Super Smoothie, 25 Oils, 25 Glitters, 100 Coconuts", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Reindeer Antlers", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "SuperSmoothie", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Oil", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Coconut", 
            Amount = 100
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 250
        }
    }, 
    Limit = 1
};
v0["Xmas Tempting Ticket Pack 25"] = {
    Tag = "XM25_TmTP", 
    Expiration = l_Value_0, 
    DisplayName = "Tempting Ticket Pack", 
    Icon = v2.Get("Ticket Voucher").Image, 
    Desc = "1 Ticket Voucher, 5 Festive Beans, 5 Ticket Planters, 5 Robo Passes, 555 Tickets", 
    Packs = {
        {
            Category = "Sticker", 
            Type = "Ticket Voucher", 
            Amount = 1, 
            IgnoreCap = true, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "TicketPlanter", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "RoboPass", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 555
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 55555
        }
    }, 
    Limit = 1
};
v0["Xmas Triumphant Turp Pack 25"] = {
    Tag = "XM25_PpTMP", 
    Expiration = l_Value_0, 
    DisplayName = "Purple-Turple Mega Pack", 
    Icon = game.ReplicatedStorage.EggTypes.TurpentineIcon.Texture, 
    Desc = "1 Turpentine, 10 Festive Planters, 10 Caustic Wax, 10 Swirled Wax, 100 Purple Potions", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Turpentine", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "FestivePlanter", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "PurplePotion", 
            Amount = 100, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 25000
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 250
        }
    }, 
    Limit = 1
};
v0["Xmas Silver Egg 25"] = {
    Tag = "XMSEG25", 
    Expiration = l_Value_0, 
    DisplayName = "Silver Egg", 
    Desc = "Hatches into a Rare, Epic, Legendary, or Mythic Bee!", 
    Icon = game.ReplicatedStorage.EggTypes.SilverIcon.Texture, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Silver", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 5
        }
    }, 
    Limit = 1
};
v0["Xmas Gold Egg 25"] = {
    Tag = "XGEG25", 
    Expiration = l_Value_0, 
    DisplayName = "Gold Egg", 
    Desc = "Hatches into an Epic, Legendary, or Mythic Bee!", 
    Icon = game.ReplicatedStorage.EggTypes.GoldIcon.Texture, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Gold", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 10
        }
    }, 
    Limit = 1
};
v0["Xmas Diamond Egg 25"] = {
    Tag = "XDME25", 
    Expiration = l_Value_0, 
    DisplayName = "Diamond Egg", 
    Icon = game.ReplicatedStorage.EggTypes.DiamondIcon.Texture, 
    Desc = "Hatches into a Legendary or Mythic Bee!", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Diamond", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 1000
        }
    }, 
    Limit = 1
};
v0["Xmas Mythic Egg 25"] = {
    Tag = "XMYE25", 
    Expiration = l_Value_0, 
    DisplayName = "Mythic Egg", 
    Icon = game.ReplicatedStorage.EggTypes.MythicIcon.Texture, 
    Desc = "Hatches into a random Mythic Bee!", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Mythic", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 500
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 100
        }
    }, 
    Limit = 1
};
v0["Xmas Gifted Silver Egg 25"] = {
    Tag = "XMGSEG25", 
    Expiration = l_Value_0, 
    DisplayName = "Gifted Silver Egg", 
    Desc = "Hatches into a Gifted Rare, Epic, Legendary, or Mythic Bee!", 
    Icon = game.ReplicatedStorage.EggTypes.GiftedSilverIcon.Texture, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "GiftedSilver", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 2500
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 10
        }
    }, 
    Limit = 1
};
v0["Xmas Gifted Gold Egg 25"] = {
    Tag = "XMGGEG25", 
    Expiration = l_Value_0, 
    DisplayName = "Gifted Gold Egg", 
    Desc = "Hatches into a Gifted Epic, Legendary, or Mythic Bee!", 
    Icon = game.ReplicatedStorage.EggTypes.GiftedGoldIcon.Texture, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "GiftedGold", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 100
        }
    }, 
    Limit = 1
};
v0["Xmas Gifted Diamond Egg 25"] = {
    Tag = "XMGDEG25", 
    Expiration = l_Value_0, 
    DisplayName = "Gifted Diamond Egg", 
    Desc = "Hatches into a Gifted Legendary or Mythic Bee!", 
    Icon = game.ReplicatedStorage.EggTypes.GiftedDiamondIcon.Texture, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "GiftedDiamond", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 15000
        }
    }, 
    Limit = 1
};
v0["Xmas Gifted Mythic Egg 25"] = {
    Tag = "XMGMEG25", 
    Expiration = l_Value_0, 
    DisplayName = "Gifted Mythic Egg", 
    Desc = "Hatches into a random Gifted Mythic Bee!", 
    Icon = game.ReplicatedStorage.EggTypes.GiftedMythicIcon.Texture, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "GiftedMythic", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 10000
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 150
        }
    }, 
    Limit = 1
};
v0["Xmas Star Treat 25"] = {
    Tag = "XMSTRT25", 
    Expiration = l_Value_0, 
    DisplayName = "Star Treat", 
    Icon = game.ReplicatedStorage.EggTypes.StarTreatIcon.Texture, 
    Desc = "Turns a bee into a Gifted Bee!", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "StarTreat", 
            Amount = 1
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 10000
        }
    }, 
    Limit = 1
};
v0["Xmas Super Smoothies 25"] = {
    Tag = "XMHSS25", 
    Expiration = l_Value_0, 
    DisplayName = "50 Super Smoothies", 
    Icon = game.ReplicatedStorage.EggTypes.SuperSmoothieIcon.Texture, 
    Desc = "50 Super Smoothies! Grants many boosts for 20 minutes. ", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "SuperSmoothie", 
            Amount = 50
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 500
        }
    }, 
    Limit = 1
};
v0["Xmas Flying Festive Bee Sticker 25"] = {
    Tag = "XMFFBS25", 
    Expiration = l_Value_0, 
    DisplayName = "Flying Festive Bee Sticker", 
    Icon = v2.Get("Flying Festive Bee").Image, 
    Desc = "A Sticker that can be stuck to your hive.", 
    Packs = {
        {
            Category = "Sticker", 
            Type = "Flying Festive Bee", 
            Amount = 1, 
            IgnoreCap = true, 
            OpenMenu = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 20000
        }
    }, 
    Limit = 1
};
v0["Xmas Wavy Festive Hive Skin 25"] = {
    Tag = "XMWFHS25", 
    Expiration = l_Value_0, 
    DisplayName = "Wavy Festive Hive Skin", 
    Icon = v2.Get("Wavy Festive Hive Skin").Image, 
    Desc = "A hive skin with undulating edges in the color scheme of Festive Bee!", 
    Packs = {
        {
            Category = "Sticker", 
            Type = "Wavy Festive Hive Skin", 
            Amount = 1, 
            IgnoreCap = true, 
            OpenMenu = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 2500
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 10
        }
    }, 
    Limit = 1
};
for _, v5 in pairs(v0) do
    v5.AlertOnPurchase = true;
    for _, v7 in pairs(v5.Packs) do
        v7.IgnoreCap = true;
    end;
end;
return v0;