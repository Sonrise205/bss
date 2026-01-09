local l_HttpService_0 = game:GetService("HttpService");
return function(v1) --[[ Line: 3 ]] --[[ Name: func ]]
    -- upvalues: l_HttpService_0 (copy)
    return l_HttpService_0:JSONEncode(v1);
end;