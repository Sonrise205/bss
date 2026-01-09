return {
    Name = "Safety Cone", 
    Unready = true, 
    Description = "", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 8, 
        Rarity = "Epic"
    }, 
    Modifiers = {}, 
    HiveBonuses = {
        {
            Type = "PlayerHP", 
            Op = "Add", 
            Value = {
                3, 
                4
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Value = {
                0.04, 
                0.06
            }, 
            Resolution = 0.01
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Pumpkin Patch"
            }, 
            Op = "Add", 
            Value = {
                0.08, 
                0.12
            }, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {}
};