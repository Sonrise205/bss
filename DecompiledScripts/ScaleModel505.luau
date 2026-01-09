return function(v0, v1) --[[ Line: 2 ]] --[[ Name: ScaleModel ]]
    local l_PrimaryPart_0 = v0.PrimaryPart;
    local l_CFrame_0 = l_PrimaryPart_0.CFrame;
    for _, v5 in pairs(v0:GetDescendants()) do
        if v5:IsA("BasePart") then
            v5.Size = v5.Size * v1;
            if v5 ~= l_PrimaryPart_0 then
                v5.CFrame = l_CFrame_0 + l_CFrame_0:inverse() * v5.Position * v1;
            end;
        end;
    end;
    return v0;
end;