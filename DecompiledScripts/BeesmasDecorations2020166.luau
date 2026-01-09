local v0 = {};
local v1 = {
    MotherBearXmas25 = {
        Toy = "Gingerbread House"
    }, 
    BrownBearXmas25 = {
        Toy = "Stockings"
    }, 
    PolarBearXmas25 = {
        Toy = "Beesmas Feast", 
        OrbRadius = 25
    }, 
    ScienceBearXmas25 = {
        Toy = "Beesmas Lights Switch", 
        OrbRadius = 100, 
        OnComplete = function() --[[ Line: 23 ]] --[[ Name: OnComplete ]]
            require(script.BeesmasLightsScript)();
        end
    }, 
    BuckoXmas25 = {
        Toy = "Snow Machine"
    }, 
    RileyXmas25 = {
        Toy = "Honeyday Candles"
    }, 
    BlackBearXmas25 = {
        Toy = "Honey Wreath"
    }, 
    PandaBearXmas25 = {
        Toy = "Snowbear"
    }, 
    OnettXmas25 = {
        Toy = "Onett's Lid Art"
    }, 
    GummyBearXmas25 = {
        Toy = "Gummy Beacon"
    }, 
    HoneyBeeXmas25 = {
        Toy = "Honey Bee Wreath"
    }, 
    SpiritBearXmas25 = {
        Toy = "Galentines Shrine"
    }, 
    StickBugXmas25 = {
        Toy = "Festive Nymphs"
    }, 
    BBMXmas25 = {
        Toy = "Naughty List"
    }, 
    DapperBearXmas25 = {
        Toy = "Samovar"
    }, 
    RoboBearXmas25 = {
        Toy = "Robo Party Cake"
    }
};
local v2 = {};
for v3, v4 in pairs(v1) do
    local l_FirstChild_0 = game.Workspace.Toys:FindFirstChild(v4.Toy);
    if l_FirstChild_0 then
        v4.Toy = l_FirstChild_0;
        v2[v3] = v4;
    end;
end;
local v6 = {};
v0.ClientInit = function() --[[ Line: 93 ]] --[[ Name: ClientInit ]]
    -- upvalues: v2 (copy), v6 (copy)
    local v7 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v7 then
        return;
    else
        local v8 = require(game.ReplicatedStorage.StatReqs);
        for v9, v10 in pairs(v2) do
            local v11 = v8.Check(v7, {
                Type = "Completed Quests", 
                Quests = {
                    v9
                }
            });
            local l_Toy_0 = v10.Toy;
            if v11 then
                if l_Toy_0:FindFirstChild("ModelBefore") then
                    l_Toy_0.ModelBefore:Destroy();
                end;
                if v10.OnComplete then
                    v10.OnComplete();
                end;
            elseif l_Toy_0:FindFirstChild("ModelAfter") then
                local v13 = l_Toy_0.ModelAfter:Clone();
                v6.Parent = script;
                v6[v9] = v13;
                l_Toy_0.ModelAfter:Destroy();
            end;
        end;
        return;
    end;
end;
v0.AnimateAnticipation = function(v14, _) --[[ Line: 145 ]] --[[ Name: AnimateAnticipation ]]
    -- upvalues: v2 (copy), v6 (copy)
    local v16 = v2[v14];
    if not v16 then
        return;
    else
        local l_Toy_1 = v16.Toy;
        local v18 = v6[v14];
        game:GetService("ContentProvider"):PreloadAsync({
            v18
        });
        local l_SparkleBox_0 = v18.SparkleBox;
        l_SparkleBox_0.Parent = l_Toy_1;
        l_SparkleBox_0.Sparkles.Rate = 30;
        script.Sleighbells:Play();
        return;
    end;
end;
v0.AnimateCompletion = function(v20, _) --[[ Line: 169 ]] --[[ Name: AnimateCompletion ]]
    -- upvalues: v2 (copy), v6 (copy)
    local v22 = v2[v20];
    if not v22 then
        return;
    else
        local l_Toy_2 = v22.Toy;
        local v24 = v6[v20];
        script.XmasBell:Play();
        if l_Toy_2:FindFirstChild("SparkleBox") then
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Pos = l_Toy_2.SparkleBox.Position, 
                Radius = v22.OrbRadius or 16, 
                Color = Color3.fromRGB(239, 241, 150), 
                Dur = 0.9
            });
        end;
        if l_Toy_2:FindFirstChild("ModelBefore") then
            l_Toy_2.ModelBefore:Destroy();
        end;
        if v24 then
            v24.Parent = l_Toy_2;
        end;
        if v22.OnComplete then
            v22.OnComplete();
        end;
        return;
    end;
end;
return v0;