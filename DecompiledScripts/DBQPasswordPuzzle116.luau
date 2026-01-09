local v0 = {};
local v1 = require(script.DBQCharStamps);
local v2 = {
    "?", 
    "~", 
    "{", 
    "&", 
    "*"
};
local v3 = nil;
local v4 = false;
v0.Solved = false;
local v5 = {};
local v42 = {
    GetCharIndex = function(v6) --[[ Line: 43 ]] --[[ Name: GetCharIndex ]]
        -- upvalues: v2 (copy)
        local l_Char_0 = v6.Char;
        local v8 = nil;
        if l_Char_0 == " " then
            v8 = 1;
        else
            for v9, v10 in ipairs(v2) do
                if v10 == l_Char_0 then
                    v8 = v9;
                    break;
                end;
            end;
            if not v8 then
                v8 = 1;
            end;
        end;
        v6.CharIndex = v8;
        return v8;
    end, 
    ClearCharStamp = function(v11, v12) --[[ Line: 63 ]] --[[ Name: ClearCharStamp ]]
        -- upvalues: v1 (copy)
        if not v12 then
            v12 = v11.Char;
        end;
        local v13 = v1[v12];
        local l_Flowers_0 = v11.Flowers;
        local v15 = Color3.new(1, 1, 1);
        for v16, v17 in ipairs(v13) do
            for v18, v19 in ipairs(v17) do
                if v19 == "X" then
                    local v20 = l_Flowers_0[v16][v18];
                    v20.Color = v11.FlowerPartColor;
                    v20.TopTexture.Color3 = v15;
                end;
            end;
        end;
    end, 
    DrawCharStamp = function(v21, v22) --[[ Line: 91 ]] --[[ Name: DrawCharStamp ]]
        -- upvalues: v1 (copy)
        if not v22 then
            v22 = v21.Char;
        end;
        local v23 = v1[v22];
        local l_Flowers_1 = v21.Flowers;
        local v25 = Color3.new(0, 0.1, 0);
        for v26, v27 in ipairs(v23) do
            for v28, v29 in ipairs(v27) do
                if v29 == "X" then
                    local v30 = l_Flowers_1[v26][v28];
                    v30.Color = v25;
                    v30.TopTexture.Color3 = Color3.new(0, 0.2, 0);
                end;
            end;
        end;
    end, 
    SetChar = function(v31, v32, v33) --[[ Line: 120 ]] --[[ Name: SetChar ]]
        if v31.Char == v32 then
            return;
        else
            local l_Char_1 = v31.Char;
            v31.Char = v32;
            if not v33 then
                v31:GetCharIndex();
            end;
            v31:ClearCharStamp(l_Char_1);
            v31:DrawCharStamp(v32);
            return;
        end;
    end, 
    IncCharIndex = function(v35) --[[ Line: 139 ]] --[[ Name: IncCharIndex ]]
        -- upvalues: v2 (copy)
        local v36 = v35.CharIndex % #v2 + 1;
        local v37 = v2[v36];
        v35.CharIndex = v36;
        v35:SetChar(v37, true);
    end, 
    ContainsPoint = function(v38, v39) --[[ Line: 151 ]] --[[ Name: ContainsPoint ]]
        local l_BoundingMin_0 = v38.BoundingMin;
        local l_BoundingMax_0 = v38.BoundingMax;
        if v39.Y < l_BoundingMin_0.Y or v39.Y > l_BoundingMax_0.Y then
            return false;
        elseif v39.X < l_BoundingMin_0.X or v39.X > l_BoundingMax_0.X then
            return false;
        elseif v39.Z < l_BoundingMin_0.Z or v39.Z > l_BoundingMax_0.Z then
            return false;
        else
            return true;
        end;
    end
};
v0.CheckPassword = function() --[[ Line: 163 ]] --[[ Name: CheckPassword ]]
    -- upvalues: v4 (ref), v3 (ref), v5 (copy)
    if v4 then
        return false;
    else
        if not v3 then
            v3 = require(script.Parent).GetLocalPlayerPassword();
        end;
        for v43, v44 in ipairs(v5) do
            if v44.Char ~= string.sub(v3, v43, v43) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.PlayerCollect = function() --[[ Line: 188 ]] --[[ Name: PlayerCollect ]]
    -- upvalues: v4 (ref), v5 (copy), v0 (copy)
    if v4 then
        return;
    else
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if not l_LocalPlayer_0 then
            return;
        else
            local l_Character_0 = l_LocalPlayer_0.Character;
            if not l_Character_0 then
                return;
            else
                local l_l_Character_0_PrimaryPartCFrame_0 = l_Character_0:GetPrimaryPartCFrame();
                if not l_l_Character_0_PrimaryPartCFrame_0 then
                    return;
                else
                    l_l_Character_0_PrimaryPartCFrame_0 = l_l_Character_0_PrimaryPartCFrame_0.Position;
                    local v48 = false;
                    for _, v50 in ipairs(v5) do
                        if v50:ContainsPoint(l_l_Character_0_PrimaryPartCFrame_0) then
                            v50:IncCharIndex();
                            v48 = true;
                            break;
                        end;
                    end;
                    if v48 and v0.CheckPassword() then
                        v0.Complete();
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
v0.Complete = function() --[[ Line: 228 ]] --[[ Name: Complete ]]
    -- upvalues: v4 (ref), v0 (copy), v5 (copy)
    if v4 then
        return;
    else
        v4 = true;
        require(game.ReplicatedStorage.Collectors.LocalCollect).RemoveCallback(v0.PlayerCollect);
        spawn(function() --[[ Line: 238 ]]
            -- upvalues: v5 (ref), v0 (ref)
            require(script.Parent):GetScene():PlaySound("GB");
            wait(0.5);
            for _, v52 in ipairs(v5) do
                v52:SetChar("\226\152\186");
                wait(0.25);
            end;
            local v53 = " ";
            wait(0.25);
            for _ = 1, 8 do
                for _, v56 in ipairs(v5) do
                    v56:SetChar(v53);
                    wait(0.03333333333333333);
                end;
                if v53 == " " then
                    v53 = "\226\152\186";
                else
                    v53 = " ";
                end;
            end;
            wait(0.5);
            v0.Solved = true;
            for _, v58 in ipairs(v5) do
                v58:SetChar(" ");
            end;
            require(script.Parent).InitStep(3);
        end);
        return;
    end;
