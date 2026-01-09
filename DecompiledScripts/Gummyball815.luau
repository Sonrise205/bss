local _ = {};
return function(v1) --[[ Line: 3 ]] --[[ Name: run ]]
    local v2 = require(game.ReplicatedStorage.AbilityUtils.GummyballModel);
    if v1.Combo then
        v2.UpdateCombo(v1.ID, v1.Combo);
        return;
    else
        v2.new({
            ID = v1.ID, 
            OwnerID = v1.OwnerID, 
            Pos = v1.Pos, 
            Dir = v1.Dir, 
            Stacks = v1.Stacks, 
            Rect = v1.Rect
        }):Animate();
        return;
    end;
end;