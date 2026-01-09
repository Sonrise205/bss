return {
    Run = function(v0) --[[ Line: 7 ]] --[[ Name: Run ]]
        local l_Part_0 = v0.Part;
        if not l_Part_0 or not l_Part_0.Parent then
            return;
        else
            local v2 = script.IcePart:Clone();
            v2.Position = l_Part_0.Position;
            local v3 = require(game.ReplicatedStorage.WeldBetween)(l_Part_0, v2);
            v3.Parent = v2;
            v2.Parent = l_Part_0;
            v2.Sound.PlaybackSpeed = 0.975 + math.random() * 0.05;
            v2.Sound:Play();
            game:GetService("Debris"):AddItem(v3, v0.Dur or 3);
            return;
        end;
    end
};