return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    v0.DisplayName = "Gummy Bear";
    v0.TalkReqs = {
        {
            Type = "Have Items", 
            Items = {
                {
                    Category = "Accessory", 
                    Type = "Gummy Mask", 
                    Amount = 1
                }
            }, 
            Or = {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Accessory", 
                        Type = "Gummy Boots", 
                        Amount = 1
                    }
                }, 
                Or = {
                    Type = "Have Items", 
                    Items = {
                        {
                            Category = "Collector", 
                            Type = "Gummyballer", 
                            Amount = 1
                        }
                    }
                }
            }
        }
    };
    local function v4(v1) --[[ Line: 39 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v1.Character;
        if not l_Character_0 then
            return;
        else
            local v3 = v1:WaitForChild("SpawnPos", 1);
            if v3 and v3.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v3.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    v0:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Quest Is In Progress", 
                Quest = "GummyBearXmas25"
            }
        }, 
        Start = {
            Say = {
                "A new year, a GOO YEAR, has begun!", 
                "Your goo year's resolution: Prepare the beacon at once."
            }
        }, 
        Options = {
            {
                Text = "Talk to Gummy Bear."
            }, 
            {
                Text = "Return to your hive.", 
                ActionTag = "GBTeleportToHive", 
                Action = v4, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitGummyBear(v0);
    v0:AddOverrideEvent({
        Type = "Options", 
        Start = {
            Say = {
                "A beekeeper approaches, Gummy Bee!"
            }
        }, 
        Options = {
            {
                Text = "Talk to Gummy Bear."
            }, 
            {
                Text = "Return to your hive.", 
                ActionTag = "GBTeleportToHive", 
                Action = v4, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "Our Gummy Army marches forward at a steady, viscous pace", 
                "An inevitable ooze that envelopes all things, uniting us all!", 
                "This glorious gummy world awaits you and your Gummy Bee as well.", 
                "A place where nothing is bitter, and EVERYTHING is sweet!"
            }
        }
    });
end;