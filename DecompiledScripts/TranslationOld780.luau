local v0 = {};
local l_LocalizationService_0 = game:GetService("LocalizationService");
local v2 = nil;
v0.Translator = nil;
v0.IsEnglish = true;
v0.LocaleId = "en-us";
v0.GetTranslator = function() --[[ Line: 11 ]] --[[ Name: GetTranslator ]]
    -- upvalues: v2 (ref), l_LocalizationService_0 (copy), v0 (copy)
    if v2 then
        return v2;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 15 ]]
            -- upvalues: l_LocalizationService_0 (ref)
            return l_LocalizationService_0:GetTranslatorForPlayerAsync(game.Players.LocalPlayer);
        end);
        if not l_status_0 then
            return nil;
        else
            v2 = l_result_0;
            v0.Translator = v2;
            v0.LocaleId = v2.LocaleId;
            v0.IsEnglish = v2.LocaleId == "en-us";
            return;
        end;
    end;
end;
v0.Translate = function(v5, v6) --[[ Line: 30 ]] --[[ Name: Translate ]]
    -- upvalues: v0 (copy), v2 (ref)
    if v0.IsEnglish then
        return v5;
    elseif not v5 then
        return nil;
    else
        if not v6 then
            v6 = game;
        end;
        return (v2:Translate(v6, v5));
    end;
end;
v0.GetTranslator();
return v0;