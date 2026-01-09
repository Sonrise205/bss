local v11 = {
    ResolveQuestState = function(v0) --[[ Line: 51 ]] --[[ Name: ResolveQuestState ]]
        local v1 = require(game.ReplicatedStorage.ItemPackages);
        local v2 = {
            Category = "Collector", 
            Type = "Sticker-Seeker"
        };
        if not v1.PlayerHasEquipped(v2, v0) then
            return "No Sticker-Seeker Equipped";
        else
            local v3 = require(game.ReplicatedStorage.Quests):Progress("Sticker-Seeker", v0);
            if not v3 then
                return "No Quest";
            else
                local v4 = true;
                for _, v6 in ipairs(v3) do
                    if v6[2] < v6[3] then
                        v4 = false;
                        break;
                    end;
                end;
                if not v4 then
                    return "Quest Unfinished";
                else
                    return "Quest Complete";
                end;
            end;
        end;
    end, 
    GetSeekerData = function(v7) --[[ Line: 88 ]] --[[ Name: GetSeekerData ]]
        local v8 = require(game.ReplicatedStorage.Stickers).GetPlayerData(v7);
        local l_Seeker_0 = v8.Seeker;
        if not l_Seeker_0 then
            l_Seeker_0 = {
                CachedID = 0, 
                CachedTasks = {}
            };
            v8.Seeker = l_Seeker_0;
        end;
        return l_Seeker_0;
    end, 
    GetQuestID = function(v10) --[[ Line: 108 ]] --[[ Name: GetQuestID ]]
        if not v10 then
            return 0;
        else
            return (v10.Totals.QuestPoolCounts["Sticker-Seeker"] or 0) + 1;
        end;
    end
};
v11.GetQuestTasks = function(v12) --[[ Line: 120 ]] --[[ Name: GetQuestTasks ]]
    -- upvalues: v11 (copy)
    local v13 = v11.GetQuestID(v12);
    local v14 = v11.GetSeekerData(v12);
    if v14.CachedID == v13 then
        return v14.CachedTasks;
    else
        local l_CachedTasks_0 = v14.CachedTasks;
        local v16 = {
            v11.GenerateHiddenStickersTask(v12, v13), 
            (v11.GeneratePollenCollectionTask(v12, v13))
        };
        local v17 = {};
        for _, v19 in ipairs(l_CachedTasks_0) do
            if v19.TaskTag then
                v17[v19.TaskTag] = true;
            end;
        end;
        local v20 = 1;
        if v13 >= 100 then
            v20 = v20 + 1;
            if v13 >= 250 then
                v20 = v20 + 1;
            end;
        end;
        local v21 = v11.GenerateRandomBonusTasks(v12, v13, v20, v17);
        for _, v23 in ipairs(v21) do
            table.insert(v16, v23);
        end;
        if v13 % 10 == 0 then
            local v24 = math.floor(v13 / 2 + 0.5);
            table.insert(v16, {
                Type = "Sticker Stack Height", 
                Amount = v24
            });
        end;
        v14.CachedID = v13;
        v14.CachedTasks = v16;
        return v16;
    end;
end;
v11.GenerateQuestTasks = function(v25, v26) --[[ Line: 199 ]] --[[ Name: GenerateQuestTasks ]]
    -- upvalues: v11 (copy)
    if not v26 then
        v26 = v11.GetQuestID(v25);
    end;
    local v27 = v11.GenerateHiddenStickersTask(v25, v26);
    local v28 = v11.GeneratePollenCollectionTask(v25, v26);
    local v29, v30 = v11.GenerateRandomBonusTask(v25, v26);
    local v31 = {
        v27, 
        v28, 
        v29
    };
    if v26 >= 100 then
        local v32 = {
            [v30] = true
        };
        local _, _ = v11.GenerateRandomBonusTask(v25, v26, v32);
    end;
    if v26 % 10 == 0 then
        local v35 = math.floor(v26 / 2 + 0.5);
        table.insert(v31, {
            Type = "Sticker Stack Height", 
            Amount = v35
        });
    end;
    return v31;
