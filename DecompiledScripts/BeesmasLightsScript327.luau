return function() --[[ Line: 2 ]] --[[ Name: twinkleLights ]]
    spawn(function() --[[ Line: 4 ]]
        local l_Lights_0 = game.Workspace.Decorations["Beesmas Decorations"].Lights;
        local v1 = {};
        for _, v3 in ipairs(l_Lights_0:GetChildren()) do
            if v3.Name == "Bulb" then
                local v4 = {
                    Bulb = v3, 
                    On = math.random(2) == 1
                };
                if v4.On then
                    v4.Offset = tick() + math.random() * 2;
                    v4.Bulb.Material = Enum.Material.Neon;
                else
                    v4.Offset = tick() + math.random() * 1;
                    v4.Bulb.Material = Enum.Material.Glass;
                end;
                table.insert(v1, v4);
            end;
        end;
        while wait(0.1) do
            local v5 = tick();
            for _, v7 in ipairs(v1) do
                if v7.Offset <= v5 then
                    v7.On = not v7.On;
                    if v7.On then
                        v7.Offset = v7.Offset + 2 + math.random() * 2;
                        v7.Bulb.Material = Enum.Material.Neon;
                    else
                        v7.Offset = v7.Offset + 0.5 + math.random() * 0.25;
                        v7.Bulb.Material = Enum.Material.Glass;
                    end;
                end;
            end;
        end;
    end);
end;