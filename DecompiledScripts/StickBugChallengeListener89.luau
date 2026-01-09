local v0 = {};
require(game.ReplicatedStorage.Events).ClientListen("StickBugEvent", function(v1) --[[ Line: 8 ]]
    local v2 = require(game.ReplicatedStorage.Gui.StickBugChallengeGui);
    if v1.Action == "Start" then
        local l_TimeLeft_0 = v1.TimeLeft;
        local l_Score_0 = v1.Score;
        local l_Target_0 = v1.Target;
        v2.Start(l_TimeLeft_0, l_Score_0, l_Target_0);
        return;
    elseif v1.Action == "Close" then
        v2.Stop();
        return;
    elseif v1.Action == "UpdateScore" then
        local l_Score_1 = v1.Score;
        v2.UpdateScore(l_Score_1);
        return;
    elseif v1.Action == "UpdateTarget" then
        local l_Target_1 = v1.Target;
        local l_Level_0 = v1.Level;
        v2.UpdateTarget(l_Target_1, l_Level_0);
        return;
    else
        return;
    end;
end);
return v0;