local l_Parent_0 = script.Parent;
return function(v1) --[[ Line: 6 ]]
    -- upvalues: l_Parent_0 (copy)
    local l_Character_0 = v1.Character;
    if not l_Character_0 then
        return;
    else
        l_Character_0:MoveTo(l_Parent_0.Destination.Value.Position);
        return;
    end;
end;