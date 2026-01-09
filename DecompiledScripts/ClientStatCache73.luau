local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.StatTools);
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = false;
local v7 = {};
local function _(v8) --[[ Line: 25 ]] --[[ Name: copyTable ]]
    return {
        table.unpack(v8)
    };
end;
local function v10(v11, v12, v13) --[[ Line: 29 ]] --[[ Name: equals ]]
    -- upvalues: v10 (copy)
    if v11 == v12 then
        return true;
    else
        local v14 = type(v11);
        if v14 ~= type(v12) then
            return false;
        elseif v14 ~= "table" then
            return false;
        else
            if not v13 then
                local v15 = getmetatable(v11);
                if v15 and v15.__eq then
                    return v11 == v12;
                end;
            end;
            local v16 = {};
            for v17, v18 in pairs(v11) do
                local v19 = v12[v17];
                if v19 == nil or v10(v18, v19, v13) == false then
                    return false;
                else
                    v16[v17] = true;
                end;
            end;
            for v20, _ in pairs(v12) do
                if not v16[v20] then
                    return false;
                end;
            end;
            return true;
        end;
    end;
end;
v0.Update = function(_, v23) --[[ Line: 62 ]] --[[ Name: Update ]]
    -- upvalues: v3 (ref), v6 (ref), v1 (copy), v0 (copy), v4 (ref), v2 (copy)
    if v3 == nil or v23 == nil then
        if v6 then
            while v6 do
                wait();
            end;
            return v3;
        else
            v6 = true;
            v3 = v1.ClientCall("RetrievePlayerStats");
            if v3 then
                v3.ServerSide = nil;
                v0:FullReset(v3);
            end;
            v6 = false;
            v4 = tick();
            if v23 then
                return v2.Get(v3, v23);
            else
                return v3;
            end;
        end;
    else
        local v24 = v1.ClientCall("RetrievePlayerStat", v23);
        v0:Set(v23, v24);
        return v24;
    end;
end;
v0.UpdateIfOlderThan = function(_, v26) --[[ Line: 102 ]] --[[ Name: UpdateIfOlderThan ]]
    -- upvalues: v4 (ref), v0 (copy), v3 (ref)
    if v4 == nil then
        return v0:Update();
    elseif v26 <= tick() - v4 then
        return v0:Update();
    else
        return v3;
    end;
end;
v0.SpawnBufferedUpdate = function(_, v28) --[[ Line: 117 ]] --[[ Name: SpawnBufferedUpdate ]]
    -- upvalues: v4 (ref), v0 (copy)
    if v28 == nil then
        v28 = 60;
    end;
    local v29 = v28 - 0.1;
    task.spawn(function() --[[ Line: 123 ]]
        -- upvalues: v4 (ref), v0 (ref), v29 (copy), v28 (ref)
        if v4 == nil then
            v0:Update();
        end;
        while true do
            local v30 = tick() - v4;
            if v29 <= v30 then
                print("updating stat cache " .. tick());
                v0:Update();
                wait(v28);
            else
                wait(v28 - v30);
            end;
        end;
    end);
end;
v0.Get = function(_, v32) --[[ Line: 146 ]] --[[ Name: Get ]]
    -- upvalues: v3 (ref), v0 (copy), v2 (copy)
    if v3 == nil then
        v0:Update(nil);
    end;
    if v32 == nil then
        return v3;
    else
        return v2.Get(v3, v32);
    end;
end;
v0.WaitUntilLoad = function() --[[ Line: 178 ]] --[[ Name: WaitUntilLoad ]]
    -- upvalues: v0 (copy)
    local v33 = v0:Get();
    while v33 == nil do
        wait();
        v33 = v0:Get();
    end;
    return v33;
end;
v0.YieldUntilLoaded = function(_) --[[ Line: 190 ]] --[[ Name: YieldUntilLoaded ]]

