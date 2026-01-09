local v7 = {
    BUFF_NAME = "Sticker Stack", 
    BOOST_DUR_BASE = 900, 
    BOOST_DUR_PER_STICKER = 10, 
    BOOST_DUR_MAX = 3600, 
    BOOST_MODS_BASE = {
        {
            Type = "BaseProductionRate", 
            Value = 0.2, 
            Op = "Add"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Value = 0.1
        }, 
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Value = 0.05
        }
    }, 
    BOOST_TICKET_COST = 25, 
    GetStackData = function(v0) --[[ Line: 21 ]] --[[ Name: GetStackData ]]
        local l_Stack_0 = v0.Stickers.Stack;
        if not l_Stack_0 then
            l_Stack_0 = {
                IDs = {}, 
                LastAddTime = 0, 
                LastActivateTime = 0
            };
            v0.Stickers.Stack = l_Stack_0;
        end;
        if not l_Stack_0.IDs then
            l_Stack_0.IDs = {};
            l_Stack_0.LastAddTime = 0;
            l_Stack_0.LastActivateTime = 0;
        end;
        return l_Stack_0;
    end, 
    IsOffCooldown = function(v2) --[[ Line: 41 ]] --[[ Name: IsOffCooldown ]]
        local v3 = require(game.ReplicatedStorage.StatModifiers).GetModsBySource(v2, "Sticker Stack");
        if not v3 or #v3 <= 0 then
            return true;
        else
            local v4 = v3[1];
            local l_Dur_0 = v4.Dur;
            local l_Start_0 = v4.Start;
            return l_Dur_0 - (require(game.ReplicatedStorage.OsTime)() - l_Start_0) <= 0;
        end;
    end
};
v7.GetStickerStackMap = function(v8) --[[ Line: 60 ]] --[[ Name: GetStickerStackMap ]]
    -- upvalues: v7 (copy)
    local v9 = v7.GetStackData(v8);
    local v10 = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local v11 = {};
    for _, v13 in ipairs(v9.IDs) do
        local v14 = v10.GetByID(v13);
        if v14 then
            v11[v14.Name] = v14;
        end;
    end;
    return v11;
end;
v7.StickerIsInStack = function(v15, v16) --[[ Line: 77 ]] --[[ Name: StickerIsInStack ]]
    -- upvalues: v7 (copy)
    local v17 = require(game.ReplicatedStorage.Stickers.StickerTypes).Get(v16);
    if not v17 then
        return false;
    else
        local l_ID_0 = v17.ID;
        local v19 = v7.GetStackData(v15);
        for _, v21 in ipairs(v19.IDs) do
            if l_ID_0 == v21 then
                return true;
            end;
        end;
        return false;
    end;
end;
v7.GetDonatableStickerFiles = function(v22) --[[ Line: 93 ]] --[[ Name: GetDonatableStickerFiles ]]
    -- upvalues: v7 (copy)
    local v23 = v7.GetStackData(v22);
    local v24 = {};
    for _, v26 in ipairs(v23.IDs) do
        v24[tostring(v26)] = true;
    end;
    local _ = {};
    local v28 = {};
    local l_Book_0 = v22.Stickers.Book;
    for _, v31 in ipairs(l_Book_0) do
        local v32 = tostring(v31.TypeID);
        if not v24[v32] then
            if not v31.GetTypeDef then
                print("sf not initialized to class ", v31);
                v31 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v31);
            end;
            local l_v31_TypeDef_0 = v31:GetTypeDef();
            local v34 = true;
            if l_v31_TypeDef_0.RedeemReqs and not l_v31_TypeDef_0.MultiRedeem and require(game.ReplicatedStorage.StatReqs).Check(v22, l_v31_TypeDef_0.RedeemReqs) then
                v34 = false;
            end;
            if v34 and l_v31_TypeDef_0.StackBuffDesc then
                if v28[v32] then
                    if not v31:IsPlaced() then
                        v28[v32] = v31;
                    end;
                else
                    v28[v32] = v31;
                end;
            end;
        end;
    end;
    local v35 = {};
    for _, v37 in pairs(v28) do
        table.insert(v35, v37);
    end;
    return v35;
end;
v7.CreateModifierHeap = function(v38) --[[ Line: 166 ]] --[[ Name: CreateModifierHeap ]]
    -- upvalues: v7 (copy)
    local v39 = #v38.IDs;
    local v40 = math.min(v7.BOOST_DUR_BASE + v7.BOOST_DUR_PER_STICKER * v39, v7.BOOST_DUR_MAX);
    local v41 = require(game.ReplicatedStorage.StatModHeap).new({
        BuffName = v7.BUFF_NAME, 
        Source = "Sticker Stack", 
        Dur = v40
    });
    for _, v43 in ipairs(v7.BOOST_MODS_BASE) do
        v41:Add(v43);
    end;
    local v44 = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local l_IDs_0 = v38.IDs;
    for _, v47 in ipairs(l_IDs_0) do
        local v48 = v44.GetByID(v47);
        if v48 then
            local l_StackBuffs_0 = v48.StackBuffs;
            if l_StackBuffs_0 then
                for _, v51 in ipairs(l_StackBuffs_0) do
                    v41:Add(v51);
                end;
            end;
        end;
    end;
    return v41, v40;
end;
v7.StackCountToAnimTime = function(v52) --[[ Line: 212 ]] --[[ Name: StackCountToAnimTime ]]
    return math.pow(math.max(500 - v52, 0) / 500, 0.5) * 4.5 + 0.5 + 1.5;
end;
return v7;