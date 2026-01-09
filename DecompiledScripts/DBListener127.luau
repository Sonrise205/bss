local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.DigitalBeeQuests);
local v20 = {
    HideBee = function(v3) --[[ Line: 13 ]]
        v3.Bee:Destroy();
    end, 
    BodyGlitchFX = function(v4) --[[ Line: 21 ]]
        local l_Bee_0 = v4.Bee;
        if not l_Bee_0.Parent then
            return;
        else
            require(game.ReplicatedStorage.GlitchFX).GlitchDigitalBee(l_Bee_0);
            return;
        end;
    end, 
    GlitchFXAtPos = function(v6) --[[ Line: 31 ]]
        local l_Pos_0 = v6.Pos;
        local l_Size_0 = v6.Size;
        local l_CCount_0 = v6.CCount;
        require(game.ReplicatedStorage.GlitchFX).AuraAroundPos(l_Pos_0, l_Size_0, l_CCount_0);
    end, 
    FaceGlitchFX = function(v10) --[[ Line: 40 ]]
        local l_Bee_1 = v10.Bee;
        if not l_Bee_1.Parent then
            return;
        else
            require(game.ReplicatedStorage.GlitchFX).GlitchDigitalBeeFace(l_Bee_1);
            return;
        end;
    end, 
    DisplayOnFace = function(v12) --[[ Line: 51 ]]
        if not v12.Bee.Parent then
            return;
        else
            local _ = v12.Texture;
            return;
        end;
    end, 
    RevealAR = function(v14) --[[ Line: 58 ]]
        local _ = v14.Bee;
    end, 
    SetStep = function(v16) --[[ Line: 64 ]]
        -- upvalues: v2 (copy)
        local v17 = v16.Step or 1;
        v2.InitStep(v17, true);
    end, 
    MakeVisible = function(v18) --[[ Line: 70 ]]
        local l_Bee_3 = v18.Bee;
        l_Bee_3.Transparency = 0;
        l_Bee_3.Wings.Transparency = 0.6;
        l_Bee_3.Antenna.Transparency = 0;
        l_Bee_3.AntennaBall.Transparency = 0;
        l_Bee_3.AntennaBase.Transparency = 0;
        l_Bee_3.ComputerFrame.Transparency = 0;
        l_Bee_3.BottomTexture.Transparency = 0;
        l_Bee_3.FaceTexture.Transparency = 1;
        l_Bee_3.LeftTexture.Transparency = 0;
        l_Bee_3.RightTexture.Transparency = 0;
        l_Bee_3.FaceGui.Frame.Visible = true;
    end
};
v1.ClientListen("DigitalBeeEvent", function(v21, v22) --[[ Line: 93 ]]
    -- upvalues: v20 (copy)
    local v23 = v20[v21];
    if not v23 then
        return;
    else
        v23(v22);
        return;
    end;
end);
return v0;