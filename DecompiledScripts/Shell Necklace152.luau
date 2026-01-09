return {
    Name = "Shell Necklace", 
    Unready = true, 
    Description = "An engraved rubber bracelet that contributes to some cause.", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 18, 
        Types = {
            "Basic", 
            "Rad", 
            "Exhausted", 
            "Music", 
            "Cobalt"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherWhiteMul", 
            Value = {
                1.8, 
                2.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "BubbleChance", 
            Value = {
                0.2, 
                0.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.08, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.5, 
                0.6
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Value = {
                0.06, 
                0.1
            }, 
            Resolution = 0.01
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Coconut Field"
            }, 
            Op = "Add", 
            Value = {
                0.18, 
                0.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bubble"
            }, 
            Op = "Add", 
            Value = {
                0.1, 
                0.14
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Upgrades = {}
};