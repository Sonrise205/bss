local v0 = {};
local v1 = {};
v0.BoardDefs = v1;
v0.UniversalVersion = 1;
local function v2(v3, v4, v5) --[[ Line: 11 ]] --[[ Name: _getRealPollenByTag ]]
    -- upvalues: v2 (copy)
    if not v3.Totals.Pollen.ByTag then
        return nil;
    else
        local v6 = v3.Totals.Pollen.ByTag[v4];
        if not v6 then
            return nil;
        else
            if v3.Totals.ChallengePollen then
                local v7 = v3.Totals.ChallengePollen.ByTag[v4];
                if v7 then
                    v6 = v6 - v7;
                end;
            end;
            if v5 then
                local v8 = v2(v3, v5);
                if v8 then
                    v6 = v6 - v8;
                end;
            end;
            return v6;
        end;
    end;
end;
local function v10(v9) --[[ Line: 38 ]] --[[ Name: _scoreBigNumToText ]]
    if v9 <= 1000000 then
        return require(game.ReplicatedStorage.NumberCommas)(v9);
    else
        return require(game.ReplicatedStorage.Utils.MoneyLib).ToStringLeaderboard(v9, 5);
    end;
end;
v1.Honey = {
    Title = "Top Honeymakers", 
    Intervals = {
        "All-Time", 
        "Daily", 
        "Monthly"
    }, 
    UpdatePriorities = {
        ["All-Time"] = 100, 
        Hourly = 101, 
        Daily = 99, 
        Weekly = 50, 
        Monthly = 49
    }, 
    MinScores = {
        ["All-Time"] = 100000000, 
        Hourly = 500000, 
        Daily = 100000000, 
        Weekly = 100000000, 
        Monthly = 100000000
    }, 
    Rewards = {
        Daily = {
            Ranks = 25, 
            Top100Tickets = 100, 
            Item = {
                Category = "Sticker", 
                Type = {
                    "Left Gold Swirl Fleuron", 
                    "Right Gold Swirl Fleuron"
                }, 
                Amount = 1
            }
        }
    }, 
    PlayerSaveCooldown = 180, 
    Calculation = function(v11, _, _) --[[ Line: 113 ]] --[[ Name: Calculation ]]
        local l_Honey_0 = v11.Totals.Honey;
        local l_ChallengeHoney_0 = v11.Totals.ChallengeHoney;
        if l_ChallengeHoney_0 then
            l_Honey_0 = l_Honey_0 - l_ChallengeHoney_0;
        end;
        return l_Honey_0;
    end, 
    ScoreToDisplayedValue = v10
};
v1.Goo = {
    Title = "Top Gummy Soldiers", 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 40, 
    PlayerSaveCooldown = 180, 
    MinScores = {
        ["All-Time"] = 100000000, 
        Daily = 100000000, 
        Weekly = 100000000, 
        Monthly = 100000000
    }, 
    Calculation = function(v16) --[[ Line: 152 ]] --[[ Name: Calculation ]]
        local l_All_0 = v16.Totals.Goo.All;
        if v16.Totals.ChallengeGoo then
            local l_All_1 = v16.Totals.ChallengeGoo.All;
            if l_All_1 then
                l_All_0 = l_All_0 - l_All_1;
            end;
        end;
        return l_All_0;
    end, 
    Rewards = {
        Daily = {
            Ranks = 1, 
            Top100Tickets = 50, 
            MinScore = 100000000, 
            Item = {
                Category = "Sticker", 
                Type = "Glowering Gummy Bear", 
                Amount = 1
            }
        }
    }, 
    ScoreToDisplayedValue = v10
};
local function v23(v19) --[[ Line: 178 ]] --[[ Name: pushPollenColorBoard ]]
    -- upvalues: v10 (copy), v1 (copy)
    local v22 = {
        Title = "Top " .. v19 .. " Pollen Collectors", 
        Intervals = {
            "All-Time", 
            "Daily"
        }, 
        UpdatePriorities = {
            ["All-Time"] = 80, 
            Daily = 70, 
            Weekly = 50, 
            Monthly = 40
        }, 
        MinScores = {
            ["All-Time"] = 100000000, 
            Daily = 100000000, 
            Weekly = 100000000, 
            Monthly = 100000000
        }, 
        GuiLightInfluence = 0.25, 
        PlayerSaveCooldown = 180, 
        GuiResolution = "Low", 
        Calculation = function(v20) --[[ Line: 212 ]] --[[ Name: Calculation ]]
            -- upvalues: v19 (copy)
            local v21 = v20.Totals.Pollen.Colors[v19];
            if v20.Totals.ChallengePollen then
                v21 = v21 - v20.Totals.ChallengePollen.Colors[v19];
            end;
            return v21;
        end, 
        ScoreToDisplayedValue = v10
    };
    v1[v19 .. "Pollen"] = v22;
    if v19 == "Blue" then
        v22.Rewards = {
            Daily = {
                Ranks = 25, 
                Top100Tickets = 25, 
                MinScore = 1000000000000, 
                Item = {
                    Category = "Sticker", 
                    Type = {
                        "Left Shining Diamond Fleuron", 
                        "Right Shining Diamond Fleuron"
                    }, 
                    Amount = 1
                }
            }
        };
        return;
    elseif v19 == "Red" then
        v22.Rewards = {
            Daily = {
                Ranks = 25, 
                Top100Tickets = 25, 
                MinScore = 1000000000000, 
                Item = {
                    Category = "Sticker", 
                    Type = {
                        "Left Mythic Gem Fleuron", 
                        "Right Mythic Gem Fleuron"
                    }, 
                    Amount = 1
                }
            }
        };
        return;
    else
        v22.Rewards = {
            Daily = {
                Ranks = 10, 
                Top100Tickets = 25, 
                MinScore = 1000000000000, 
                Item = {
                    Category = "Sticker", 
                    Type = {
                        "Basic White Hive Skin"
                    }, 
                    Amount = 1
                }
            }
        };
        return;
    end;
