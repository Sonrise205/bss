local _ = {
    Onett = true
};
return function(v1) --[[ Line: 7 ]] --[[ Name: RunChatModule ]]
    v1.SpeakerAdded:Connect(function(v2) --[[ Line: 9 ]]
        -- upvalues: v1 (copy)
        local l_v1_Speaker_0 = v1:GetSpeaker(v2);
        if not l_v1_Speaker_0 then
            return;
        else
            local l_l_v1_Speaker_0_Player_0 = l_v1_Speaker_0:GetPlayer();
            if not l_v1_Speaker_0 then
                return;
            else
                local v5 = require(game.ServerStorage.PlayerTools).GetStats(l_l_v1_Speaker_0_Player_0);
                if not v5 then
                    return;
                else
                    if v5.Flags then
                        local v6 = {
                            "BlueTeam", 
                            "RedTeam", 
                            "WhiteTeam"
                        };
                        local v7 = nil;
                        for _, v9 in ipairs(v5.Flags) do
                            for _, v11 in ipairs(v6) do
                                if v9 == v11 then
                                    v7 = v9;
                                    break;
                                end;
                            end;
                            if v7 then
                                break;
                            end;
                        end;
                        if v7 then
                            local v12 = {
                                BlueTeam = Color3.fromRGB(0, 0, 255), 
                                RedTeam = Color3.fromRGB(255, 0, 0), 
                                WhiteTeam = Color3.fromRGB(255, 255, 255)
                            };
                            l_v1_Speaker_0:SetExtraData("Tags", {
                                {
                                    TagText = ({
                                        BlueTeam = "BLUE", 
                                        RedTeam = "RED", 
                                        WhiteTeam = "WHITE"
                                    })[v7], 
                                    TagColor = v12[v7]
                                }
                            });
                        end;
                    end;
                    return;
                end;
            end;
        end;
    end);
end;