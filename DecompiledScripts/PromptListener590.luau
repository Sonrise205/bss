local v0 = {};
require(game.ReplicatedStorage.Events).ClientListen("YesNoPromptPopUp", function(v1) --[[ Line: 6 ]]
    return (require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v1, true));
end);
return v0;