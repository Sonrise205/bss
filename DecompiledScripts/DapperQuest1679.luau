return function(_, _) --[[ Line: 2 ]]
    return {
        Quest = {
            DisplayName = "Dapper Quest 16", 
            Tasks = {
                {
                    Type = "Collect Nectar", 
                    NectarType = "Motivating", 
                    Amount = 216000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Stump Field", 
                    Amount = 500000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 100000000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Micro-Converter", 
                    Source = "Planter", 
                    VisibleSource = "Planters", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Whirligig", 
                    Source = "Planter", 
                    VisibleSource = "Planters", 
                    Amount = 25
                }, 
                {
                    Type = "Use Items", 
                    Item = "SoftWax", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Battle", 
                    Amount = 25000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Giant Ant", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Tunnel Bear", 
                    Amount = 2
                }, 
                {
                    Type = "Equip Beequips", 
                    Amount = 12
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "DamageToPuffshrooms", 
                    Amount = 1000000000, 
                    Description = "Deal 1,000,000,000 Damage to Puffshrooms."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "BeequipCaseSlot", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MotivatingVial", 
                    Amount = 2, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Neonberry", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "LoadedDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }
        }, 
        Start = {
            Say = {
                ""
            }
        }, 
        Ongoing = {
            Say = {
                ""
            }
        }, 
        Finish = {
            Say = {
                ""
            }
        }
    };
end;