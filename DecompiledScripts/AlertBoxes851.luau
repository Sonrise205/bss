local v0 = {};
local _ = game:GetService("TweenService");
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.NumberCommas);
local v4 = require(game.ReplicatedStorage.Translate);
local v5 = nil;
local function _() --[[ Line: 17 ]] --[[ Name: getFrame ]]
    return (require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts"));
end;
local v7 = UDim2.new(1, 0, 0.1, 0);
local _ = {};
local _ = {};
local _ = {};
local v11 = {
    Blue = Color3.fromRGB(50, 131, 255), 
    ChaChing = Color3.fromRGB(50, 131, 255), 
    Green = Color3.fromRGB(27, 119, 43), 
    Red = Color3.fromRGB(201, 39, 28), 
    GlassBreak = Color3.fromRGB(201, 39, 28), 
    White = Color3.fromRGB(140, 140, 140), 
    Yellow = Color3.fromRGB(218, 216, 31), 
    Gold = Color3.fromRGB(254, 200, 9), 
    Pink = Color3.fromRGB(242, 129, 255), 
    Teal = Color3.fromRGB(33, 255, 171), 
    ComboCoco = Color3.fromRGB(227, 227, 227), 
    Purple = Color3.fromRGB(125, 97, 232), 
    TaDah = Color3.fromRGB(254, 200, 9), 
    Festive = Color3.fromRGB(197, 0, 15), 
    Festive2 = Color3.fromRGB(197, 0, 15), 
    Badge = Color3.fromRGB(254, 200, 9), 
    Robo = Color3.fromRGB(34, 255, 64), 
    EggHunt = Color3.fromRGB(236, 227, 158), 
    Rainbow = Color3.fromRGB(50, 131, 255), 
    RainbowWithSound = Color3.fromRGB(50, 131, 255), 
    Vicious = Color3.fromRGB(0, 1, 5), 
    Brown = Color3.fromRGB(82, 51, 43), 
    Glitched = Color3.fromRGB(0, 0, 0)
};
local v12 = {
    Rainbow = Color3.fromRGB(10, 10, 10), 
    RainbowWithSound = Color3.fromRGB(10, 10, 10), 
    Gold = Color3.fromRGB(10, 10, 10), 
    Teal = Color3.fromRGB(10, 10, 10), 
    Pink = Color3.fromRGB(10, 10, 10), 
    EggHunt = Color3.fromRGB(10, 10, 10), 
    Robo = Color3.fromRGB(10, 10, 10), 
    ComboCoco = Color3.fromRGB(77, 53, 30), 
    TaDah = Color3.fromRGB(10, 10, 10), 
    Festive = Color3.fromRGB(245, 245, 245), 
    Festive2 = Color3.fromRGB(245, 245, 245), 
    Purple = Color3.fromRGB(245, 245, 245), 
    Badge = Color3.fromRGB(10, 10, 10), 
    Vicious = Color3.fromRGB(255, 20, 20), 
    Brown = Color3.fromRGB(245, 245, 245), 
    Glitched = Color3.fromRGB(255, 0, 255)
};
local v13 = {
    Festive = script.DeckTheHalls1, 
    Festive2 = script.DeckTheHalls2, 
    RainbowWithSound = script.RainbowSound, 
    TaDah = script.TaDah, 
    GlassBreak = script.GlassBreak, 
    ChaChing = script.ChaChing, 
    Badge = function() --[[ Line: 139 ]] --[[ Name: Badge ]]
        script.TaDah:Play();
        spawn(function() --[[ Line: 141 ]]
            wait(0.2);
            script.Cheer:Play();
        end);
    end
};
local v14 = 0;
local function _() --[[ Line: 154 ]] --[[ Name: incBoxCount ]]
    -- upvalues: v14 (ref)
    v14 = v14 + 1;
    return v14;
end;
local v16 = {};
local v17 = false;
local v25 = {
    PopSize = function(v18) --[[ Line: 169 ]]
        -- upvalues: v7 (copy)
        v18.Obj.Size = UDim2.new(0, 0, v7.Y.Scale, 0);
        v18.Obj:TweenSize(v7, "Out", "Elastic", 0.5, true);
    end, 
    SetText = function(v19, v20) --[[ Line: 174 ]]
        -- upvalues: v4 (copy)
        v19.Obj.Text = v4(v20);
    end, 
    Destroy = function(v21, _) --[[ Line: 179 ]]
        -- upvalues: v17 (ref)
        if not v21.Active then
            return;
        else
            v21.Active = false;
            if v21.OnDestroy then
                v21.OnDestroy();
            end;
            v21.Obj:Destroy();
            v17 = true;
            return;
        end;
    end, 
    Reset = function(v23, v24) --[[ Line: 191 ]]
        -- upvalues: v14 (ref), v17 (ref)
        if v24 then
            v23:SetText(v24);
        end;
        v14 = v14 + 1;
        v23.Index = v14;
        v23.StartTime = tick();
        v17 = true;
    end
};
local function v36(v26, _, v28) --[[ Line: 201 ]] --[[ Name: makeAlertBox ]]
    -- upvalues: v5 (ref), v7 (copy), v11 (copy), v12 (copy), v14 (ref), v25 (copy), v17 (ref)
    local v29 = v5:Clone();
    v29.Parent = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts");
    v29.Text = v26;
    v29.Size = UDim2.new(0, 0, v7.Y.Scale, 0);
    v29.Position = UDim2.new(0, 0, 1 - v7.Y.Scale, 0);
    v29.BackgroundTransparency = 0.25;
    if v28 == "Glitched" then
        v29.Font = "Arial";
    end;
    v29.AutoLocalize = false;
    if v28 ~= nil then
        local v30 = v11[v28];
        if v30 ~= nil then
            v29.BackgroundColor3 = v30;
        end;
        local v31 = v12[v28];
        if v31 then
            v29.TextColor3 = v31;
        end;
    end;
    if v28 == "Rainbow" or v28 == "RainbowWithSound" then
        local v32 = script.RainbowScript:Clone();
        v32.Parent = v29;
        v32.Enabled = true;
    end;
    local v33 = {
        StartTime = tick(), 
        Active = true, 
        Obj = v29
    };
    v14 = v14 + 1;
    v33.Index = v14;
    for v34, v35 in pairs(v25) do
        v33[v34] = v35;
    end;
    v33:PopSize();
    v17 = true;
    return v33;
end;
v0.Update = function() --[[ Line: 266 ]] --[[ Name: Update ]]
    -- upvalues: v16 (ref), v17 (ref)
    local v37 = {};
    for _, v39 in ipairs(v16) do
        if v39.Active then
            local v40 = tick() - v39.StartTime;
            if v40 > 8 then
                v39:Destroy();
            else
                local v41 = math.pow(v40 / 8, 2.5);
                v39.Obj.Transparency = v41;
                table.insert(v37, v39);
            end;
        end;
    end;
    if not v17 then
        return;
    else
        v17 = false;
        table.sort(v37, function(v42, v43) --[[ Line: 304 ]]
            return v42.Index > v43.Index;
        end);
        local v44 = #v37;
        for v45, v46 in ipairs(v37) do
            local v47 = UDim2.new(0, 0, 1 - v45 * 0.15000000000000002, 0);
            local v48 = 0.5 + v45 / v44 * 0.5;
            v46.Obj:TweenPosition(v47, "Out", "Elastic", v48, true);
        end;
        v16 = v37;
        return;
    end;
end;
local function v56(v49, v50, v51) --[[ Line: 329 ]] --[[ Name: pushChatMsg ]]
    local l_TextChatService_0 = game:GetService("TextChatService");
    local v53 = "[" .. v49 .. "]";
    local _ = nil;
    v53 = "<font color=\"#" .. (if v50 then v50:ToHex() else "eeeeee") .. "\">" .. v53 .. "</font>";
    local _ = nil;
    v53 = "<i><mark color=\"#" .. (if v51 then v51:ToHex() else "3283ff") .. "\" transparency=\"0.5\">" .. v53 .. "</mark></i>";
    l_TextChatService_0.TextChannels.RBXSystem:DisplaySystemMessage(v53);
end;
v0.Push = function(_, v58, v59, v60, v61, v62) --[[ Line: 371 ]] --[[ Name: Push ]]
    -- upvalues: v4 (copy), v36 (copy), v16 (ref), v12 (copy), v11 (copy), v56 (copy), v13 (copy)
    v58 = v4(v58);
    local v63 = v36(v58, v59, v60);
    if nil == false then
        v62 = true;
    end;
    v63.AutoLocalize = false;
    table.insert(v16, v63);
    if not v61 then
        local v64 = nil;
        local v65 = nil;
        if v60 then
            v64 = v12[v60];
            v65 = v11[v60];
        end;
        v56(v58, v64, v65);
    end;
    local v66 = v13[v60];
    if v66 then
        if type(v66) == "function" then
            v66();
        else
            v66:Play();
        end;
    end;
    return v63, v58;
end;
v0.Init = function(_) --[[ Line: 425 ]] --[[ Name: Init ]]
    -- upvalues: v5 (ref), v2 (copy), v0 (copy)
    v5 = game:GetService("ReplicatedStorage"):FindFirstChild("AlertBox");
    v2.ClientListen("ReceiveAlert", function(v68, v69, v70, v71) --[[ Line: 432 ]]
        -- upvalues: v0 (ref)
        v0:Push(v68, nil, v69, v70, v71);
    end);
    local l_Alerts_0 = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("Alerts");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_Alerts_0);
    spawn(function() --[[ Line: 444 ]]
        -- upvalues: v0 (ref)
        while wait(0.03333333333333333) do
            v0.Update();
        end;
    end);
