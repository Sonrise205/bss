local v0 = {};
local v1 = require(script.Parent.DBGlyph);
local v2 = {
    "Sunflower Field", 
    "Mushroom Field", 
    "Clover Field", 
    "Dandelion Field"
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
local v5 = {
    ["Sunflower Field"] = 1, 
    ["Mushroom Field"] = 3, 
    ["Clover Field"] = 5, 
    ["Dandelion Field"] = 2
};
local v6 = {
    ["Sunflower Field"] = {
        11, 
        2
    }, 
    ["Mushroom Field"] = {
        20, 
        14
    }, 
    ["Clover Field"] = {
        9, 
        2
    }, 
    ["Dandelion Field"] = {
        27, 
        9
    }
};
local v7 = {};
local v8 = {};
local v9 = {};
local v10 = nil;
local v11 = nil;
v0.Solved = false;
v0.InitializeGlyphs = function() --[[ Line: 37 ]] --[[ Name: InitializeGlyphs ]]
    -- upvalues: v0 (copy), v6 (copy), v1 (copy), v5 (copy), v7 (copy), v9 (copy), v3 (copy), v8 (copy)
    local v12, v13 = v0.GetLocalUserPassword();
    for v14, v15 in ipairs(v13) do
        local v16 = string.sub(v12, v14, v14);
        local v17 = v6[v15];
        local v18 = v1.New({
            ID = v14, 
            FieldID = v5[v15], 
            CharCycle = {
                v16
            }, 
            X = v17[1], 
            Y = v17[2]
        });
        v18:DrawCharStamp(" ");
        table.insert(v7, v18);
        table.insert(v9, v18);
    end;
    for v19 = 1, 4 do
        local v20 = v1.New({
            ID = v19, 
            FieldID = 4, 
            CharCycle = v3, 
            X = 5 + (v19 - 1) * 9, 
            Y = 5
        });
        v20.InputGlyph = true;
        v20:DrawCharStamp(" ");
        table.insert(v8, v20);
        table.insert(v9, v20);
    end;
    require(game.ReplicatedStorage.Collectors.LocalCollect).AddCallback(v0.PlayerCollect);
end;
v0.PlayerCollect = function() --[[ Line: 91 ]] --[[ Name: PlayerCollect ]]
    -- upvalues: v0 (copy), v9 (copy)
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
                    local v24 = false;
                    for _, v26 in ipairs(v9) do
                        if v26:ContainsPoint(l_l_Character_0_PrimaryPartCFrame_0) then
                            v26:IncCharIndex();
                            if v26.InputGlyph then
                                v24 = true;
                                break;
                            else
                                break;
                            end;
                        end;
                    end;
                    if v24 and v0.CheckPassword() then
                        v0.Complete();
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
v0.CheckPassword = function() --[[ Line: 135 ]] --[[ Name: CheckPassword ]]
    -- upvalues: v0 (copy), v8 (copy)
    if v0.Solved then
        return false;
    else
        local v27 = v0.GetLocalUserPassword();
        for v28, v29 in ipairs(v8) do
            if v29.Char ~= string.sub(v27, v28, v28) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.Complete = function() --[[ Line: 154 ]] --[[ Name: Complete ]]
    -- upvalues: v0 (copy), v8 (copy), v9 (copy)
    if v0.Solved then
        return;
    else
        v0.Solved = true;
        require(game.ReplicatedStorage.Collectors.LocalCollect).RemoveCallback(v0.PlayerCollect);
        spawn(function() --[[ Line: 164 ]]
            -- upvalues: v8 (ref), v0 (ref), v9 (ref)
            require(script.Parent):GetScene():PlaySound("GB");
            wait(0.5);
            for _, v31 in ipairs(v8) do
                v31:SetChar("\226\152\186");
                wait(0.25);
            end;
            local v32 = " ";
            wait(0.25);
            for _ = 1, 8 do
                for _, v35 in ipairs(v8) do
                    v35:SetChar(v32);
                    wait(0.03333333333333333);
                end;
                if v32 == " " then
                    v32 = "\226\152\186";
                else
                    v32 = " ";
                end;
            end;
            wait(0.5);
            v0.Solved = true;
            for _, v37 in ipairs(v9) do
                v37:SetChar(" ");
            end;
            require(script.Parent).InitStep(7);
        end);
        return;
    end;
end;
v0.GetLocalUserPassword = function() --[[ Line: 211 ]] --[[ Name: GetLocalUserPassword ]]
    -- upvalues: v10 (ref), v11 (ref), v0 (copy)
    if v10 then
        return v10, v11;
    else
        local l_LocalPlayer_1 = game:GetService("Players").LocalPlayer;
        local v39, v40 = v0.UserIDToPassword(l_LocalPlayer_1.UserId);
        v10 = v39;
        v11 = v40;
        return v10, v11;
    end;
end;
v0.UserIDToPassword = function(v41) --[[ Line: 222 ]] --[[ Name: UserIDToPassword ]]
    -- upvalues: v3 (copy), v2 (copy)
    local v42 = (bit32.bxor(bit32.lrotate(v41, 4), 16843009) + 1) * (1 + v41) % 4294967296;
    local v43 = Random.new(v42);
    local v44 = {};
    for _, v46 in ipairs(v3) do
        table.insert(v44, v46);
    end;
    local v47 = "";
    for _ = 1, 4 do
        local v49 = v43:NextInteger(1, #v44);
        v47 = v47 .. v44[v49];
        table.remove(v44, v49);
    end;
    local v50 = {};
    for _, v52 in ipairs(v2) do
        table.insert(v50, v52);
    end;
    local v53 = {};
    for _ = 1, 4 do
        local v55 = v43:NextInteger(1, #v50);
        table.insert(v53, v50[v55]);
        table.remove(v50, v55);
    end;
    return v47, v53;
end;
return v0;