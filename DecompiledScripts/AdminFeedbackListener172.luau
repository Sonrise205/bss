return {
    Init = function() --[[ Line: 4 ]] --[[ Name: Init ]]
        if game:GetService("Players").LocalPlayer.UserId ~= 1912490 then
            return;
        else
            local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
            local l_TextChatService_0 = game:GetService("TextChatService");
            local l_StarterGui_0 = game:GetService("StarterGui");
            local l_Events_0 = require(l_ReplicatedStorage_0:WaitForChild("Events"));
            local function v7(v4) --[[ Line: 19 ]] --[[ Name: DisplaySystemMessage ]]
                -- upvalues: l_TextChatService_0 (copy), l_StarterGui_0 (copy)
                if l_TextChatService_0.ChatVersion == Enum.ChatVersion.TextChatService then
                    local v5 = l_TextChatService_0:FindFirstChild("TextChannels") and l_TextChatService_0.TextChannels:FindFirstChild("RBXSystem");
                    if v5 then
                        local v6 = v4:gsub("<", "&lt;"):gsub(">", "&gt;");
                        v5:DisplaySystemMessage(string.format("<font color='#FFAA00'><b>%s</b></font>", v6));
                        return;
                    end;
                else
                    pcall(function() --[[ Line: 33 ]]
                        -- upvalues: l_StarterGui_0 (ref), v4 (copy)
                        l_StarterGui_0:SetCore("ChatMakeSystemMessage", {
                            Text = v4, 
                            Color = Color3.fromRGB(255, 170, 0), 
                            Font = Enum.Font.SourceSansBold, 
                            FontSize = Enum.FontSize.Size18
                        });
                    end);
                end;
            end;
            l_Events_0.ClientListen("AdminFeedback", function(v8) --[[ Line: 45 ]]
                -- upvalues: v7 (copy)
                if v8 and type(v8) == "string" then
                    v7(v8);
                end;
            end);
            return;
        end;
    end
};