end;
v0.InitializeGlyphs = function() --[[ Line: 288 ]] --[[ Name: InitializeGlyphs ]]
    -- upvalues: v5 (copy), v42 (copy), v0 (copy)
    local l_Flowers_2 = workspace:WaitForChild("Flowers");
    for v60 = 1, 4 do
        local v61 = {
            ID = v60, 
            X = 0 + (v60 - 1) * 9, 
            Y = 4, 
            Char = " ", 
            CharIndex = 0
        };
        table.insert(v5, v61);
        local v62 = {};
        v61.Flowers = v62;
        for v63 = 1, 8 do
            local v64 = {};
            v62[v63] = v64;
            for v65 = 1, 8 do
                local v66 = "FP2-" .. 0 + (v60 - 1) * 9 + (v65 - 1) .. "-" .. 4 + v63;
                local l_l_Flowers_2_FirstChild_0 = l_Flowers_2:FindFirstChild(v66);
                if not l_l_Flowers_2_FirstChild_0 then
                    print("could not find " .. v66);
                end;
                v64[v65] = l_l_Flowers_2_FirstChild_0;
            end;
        end;
        local v68 = nil;
        local v69 = nil;
        local v70 = nil;
        local v71 = nil;
        local l_Position_0 = v62[1][1].Position;
        local l_Position_1 = v62[8][8].Position;
        v68 = l_Position_0.X;
        v70 = l_Position_0.Z;
        v69 = l_Position_1.X;
        v71 = l_Position_1.Z;
        local l_Y_0 = l_Position_0.Y;
        v61.BoundingMin = Vector3.new(v68, l_Y_0 - 10, v70);
        v61.BoundingMax = Vector3.new(v69, l_Y_0 + 20, v71);
        v61.FlowerPartColor = v62[1][1].Color;
        for v75, v76 in pairs(v42) do
            v61[v75] = v76;
        end;
    end;
    require(game.ReplicatedStorage.Collectors.LocalCollect).AddCallback(v0.PlayerCollect);
end;
v0.Init = function(_) --[[ Line: 368 ]] --[[ Name: Init ]]

end;
return v0;