local v0 = {};
v0.__index = v0;
v0.new = function(v1, v2, v3) --[[ Line: 7 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v4 = {
        PlayerStats = nil, 
        MenuManager = v2, 
        Type = v3, 
        Gui = nil, 
        GuiSize = UDim2.new(0, 0, 0, 0), 
        GuiWasAlive = false, 
        BeequipFetcher = v1, 
        Rows = {}, 
        Capacity = nil
    };
    setmetatable(v4, v0);
    return v4;
end;
v0.DereferenceGuis = function(v5) --[[ Line: 38 ]] --[[ Name: DereferenceGuis ]]
    v5.Gui = nil;
    for _, v7 in ipairs(v5.Rows) do
        v7:DereferenceGuis();
    end;
end;
v0.FetchGuiObject = function(v8) --[[ Line: 48 ]] --[[ Name: FetchGuiObject ]]
    if v8.Gui ~= nil then
        return v8.Gui;
    else
        local l_Frame_0 = Instance.new("Frame");
        v8.Gui = l_Frame_0;
        l_Frame_0.BackgroundTransparency = 1;
        l_Frame_0.BorderSizePixel = 0;
        l_Frame_0.Size = UDim2.new(0, 1, 0, 1);
        for _, v11 in ipairs(v8.Rows) do
            v11:FetchGuiObject(v8.MenuManager).Parent = l_Frame_0;
        end;
        return l_Frame_0;
    end;
end;
v0.AssignCaseFetcher = function(v12) --[[ Line: 97 ]] --[[ Name: AssignCaseFetcher ]]
    v12.BeequipFetcher = function() --[[ Line: 101 ]]
        local v13 = {};
        local v14 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v14 then
            return v13, 5;
        else
            local l_Case_0 = v14.Beequips.Case;
            local v16 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
            for _, v18 in ipairs(l_Case_0) do
                local v19 = v16.FromData(v18):FetchBeequip(v14, false);
                if v19 then
                    table.insert(v13, v19);
                end;
            end;
            return v13, v14.Beequips.CaseSize or 5;
        end;
    end;
    return v12.BeequipFetcher;
end;
v0.AssignStorageFetcher = function(v20) --[[ Line: 139 ]] --[[ Name: AssignStorageFetcher ]]
    v20.BeequipFetcher = function() --[[ Line: 143 ]]
        local v21 = {};
        local v22 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v22 then
            return v21, 10;
        else
            local l_Storage_0 = v22.Beequips.Storage;
            local v24 = require(game.ReplicatedStorage.Beequips.BeequipFile);
            for _, v26 in ipairs(l_Storage_0) do
                table.insert(v21, v24.FromData(v26));
            end;
            return v21, v22.Beequips.StorageSize or 10;
        end;
    end;
    return v20.BeequipFetcher;
end;
v0.AssignInboxFetcher = function(v27) --[[ Line: 182 ]] --[[ Name: AssignInboxFetcher ]]
    v27.BeequipFetcher = function() --[[ Line: 184 ]]
        local v28 = {};
        local v29 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local v30 = require(game.ReplicatedStorage.Beequips);
        if not v29 then
            return v28, v30.INBOX_CAPACITY;
        else
            local l_Inbox_0 = v29.Beequips.Inbox;
            local v32 = require(game.ReplicatedStorage.Beequips.BeequipFile);
            for _, v34 in ipairs(l_Inbox_0) do
                table.insert(v28, v32.FromData(v34));
            end;
            return v28, v30.INBOX_CAPACITY;
        end;
    end;
    return v27.BeequipFetcher;
end;
v0.AssignPermanentsFetcher = function(v35) --[[ Line: 213 ]] --[[ Name: AssignPermanentsFetcher ]]
    v35.BeequipFetcher = function() --[[ Line: 216 ]]
        local v36 = {};
        local v37 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local v38 = require(game.ReplicatedStorage.Beequips);
        if not v37 then
            return v36, v38.PERMANENT_CAPACITY;
        else
            local l_Permanents_0 = v37.Beequips.Permanents;
            local v40 = require(game.ReplicatedStorage.Beequips.BeequipFile);
            for _, v42 in ipairs(l_Permanents_0) do
                table.insert(v36, v40.FromData(v42));
            end;
            return v36, v38.PERMANENT_CAPACITY;
        end;
    end;
    return v35.BeequipFetcher;
end;
v0.Update = function(v43) --[[ Line: 245 ]] --[[ Name: Update ]]
    local v44, v45 = v43.BeequipFetcher();
    v43.Capacity = v45;
    v43:UpdateFromList(v44);
end;
v0.GetBeequipInfo = function(v46) --[[ Line: 257 ]] --[[ Name: GetBeequipInfo ]]
    return v46.BeequipFetcher();
end;
v0.UpdateFromList = function(v47, v48, v49) --[[ Line: 265 ]] --[[ Name: UpdateFromList ]]
    local _ = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipRow);
    local v51 = {};
    local v52 = {};
    for _, v54 in ipairs(v48) do
        for _, v56 in ipairs(v47.Rows) do
            if v54:Equals(v56.File) then
                v56:SetFile(v54, true);
                v51[v54] = v56;
                v52[v56] = v54;
            end;
        end;
    end;
    local v57 = require(script.Parent.BeequipRow);
    local v58 = {};
    for _, v60 in ipairs(v48) do
        local v61 = v51[v60];
        if not v61 then
            v61 = v57.new(v60, v47.Type, v47);
            if v47.Gui then
                v61:FetchGuiObject().Parent = v47.Gui;
            end;
        end;
        table.insert(v58, v61);
    end;
    for _, v63 in ipairs(v47.Rows) do
        if not v52[v63] then
            v63:Destroy();
        end;
    end;
    v47.Rows = v58;
    v47:ArrangeRows(v49);
end;
v0.ShiftRow = function(v64, v65, v66, v67) --[[ Line: 331 ]] --[[ Name: ShiftRow ]]
    local v68 = nil;
    for v69, v70 in ipairs(v64.Rows) do
        if v70 == v65 then
            v68 = v69;
            break;
        end;
    end;
    if not v68 then
        print("could not find row");
        return;
    else
        local v71 = math.clamp(v68 + v66, 1, #v64.Rows);
        if v71 == v68 then
            return;
        else
            table.remove(v64.Rows, v68);
            table.insert(v64.Rows, v71, v65);
            v64:ArrangeRows(v67);
            local v72 = {};
            for _, v74 in ipairs(v64.Rows) do
                local l_File_0 = v74.File;
                if l_File_0 then
                    table.insert(v72, l_File_0.IDs);
                end;
            end;
            local v76 = {
                Menu = v64.Type, 
                Order = v72
            };
            require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Organize", v76);
            return;
        end;
    end;
end;
v0.ArrangeRows = function(v77, v78) --[[ Line: 394 ]] --[[ Name: ArrangeRows ]]
    local l_Size_0 = script.Parent.BeequipRow.BeequipRow.Size;
    local _ = l_Size_0.Y.Offset;
    local v81 = l_Size_0.Y.Offset * 0.125;
    local v82 = 0;
    for _, v84 in ipairs(v77.Rows) do
        v84:SetPosition(UDim2.new(0, 0, 0, v82), v78);
        v84:UpdateAppearance();
        v82 = v82 + (v84:GetSize().Y.Offset + v81);
    end;
    v77.GuiSize = UDim2.new(l_Size_0.X.Offset, l_Size_0.X.Scale, 0, v82 - v81);
    if v77.Gui then
        v77.Gui.Size = v77.GuiSize;
    end;
end;
return v0;