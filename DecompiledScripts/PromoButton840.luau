local v0 = {};
local v1 = require(game.ReplicatedStorage.TimeString);
v0.Init = function(v2) --[[ Line: 8 ]] --[[ Name: Init ]]
    -- upvalues: v1 (copy)
    local l_PromoButton_0 = v2:WaitForChild("PromoButton");
    l_PromoButton_0.Timer.Text = "";
    local v4 = require(game.ReplicatedStorage.ScreenInfo);
    v4.ResizeGui(l_PromoButton_0);
    local l_PromoPopUp_0 = v2:WaitForChild("PromoPopUp");
    v4.ResizeGui(l_PromoPopUp_0);
    local l_Position_0 = l_PromoPopUp_0.Position;
    local v7 = l_PromoPopUp_0.Position + UDim2.new(1, 0, 0, 0);
    local v8 = false;
    l_PromoPopUp_0.Position = v7;
    l_PromoPopUp_0.CloseButton.Visible = false;
    local function _() --[[ Line: 32 ]] --[[ Name: closePopup ]]
        -- upvalues: v8 (ref), l_PromoPopUp_0 (copy), v7 (copy)
        if not v8 then
            return;
        else
            v8 = false;
            l_PromoPopUp_0.CloseButton.Visible = false;
            l_PromoPopUp_0:TweenPosition(v7, "Out", "Quad", 0.2, true);
            return;
        end;
    end;
    local function _() --[[ Line: 41 ]] --[[ Name: openPopup ]]
        -- upvalues: v8 (ref), l_PromoPopUp_0 (copy), l_Position_0 (copy)
        if v8 then
            return;
        else
            v8 = true;
            l_PromoPopUp_0.Visible = true;
            l_PromoPopUp_0.CloseButton.Visible = true;
            l_PromoPopUp_0:TweenPosition(l_Position_0, "Out", "Quint", 0.3, true);
            return;
        end;
    end;
    spawn(function() --[[ Line: 49 ]]
        -- upvalues: l_PromoButton_0 (copy), v1 (ref)
        wait(0.5);
        local v11 = require(game.ReplicatedStorage.Events).ClientCall("GetPromoInfo");
        if v11 < 0 then
            l_PromoButton_0.Visible = false;
            return;
        else
            l_PromoButton_0.Visible = true;
            while true do
                v11 = v11 - 1;
                if v11 >= 0 then
                    l_PromoButton_0.Timer.Text = v1(v11);
                    wait(1);
                else
                    break;
                end;
            end;
            v11 = 0;
            l_PromoButton_0.Visible = false;
            return;
        end;
    end);
    local v12 = {};
    l_PromoButton_0.MouseButton1Click:connect(function() --[[ Line: 79 ]]
        -- upvalues: v12 (copy), l_PromoButton_0 (copy), v8 (ref), l_PromoPopUp_0 (copy), v7 (copy), l_Position_0 (copy)
        if v12[l_PromoButton_0] then
            return;
        else
            v12[l_PromoButton_0] = true;
            if v8 then
                if v8 then
                    v8 = false;
                    l_PromoPopUp_0.CloseButton.Visible = false;
                    l_PromoPopUp_0:TweenPosition(v7, "Out", "Quad", 0.2, true);
                end;
            elseif not v8 then
                v8 = true;
                l_PromoPopUp_0.Visible = true;
                l_PromoPopUp_0.CloseButton.Visible = true;
                l_PromoPopUp_0:TweenPosition(l_Position_0, "Out", "Quint", 0.3, true);
            end;
            wait(0.2);
            v12[l_PromoButton_0] = false;
            return;
        end;
    end);
    l_PromoPopUp_0.BuyButton.MouseButton1Click:connect(function() --[[ Line: 92 ]]
        -- upvalues: v12 (copy), l_PromoPopUp_0 (copy)
        if v12[l_PromoPopUp_0.BuyButton] then
            return;
        else
            v12[l_PromoPopUp_0.BuyButton] = true;
            require(game.ReplicatedStorage.Events).ClientCall("PlayerPurchase", "Bear Bee");
            wait(0.2);
            v12[l_PromoPopUp_0.BuyButton] = false;
            return;
        end;
    end);
    l_PromoPopUp_0.CloseButton.MouseButton1Click:connect(function() --[[ Line: 101 ]]
        -- upvalues: v12 (copy), l_PromoPopUp_0 (copy), v8 (ref), v7 (copy)
        if v12[l_PromoPopUp_0.CloseButton] then
            return;
        else
            v12[l_PromoPopUp_0.CloseButton] = true;
            if v8 then
                v8 = false;
                l_PromoPopUp_0.CloseButton.Visible = false;
                l_PromoPopUp_0:TweenPosition(v7, "Out", "Quad", 0.2, true);
            end;
            wait(0.2);
            v12[l_PromoPopUp_0.CloseButton] = false;
            return;
        end;
    end);
end;
return v0;