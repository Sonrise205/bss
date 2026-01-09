local v0 = {};
local v1 = nil;
v0.RegisterRoot = function(v2) --[[ Line: 5 ]] --[[ Name: RegisterRoot ]]
    -- upvalues: v1 (ref)
    v1 = v2;
end;
v0.HideRoot = function() --[[ Line: 12 ]] --[[ Name: HideRoot ]]
    -- upvalues: v1 (ref)
    v1:HideGuiObject();
end;
v0.ShowRoot = function() --[[ Line: 19 ]] --[[ Name: ShowRoot ]]
    -- upvalues: v1 (ref)
    v1:ShowGuiObject();
end;
return v0;