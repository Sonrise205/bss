return {
    Run = function() --[[ Line: 4 ]] --[[ Name: Run ]]
        local v0 = require(game.ServerStorage.DataStore);
        local _ = v0.GetDataStore("TestStore827984");
        local v2 = require(script.TestSavableClass);
        local v3 = {
            Pets = {
                v2.new("Sam", 12), 
                v2.new("Panda", 10)
            }
        };
        v3.Pets[2]:SetAge(11);
        local l_HttpService_0 = game:GetService("HttpService");
        local v5 = l_HttpService_0:JSONEncode(v3);
        print("str before: \n" .. v5);
        local v6, v7 = v0.WaitUntilSave("TestStore827984", 12345, v3);
        if not v6 then
            error("could not save: " .. v7);
        end;
        wait(2);
        local v8, v9 = v0.Load("TestStore827984", 12345);
        if not v8 then
            error("could not load");
        end;
        local v10 = l_HttpService_0:JSONEncode(v9);
        print("str afterr: \n" .. v10);
        v9.Pets[1] = v2.new(nil, nil, v9.Pets[1]);
        v9.Pets[2] = v2.new(nil, nil, v9.Pets[2]);
        v9.Pets[1]:SetAge(1);
        local v11 = l_HttpService_0:JSONEncode(v9);
        print("str after2: \n" .. v11);
    end
};