end;
local v73 = nil;
local v74 = 0;
local function _(v75, v76, v77) --[[ Line: 483 ]] --[[ Name: getBufferedQuantity ]]
    -- upvalues: v73 (ref)
    local v78 = v73[v75];
    if not v78 then
        return nil;
    else
        local v79 = v78[v76];
        if not v79 then
            return nil;
        else
            local v80 = v79[v77];
            if not v80 then
                return nil;
            else
                return v80;
            end;
        end;
    end;
end;
local function v88(v82, v83, v84, v85) --[[ Line: 496 ]] --[[ Name: setBufferedQuantity ]]
    -- upvalues: v73 (ref)
    local v86 = v73[v82];
    if not v86 then
        v86 = {};
        v73[v82] = v86;
    end;
    local v87 = v86[v83];
    if not v87 then
        v87 = {};
        v86[v83] = v87;
    end;
    v87[v84] = v85;
end;
local v89 = {};
local function v96(v90, v91, v92, v93, v94) --[[ Line: 522 ]] --[[ Name: amountMsg ]]
    -- upvalues: v3 (copy)
    if v91 >= 1000 then
        v91 = v3(v91);
    end;
    if not v94 then
        v94 = "+";
    end;
    local v95 = v94 .. v91;
    v95 = if not v93 or v91 == 1 then v95 .. " " .. v90 else v95 .. " " .. v93;
    if v92 and v92 ~= "NIL" then
        if type(v92) ~= "string" then
            v92 = v92[1];
        end;
        v95 = v95 .. " (from " .. v92 .. ")";
    end;
    return v95;
