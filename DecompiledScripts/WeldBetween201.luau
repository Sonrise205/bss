return function(v0, v1) --[[ Line: 1 ]] --[[ Name: weldBetween ]]
    local l_Weld_0 = Instance.new("Weld");
    l_Weld_0.Name = ("%s_Weld"):format(v1.Name);
    l_Weld_0.Part0 = v0;
    l_Weld_0.Part1 = v1;
    l_Weld_0.C0 = v0.CFrame:inverse();
    l_Weld_0.C1 = v1.CFrame:inverse();
    l_Weld_0.Parent = v0;
    return l_Weld_0;
end;