return {
    AddParts = function(v0) --[[ Line: 4 ]] --[[ Name: AddParts ]]
        local v1 = require(game.ReplicatedStorage.WeldBetween);
        local l_CFrame_0 = v0.CFrame;
        local v3 = script["Reindeer Puppy"];
        local l_CFrame_1 = v3.CFrame;
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = "BeequipPart";
        l_BoolValue_0.Value = true;
        for _, v7 in ipairs(v3:GetChildren()) do
            if v7.Name == "AntlerPart" then
                local v8 = v7:Clone();
                v8.CFrame = l_CFrame_0:ToWorldSpace((l_CFrame_1:ToObjectSpace(v7.CFrame)));
                v8.Parent = v0;
                v8.Anchored = false;
                v8.CanCollide = false;
                v8.Massless = true;
                l_BoolValue_0:Clone().Parent = v8;
                v1(v8, v0);
            end;
        end;
    end
};