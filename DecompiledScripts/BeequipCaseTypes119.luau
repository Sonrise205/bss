local v0 = {};
local v1 = {
    None = {
        Size = 0
    }, 
    Basic = {
        Size = 6
    }, 
    Snazzy = {
        Size = 12
    }, 
    Polished = {
        Size = 18
    }, 
    Industrial = {
        Size = 24
    }, 
    Diamond = {
        Size = 30
    }
};
for v2, v3 in pairs(v1) do
    v3.Name = v2;
end;
v0.Get = function(v4) --[[ Line: 40 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v4];
end;
v0.GetSize = function(v5) --[[ Line: 44 ]] --[[ Name: GetSize ]]
    -- upvalues: v1 (copy)
    local v6 = v1[v5];
    if not v6 then
        return 0;
    else
        return v6.Size;
    end;
end;
return v0;