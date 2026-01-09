local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = {};
local v3 = {};
for _, v5 in ipairs(script:GetChildren()) do
    local v6 = require(v5);
    v2[v5.Name] = v6;
    if typeof(v6) == "function" then
        v3[v5.Name] = v6;
    else
        if not v6.Run then
            error("no LocalFX run func assigned to " .. v5.Name);
        end;
        v3[v5.Name] = v6.Run;
    end;
end;
v0.ServerRun = function(v7, v8, v9) --[[ Line: 31 ]] --[[ Name: ServerRun ]]
    -- upvalues: v2 (copy), v1 (copy)
    if not v2[v7] then
        return;
    elseif not v9 then
        v1.ServerCallToAll("LocalFX", v7, v8);
        return;
    else
        for _, v11 in ipairs(v9) do
            v1.ServerCall("LocalFX", v11, v7, v8);
        end;
        return;
    end;
end;
v0.ClientRun = function(v12, v13) --[[ Line: 49 ]] --[[ Name: ClientRun ]]
    -- upvalues: v2 (copy), v3 (copy)
    if not v2[v12] then
        return;
    else
        v3[v12](v13);
        return;
    end;
end;
v0.ClientInit = function() --[[ Line: 60 ]] --[[ Name: ClientInit ]]
    -- upvalues: v1 (copy), v0 (copy)
    v1.ClientListen("LocalFX", v0.ClientRun);
end;
return v0;