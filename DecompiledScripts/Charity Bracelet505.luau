return {
    Name = "Charity Bracelet", 
    Unready = true, 
    Description = "An engraved rubber bracelet that contributes to some cause.", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 10, 
        Types = {
            "Basic", 
            "Hasty", 
            "Cool", 
            "Bucko", 
            "Riley", 
            "Festive"
        }
    }, 
    Modifiers = {
        {
            Stat = "InstantConversion", 
            Value = {
                0.1, 
                0.2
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
                0.05, 
                0.08
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "HoneyAtHive", 
            Op = "Add", 
            Value = {
                0.02, 
                0.03
            }, 
            Chance = 1
        }
    }, 
    Upgrades = {
        {
            HiveBonusStat = "HoneyAtHive", 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 8, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }
    }
};