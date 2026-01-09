local v0 = {};
local l_LocalizationService_0 = game:GetService("LocalizationService");
local v2 = nil;
local v3 = false;
local v4 = false;
v0.Translator = nil;
v0.IsEnglish = true;
v0.LocaleId = "en-us";
v0.LoadTranslator = function() --[[ Line: 14 ]] --[[ Name: LoadTranslator ]]
    -- upvalues: v3 (ref), l_LocalizationService_0 (copy), v4 (ref), v2 (ref), v0 (copy)
    if v3 then
        return nil;
    else
        v3 = true;
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 24 ]]
            -- upvalues: l_LocalizationService_0 (ref)
            return l_LocalizationService_0:GetTranslatorForPlayerAsync(game.Players.LocalPlayer);
        end);
        if not l_status_0 then
            v3 = false;
            v4 = true;
            return nil;
        else
            v2 = l_result_0;
            v0.Translator = v2;
            v0.LocaleId = v2.LocaleId;
            v0.IsEnglish = v2.LocaleId == "en-us";
            v3 = false;
            return v2;
        end;
    end;
end;
v0.GetTranslator = function() --[[ Line: 47 ]] --[[ Name: GetTranslator ]]
    -- upvalues: v2 (ref), v0 (copy)
    if v2 then
        return v2;
    else
        v0.LoadTranslator();
        return v2;
    end;
end;
v0.Translate = function(v7, v8) --[[ Line: 59 ]] --[[ Name: Translate ]]
    -- upvalues: v0 (copy)
    local v9 = v0.GetTranslator();
    if not v9 then
        return v7;
    elseif v0.IsEnglish then
        return v7;
    elseif not v7 then
        return nil;
    else
        if not v8 then
            v8 = game;
        end;
        local l_v7_0 = v7;
        local l_status_1, _ = pcall(function() --[[ Line: 68 ]]
            -- upvalues: l_v7_0 (ref), v9 (copy), v8 (ref), v7 (copy)
            l_v7_0 = v9:Translate(v8, v7);
        end);
        if l_status_1 then
            return l_v7_0;
        else
            return v7;
        end;
    end;
end;
return v0;