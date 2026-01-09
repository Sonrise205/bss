return function() --[[ Line: 3 ]] --[[ Name: run ]]
    spawn(function() --[[ Line: 16 ]]
        script.SoundOpen:Play();
        wait(1);
        script.SoundMoney:Play();
    end);
end;