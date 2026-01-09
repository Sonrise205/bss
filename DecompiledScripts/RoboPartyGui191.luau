local v0 = {};
local v1 = require(game.ReplicatedStorage.TimeString);
local v2 = 180;
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = nil;
v0.StartParty = function(v8) --[[ Line: 16 ]] --[[ Name: StartParty ]]
    -- upvalues: v4 (ref), v2 (ref), v1 (copy), v0 (copy), v7 (ref)
    local v9 = v8.PlayerName or "Somebody";
    local l_Rank_0 = v8.Rank;
    local l_NumBots_0 = v8.NumBots;
    v4.TitleBar.Text = "\240\159\142\137 " .. v9 .. "'s Robo Party  ";
    v4.RankLabel.Text = "Rank: " .. l_Rank_0;
    v4.RobotsLabel.Text = "Robots Remaining: " .. l_NumBots_0;
    if v8.RoundTime then
        v2 = v8.RoundTime;
    else
        v2 = 180;
    end;
    v4.TimeLabel.Text = "Time: " .. v1(v2);
    v0.Show();
    if v7 then
        v7:Disconnect();
    end;
    local v12 = tick();
    local v13 = 0;
    v7 = game:GetService("RunService").RenderStepped:Connect(function(v14) --[[ Line: 42 ]]
        -- upvalues: v13 (ref), v12 (copy), v2 (ref), v4 (ref), v1 (ref)
        v13 = v13 + v14;
        if v13 < 1 then
            return;
        else
            v13 = 0;
            local v15 = math.floor(tick() - v12);
            local v16 = math.floor(v2 - v15 + 0.5);
            v4.TimeLabel.Text = "Time: " .. v1(v16);
            return;
        end;
    end);
end;
v0.Init = function(v17) --[[ Line: 55 ]] --[[ Name: Init ]]
    -- upvalues: v3 (ref), v4 (ref), v5 (ref), v6 (ref), v0 (copy), v7 (ref)
    v3 = v17:WaitForChild("RoboPartyInfo");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v3);
    v4 = v3:WaitForChild("MainFrame");
    v5 = v4.Position;
    v6 = UDim2.new(1, 0, v5.Y.Scale, v5.Y.Offset);
    v3.Visible = false;
    v4.Position = v6;
    require(game.ReplicatedStorage.Events).ClientListen("RoboPartyStart", v0.StartParty);
    require(game.ReplicatedStorage.Events).ClientListen("RoboPartyUpdate", function(v18) --[[ Line: 71 ]]
        -- upvalues: v4 (ref)
        local l_NumBots_1 = v18.NumBots;
        v4.RobotsLabel.Text = "Robots Remaining: " .. l_NumBots_1;
    end);
    require(game.ReplicatedStorage.Events).ClientListen("RoboPartyEnd", function(v20) --[[ Line: 77 ]]
        -- upvalues: v7 (ref), v0 (ref)
        if v7 then
            v7:Disconnect();
            v7 = nil;
        end;
        v0.Hide();
        local v21 = if v20 then v20.Rewards else nil;
        if v21 then
            require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v21, "Party Rewards!");
        end;
    end);
end;
v0.Show = function() --[[ Line: 93 ]] --[[ Name: Show ]]
    -- upvalues: v3 (ref), v4 (ref), v5 (ref)
    v3.Visible = true;
    v4:TweenPosition(v5, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
end;
v0.Hide = function() --[[ Line: 100 ]] --[[ Name: Hide ]]
    -- upvalues: v4 (ref), v6 (ref), v3 (ref)
    v4:TweenPosition(v6, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() --[[ Line: 101 ]]
        -- upvalues: v3 (ref)
        v3.Visible = false;
    end);
end;
return v0;