end;
local function v109(v97, v98) --[[ Line: 550 ]] --[[ Name: pushBufAlert ]]
    -- upvalues: v3 (copy), v89 (copy), v96 (copy), v56 (copy), v4 (copy), v0 (copy)
    local l_Amount_0 = v97.Amount;
    if l_Amount_0 >= 1000 then
        l_Amount_0 = v3(l_Amount_0);
    end;
    local v100 = v97.Operator .. l_Amount_0 .. " ";
    v100 = if not v97.ItemPlural or l_Amount_0 == 1 then v100 .. v97.Item else v100 .. v97.ItemPlural;
    local v101 = nil;
    if v97.Source and v97.Source ~= "NIL" then
        local l_Source_0 = v97.Source;
        if typeof(v97.Source) ~= "string" then
            l_Source_0 = v97.Source[1];
        end;
        v100 = v100 .. " (from " .. l_Source_0 .. ")";
        v101 = v89[v97.Item];
        if v101 then
            v101 = v101[l_Source_0];
        end;
        if v101 then
            local v103 = (v101.Amount or 0) + v98;
            v101.Amount = v103;
            v101:Reset((v96(v97.Item, v103, l_Source_0, v97.ItemPlural, v97.Operator)));
            return v101;
        end;
    elseif v97.Logged then
        v56(v4(v100));
    end;
    local v104, v105 = v0:Push(v100, nil, nil, true, false);
    v104.Amount = (v104.Amount or 0) + v98;
    if v97.Source then
        local l_Source_1 = v97.Source;
        if typeof(v97.Source) ~= "string" then
            l_Source_1 = v97.Source[1];
        end;
        if not v89[v97.Item] then
            v89[v97.Item] = {};
        end;
        v89[v97.Item][l_Source_1] = v104;
        v104.OnDestroy = function() --[[ Line: 629 ]]
            -- upvalues: v89 (ref), v97 (copy), l_Source_1 (ref), v104 (copy), v96 (ref), v56 (ref), v4 (ref)
            local v107 = v89[v97.Item];
            if v107 then
                v107[l_Source_1] = nil;
            end;
            if v104.Amount then
                local v108 = v96(v97.Item, v104.Amount, l_Source_1, v97.ItemPlural, v97.Operator);
                v56(v4(v108));
            end;
        end;
        return v104;
    else
        if v97.Logged then
            v56(v105);
        end;
        return v104;
    end;
