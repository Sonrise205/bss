local v0 = {};
local l_EmotePos_0 = script.EmotePart.EmotePos;
local v2 = {
    Happy = {
        Texture = script.TextureHappy.Texture
    }, 
    Sad = {
        Texture = script.TextureSad.Texture
    }
};
local _ = {};
local v4 = UDim2.new(0, 0, 0, 0);
local v5 = UDim2.new(1, 0, 1, 0);
v0.Run = function(v6, v7) --[[ Line: 35 ]] --[[ Name: Run ]]
    -- upvalues: v2 (copy), l_EmotePos_0 (copy), v4 (copy), v5 (copy)
    local v8 = v2[v7];
    if not v8 then
        return;
    elseif not v6 or not v6.Parent then
        return;
    else
        local v9 = l_EmotePos_0:Clone();
        v9.Parent = v6;
        v9.Position = Vector3.new(0, -1, 0, 0);
        local l_Image_0 = v9.Gui.Image;
        l_Image_0.Image = v8.Texture;
        l_Image_0.Size = v4;
        l_Image_0:TweenSize(v5, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.5, true, function(v11) --[[ Line: 76 ]]
            -- upvalues: v6 (copy), l_Image_0 (copy), v4 (ref), v9 (copy)
            if v11 == Enum.TweenStatus.Canceled then
                return;
            else
                wait(2);
                if not v6 or not v6.Parent then
                    return;
                else
                    l_Image_0:TweenSize(v4, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.4, true, function() --[[ Line: 86 ]]
                        -- upvalues: v9 (ref)
                        v9:Destroy();
                    end);
                    return;
                end;
            end;
        end);
        return;
    end;
end;
return v0;