end;
v23("Red");
v23("White");
v23("Blue");
local v24 = {
    ["Ant Field"] = true, 
    ["Mixed Brick Field"] = true, 
    ["Red Brick Field"] = true, 
    ["White Brick Field"] = true, 
    ["Blue Brick Field"] = true
};
local function v29(v25) --[[ Line: 272 ]] --[[ Name: pushPollenZoneBoard ]]
    -- upvalues: v24 (copy), v1 (copy), v10 (copy)
    if v24[v25] then
        return;
    else
        v1[v25 .. " Pollen"] = {
            Title = "Top " .. v25 .. " Collectors", 
            MinScores = {
                ["All-Time"] = 100000000, 
                Daily = 10000000, 
                Weekly = 100000000, 
                Monthly = 100000000
            }, 
            Rewards = {
                Daily = {
                    Ranks = 25, 
                    Top100Tickets = 25, 
                    MinScore = 1000000000000, 
                    Item = {
                        Category = "Sticker", 
                        Type = v25 .. " Stamp", 
                        Amount = 1
                    }
                }
            }, 
            PlayerSaveCooldown = 180, 
            Intervals = {
                "All-Time", 
                "Daily"
            }, 
            GuiResolution = "Low", 
            UpdatePriority = 20, 
            Calculation = function(v26) --[[ Line: 319 ]] --[[ Name: Calculation ]]
                -- upvalues: v25 (copy)
                local v27 = v26.Totals.Pollen.Zones[v25];
                if not v27 then
                    return nil;
                else
                    if v26.Totals.ChallengePollen then
                        local v28 = v26.Totals.ChallengePollen.Zones[v25];
                        if v28 then
                            v27 = v27 - v28;
                        end;
                    end;
                    return v27;
                end;
            end, 
            ScoreToDisplayedValue = v10
        };
        return;
    end;
end;
local v30 = require(game.ReplicatedStorage.LocalFlowerTools).GetZones();
for v31, _ in pairs(v30) do
    v29(v31);
end;
local function v38(v33, v34, v35) --[[ Line: 348 ]] --[[ Name: pushPollenTagBoard ]]
    -- upvalues: v2 (copy), v10 (copy), v1 (copy)
    local v37 = {
        Title = "Top " .. v33 .. " Pollen Collectors", 
        Intervals = {
            "Daily"
        }, 
        MinScores = {
            ["All-Time"] = 10000000, 
            Daily = 10000000, 
            Weekly = 10000000, 
            Monthly = 10000000
        }, 
        PlayerSaveCooldown = 300, 
        GuiResolution = "Low", 
        UpdatePriority = 6, 
        Calculation = function(v36) --[[ Line: 365 ]] --[[ Name: Calculation ]]
            -- upvalues: v2 (ref), v33 (copy), v35 (copy)
            return (v2(v36, v33, v35));
        end, 
        ScoreToDisplayedValue = v10
    };
    v1[v33 .. " Pollen"] = v37;
    if v34 then
        v37.Rewards = {
            Daily = v34
        };
    end;
