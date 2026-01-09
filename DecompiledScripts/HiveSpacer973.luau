return {
    Run = function() --[[ Line: 3 ]] --[[ Name: Run ]]
        local l_Honeycombs_0 = game.Workspace.Honeycombs;
        local l_BackPillars_0 = game.Workspace.HiveDeco.BackPillars;
        local l_Hive1_0 = l_Honeycombs_0:FindFirstChild("Hive1");
        local l_l_Honeycombs_0_FirstChild_0 = l_Honeycombs_0:FindFirstChild("Hive" .. 6);
        local l_X_0 = l_Hive1_0.PrimaryPart.Position.X;
        local v5 = (l_l_Honeycombs_0_FirstChild_0.PrimaryPart.Position.X - l_X_0) / 5;
        for v6 = 2, 5 do
            local l_l_Honeycombs_0_FirstChild_1 = l_Honeycombs_0:FindFirstChild("Hive" .. v6);
            local l_l_BackPillars_0_FirstChild_0 = l_BackPillars_0:FindFirstChild("HoneycombBackpillar" .. v6);
            local v9 = l_X_0 + (v6 - 1) * v5 - l_l_Honeycombs_0_FirstChild_1.PrimaryPart.Position.X;
            l_l_BackPillars_0_FirstChild_0.Position = l_l_BackPillars_0_FirstChild_0.Position + Vector3.new(v9, 0, 0);
            local l_Cell_0 = l_l_Honeycombs_0_FirstChild_1.Cell;
            l_Cell_0.Position = l_Cell_0.Position + Vector3.new(v9, 0, 0);
            l_Cell_0 = l_l_Honeycombs_0_FirstChild_1.Backplate;
            l_Cell_0.Position = l_Cell_0.Position + Vector3.new(v9, 0, 0);
        end;
    end, 
    AlignBackpillars = function() --[[ Line: 38 ]] --[[ Name: AlignBackpillars ]]
        local l_HivePlatforms_0 = game.Workspace.HivePlatforms;
        for _, v13 in pairs(l_HivePlatforms_0:GetChildren()) do
            local v14 = string.sub(v13.Hive.Value.Name, 5);
            local l_FirstChild_0 = game.Workspace.HiveDeco.BackPillars:FindFirstChild("HoneycombBackpillar" .. v14);
            l_FirstChild_0.Position = Vector3.new(v13.Platform.Position.X, l_FirstChild_0.Position.Y, l_FirstChild_0.Position.Z);
        end;
    end
};