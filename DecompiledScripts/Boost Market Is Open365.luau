return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return "";
    end, 
    Check = function(_, _) --[[ Line: 12 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.Gui.BoostMarketGui).IsOpen();
    end
};