end;
v38("Rare Bee", {
    Ranks = 25, 
    UnfoundMinScore = 1000000000000, 
    Top100Tickets = 25, 
    Item = {
        Category = "Eggs", 
        Type = "GiftedMythic", 
        Amount = 1
    }
});
v38("Epic Bee", {
    Ranks = 25, 
    UnfoundMinScore = 1000000000000, 
    Top100Tickets = 25, 
    Item = {
        Category = "Eggs", 
        Type = "GiftedGold", 
        Amount = 1
    }
}, "Summoned Epic Bee");
v38("Legendary Bee", {
    Ranks = 25, 
    UnfoundMinScore = 1000000000000, 
    Top100Tickets = 25, 
    Item = {
        Category = "Eggs", 
        Type = "GiftedSilver", 
        Amount = 1
    }
});
v38("Mythic Bee", {
    Ranks = 5, 
    UnfoundMinScore = 1000000000000, 
    Top100Tickets = 25, 
    Item = {
        Category = "Sticker", 
        Type = "Mythic M", 
        Amount = 1
    }
});
v38("Common Bee", {
    Ranks = 5, 
    Top100Tickets = 50, 
    UnfoundMinScore = 1000000000000, 
    Item = {
        Category = "Sticker", 
        Type = "Round Basic Bee", 
        Amount = 1
    }
});
v38("Buzz Bomb", {
    Ranks = 10, 
    Top100Tickets = 25, 
    UnfoundMinScore = 1000000000000, 
    Item = {
        Category = "Sticker", 
        Type = "Basic Black Hive Skin", 
        Amount = 1
    }
});
local function v47(v39, v40, v41, v42, v43) --[[ Line: 435 ]] --[[ Name: pushDailyTotalsBoard ]]
    -- upvalues: v1 (copy)
    local v46 = {
        Title = v40, 
        Intervals = {
            "Daily"
        }, 
        MinScores = {
            ["All-Time"] = v41, 
            Daily = v41, 
            Weekly = v41, 
            Monthly = v41
        }, 
        PlayerSaveCooldown = 300, 
        GuiResolution = "Low", 
        UpdatePriority = 4, 
        Calculation = function(v44) --[[ Line: 451 ]] --[[ Name: Calculation ]]
            -- upvalues: v42 (copy)
            return require(game.ReplicatedStorage.StatTools).GetTotal(v44, v42);
        end, 
        ScoreToDisplayedValue = function(v45) --[[ Line: 456 ]] --[[ Name: ScoreToDisplayedValue ]]
            return require(game.ReplicatedStorage.NumberCommas)(v45);
        end
    };
    v1[v39] = v46;
    if v43 then
        v46.Rewards = {
            Daily = v43
        };
    end;
