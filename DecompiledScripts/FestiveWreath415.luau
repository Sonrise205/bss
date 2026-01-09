return {
    AddParts = function(v0) --[[ Line: 4 ]] --[[ Name: AddParts ]]
        local v1 = require(game.ReplicatedStorage.WeldBetween);
        local l_CFrame_0 = v0.CFrame;
        local l_Festive_0 = script.Festive;
        local l_CFrame_1 = l_Festive_0.CFrame;
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = "BeequipPart";
        l_BoolValue_0.Value = true;
        local v6 = l_Festive_0.Wreath:Clone();
        v6.CFrame = l_CFrame_0:ToWorldSpace((l_CFrame_1:ToObjectSpace(v6.CFrame)));
        v6.Parent = v0;
        v6.Anchored = false;
        v6.CanCollide = false;
        v6.Massless = true;
        l_BoolValue_0:Clone().Parent = v6;
        v1(v6, v0);
        v6.Massless = true;
    end
};