local v0 = {
    Aries = {
        Start = {
            3, 
            21
        }, 
        End = {
            4, 
            19
        }
    }, 
    Taurus = {
        Start = {
            4, 
            20
        }, 
        End = {
            5, 
            20
        }
    }, 
    Gemini = {
        Start = {
            5, 
            21
        }, 
        End = {
            6, 
            20
        }
    }, 
    Cancer = {
        Start = {
            6, 
            21
        }, 
        End = {
            7, 
            22
        }
    }, 
    Leo = {
        Start = {
            7, 
            23
        }, 
        End = {
            8, 
            22
        }
    }, 
    Virgo = {
        Start = {
            8, 
            23
        }, 
        End = {
            9, 
            22
        }
    }, 
    Libra = {
        Start = {
            9, 
            23
        }, 
        End = {
            10, 
            22
        }
    }, 
    Scorpio = {
        Start = {
            10, 
            23
        }, 
        End = {
            11, 
            21
        }
    }, 
    Sagittarius = {
        Start = {
            11, 
            22
        }, 
        End = {
            12, 
            21
        }
    }, 
    Capricorn = {
        Start = {
            12, 
            22
        }, 
        End = {
            1, 
            19
        }
    }, 
    Aquarius = {
        Start = {
            1, 
            20
        }, 
        End = {
            2, 
            18
        }
    }, 
    Pisces = {
        Start = {
            2, 
            19
        }, 
        End = {
            3, 
            20
        }
    }
};
local v1 = nil;
local v2 = nil;
local v3 = nil;
return function() --[[ Line: 73 ]] --[[ Name: getStarSign ]]
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v0 (copy)
    local v4 = tonumber(os.date("%m"));
    local v5 = tonumber(os.date("%d"));
    if v1 == v4 and v2 == v5 then
        return v3;
    else
        local function _(v6, v7) --[[ Line: 80 ]] --[[ Name: checkSign ]]
            -- upvalues: v4 (copy), v5 (copy)
            if v6 == "Capricorn" then
                return false;
            elseif v4 < v7.Start[1] then
                return false;
            elseif v4 > v7.End[1] then
                return false;
            elseif v4 == v7.Start[1] then
                return v5 >= v7.Start[2];
            else
                return v5 <= v7.End[2];
            end;
        end;
        local v9 = nil;
        for v10, v11 in pairs(v0) do
            if v10 ~= "Capricorn" and not (v4 < v11.Start[1]) and not (v11.End[1] < v4) and if v4 == v11.Start[1] then v11.Start[2] <= v5 else v5 <= v11.End[2] then
                v9 = v10;
                break;
            end;
        end;
        if not v9 then
            v9 = "Capricorn";
        end;
        v1 = v4;
        v2 = v5;
        v3 = v9;
        return v9;
    end;
end;