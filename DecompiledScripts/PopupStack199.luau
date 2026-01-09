local v0 = {};
local v1 = nil;
local v2 = false;
local v3 = {};
local v4 = nil;
local v5 = -1;
local function v6() --[[ Line: 26 ]] --[[ Name: pop ]]
    -- upvalues: v3 (copy), v2 (ref), v1 (ref), v5 (ref), v4 (ref), v6 (copy)
    if #v3 <= 0 then
        return false;
    elseif v2 then
        return true;
    else
        local v7 = table.remove(v3, 1);
        local l_Dur_0 = v7.Dur;
        local l_Obj_0 = v7.Obj;
        l_Obj_0.Parent = v1;
        l_Obj_0.Position = UDim2.new(1, 0, 0, 0);
        v2 = true;
        local v10 = v5 + 1;
        v5 = v10;
        v4 = function() --[[ Line: 44 ]]
            -- upvalues: v4 (ref), l_Obj_0 (copy), v2 (ref), v6 (ref)
            v4 = nil;
            l_Obj_0:TweenPosition(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, true, function() --[[ Line: 52 ]]
                -- upvalues: l_Obj_0 (ref), v2 (ref), v6 (ref)
                l_Obj_0:Destroy();
                v2 = false;
                v6();
            end);
        end;
        l_Obj_0:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true, function() --[[ Line: 66 ]]
            -- upvalues: l_Dur_0 (copy), v5 (ref), v10 (copy), v4 (ref)
            wait(l_Dur_0);
            if v5 ~= v10 then
                return;
            else
                v4();
                return;
            end;
        end);
        return true;
    end;
end;
v0.Push = function(v11, v12, v13) --[[ Line: 95 ]] --[[ Name: Push ]]
    -- upvalues: v4 (ref), v5 (ref), v3 (copy), v6 (copy)
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v11);
    local v14 = {
        Obj = v11, 
        Dur = v12
    };
    if v13 then
        if v4 then
            v4();
            v5 = v5 + 1;
        end;
        table.insert(v3, 1, v14);
    else
        table.insert(v3, v14);
    end;
    v6();
end;
v0.Init = function(v15) --[[ Line: 127 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref)
    v1 = v15:WaitForChild("PopupStack");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
end;
return v0;