end;
v0.Set = function(_, v36, v37) --[[ Line: 198 ]] --[[ Name: Set ]]
    -- upvalues: v3 (ref)
    if v36 == nil then
        v3 = v37;
        return;
    elseif type(v36) == "string" then
        if v3 == nil then
            return;
        else
            v3[v36] = v37;
            return;
        end;
    else
        local l_v3_0 = v3;
        local v39 = 1;
        local v40 = #v36;
        while v39 < v40 do
            local v41 = l_v3_0[v36[v39]];
            if v41 == nil then
                v41 = {};
                l_v3_0[v36[v39]] = v41;
            end;
            l_v3_0 = v41;
            v39 = v39 + 1;
        end;
        l_v3_0[v36[#v36]] = v37;
        return;
    end;
end;
v0.Encode = function(_, v43) --[[ Line: 232 ]] --[[ Name: Encode ]]
    -- upvalues: v3 (ref)
    if not v43 then
        v43 = v3;
    end;
    if not v43 then
        return "";
    else
        return game:GetService("HttpService"):JSONEncode(v43);
    end;
end;
v0.Print = function(_) --[[ Line: 239 ]] --[[ Name: Print ]]
    -- upvalues: v0 (copy)
    print(v0:Encode());
end;
v0.OnFullReset = function(_, v46) --[[ Line: 244 ]] --[[ Name: OnFullReset ]]
    -- upvalues: v7 (copy)
    table.insert(v7, v46);
end;
v0.OnRefresh = function(_, v48) --[[ Line: 248 ]] --[[ Name: OnRefresh ]]
    -- upvalues: v7 (copy)
    table.insert(v7, v48);
end;
v0.FullReset = function(_, v50) --[[ Line: 252 ]] --[[ Name: FullReset ]]
    -- upvalues: v3 (ref), v0 (copy), v7 (copy)
    if v50 then
        v3 = v50;
    else
        v0:Update(nil);
    end;
    for _, v52 in ipairs(v7) do
        v52(v3);
    end;
end;
v0.DoPostRefreshCalls = function() --[[ Line: 269 ]] --[[ Name: DoPostRefreshCalls ]]
    -- upvalues: v3 (ref), v7 (copy)
    if not v3 then
        return;
    else
        for _, v54 in ipairs(v7) do
            v54(v3);
        end;
        return;
    end;
end;
v0.Validate = function(_) --[[ Line: 280 ]] --[[ Name: Validate ]]

end;
local function v61(v56, v57) --[[ Line: 312 ]] --[[ Name: followTotalsPath ]]
    if type(v57) == "string" then
        v57 = {
            v57
        };
    end;
    local l_v56_0 = v56;
    local v59 = 1;
    local v60 = #v57;
    while true do
        if v59 < v60 then
            l_v56_0 = l_v56_0[v57[v59]];
            if l_v56_0 == nil then
                return 0;
            else
                v59 = v59 + 1;
            end;
        else
            return l_v56_0[v57[v60]] or 0;
        end;
    end;
end;
v0.GetIntervalBackups = function() --[[ Line: 335 ]] --[[ Name: GetIntervalBackups ]]
    -- upvalues: v5 (ref), v1 (copy)
    if v5 then
        return v5;
    else
        v1.ClientListen("EpochIntervalBackupUpdate", function(v62) --[[ Line: 342 ]]
            -- upvalues: v5 (ref)
            print("Client has received epoch interval backups");
            v5 = v62;
        end);
        v5 = v1.ClientCall("RetrievePlayerStatsIntervalBackups");
        return v5;
    end;
end;
v0.ReloadIntervalBackups = function() --[[ Line: 354 ]] --[[ Name: ReloadIntervalBackups ]]
    -- upvalues: v5 (ref), v1 (copy)
    v5 = v1.ClientCall("RetrievePlayerStatsIntervalBackups");
end;
v0.GetIntervalBackup = function(v63) --[[ Line: 359 ]] --[[ Name: GetIntervalBackup ]]
    -- upvalues: v0 (copy)
    local v64 = v0.GetIntervalBackups()[v63];
    if not v64 then
        warn("No interval backup for epoch interval " .. tostring(v63), debug.traceback());
        return nil;
    else
        return v64.Stats, v64.ID;
    end;
end;
v0.GetDailyTotal = function(_, v66) --[[ Line: 371 ]] --[[ Name: GetDailyTotal ]]
    -- upvalues: v0 (copy), v61 (copy)
    local v67 = v0:Get();
    local v68 = v0.GetIntervalBackup("Day");
    local v69 = v61(v68.Totals, v66);
    return v61(v67.Totals, v66) - v69;
end;
return v0;