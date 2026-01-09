local v0 = {};
local v1 = require(script.Parent.DBGlyph);
local _ = {
    "Sunflower Field", 
    "Mushroom Field", 
    "Clover Field"
};
local v3 = {
    "?", 
    "~", 
    "{", 
    "&", 
    "*"
};
local _ = {
    "&", 
    "~", 
    "*"
};
local v5 = {};
local v6 = nil;
v0.Solved = false;
v0.InitializeGlyphs = function() --[[ Line: 19 ]] --[[ Name: InitializeGlyphs ]]
    -- upvalues: v1 (copy), v3 (copy), v5 (ref), v0 (copy)
    local v7 = v1.New({
        ID = 1, 
        FieldID = 1, 
        CharCycle = v3, 
        X = 1, 
        Y = 20
    });
    v7:DrawCharStamp(" ");
    local v8 = v1.New({
        ID = 2, 
        FieldID = 3, 
        CharCycle = v3, 
        X = 2, 
        Y = 2
    });
    v8:DrawCharStamp(" ");
    local v9 = v1.New({
        ID = 3, 
        FieldID = 5, 
        CharCycle = v3, 
        X = 18, 
        Y = 18
    });
    v9:DrawCharStamp(" ");
    v5 = {
        v7, 
        v8, 
        v9
    };
    require(game.ReplicatedStorage.Collectors.LocalCollect).AddCallback(v0.PlayerCollect);
end;
v0.PlayerCollect = function() --[[ Line: 65 ]] --[[ Name: PlayerCollect ]]
    -- upvalues: v0 (copy), v5 (ref)
    if v0.Solved then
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
                    local v13 = false;
                    for _, v15 in ipairs(v5) do
                        if v15:ContainsPoint(l_l_Character_0_PrimaryPartCFrame_0) then
                            v15:IncCharIndex();
                            v13 = true;
                            break;
                        end;
                    end;
                    if v13 and v0.CheckPassword() then
                        v0.Complete();
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
v0.CheckPassword = function() --[[ Line: 108 ]] --[[ Name: CheckPassword ]]
    -- upvalues: v0 (copy), v5 (ref)
    if v0.Solved then
        return false;
    else
        local v16 = v0.GetLocalUserPassword();
        for v17, v18 in ipairs(v5) do
            if v18.Char ~= string.sub(v16, v17, v17) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.Complete = function() --[[ Line: 127 ]] --[[ Name: Complete ]]
    -- upvalues: v0 (copy), v5 (ref)
    if v0.Solved then
        return;
    else
        v0.Solved = true;
        require(game.ReplicatedStorage.Collectors.LocalCollect).RemoveCallback(v0.PlayerCollect);
        spawn(function() --[[ Line: 192 ]]
            -- upvalues: v5 (ref)
            require(script.Parent):GetScene():PlaySound("GB");
            wait(0.5);
            for _, v20 in ipairs(v5) do
                v20:SetChar("\226\152\186");
            end;
            wait(0.5);
            for v21 = 1, 6 do
                local v22 = nil;
                v22 = (v21 - 1) % 2 == 0 and " " or "\226\152\186";
                for _, v24 in ipairs(v5) do
                    v24:SetChar(v22);
                end;
                wait(0.2);
            end;
            wait(0.3);
            for _, v26 in ipairs(v5) do
                v26:SetChar(" ");
            end;
            require(script.Parent).InitStep(5);
        end);
        return;
    end;
end;
v0.GetLocalUserPassword = function() --[[ Line: 236 ]] --[[ Name: GetLocalUserPassword ]]
    -- upvalues: v6 (ref), v0 (copy)
    if v6 then
        return v6;
    else
        local l_LocalPlayer_1 = game:GetService("Players").LocalPlayer;
        v6 = v0.UserIDToPassword(l_LocalPlayer_1.UserId);
        return v6;
    end;
end;
v0.UserIDToPassword = function(_) --[[ Line: 247 ]] --[[ Name: UserIDToPassword ]]
    return "&~*";
end;
return v0;