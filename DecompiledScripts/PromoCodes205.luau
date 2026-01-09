local v1 = {
    Redeem = function(v0) --[[ Line: 18 ]] --[[ Name: Redeem ]]
        require(game.ReplicatedStorage.Events).ClientCall("PromoCodeEvent", v0);
    end
};
v1.InitBox = function(v2) --[[ Line: 24 ]] --[[ Name: InitBox ]]
    -- upvalues: v1 (copy)
    local l_TextField_0 = v2:WaitForChild("TextField");
    local l_RedeemButton_0 = v2:WaitForChild("RedeemButton");
    local v5 = false;
    l_RedeemButton_0.MouseButton1Click:connect(function() --[[ Line: 33 ]]
        -- upvalues: v5 (ref), l_TextField_0 (copy), v1 (ref)
        if v5 then
            return;
        else
            local l_Text_0 = l_TextField_0.Text;
            if not l_Text_0 then
                print("invalid code");
                return;
            else
                local v7 = string.len(l_Text_0);
                if v7 <= 0 or v7 > 100 then
                    print("invalid code");
                    return;
                else
                    v5 = true;
                    v1.Redeem(l_Text_0);
                    wait(0.4);
                    v5 = false;
                    return;
                end;
            end;
        end;
    end);
end;
return v1;