end;
v47("Haste Tokens", "Top Haste Token Collectors", 50, {
    "Collectibles", 
    "Haste"
}, {
    Ranks = 25, 
    Top100Tickets = 50, 
    Item = {
        Category = "Sticker", 
        Type = "Basic Pink Hive Skin", 
        Amount = 1
    }
});
v47("Sprout Tokens", "Top Sprout Token Collectors", 50, {
    "Collectibles", 
    "Sprout"
}, {
    Ranks = 25, 
    Top100Tickets = 50, 
    Item = {
        Category = "Sticker", 
        Type = "Basic Green Hive Skin", 
        Amount = 1
    }
});
v47("HoneyGift", "Top Honey Gift Receivers", 50, {
    "Collectibles", 
    "Honey Gift"
}, {
    Ranks = 25, 
    Top100Tickets = 50, 
    Item = {
        Category = "Eggs", 
        Type = "GiftedDiamond", 
        Amount = 1
    }
});
v47("WindyBeeTokens", "Top Wild Windy Token Collectors", 50, {
    "Collectibles", 
    "Windy Bee"
}, {
    Ranks = 10, 
    Top100Tickets = 50, 
    Item = {
        Category = "Sticker", 
        Type = "Tornado", 
        Amount = 1
    }
});
v47("AphidExterminators", "Top Aphid Exterminators", 5, {
    "AphidsDefeated"
}, {
    Ranks = 5, 
    Top100Tickets = 50, 
    Item = {
        Category = "Sticker", 
        Type = "Wavy Cyan Hive Skin", 
        Amount = 1
    }
});
v47("FirefliesChased", "Top Firefly Chasers", 25, {
    "Happenings", 
    "ChasedFireflies"
}, {
    Ranks = 25, 
    Top100Tickets = 50, 
    Item = {
        Category = "Sticker", 
        Type = "Glowing Smile", 
        Amount = 1
    }
});
v47("MemoryMatch", "Top Memory Matchers", 5, {
    "MemoryMatchPairs"
}, {
    Ranks = 25, 
    Top100Tickets = 50, 
    Item = {
        Category = "Eggs", 
        Type = "Mythic", 
        Amount = 1
    }
});
v1.Nectar = {
    Title = "Top Nectar Collectors", 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    MinScore = 1000, 
    PlayerSaveCooldown = 300, 
    MinScores = {
        ["All-Time"] = 1000000, 
        Daily = 1000, 
        Weekly = 1000, 
        Monthly = 1000
    }, 
    Rewards = {
        Daily = {
            Ranks = 5, 
            MinScore = 10000, 
            Top100Tickets = 25, 
            Item = {
                Category = "Sticker", 
                Type = "Dapper From Above", 
                Amount = 1
            }
        }
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 4, 
    Calculation = function(v48) --[[ Line: 557 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.StatTools).GetTotal(v48, {
            "Nectar", 
            "All"
        });
    end, 
    ScoreToDisplayedValue = function(v49) --[[ Line: 562 ]] --[[ Name: ScoreToDisplayedValue ]]
        return require(game.ReplicatedStorage.ReadableTimeString)(v49, true, true);
    end
};
v1.BattlePoints = {
    Title = "Top Battlers (Most Battle Points)", 
    MinScore = 100000, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 30, 
    Calculation = function(v50) --[[ Line: 581 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.MonsterTypes).CalculateBattlePoints(v50);
    end
};
if game.ReplicatedFirst.IsBeesmas.Value then
    v1.Snowbear = {
        Title = "Highest Snowbear Level", 
        MinScore = 2, 
        Intervals = {
            "All-Time"
        }, 
        GuiResolution = "Low", 
        UpdatePriority = 31, 
        Calculation = function(v51) --[[ Line: 595 ]] --[[ Name: Calculation ]]
            local l_Snowbear_0 = v51.Totals.Kills.Snowbear;
            if not l_Snowbear_0 then
                return nil;
            else
                return l_Snowbear_0 + 1;
            end;
        end
    };
    v1.RoboCake = {
        Title = "Highest Robo Party Cake Rank", 
        MinScore = 1, 
        Intervals = {
            "All-Time"
        }, 
        GuiResolution = "Low", 
        UpdatePriority = 21, 
        Calculation = function(v53) --[[ Line: 608 ]] --[[ Name: Calculation ]]
            if not v53.MiscInfo.RoboInvasions then
                return nil;
            else
                local l_RoboPartyInvasion_0 = v53.MiscInfo.RoboInvasions.RoboPartyInvasion;
                if not l_RoboPartyInvasion_0 then
                    return nil;
                else
                    return l_RoboPartyInvasion_0.MaxRank or nil;
                end;
            end;
        end
    };
end;
v1.StickerStack = {
    Title = "Tallest Sticker Stack", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    UpdatePriority = 34, 
    Calculation = function(v55) --[[ Line: 625 ]] --[[ Name: Calculation ]]
        return #require(game.ReplicatedStorage.StickerStack).GetStackData(v55).IDs;
    end
};
v1.AntChallenge = {
    Title = "Top Ant Exterminators", 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    Rewards = {
        Daily = {
            Ranks = 25, 
            Top100Tickets = 0, 
            Top100TicketVoucher = true, 
            MinScore = 100, 
            Item = {
                Category = "Sticker", 
                Type = "Ant Field Stamp", 
                Amount = 1
            }
        }
    }, 
    MinScores = {
        ["All-Time"] = 10, 
        Hourly = 10, 
        Daily = 10, 
        Weekly = 10, 
        Monthly = 10
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 33, 
    Calculation = function(v56, v57, v58) --[[ Line: 678 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(v56, "AntChallenge", v57, v58), true;
    end
};
v1.StickBug = {
    Title = "Top Stick Bug Fighters", 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    Versions = {
        ["All-Time"] = 3
    }, 
    Rewards = {
        Daily = {
            Ranks = 5, 
            MinScore = 500000, 
            Top100Tickets = 0, 
            Top100TicketVoucher = true, 
            Item = {
                Category = "Sticker", 
                Type = "Stick Cub Skin", 
                Amount = 1
            }
        }
    }, 
    MinScores = {
        ["All-Time"] = 1000000, 
        Daily = 1000, 
        Weekly = 1000, 
        Monthly = 1000
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 32, 
    Calculation = function(v59, v60, v61) --[[ Line: 725 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(v59, "StickBug", v60, v61), true;
    end
};
v1.DmgToAPuffshroom = {
    Title = "Top Damage to A Single Puffshroom", 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    MinScores = {
        ["All-Time"] = 1000000, 
        Daily = 100000, 
        Weekly = 100000, 
        Monthly = 100000
    }, 
    Rewards = {
        Daily = {
            Ranks = 10, 
            Top100Tickets = 0, 
            Top100TicketVoucher = true, 
            MinScore = 1000000, 
            Item = {
                Category = "Sticker", 
                Type = "Black Truffle Mushroom", 
                Amount = 1
            }
        }
    }, 
    GuiResolution = "SuperLow", 
    UpdatePriority = 1, 
    Calculation = function(v62, v63, v64) --[[ Line: 758 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(v62, "DmgToAPuffshroom", v63, v64), true;
    end
};
v1.CoconutCrab = {
    Title = "Fastest Crab Slayers", 
    MinScore = 1000, 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    GuiResolution = "SuperLow", 
    UpdatePriority = 29, 
    Versions = {
        ["All-Time"] = 3
    }, 
    Rewards = {
        Daily = {
            Ranks = 5, 
            Top100Tickets = 25, 
            MinScore = 1000, 
            Item = {
                Category = "Sticker", 
                Type = "Cyan Hilted Sword", 
                Amount = 1
            }
        }
    }, 
    Calculation = function(v65, v66, v67) --[[ Line: 787 ]] --[[ Name: Calculation ]]
        local v68 = require(game.ReplicatedStorage.ChallengeTools).GetScore(v65, "CoconutCrab", v66, v67, true);
        if v68 > 300 then
            return nil;
        else
            return math.floor((3600 - v68) * 100000 + 0.5), true;
        end;
    end, 
    ScoreToDisplayedValue = function(v69) --[[ Line: 800 ]] --[[ Name: ScoreToDisplayedValue ]]
        if not v69 or v69 <= 0 then
            return "";
        else
            local v70 = 3600 - v69 / 100000;
            return require(game.ReplicatedStorage.Utils.DecimalShorten)(v70, 8) .. " Seconds";
        end;
    end
};
v1.RoboBear = {
    Title = "Top Robo Bear Challenge Scores", 
    MinScore = 5, 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    Rewards = {
        Daily = {
            Ranks = 5, 
            Top100Tickets = 0, 
            Top100TicketVoucher = true, 
            MinScore = 100000, 
            Item = {
                Category = "Sticker", 
                Type = "Robo Cub Skin", 
                Amount = 1
            }
        }
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 28, 
    Calculation = function(v71, v72, v73) --[[ Line: 835 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(v71, "RoboBear", v72, v73), true;
    end
};
v1.RetroSwarm = {
    Title = "Top Retro Swarm Hive Defenders", 
    MinScore = 10000, 
    Intervals = {
        "All-Time", 
        "Daily"
    }, 
    Versions = {
        ["All-Time"] = 4
    }, 
    Rewards = {
        Daily = {
            Ranks = 25, 
            Top100Tickets = 0, 
            Top100TicketVoucher = true, 
            MinScore = 10000, 
            Item = {
                Category = "Eggs", 
                Type = "Turpentine", 
                Amount = 1
            }
        }
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 28, 
    Calculation = function(v74, v75, v76) --[[ Line: 884 ]] --[[ Name: Calculation ]]
        return require(game.ReplicatedStorage.ChallengeTools).GetScore(v74, "RetroSwarm", v75, v76), true;
    end
};
v1.RoboCakeRank = {
    Title = "Highest Robo Party Cake Rank", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 28, 
    Versions = {
        ["All-Time"] = 2
    }, 
    Calculation = function(v77, _, _) --[[ Line: 907 ]] --[[ Name: Calculation ]]
        if not v77.MiscInfo.RoboInvasions then
            return nil;
        else
            local l_RoboPartyInvasion_1 = v77.MiscInfo.RoboInvasions.RoboPartyInvasion;
            if not l_RoboPartyInvasion_1 then
                return nil;
            else
                return l_RoboPartyInvasion_1.MaxRank or nil;
            end;
        end;
    end
};
v1.SnowbearKills = {
    Title = "Highest Snowbear Level", 
    MinScore = 2, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "Low", 
    UpdatePriority = 28, 
    Versions = {
        ["All-Time"] = 2
    }, 
    Calculation = function(v81, _, _) --[[ Line: 930 ]] --[[ Name: Calculation ]]
        local l_Snowbear_1 = v81.Totals.Kills.Snowbear;
        if not l_Snowbear_1 then
            return nil;
        else
            return l_Snowbear_1 + 1;
        end;
    end
};
v1.RileyQuests = {
    Title = "Top Riley Bee Helpers", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "SuperLow", 
    UpdatePriority = 23, 
    Calculation = function(v85) --[[ Line: 949 ]] --[[ Name: Calculation ]]
        local l_QuestPoolCounts_0 = v85.Totals.QuestPoolCounts;
        if not l_QuestPoolCounts_0 then
            return nil;
        else
            return l_QuestPoolCounts_0["Riley Bee"];
        end;
    end
};
v1.BuckoQuests = {
    Title = "Top Bucko Bee Helpers", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "SuperLow", 
    GuiLightInfluence = 0.25, 
    UpdatePriority = 23, 
    Calculation = function(v87) --[[ Line: 963 ]] --[[ Name: Calculation ]]
        local l_QuestPoolCounts_1 = v87.Totals.QuestPoolCounts;
        if not l_QuestPoolCounts_1 then
            return nil;
        else
            return l_QuestPoolCounts_1["Bucko Bee"];
        end;
    end
};
v1.BrownBearQuests = {
    Title = "Top Brown Bear Helpers", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "SuperLow", 
    GuiLightInfluence = 0.25, 
    UpdatePriority = 23, 
    Calculation = function(v89) --[[ Line: 978 ]] --[[ Name: Calculation ]]
        local l_QuestPoolCounts_2 = v89.Totals.QuestPoolCounts;
        if not l_QuestPoolCounts_2 then
            return nil;
        else
            return l_QuestPoolCounts_2["Brown Bear 2"];
        end;
    end
};
v1.PolarBearQuests = {
    Title = "Top Polar Bear Helpers", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "SuperLow", 
    GuiLightInfluence = 0.25, 
    UpdatePriority = 22, 
    Calculation = function(v91) --[[ Line: 992 ]] --[[ Name: Calculation ]]
        local l_QuestPoolCounts_3 = v91.Totals.QuestPoolCounts;
        if not l_QuestPoolCounts_3 then
            return nil;
        else
            return l_QuestPoolCounts_3["Polar Bear"];
        end;
    end
};
v1.HoneyBeeQuests = {
    Title = "Top Honey Bee Helpers", 
    MinScore = 1, 
    Intervals = {
        "All-Time"
    }, 
    GuiResolution = "SuperLow", 
    GuiLightInfluence = 0.25, 
    UpdatePriority = 22, 
    Calculation = function(v93) --[[ Line: 1006 ]] --[[ Name: Calculation ]]
        local l_QuestPoolCounts_4 = v93.Totals.QuestPoolCounts;
        if not l_QuestPoolCounts_4 then
            return nil;
        else
            return l_QuestPoolCounts_4["Honey Bee"];
        end;
    end
};
v1.StickerSeekerQuests = {
    Title = "Top Sticker-Seekers", 
    MinScore = 1, 
    HiveHub = true, 
    Intervals = {
        "All-Time"
    }, 
    GuiLightInfluence = 0.25, 
    UpdatePriority = 23, 
    Calculation = function(v95) --[[ Line: 1020 ]] --[[ Name: Calculation ]]
        local l_QuestPoolCounts_5 = v95.Totals.QuestPoolCounts;
        if not l_QuestPoolCounts_5 then
            return nil;
        else
            return l_QuestPoolCounts_5["Sticker-Seeker"];
        end;
    end
};
for v97, v98 in pairs(v1) do
    v98.Name = v97;
end;
v0.GuiArrangement = {
    {
        "Honey", 
        "All-Time"
    }, 
    {
        "Honey", 
        "Monthly"
    }, 
    {
        "Honey", 
        "Daily"
    }, 
    {
        "Goo", 
        "All-Time"
    }, 
    {
        "Goo", 
        "Daily"
    }, 
    {
        "Nectar", 
        "All-Time"
    }, 
    {
        "Nectar", 
        "Daily"
    }, 
    {
        "WhitePollen", 
        "All-Time"
    }, 
    {
        "WhitePollen", 
        "Daily"
    }, 
    {
        "RedPollen", 
        "All-Time"
    }, 
    {
        "RedPollen", 
        "Daily"
    }, 
    {
        "BluePollen", 
        "All-Time"
    }, 
    {
        "BluePollen", 
        "Daily"
    }, 
    {
        "BrownBearQuests", 
        "All-Time"
    }, 
    {
        "PolarBearQuests", 
        "All-Time"
    }, 
    {
        "RileyQuests", 
        "All-Time"
    }, 
    {
        "BuckoQuests", 
        "All-Time"
    }, 
    {
        "HoneyBeeQuests", 
        "All-Time"
    }, 
    {
        "StickerSeekerQuests", 
        "All-Time"
    }, 
    {
        "StickerStack", 
        "All-Time"
    }, 
    {
        "BattlePoints", 
        "All-Time"
    }, 
    {
        "AntChallenge", 
        "All-Time"
    }, 
    {
        "AntChallenge", 
        "Daily"
    }, 
    {
        "StickBug", 
        "All-Time"
    }, 
    {
        "StickBug", 
        "Daily"
    }, 
    {
        "RoboBear", 
        "All-Time"
    }, 
    {
        "RoboBear", 
        "Daily"
    }, 
    {
        "RetroSwarm", 
        "All-Time"
    }, 
    {
        "RetroSwarm", 
        "Daily"
    }, 
    {
        "DmgToAPuffshroom", 
        "All-Time"
    }, 
    {
        "DmgToAPuffshroom", 
        "Daily"
    }, 
    {
        "CoconutCrab", 
        "All-Time"
    }, 
    {
        "CoconutCrab", 
        "Daily"
    }, 
    {
        "Sunflower Field Pollen", 
        "Daily"
    }, 
    {
        "Dandelion Field Pollen", 
        "Daily"
    }, 
    {
        "Mushroom Field Pollen", 
        "Daily"
    }, 
    {
        "Blue Flower Field Pollen", 
        "Daily"
    }, 
    {
        "Clover Field Pollen", 
        "Daily"
    }, 
    {
        "Strawberry Field Pollen", 
        "Daily"
    }, 
    {
        "Spider Field Pollen", 
        "Daily"
    }, 
    {
        "Bamboo Field Pollen", 
        "Daily"
    }, 
    {
        "Pineapple Patch Pollen", 
        "Daily"
    }, 
    {
        "Stump Field Pollen", 
        "Daily"
    }, 
    {
        "Cactus Field Pollen", 
        "Daily"
    }, 
    {
        "Pumpkin Patch Pollen", 
        "Daily"
    }, 
    {
        "Pine Tree Forest Pollen", 
        "Daily"
    }, 
    {
        "Rose Field Pollen", 
        "Daily"
    }, 
    {
        "Hub Field Pollen", 
        "Daily"
    }, 
    {
        "Mountain Top Field Pollen", 
        "Daily"
    }, 
    {
        "Pepper Patch Pollen", 
        "Daily"
    }, 
    {
        "Coconut Field Pollen", 
        "Daily"
    }, 
    {
        "Common Bee Pollen", 
        "Daily"
    }, 
    {
        "Rare Bee Pollen", 
        "Daily"
    }, 
    {
        "Epic Bee Pollen", 
        "Daily"
    }, 
    {
        "Legendary Bee Pollen", 
        "Daily"
    }, 
    {
        "Mythic Bee Pollen", 
        "Daily"
    }, 
    {
        "Buzz Bomb Pollen", 
        "Daily"
    }, 
    {
        "Haste Tokens", 
        "Daily"
    }, 
    {
        "Sprout Tokens", 
        "Daily"
    }, 
    {
        "HoneyGift", 
        "Daily"
    }, 
    {
        "WindyBeeTokens", 
        "Daily"
    }, 
    {
        "AphidExterminators", 
        "Daily"
    }, 
    {
        "MemoryMatch", 
        "Daily"
    }, 
    {
        "FirefliesChased", 
        "Daily"
    }
};
return v0;