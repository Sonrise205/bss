local v0 = {};
v0.__index = v0;
v0.new = function() --[[ Line: 26 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v1 = {
        BookSize = 20, 
        Book = {}, 
        Inbox = {}
    };
    setmetatable(v1, v0);
    return v1;
end;
return v0;