end;
local function v124() --[[ Line: 660 ]] --[[ Name: updateBufferedQuantities ]]
    -- upvalues: v73 (ref), v88 (copy)
    local v110 = {};
    local l_v73_0 = v73;
    v73 = {};
    for _, v113 in pairs(l_v73_0) do
        for _, v115 in pairs(v113) do
            for _, v117 in pairs(v115) do
                table.insert(v110, v117);
            end;
        end;
    end;
    table.sort(v110, function(v118, v119) --[[ Line: 674 ]]
        return v118.StartID < v119.StartID;
    end);
    for _, v121 in ipairs(v110) do
        local _ = v121.LastTime;
        local _ = v121.Amount;
        if tick() - v121.LastTime < 0.1 then
            v88(v121.Item, v121.Source, v121.Logged, v121);
        elseif not v121.Logged or v121.Source ~= "NIL" then

        end;
    end;
end;
v0.PushBufferedQuantity = function(_, v126, v127, v128, v129, v130, v131) --[[ Line: 711 ]] --[[ Name: PushBufferedQuantity ]]
    -- upvalues: v73 (ref), v124 (copy), v74 (ref), v88 (copy), v109 (copy)
    if v129 == nil then
        v129 = true;
    end;
    if not v131 then
        v131 = "+";
    end;
    if not v128 then
        v128 = "NIL";
    end;
    if not v73 then
        v73 = {};
        spawn(function() --[[ Line: 722 ]]
            -- upvalues: v124 (ref)
            while true do
                wait(0.1);
                v124();
            end;
        end);
    end;
    local l_v128_0 = v128;
    local l_v129_0 = v129;
    local v134 = v73[v126];
    local v135;
    if not v134 then
        v135 = nil;
    else
        local v136 = v134[l_v128_0];
        v135 = if not v136 then nil else v136[l_v129_0] or nil;
    end;
    if not v135 then
        v135 = {
            Item = v126, 
            ItemPlural = v130, 
            Source = v128, 
            Logged = v129, 
            StartID = v74, 
            Operator = v131, 
            Amount = 0
        };
        v74 = v74 + 1;
        v88(v126, v128, v129, v135);
    end;
    v135.LastTime = tick();
    v135.Amount = v135.Amount + v127;
    v109(v135, v127);
end;
return v0;