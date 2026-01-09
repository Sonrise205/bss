local v0 = {};
local l_Baseplate_0 = game.Workspace:WaitForChild("Baseplate");
local l_Position_0 = l_Baseplate_0.Position;
local l_Debris_0 = game:GetService("Debris");
v0.Play = function(v4, v5, v6, v7, v8) --[[ Line: 9 ]] --[[ Name: Play ]]
    -- upvalues: l_Debris_0 (copy), l_Baseplate_0 (copy), l_Position_0 (copy)
    local v9 = nil;
    if v8 then
        v4.Parent = v8;
        if v6 then
            l_Debris_0:AddItem(v4, v6);
        end;
    else
        if v7 then
            v9 = Instance.new("Part");
            v9.Transparency = 1;
            v9.Anchored = true;
            v9.CanCollide = false;
        else
            v9 = Instance.new("Attachment");
        end;
        v9.Parent = l_Baseplate_0;
        v9.Position = v5 - l_Position_0;
        v4.Parent = v9;
        if v6 then
            l_Debris_0:AddItem(v9, v6);
        end;
    end;
    if not v6 then
        v4.Ended:connect(function() --[[ Line: 47 ]]
            -- upvalues: v9 (ref), v4 (copy)
            if v9 then
                v9:Destroy();
                return;
            else
                v4:Destroy();
                return;
            end;
        end);
    end;
    v4:Play();
end;
return v0;