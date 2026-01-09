return function(v0, v1) --[[ Line: 3 ]] --[[ Name: reflect ]]
    local v2 = v0:IsA("BasePart") and v0.CFrame or v0.PrimaryPart.CFrame;
    local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = v1.CFrame:toObjectSpace(v2):components();
    local v15 = v1.CFrame:toWorldSpace(CFrame.new(-v3, v4, v5, v6, -v7, -v8, -v9, v10, v11, -v12, v13, v14));
    if v0:IsA("BasePart") then
        v0.CFrame = v15;
        if v0:IsA("CornerWedgePart") then
            v0.Size = Vector3.new(v0.Size.z, v0.Size.y, v0.Size.x);
            v0.CFrame = v0.CFrame * CFrame.Angles(0, 1.5707963267948966, 0);
            return;
        end;
    elseif v0:IsA("Model") then
        v0:SetPrimaryPartCFrame(v15);
    end;
end;