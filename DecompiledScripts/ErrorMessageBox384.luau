local v0 = {};
local v1 = nil;
v0.Init = function(v2) --[[ Line: 7 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref)
    v1 = v2:WaitForChild("ErrorMessage");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
    v1.Visible = false;
    require(game.ReplicatedStorage.Events).ClientListen("ErrorMessage", function(v3) --[[ Line: 19 ]]
        -- upvalues: v1 (ref)
        if v3 == "Close" then
            v1.Visible = false;
            return;
        else
            v1.Text = v3;
            v1.Visible = true;
            return;
        end;
    end);
end;
return v0;