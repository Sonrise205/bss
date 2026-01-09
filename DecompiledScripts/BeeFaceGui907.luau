return {
    GetFace = function(v0, v1, v2) --[[ Line: 4 ]] --[[ Name: GetFace ]]
        if not v1 then
            v1 = 32;
        end;
        local l_Type_0 = require(game.ReplicatedStorage.BeeTypes):GetType(v0);
        if not l_Type_0 then
            error("no bee type " .. tostring(v0));
        end;
        local v4 = nil;
        v4 = if v2 then Instance.new("ImageButton") else Instance.new("ImageLabel");
        v4.Size = UDim2.new(0, v1, 0, v1);
        v4.BorderSizePixel = 0;
        v4.Image = l_Type_0.FaceOutline;
        v4.ImageColor3 = l_Type_0.FaceColor;
        v4.BackgroundColor3 = l_Type_0.BodyColor;
        local l_UICorner_0 = Instance.new("UICorner");
        l_UICorner_0.CornerRadius = UDim.new(0, v1 * 0.1);
        l_UICorner_0.Parent = v4;
        return v4;
    end
};