end;
local v36 = {
    ["Starter Zone"] = "the Starter Zone", 
    ["5 Bee Zone"] = "the 5 Bee Zone", 
    ["10 Bee Zone"] = "the 10 Bee Zone", 
    ["15 Bee Zone"] = "the 15 Bee Zone", 
    ["20 Bee Zone"] = "the 20 Bee Zone", 
    ["25 Bee Zone"] = "the 25 Bee Zone", 
    ["30 Bee Zone"] = "the 30 Bee Zone", 
    ["35 Bee Zone"] = "the 35 Bee Zone", 
    HQ = "HQs", 
    Shop = "Shops"
};
local v37 = {
    {
        Amount = 2, 
        Tags = {
            "5 Bee Zone"
        }
    }, 
    {
        Amount = 2, 
        Tags = {
            "10 Bee Zone"
        }
    }, 
    {
        Amount = 2, 
        Tags = {
            "Starter Zone"
        }
    }, 
    {
        Amount = 2, 
        Tags = {
            "20 Bee Zone", 
            "5 Bee Zone"
        }
    }, 
    {
        Amount = 3, 
        Tags = {
            "10 Bee Zone", 
            "Starter Zone"
        }
    }, 
    {
        Amount = 3, 
        Tags = {
            "5 Bee Zone", 
            "10 Bee Zone"
        }
    }, 
    {
        Amount = 3, 
        Tags = {
            "HQ"
        }
    }, 
    {
        Amount = 3, 
        Tags = {
            "5 Bee Zone", 
            "20 Bee Zone"
        }
    }, 
    {
        Amount = 3, 
        Tags = {
            "Starter Zone", 
            "10 Bee Zone"
        }
    }, 
    {
        Amount = 3, 
        Tags = {
            "Starter Zone", 
            "5 Bee Zone", 
            "10 Bee Zone"
        }, 
        Desc = "Zones that require 10 Bees or less"
    }, 
    {
        Amount = 4, 
        Tags = {
            "25 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "10 Bee Zone", 
            "15 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "Shop"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "15 Bee Zone", 
            "20 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "Starter Zone", 
            "5 Bee Zone", 
            "10 Bee Zone", 
            "15 Bee Zone"
        }, 
        Desc = "Zones that require 15 Bees or less"
    }, 
    {
        Amount = 4, 
        Tags = {
            "Starter Zone", 
            "25 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "15 Bee Zone", 
            "HQ"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "5 Bee Zone", 
            "10 Bee Zone", 
            "25 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "Starter Zone", 
            "20 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "Starter Zone", 
            "5 Bee Zone", 
            "10 Bee Zone", 
            "15 Bee Zone", 
            "20 Bee Zone"
        }, 
        Desc = "Zones that require up to 20 Bees"
    }, 
    {
        Amount = 5, 
        Tags = {
            "25 Bee Zone", 
            "30 Bee Zone"
        }
    }, 
    {
        Amount = 4, 
        Tags = {
            "Starter Zone", 
            "5 Bee Zone", 
            "10 Bee Zone", 
            "15 Bee Zone"
        }, 
        Desc = "Zones that require 15 Bees or less"
    }, 
    {
        Amount = 4, 
        Tags = {
            "20 Bee Zone", 
            "25 Bee Zone", 
            "HQ"
        }
    }, 
    {
        Amount = 5, 
        Tags = {
            "Starter Zone"
        }
    }, 
    {
        Amount = 5, 
        Tags = {
            "5 Bee Zone", 
            "10 Bee Zone"
        }
    }, 
    {
        Amount = 5, 
        Tags = {
            "Starter Zone", 
            "5 Bee Zone", 
            "10 Bee Zone", 
            "15 Bee Zone", 
            "20 Bee Zone", 
            "25 Bee Zone", 
            "30 Bee Zone"
        }, 
        Desc = "Zones that require up to 30 Bees"
    }
};
v11.GenerateHiddenStickersTask = function(v38, v39) --[[ Line: 303 ]] --[[ Name: GenerateHiddenStickersTask ]]
    -- upvalues: v11 (copy), v37 (copy), v36 (copy)
    if not v39 then
        v39 = v11.GetQuestID(v38);
    end;
    local v40 = nil;
    if v39 <= #v37 then
        local v41 = v37[v39];
        v40 = {
            Amount = v41.Amount, 
            Tags = v41.Tags
        };
        local _ = {};
    else
        v40 = {
            Amount = 5, 
            Tags = {}
        };
        if v39 >= 500 then
            v40.Amount = v40.Amount + 1;
        end;
        local v43 = {
            {
                Tag = "Starter Zone"
            }, 
            {
                Tag = "5 Bee Zone"
            }, 
            {
                Tag = "10 Bee Zone"
            }, 
            {
                Tag = "15 Bee Zone"
            }, 
            {
                Tag = "20 Bee Zone"
            }, 
            {
                Tag = "25 Bee Zone"
            }, 
            {
                Tag = "Shop"
            }, 
            {
                Tag = "HQ"
            }
        };
        if v39 >= 40 then
            table.insert(v43, {
                Tag = "30 Bee Zone"
            });
        end;
        if v39 >= 80 then
            table.insert(v43, {
                Tag = "35 Bee Zone"
            });
        end;
        local v44 = math.floor(v38.UserId % 100000000) + v39;
        local v45 = Random.new(v44);
        for _ = 1, 3 do
            local v47 = v45:NextInteger(1, #v43);
            local v48 = v43[v47];
            table.remove(v43, v47);
            table.insert(v40.Tags, v48.Tag);
        end;
    end;
    if not v40.Desc then
        local v49 = "";
        if #v40.Tags == 1 then
            local v50 = v40.Tags[1];
            v49 = v36[v50] or v50;
        else
            for v51, v52 in ipairs(v40.Tags) do
                local v53 = v36[v52] or v52;
                if v51 == #v40.Tags then
                    v49 = v49 .. " or " .. v53;
                else
                    v49 = v49 .. v53;
                    if v51 < #v40.Tags - 1 then
                        v49 = v49 .. ", ";
                    end;
                end;
            end;
        end;
        v40.Desc = v49;
    end;
    v40.Desc = "Find " .. v40.Amount .. " Seeker-Stickers Hidden in " .. v40.Desc .. ".";
    return {
        Type = "Have Total", 
        Temporary = true, 
        UnitName = "Stickers", 
        Tag = {
            "Stickers", 
            "HiddenFound", 
            "Sticker-Seeker"
        }, 
        Amount = v40.Amount, 
        WallTags = v40.Tags, 
        Description = v40.Desc
    };
end;
v11.InitHiddenStickerTask = function(v54) --[[ Line: 433 ]] --[[ Name: InitHiddenStickerTask ]]
    -- upvalues: v11 (copy)
    local v55 = require(game.ServerStorage.PlayerTools).GetStats(v54);
    if not v55 then
        return;
    else
        v11.DestroySeekerStickers(v54);
        local v56 = v11.GenerateHiddenStickersTask(v55);
        local v57 = require(game.ServerStorage.HiddenStickerManager);
        v57.DestroyBySource(v54, "Sticker-Seeker");
        return (v57.CreateStickers(v54, {
            StickerType = "Seeker", 
            Count = v56.Amount + 2, 
            WallTags = v56.WallTags, 
            Lifespan = 172800, 
            ExpireRegen = true, 
            Source = "Sticker-Seeker"
        }));
    end;
end;
v11.DestroySeekerStickers = function(v58) --[[ Line: 476 ]] --[[ Name: DestroySeekerStickers ]]
    require(game.ServerStorage.HiddenStickerManager).DestroyBySource(v58, "Sticker-Seeker");
end;
local function v62(v59) --[[ Line: 488 ]] --[[ Name: _questIDToPollenAmount ]]
    local v60 = 100000 + 99900000 * math.pow(math.clamp((v59 - 1) / 499, 0, 1), 2.25) + 25000 * (v59 - 1);
    if v59 > 500 then
        v60 = v60 + 1000000 * (v59 - 500);
    end;
    local v61 = 1000;
    if v60 >= 25000 then
        v61 = 5000;
        if v60 >= 100000 then
            v61 = 10000;
            if v60 >= 500000 then
                v61 = 25000;
                if v60 >= 1000000 then
                    v61 = 50000;
                end;
            end;
        end;
    end;
    return math.floor(v60 / v61) * v61;
end;
v11._QuestIDToPollenAmount = v62;
v11.GeneratePollenCollectionTask = function(v63, v64) --[[ Line: 541 ]] --[[ Name: GeneratePollenCollectionTask ]]
    -- upvalues: v11 (copy), v62 (copy)
    if not v64 then
        v64 = v11.GetQuestID(v63);
    end;
    local v65 = v62(v64);
    return {
        Type = "Collect Pollen", 
        Tag = "Sticker-Seeker", 
        Amount = v65
    };
end;
local v66 = {
    {
        Tag = "Stickers Without Trading", 
        QuestCountReq = 0, 
        Odds = 7, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "AnyReceived"
            }, 
            SubtractTag = {
                "Stickers", 
                "ReceivedBySource", 
                "Trade"
            }, 
            Amount = {
                6, 
                20
            }, 
            Description = "Collect %amount Stickers (without Trading)."
        }
    }, 
    {
        Tag = "Donate To Sticker Board", 
        QuestCountReq = 0, 
        Odds = 10, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "PublicBoardDonos", 
                "All"
            }, 
            Amount = {
                1, 
                7
            }, 
            Description = "Donate %amount Stickers to the Public Sticker Board.", 
            DescriptionSingular = "Donate a Sticker to the Public Sticker Board."
        }
    }, 
    {
        Tag = "Collect Stickers Tokens", 
        QuestCountReq = 0, 
        Odds = 6, 
        Task = {
            Type = "Collect Tokens", 
            Tag = "Sticker", 
            Amount = {
                3, 
                12
            }, 
            Description = "Collect %amount Sticker Tokens."
        }
    }, 
    {
        Tag = "Stickers From Sprouts", 
        QuestCountReq = 8, 
        Odds = 3, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Sprout"
            }, 
            Amount = {
                1, 
                3
            }, 
            Description = "Collect %amount Stickers from Sprouts.", 
            DescriptionSingular = "Collect a Sticker from Sprouts."
        }
    }, 
    {
        Tag = "Find Hidden Stickers", 
        QuestCountReq = 10, 
        Odds = 8, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "HiddenFound", 
                "All"
            }, 
            Amount = {
                7, 
                8
            }, 
            Description = "Find %amount Hidden Stickers on Surfaces around the Map."
        }
    }, 
    {
        Tag = "Stickers From Tool Gathering", 
        QuestCountReq = 10, 
        Odds = 6, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Found By Tool"
            }, 
            Amount = {
                1, 
                5
            }, 
            Description = "Collect %amount Stickers spawned by your Tool while Gathering."
        }
    }, 
    {
        Tag = "Stickers From Leaves", 
        QuestCountReq = 15, 
        Odds = 6, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Leaves"
            }, 
            Amount = {
                1, 
                1
            }, 
            Description = "Collect %amount Stickers from Leaves.", 
            DescriptionSingular = "Collect a Sticker from Leaves."
        }
    }, 
    {
        Tag = "Stickers From Bees Gathering", 
        QuestCountReq = 20, 
        Odds = 5, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Found By Bee"
            }, 
            Amount = {
                1, 
                3
            }, 
            Description = "Collect %amount Stickers found by your Bees while Gathering.", 
            DescriptionSingular = "Collect a Sticker found by your Bees while Gathering."
        }
    }, 
    {
        Tag = "Stickers From Sticker Printer", 
        QuestCountReq = 25, 
        Odds = 7, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Sticker Printer"
            }, 
            Amount = {
                1, 
                3
            }, 
            Description = "Print %amount Stickers with the Sticker Printer.", 
            DescriptionSingular = "Print a Sticker with the Sticker Printer."
        }
    }, 
    {
        Tag = "Stickers From Puffshrooms", 
        QuestCountReq = 30, 
        Odds = 4, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Puffshroom"
            }, 
            Amount = {
                1, 
                2
            }, 
            Description = "Collect %amount Stickers from Puffshrooms.", 
            DescriptionSingular = "Collect a Sticker from Puffshrooms."
        }
    }, 
    {
        Tag = "Stickers From Wild Windy Bee", 
        QuestCountReq = 35, 
        Odds = 4, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Windy Bee"
            }, 
            Amount = {
                1, 
                1
            }, 
            Description = "Collect %amount Stickers from Wild Windy Bee.", 
            DescriptionSingular = "Collect a Sticker from Wild Windy Bee."
        }
    }, 
    {
        Tag = "Discard Stickers", 
        QuestCountReq = 40, 
        Odds = 10, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "Discarded", 
                "All"
            }, 
            Amount = {
                5, 
                25
            }, 
            Description = "Discard %amount Stickers."
        }
    }, 
    {
        Tag = "Stickers From Planters", 
        QuestCountReq = 45, 
        Odds = 3, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Planter"
            }, 
            Amount = {
                1, 
                3
            }, 
            Description = "Collect %amount Stickers from Planters.", 
            DescriptionSingular = "Collect a Sticker from Planters."
        }
    }, 
    {
        Tag = "Stickers From Fireflies", 
        QuestCountReq = 50, 
        Odds = 4, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Fireflies"
            }, 
            Amount = {
                1, 
                1
            }, 
            Description = "Collect %amount Stickers from Fireflies.", 
            DescriptionSingular = "Collect a Sticker from Fireflies."
        }
    }, 
    {
        Tag = "Claim From Sticker Board", 
        QuestCountReq = 100, 
        Odds = 4, 
        Task = {
            Type = "Have Total", 
            Temporary = true, 
            UnitName = "Stickers", 
            Tag = {
                "Stickers", 
                "ReceivedBySource", 
                "Public Sticker Board"
            }, 
            Amount = {
                1, 
                1
            }, 
            Description = "Collect a Sticker from the Public Sticker Board."
        }
    }
};
v11.GenerateRandomBonusTasks = function(v67, v68, v69, v70) --[[ Line: 864 ]] --[[ Name: GenerateRandomBonusTasks ]]
    -- upvalues: v11 (copy), v66 (copy)
    if not v68 then
        v68 = v11.GetQuestID(v67);
    end;
    local v71 = {};
    local v72 = 0;
    for _, v74 in ipairs(v66) do
        if v74.QuestCountReq <= v68 and (not v70 or not v70[v74.Tag]) then
            table.insert(v71, {
                v74, 
                v74.Odds
            });
            v72 = v72 + v74.Odds;
        end;
    end;
    local v75 = math.floor((math.floor(v67.UserId % 99111111) + v68 * 2) % 200000000);
    local v76 = Random.new(v75);
    local function v77() --[[ Line: 891 ]]
        -- upvalues: v76 (copy)
        return v76:NextNumber();
    end;
    local v78 = {};
    local v79 = require(game.ReplicatedStorage.RandomPools);
    for _ = 1, v69 do
        local v81 = v79.SelectFromOrderedList(v71, v77, v72);
        local l_Task_0 = v81.Task;
        v72 = v72 - v81.Odds;
        for v83, v84 in ipairs(v71) do
            if v84[1] == v81 then
                table.remove(v71, v83);
            end;
        end;
        local v85 = {};
        for v86, v87 in pairs(l_Task_0) do
            v85[v86] = v87;
        end;
        local v88 = v85.Amount[1];
        local v89 = v85.Amount[2];
        local v90 = math.clamp(math.floor((v68 - 1) / 149), 0, 1);
        local v91 = math.floor(v88 + (v89 - v88) * v90 + 0.5);
        v85.Amount = v91;
        local l_Description_0 = v85.Description;
        if v91 == 1 and v85.DescriptionSingular then
            l_Description_0 = v85.DescriptionSingular;
        else
            local v93 = string.find(l_Description_0, "%amount");
            if v93 and v93 > 0 then
                local v94 = string.sub(l_Description_0, 1, v93 - 2);
                local v95 = string.sub(l_Description_0, v93 + 7);
                l_Description_0 = v94 .. tostring(v91) .. " " .. v95;
            end;
        end;
        v85.Description = l_Description_0;
        v85.DescriptionSingular = nil;
        v85.TaskTag = v81.Tag;
        table.insert(v78, v85);
    end;
    return v78;
end;
v11.GetQuestRewards = function(v96) --[[ Line: 967 ]] --[[ Name: GetQuestRewards ]]
    return require(script.StickerSeekerRewardGen).GenerateRewards(v96);
end;
v11.Test = function() --[[ Line: 986 ]] --[[ Name: Test ]]
    -- upvalues: v11 (copy)
    local v97 = {
        UserId = 1, 
        Totals = {
            QuestPoolCounts = {
                ["Sticker-Seeker"] = 499
            }
        }
    };
    for _ = 1, 501 do
        local v99 = v11.GetQuestTasks(v97);
        local v100 = v11.GetQuestID(v97);
        print("QUEST ", v100, ": ", v99);
        local l_QuestPoolCounts_0 = v97.Totals.QuestPoolCounts;
        l_QuestPoolCounts_0["Sticker-Seeker"] = l_QuestPoolCounts_0["Sticker-Seeker"] + 1;
    end;
end;
return v11;