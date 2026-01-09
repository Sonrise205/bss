return {
    LocalPointToWorldCFrame = function(v0, v1, v2, v3) --[[ Line: 6 ]] --[[ Name: LocalPointToWorldCFrame ]]
        local l_Size_0 = v0.Size;
        local l_CFrame_0 = v0.CFrame;
        local v6 = nil;
        local v7 = nil;
        local v8 = nil;
        local v9 = nil;
        if v1 == "Top" then
            v6 = Vector3.new(0, 1, 0, 0);
            v7 = CFrame.new(0, l_Size_0.Y / 2, 0);
            v8 = -l_CFrame_0.lookVector;
            v9 = l_CFrame_0.rightVector;
        elseif v1 == "Bottom" then
            v6 = Vector3.new(0, -1, 0, 0);
            v7 = CFrame.new(0, -l_Size_0.Y / 2, 0);
            v8 = l_CFrame_0.lookVector;
            v9 = l_CFrame_0.rightVector;
        elseif v1 == "Front" then
            v6 = Vector3.new(0, 0, -1, 0);
            v7 = CFrame.new(0, 0, -l_Size_0.Z / 2);
            v8 = l_CFrame_0.upVector;
            v9 = -l_CFrame_0.rightVector;
        elseif v1 == "Back" then
            v6 = Vector3.new(0, 0, 1, 0);
            v7 = CFrame.new(0, 0, l_Size_0.Z / 2);
            v8 = l_CFrame_0.upVector;
            v9 = l_CFrame_0.rightVector;
        elseif v1 == "Right" then
            v6 = Vector3.new(1, 0, 0, 0);
            v7 = CFrame.new(l_Size_0.X / 2, 0, 0);
            v8 = l_CFrame_0.upVector;
            v9 = l_CFrame_0.lookVector;
        elseif v1 == "Left" then
            v6 = Vector3.new(-1, 0, 0, 0);
            v7 = CFrame.new(-l_Size_0.X / 2, 0, 0);
            v8 = l_CFrame_0.upVector;
            v9 = -l_CFrame_0.lookVector;
        else
            error("Invalid surface name", v1);
        end;
        local v10 = v9 * ((v2 - 0.5) * l_Size_0.X) + v8 * ((v3 - 0.5) * l_Size_0.Y);
        local v11 = l_CFrame_0:PointToWorldSpace(v7.Position + v10);
        return CFrame.fromMatrix(v11, v9, v8);
    end
};