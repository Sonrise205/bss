local v0 = {
    IsAnimating = false
};
local v1 = nil;
local v2 = nil;
local v3 = nil;
v0.RunTest = function(v4, v5, v6) --[[ Line: 19 ]] --[[ Name: RunTest ]]
    -- upvalues: v0 (copy)
    wait(2);
    while true do
        v0.Animate(v4, v5, v6);
        wait(9);
    end;
end;
v0.Animate = function(v7, v8, v9, v10) --[[ Line: 32 ]] --[[ Name: Animate ]]
    -- upvalues: v0 (copy), v1 (ref), v2 (ref), v3 (ref)
    if v0.IsAnimating then
        return false;
    else
        v0.IsAnimating = true;
        require(game.ReplicatedStorage.Stickers.StickerPrinters).HideGui();
        local v11 = require(game.ReplicatedStorage:FindFirstChild("StickerTypes", true));
        local v12 = require(game.ReplicatedStorage:FindFirstChild("StickerPrinterPools", true));
        local v13 = require(game.ReplicatedStorage:FindFirstChild("RandomPools", true));
        local l_StickerPool_0 = v12.Get(v8).StickerPool;
        local v15 = Random.new(v10);
        local function v16() --[[ Line: 50 ]] --[[ Name: getNum ]]
            -- upvalues: v15 (copy)
            return v15:NextNumber();
        end;
        local function _() --[[ Line: 54 ]] --[[ Name: getStickerImg ]]
            -- upvalues: v13 (copy), l_StickerPool_0 (copy), v16 (copy), v11 (copy)
            local v17 = v13.SelectFromMap(l_StickerPool_0, v16);
            return v11.Get(v17).Image, v17;
        end;
        local l_v7_FirstChild_0 = v7:FindFirstChild("StickerRoll", true);
        local v20 = {};
        for v21 = 1, 6 do
            v20[v21] = l_v7_FirstChild_0:FindFirstChild("StickerPart" .. v21, true);
        end;
        local l_v7_FirstChild_1 = v7:FindFirstChild("PrintModel", true);
        if not v1 then
            v1 = l_v7_FirstChild_0.PrimaryPart.CFrame;
            v2 = l_v7_FirstChild_1.PrimaryPart.CFrame;
            local l_v7_FirstChild_2 = v7:FindFirstChild("PaperPartEnd", true);
            v3 = l_v7_FirstChild_2.CFrame;
            l_v7_FirstChild_2:Destroy();
        end;
        l_v7_FirstChild_1:SetPrimaryPartCFrame(v2);
        local l_v7_FirstChild_3 = v7:FindFirstChild("PrintedDecal", true);
        l_v7_FirstChild_3.Transparency = 1;
        local _, _, _ = v1:ToOrientation();
        local v28 = 1;
        local v29 = math.random() * 0.08 - 0.04;
        local l_v7_FirstChild_4 = v7:FindFirstChild("ClickSound", true);
        local function v43(v31) --[[ Line: 102 ]] --[[ Name: setSpin ]]
            -- upvalues: v28 (ref), l_v7_FirstChild_4 (copy), v9 (copy), v11 (copy), v13 (copy), l_StickerPool_0 (copy), v16 (copy), v20 (copy), v29 (copy), l_v7_FirstChild_0 (copy), v1 (ref)
            local l_v31_0 = v31;
            v31 = v31 % 1;
            local v33 = math.floor(v31 / 0.16666666666666666) + 1;
            if v33 ~= v28 then
                v28 = v33;
                local v34 = (v33 - 1 + 4) % 6 + 1;
                l_v7_FirstChild_4:Play();
                local v35 = nil;
                local v36 = nil;
                if l_v31_0 > 4 and v34 == 1 then
                    v36 = v9;
                    v35 = v11.Get(v36).Image;
                else
                    local v37 = v13.SelectFromMap(l_StickerPool_0, v16);
                    local l_Image_0 = v11.Get(v37).Image;
                    local l_v37_0 = v37;
                    v35 = l_Image_0;
                    v36 = l_v37_0;
                end;
                local v40 = v20[v34];
                v40.Decal.Texture = v35;
                v40.Decal.Transparency = 0;
            end;
            local v41 = (v31 + v29) % 1 * 2 * 3.141592653589793;
            local v42 = CFrame.Angles(0, v41, 0);
            l_v7_FirstChild_0:SetPrimaryPartCFrame(v1 * v42);
        end;
        local v44 = require(game.ReplicatedStorage.NumberTween);
        v44.new({
            Start = 0, 
            Goal = 5, 
            Dur = 5, 
            EasingStyle = Enum.EasingStyle.Circular, 
            EasingDir = Enum.EasingDirection.Out, 
            OnUpdate = v43, 
            OnComplete = function() --[[ Line: 154 ]] --[[ Name: OnComplete ]]
                -- upvalues: v43 (copy), v7 (copy), l_v7_FirstChild_3 (copy), v20 (copy), v44 (copy), v2 (ref), v3 (ref), l_v7_FirstChild_1 (copy), v0 (ref)
                v43(1);
                v7:FindFirstChild("PrintSound", true):Play();
                wait(0.25);
                l_v7_FirstChild_3.Texture = v20[1].Decal.Texture;
                l_v7_FirstChild_3.Transparency = 0;
                v44.new({
                    Start = 0, 
                    Goal = 1, 
                    Dur = 0.5, 
                    EasingStyle = Enum.EasingStyle.Elastic, 
                    EasingDir = Enum.EasingDirection.Out, 
                    OnUpdate = function(v45) --[[ Line: 172 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: v2 (ref), v3 (ref), l_v7_FirstChild_1 (ref)
                        local v46 = v2:Lerp(v3, v45);
                        l_v7_FirstChild_1:SetPrimaryPartCFrame(v46);
                    end, 
                    OnComplete = function() --[[ Line: 176 ]] --[[ Name: OnComplete ]]
                        -- upvalues: v44 (ref), v3 (ref), v2 (ref), l_v7_FirstChild_1 (ref), v0 (ref)
                        wait(1.5);
                        v44.new({
                            Start = 0, 
                            Goal = 1, 
                            Dur = 0.125, 
                            EasingStyle = Enum.EasingStyle.Quad, 
                            EasingDir = Enum.EasingDirection.Out, 
                            OnUpdate = function(v47) --[[ Line: 184 ]] --[[ Name: OnUpdate ]]
                                -- upvalues: v3 (ref), v2 (ref), l_v7_FirstChild_1 (ref)
                                local v48 = v3:Lerp(v2, v47);
                                l_v7_FirstChild_1:SetPrimaryPartCFrame(v48);
                            end, 
                            OnComplete = function() --[[ Line: 188 ]] --[[ Name: OnComplete ]]
                                -- upvalues: v0 (ref)
                                v0.IsAnimating = false;
                            end
                        }):Play();
                    end
                }):Play();
            end
        }):Play();
        return;
    end;
end;
return v0;