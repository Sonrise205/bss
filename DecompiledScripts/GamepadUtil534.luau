local v0 = {};
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GuiService_0 = game:GetService("GuiService");
local l_GamepadService_0 = game:GetService("GamepadService");
local v4 = false;
local v5 = false;
local v6 = {};
local v7 = {};
local v8 = nil;
v0._unfocusSelectionGroup = function(v9) --[[ Line: 22 ]] --[[ Name: _unfocusSelectionGroup ]]
    -- upvalues: v8 (ref), l_GuiService_0 (copy), v7 (copy), v0 (copy)
    if not v8 then
        return;
    elseif v8 ~= v9 then
        return;
    else
        v8.Focused = false;
        if v8.OnUnfocus then
            v8.OnUnfocus();
        end;
        l_GuiService_0:RemoveSelectionGroup(v9.Name);
        l_GuiService_0.GuiNavigationEnabled = false;
        l_GuiService_0.SelectedObject = nil;
        v8 = nil;
        table.remove(v7, #v7);
        if #v7 > 0 then
            v0._focusSelectionGroup(v7(#v7));
        end;
        return;
    end;
end;
v0._focusSelectionGroup = function(v10, v11, v12, _) --[[ Line: 45 ]] --[[ Name: _focusSelectionGroup ]]
    -- upvalues: l_GuiService_0 (copy), v8 (ref), v7 (copy), l_GamepadService_0 (copy)
    if v10.Focused then
        if v12 and l_GuiService_0.SelectedObject ~= v12 then
            l_GuiService_0.SelectedObject = v12;
            return;
        else
            return;
        end;
    else
        v8 = v10;
        v10.Focused = true;
        table.insert(v7, v10);
        v10.CursorWasEnabledPreFocus = l_GamepadService_0.GamepadCursorEnabled;
        if v10.CursorWasEnabledPreFocus then
            l_GamepadService_0:DisableGamepadCursor();
        end;
        l_GuiService_0.GuiNavigationEnabled = true;
        l_GuiService_0:AddSelectionTuple(v10.Name, unpack(v11));
        if v12 then
            l_GuiService_0.SelectedObject = v12;
        end;
        return;
    end;
end;
v0.FocusSelectionGroup = function(v14, v15, v16, v17) --[[ Line: 81 ]] --[[ Name: FocusSelectionGroup ]]
    -- upvalues: v6 (copy), v0 (copy)
    local v18 = nil;
    if type(v14) == "string" then
        v18 = v14;
        v14 = v6[v18];
    end;
    if v14 then
        return v0._focusSelectionGroup(v14, v15, v16, v17);
    else
        v14 = {
            Name = v18, 
            Focused = false, 
            Selectables = v15, 
            LastSelected = nil, 
            OnUnfocus = v17
        };
        v0._focusSelectionGroup(v14, v15, v16, v17);
        return v14;
    end;
end;
v0.UnfocusSelectionGroup = function(_) --[[ Line: 110 ]] --[[ Name: UnfocusSelectionGroup ]]

end;
v0.Init = function() --[[ Line: 118 ]] --[[ Name: Init ]]
    -- upvalues: v5 (ref), l_GuiService_0 (copy), v4 (ref), l_UserInputService_0 (copy), v0 (copy), l_GamepadService_0 (copy)
    v5 = l_GuiService_0:IsTenFootInterface();
    v4 = l_UserInputService_0.GamepadEnabled;
    if v0.UseGamepadUI() then
        local v20 = false;
        do
            local l_v20_0 = v20;
            l_GamepadService_0:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() --[[ Line: 134 ]]
                -- upvalues: l_GamepadService_0 (ref), l_v20_0 (ref)
                local l_GamepadCursorEnabled_0 = l_GamepadService_0.GamepadCursorEnabled;
                if l_GamepadCursorEnabled_0 == l_v20_0 then
                    return;
                else
                    l_v20_0 = l_GamepadCursorEnabled_0;
                    local l_ContextActionService_0 = game:GetService("ContextActionService");
                    if l_GamepadCursorEnabled_0 then
                        l_ContextActionService_0:BindAction("CloseGamepadCursorOnB", function(_, v25, _) --[[ Line: 143 ]]
                            -- upvalues: l_GamepadService_0 (ref)
                            if v25 ~= Enum.UserInputState.Begin then
                                return Enum.ContextActionResult.Pass;
                            elseif not l_GamepadService_0.GamepadCursorEnabled then
                                return Enum.ContextActionResult.Pass;
                            else
                                l_GamepadService_0:DisableGamepadCursor();
                                print("pressed B to disable gamepad cursor");
                                return;
                            end;
                        end, false, Enum.KeyCode.ButtonB);
                        return;
                    else
                        l_ContextActionService_0:UnbindAction("CloseGamepadCursorOnB");
                        return;
                    end;
                end;
            end);
        end;
    end;
end;
v0.UseGamepadUI = function() --[[ Line: 174 ]] --[[ Name: UseGamepadUI ]]
    -- upvalues: l_GuiService_0 (copy), l_UserInputService_0 (copy)
    if require(game.ReplicatedStorage.TestingConsts).GAMEPAD then
        return true;
    elseif l_GuiService_0:IsTenFootInterface() then
        return true;
    else
        return l_UserInputService_0.GamepadEnabled and not l_UserInputService_0.MouseEnabled;
    end;
end;
v0.IsXbox = function() --[[ Line: 190 ]] --[[ Name: IsXbox ]]
    -- upvalues: v0 (copy), l_UserInputService_0 (copy)
    if not v0.UseGamepadUI() then
        return false;
    else
        return l_UserInputService_0:GetStringForKeyCode(Enum.KeyCode.ButtonY) == "ButtonY";
    end;
end;
v0.EnableCursor = function(v27) --[[ Line: 199 ]] --[[ Name: EnableCursor ]]
    -- upvalues: l_GamepadService_0 (copy)
    l_GamepadService_0:EnableGamepadCursor(v27);
end;
v0.DisableCursor = function() --[[ Line: 204 ]] --[[ Name: DisableCursor ]]
    -- upvalues: l_GamepadService_0 (copy)
    l_GamepadService_0:DisableGamepadCursor();
end;
v0.CursorEnabled = function() --[[ Line: 208 ]] --[[ Name: CursorEnabled ]]
    -- upvalues: l_GamepadService_0 (copy)
    return l_GamepadService_0.GamepadCursorEnabled;
end;
local v28 = false;
local v29 = false;
local v30 = {};
local v31 = {};
local v32 = nil;
local v33 = nil;
v0.YMenuSelectOn = function() --[[ Line: 238 ]] --[[ Name: YMenuSelectOn ]]
    -- upvalues: v29 (ref), v30 (ref), v33 (ref)
    if v29 then
        return;
    else
        v29 = true;
        game.GamepadService:DisableGamepadCursor();
        local l_GuiService_1 = game:GetService("GuiService");
        l_GuiService_1.GuiNavigationEnabled = true;
        l_GuiService_1:AddSelectionTuple("yMenuSelect", unpack(v30));
        if v33 then
            l_GuiService_1.SelectedObject = v33;
        end;
        return;
    end;
end;
v0.YMenuSelectOff = function() --[[ Line: 272 ]] --[[ Name: YMenuSelectOff ]]
    -- upvalues: v29 (ref), l_GuiService_0 (copy)
    if not v29 then
        return;
    else
        v29 = false;
        l_GuiService_0:RemoveSelectionGroup("yMenuSelect");
        l_GuiService_0.GuiNavigationEnabled = false;
        l_GuiService_0.SelectedObject = nil;
        return;
    end;
end;
v0._EnableYMenuSelect = function() --[[ Line: 284 ]] --[[ Name: _EnableYMenuSelect ]]
    -- upvalues: v28 (ref), v29 (ref), v0 (copy)
    if v28 then
        return;
    else
        v28 = true;
        game:GetService("ContextActionService"):BindAction("yMenuSelectToggle", function(_, v36, _) --[[ Line: 291 ]]
            -- upvalues: v29 (ref), v0 (ref)
            if v36 ~= Enum.UserInputState.Begin then
                return;
            elseif v29 then
                v0.YMenuSelectOff();
                return;
            else
                v0.YMenuSelectOn();
                return;
            end;
        end, false, Enum.KeyCode.ButtonY);
        return;
    end;
end;
v0._DisableYMenuSelect = function() --[[ Line: 305 ]] --[[ Name: _DisableYMenuSelect ]]
    -- upvalues: v28 (ref), v0 (copy)
    if not v28 then
        return;
    else
        v28 = false;
        v0.YMenuSelectOff();
        game:GetService("ContextActionService"):UnbindAction("yMenuSelectToggle");
        return;
    end;
end;
v0.AddYMenuSelectable = function(v38, v39) --[[ Line: 321 ]] --[[ Name: AddYMenuSelectable ]]
    -- upvalues: v31 (copy), v30 (ref), v33 (ref), v0 (copy)
    if v31[v38] then
        return;
    else
        v31[v38] = true;
        table.insert(v30, v38);
        v38.Selectable = true;
        v38.SelectionGained:Connect(function() --[[ Line: 333 ]]
            -- upvalues: v33 (ref), v38 (copy)
            v33 = v38;
        end);
        v38:GetPropertyChangedSignal("Parent"):Connect(function() --[[ Line: 339 ]]
            -- upvalues: v38 (copy), v0 (ref)
            if v38.Parent == nil then
                v0.RemoveYMenuSelectable(v38);
            end;
        end);
        if v39 or #v30 == 1 then
            v33 = v38;
        end;
        return;
    end;
end;
v0.RemoveYMenuSelectable = function(v40) --[[ Line: 352 ]] --[[ Name: RemoveYMenuSelectable ]]
    -- upvalues: v31 (copy), v30 (ref), v33 (ref), v29 (ref), v0 (copy)
    if not v31[v40] then
        return;
    else
        v31[v40] = nil;
        local v41 = {};
        for _, v43 in ipairs(v30) do
            if v43 ~= v40 then
                table.insert(v41, v43);
            end;
        end;
        v30 = v41;
        if v33 == v40 then
            v33 = if #v30 > 0 then v30[1] else nil;
        end;
        if v29 then
            v0.YMenuSelectOff();
            v0.YMenuSelectOn();
        end;
        return;
    end;
end;
v0.InitYMenuSelect = function() --[[ Line: 380 ]] --[[ Name: InitYMenuSelect ]]
    -- upvalues: v32 (ref), v0 (copy)
    v32 = require(game.ReplicatedStorage.Utils.RefCounter).new(1, v0._DisableYMenuSelect, v0._EnableYMenuSelect);
    v0._EnableYMenuSelect();
    local l_GamepadService_1 = game.GamepadService;
    l_GamepadService_1:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() --[[ Line: 396 ]]
        -- upvalues: l_GamepadService_1 (copy), v0 (ref)
        if l_GamepadService_1.GamepadCursorEnabled then
            v0.YMenuSelectOff();
        end;
    end);
end;
v0.DisableYMenuSelect = function() --[[ Line: 420 ]] --[[ Name: DisableYMenuSelect ]]
    -- upvalues: v32 (ref)
    v32:Inc(1);
end;
v0.EnableYMenuSelect = function() --[[ Line: 426 ]] --[[ Name: EnableYMenuSelect ]]
    -- upvalues: v32 (ref)
    v32:Inc(-1);
end;
return v0;