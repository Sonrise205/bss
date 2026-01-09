local v0 = {};
local v1 = nil;
v0.FetchGui = function() --[[ Line: 6 ]] --[[ Name: FetchGui ]]
    -- upvalues: v1 (ref)
    if v1 then
        return v1;
    else
        v1 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("MeterHUD");
        return v1;
    end;
end;
v0.Hide = function() --[[ Line: 20 ]] --[[ Name: Hide ]]
    -- upvalues: v0 (copy)
    v0.FetchGui().Visible = false;
end;
v0.Show = function() --[[ Line: 29 ]] --[[ Name: Show ]]
    -- upvalues: v0 (copy)
    v0.FetchGui().Visible = true;
end;
return v0;