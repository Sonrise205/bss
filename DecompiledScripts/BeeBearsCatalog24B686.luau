local v0 = {};
local l_Value_0 = game.ReplicatedStorage.Xmas2024BDeadline.Value;
local v2 = require(game.ReplicatedStorage.Stickers.StickerTypes);
local _ = {
    "Xmas Present 24B", 
    "Xmas Balloon Bundle 24B", 
    "Xmas Basic Bean Bundle 24B", 
    "Xmas Shiny Bundle 24B", 
    "Xmas Candlewax Bundle 24B", 
    "Xmas Peppermint Bundle 24B", 
    "Xmas Poinsettia Pack 24B", 
    "Xmas Planter Sampler Pack 24B", 
    "Xmas Critter Comforts Pack 24B", 
    "Xmas Brilliant Beesmas Bundle 24B", 
    "Xmas Musical Megabundle 24B", 
    "Xmas Reindeer Games Pack 24B", 
    "Xmas Triumphant Turp Pack 24B", 
    "Xmas Silver Egg 24B", 
    "Xmas Gold Egg 24B", 
    "Xmas Diamond Egg 24B", 
    "Xmas Mythic Egg 24B", 
    "Xmas Gifted Silver Egg 24B", 
    "Xmas Gifted Gold Egg 24B", 
    "Xmas Gifted Diamond Egg 24B", 
    "Xmas Gifted Mythic Egg 24B", 
    "Xmas Star Treat 24B", 
    "Xmas 50 Super Smoothies 24B"
};
v0["Xmas Present 24B"] = {
    Tag = "XMPRS24B", 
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
v0["Xmas Brilliant Beesmas Bundle 24B"] = {
    Tag = "XMBBB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Brilliant Beesmas Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Beesmas Tree Hat"].Texture, 
    Desc = "1 Beesmas Tree Hat Beequip, 1 Random Beesmas Light Sticker, 10 Glitters, 5 Caustic Wax", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Beesmas Tree Hat", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Sticker", 
            Type = {
                "Green Beesmas Light", 
                "Red Beesmas Light", 
                "Blue Beesmas Light", 
                "Yellow Beesmas Light"
            }, 
            Amount = 1, 
            IgnoreCap = true, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 5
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
v0["Xmas Starter Sampler Pack 24B"] = {
    Tag = "XMSSP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Starter Sampler Pack", 
    Icon = game.ReplicatedStorage.EggTypes.WhirligigIcon.Texture, 
    Desc = "3 Whirligigs, 3 Field Dice, 3 Micro-Converters, 3 Glues", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "Whirligig", 
            Amount = 3, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "FieldDice", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "Micro-Converter", 
            Amount = 3, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Glue", 
            Amount = 3
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 50
        }
    }, 
    Limit = 1
};
v0["Xmas Tempting Treat Pack 24B"] = {
    Tag = "XMTmTP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Tempting Treat Pack", 
    Icon = game.ReplicatedStorage.EggTypes.AtomicTreatIcon.Texture, 
    Desc = "3 Atomic Treats, 100 Sunflower Seeds, 100 Pineapples, 100 Bitterberries, 50 Moon Charms", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "AtomicTreat", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "SunflowerSeed", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "Pineapple", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "Bitterberry", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "MoonCharm", 
            Amount = 50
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
v0["Xmas Musical Megabundle 24B"] = {
    Tag = "XMMMB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Musical Mega-Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Horn Ornament"].Texture, 
    Desc = "1 Music Bee Egg, 1 Toy Horn Beequip, 1 Toy Drum Beequip, 5 Night Bells, 10 Swirled Wax", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "MusicBee", 
            Amount = 1
        }, 
        {
            Category = "Beequip", 
            Type = "Toy Drum", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Beequip", 
            Type = "Horn Ornament", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "NightBell", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 10
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 123
        }
    }, 
    Limit = 1
};
v0["Xmas Reindeer Games Pack 24B"] = {
    Tag = "XMRGP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Reindeer Games Pack", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Reindeer Antlers"].Texture, 
    Desc = "1 Puppy Bee's Reindeer Antlers Beequip, 3 Festive Beans, 10 Smooth Dice, 10 Ant Passes, 10 Robo Passes", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Reindeer Antlers", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "SmoothDice", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "AntPass", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "RoboPass", 
            Amount = 10, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 2000
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 200
        }
    }, 
    Limit = 1
};
v0["Xmas Peppermint Bundle 24B"] = {
    Tag = "XMPB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Peppermint Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Peppermint Antennas"].Texture, 
    Desc = "1 Peppermint Antennas Beequip, 5 Tropical Drinks, 15 Enzymes, 250 Gumdrops", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Peppermint Antennas", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "TropicalDrink", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "Enzymes", 
            Amount = 15
        }, 
        {
            Category = "Eggs", 
            Type = "Gumdrops", 
            Amount = 250
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 750
        }
    }, 
    Limit = 1
};
v0["Xmas Royal Blue Bundle 24B"] = {
    Tag = "XMRBB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Royal Blue Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Snow Tiara"].Texture, 
    Desc = "1 Snow Tiara Beequip, 4 Purple Potions, 44 Blue Extracts, 44 Royal Jellies, 444 Blueberries", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Snow Tiara", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "PurplePotion", 
            Amount = 4
        }, 
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 44
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 44
        }, 
        {
            Category = "Eggs", 
            Type = "Blueberry", 
            Amount = 444
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 4444
        }
    }, 
    Limit = 1
};
v0["Xmas Beans-mas Boosting Bundle 24B"] = {
    Tag = "XMBnBB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Beans-mas Boosting Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.FestiveBeanIcon.Texture, 
    Desc = "5 Festive Beans, 5 Marshmallow Bees, 25 Purple Potions, 100 Jelly Beans", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "MarshmallowBee", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "PurplePotion", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 100, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 50000
        }
    }, 
    Limit = 1
};
v0["Xmas Shiny Bundle 24B"] = {
    Tag = "XMSB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Shiny Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.StarJellyIcon.Texture, 
    Desc = "1 Star Jelly, 10 Oils, 10 Neonberries, 25 Moon Charms", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "StarJelly", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Oil", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "Neonberry", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "MoonCharm", 
            Amount = 25
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 200
        }
    }, 
    Limit = 1
};
v0["Xmas Island Bundle 24B"] = {
    Tag = "XMIB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Island Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Lei.Texture, 
    Desc = "1 Lei Beequip, 1 Refreshing Vial, 25 Tropical Drinks, 250 Coconuts", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Lei", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "RefreshingVial", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "TropicalDrink", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Coconut", 
            Amount = 250
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 1250
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 50
        }
    }, 
    Limit = 1
};
v0["Xmas Basic Bean Bundle 24B"] = {
    Tag = "XMBsB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Basic Bean Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.JellyBeansIcon.Texture, 
    Desc = "10 Jelly Beans, 5 Magic Beans, 5 Soft Wax", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 5
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 5
        }
    }, 
    Limit = 1
};
v0["Xmas Candlewax Bundle 24B"] = {
    Tag = "XMCWB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Candlewax Bundle", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons["Electric Candle"].Texture, 
    Desc = "1 Electric Candle Beequip, 1 Caustic Wax, 1 Swirled Wax, 5 Hard Wax", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Electric Candle", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "HardWax", 
            Amount = 5
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 333
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 3
        }
    }, 
    Limit = 1
};
v0["Xmas Planter Sampler Pack 24B"] = {
    Tag = "XMPSP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Planter Sampler Pack", 
    Icon = game.ReplicatedStorage.EggTypes.FestivePlanterIcon.Texture, 
    Desc = "1 Festive Planter, 1 Sticker Planter, 1 Ticket Planter", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "FestivePlanter", 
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
            Type = "TicketPlanter", 
            Amount = 1, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 400
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 8
        }
    }, 
    Limit = 1
};
v0["Xmas Critter Comforts Pack 24B"] = {
    Tag = "XMCCP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Critter Comforts Pack", 
    Icon = v2.Get("Critter In A Stocking").Image, 
    Desc = "1 Critter In A Stocking Sticker, 1 Festive Bean, 50 Magic Beans, 3 Comforting Vials", 
    Packs = {
        {
            Category = "Sticker", 
            Type = "Critter In A Stocking", 
            Amount = 1, 
            IgnoreCap = true, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 50
        }, 
        {
            Category = "Eggs", 
            Type = "ComfortingVial", 
            Amount = 3, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 4000
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 25
        }
    }, 
    Limit = 1
};
v0["Xmas Balloon Bundle 24B"] = {
    Tag = "XMBlB24B", 
    Expiration = l_Value_0, 
    DisplayName = "Balloon Bundle", 
    Icon = game.ReplicatedStorage.EggTypes.BlackBalloonIcon.Texture, 
    Desc = "1 Black Balloon, 1 White Balloon, 1 Red Balloon, 1 Pink Balloon", 
    Packs = {
        {
            Category = "Eggs", 
            Type = "BlackBalloon", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "WhiteBalloon", 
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
            Type = "PinkBalloon", 
            Amount = 1, 
            IgnoreCap = true
        }
    }, 
    Cost = {
        {
            Category = "Eggs", 
            Type = "Snowflake", 
            Amount = 100
        }
    }, 
    Limit = 1
};
v0["Xmas Poinsettia Pack 24B"] = {
    Tag = "XMPnP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Poinsettia Pack", 
    Icon = game.ReplicatedStorage.Beequips.BeequipTypes.Icons.Poinsettia.Texture, 
    Desc = "1 Poinsettia Beequip, 25 Red Extracts, 50 Honeysuckles", 
    Packs = {
        {
            Category = "Beequip", 
            Type = "Poinsettia", 
            Amount = 1, 
            OpenMenu = true
        }, 
        {
            Category = "Eggs", 
            Type = "RedExtract", 
            Amount = 25, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Honeysuckle", 
            Amount = 50, 
            IgnoreCap = true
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
            Amount = 15
        }
    }, 
    Limit = 1
};
v0["Xmas Triumphant Turp Pack 24B"] = {
    Tag = "XMTTP24B", 
    Expiration = l_Value_0, 
    DisplayName = "Triumphant Turp Pack", 
    Icon = game.ReplicatedStorage.EggTypes.TurpentineIcon.Texture, 
    Desc = "1 Turpentine, 10 Festive Planters, 10 Super Smoothies, 10 Caustic Wax, 10 Swirled Wax, 10 Loaded Dice", 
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
            Type = "SuperSmoothie", 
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
            Type = "LoadedDice", 
            Amount = 10, 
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
v0["Xmas Silver Egg 24B"] = {
    Tag = "XMSEG24B", 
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
v0["Xmas Gold Egg 24B"] = {
    Tag = "XGEG24B", 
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
v0["Xmas Diamond Egg 24B"] = {
    Tag = "XDME24B", 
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
v0["Xmas Mythic Egg 24B"] = {
    Tag = "XMYE24B", 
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
v0["Xmas Gifted Silver Egg 24B"] = {
    Tag = "XMGSEG24B", 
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
v0["Xmas Gifted Gold Egg 24B"] = {
    Tag = "XMGGEG24B", 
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
v0["Xmas Gifted Diamond Egg 24B"] = {
    Tag = "XMGDEG24B", 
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
v0["Xmas Gifted Mythic Egg 24B"] = {
    Tag = "XMGMEG24B", 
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
v0["Xmas Star Treat 24B"] = {
    Tag = "XMSTRT24B", 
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
v0["Xmas Super Smoothies 24B"] = {
    Tag = "XMHSS24B", 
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
v0["Xmas Flying Festive Bee Sticker 24B"] = {
    Tag = "XMFFBS24B", 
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
v0["Xmas Wavy Festive Hive Skin 24B"] = {
    Tag = "XMWFHS4B", 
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
            Amount = 5555
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 5
        }
    }, 
    Limit = 1
};
for _, v5 in pairs(v0) do
    for _, v7 in pairs(v5.Packs) do
        v7.IgnoreCap = true;
    end;
end;
return v0;