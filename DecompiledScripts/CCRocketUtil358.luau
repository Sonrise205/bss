return {
    GetDelayTime = function() --[[ Line: 3 ]] --[[ Name: GetDelayTime ]]
        return 0.1;
    end, 
    GetLaunchTime = function(v0) --[[ Line: 8 ]] --[[ Name: GetLaunchTime ]]
        return math.pow(v0, 0.7) / 15 + 0.2;
    end
};