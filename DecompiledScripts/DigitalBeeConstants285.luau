local v0 = {
    DRIVE_STAT_PATH = {
        "MiscInfo", 
        "DBDrives"
    }, 
    MAX_DRIVES_PER_TYPE = 500
};
v0.MAX_DRIVE_ENHANCEMENTS = v0.MAX_DRIVES_PER_TYPE * 4;
v0.DRIVE_COUNT_INDICES = {
    RedDrive = 1, 
    WhiteDrive = 2, 
    BlueDrive = 3, 
    GlitchedDrive = 4
};
v0.DRIVE_TO_BEE_STAT_NAME = {
    RedDrive = "Attack", 
    WhiteDrive = "Gather Amount", 
    BlueDrive = "Convert Amount", 
    GlitchedDrive = "Ability Rate"
};
v0.MAX_DRIVE_ENHANCEMENTS = 500;
v0.STAT_BONUS_VALUE_PER_DRIVE = {
    RedDrive = 0.03, 
    WhiteDrive = 0.25, 
    BlueDrive = 2, 
    GlitchedDrive = 5.0E-4
};
v0.GetDriveEnhancementCount = function(v1, v2) --[[ Line: 31 ]] --[[ Name: GetDriveEnhancementCount ]]
    -- upvalues: v0 (copy)
    if not v1.MiscInfo.DBDrives then
        return 0;
    else
        return (math.min(v1.MiscInfo.DBDrives.Counts[v0.DRIVE_COUNT_INDICES[v2]], v0.MAX_DRIVES_PER_TYPE));
    end;
end;
v0.DigitalBeeIsMaxed = function(v3) --[[ Line: 40 ]] --[[ Name: DigitalBeeIsMaxed ]]
    -- upvalues: v0 (copy)
    local l_GetDriveEnhancementCount_0 = v0.GetDriveEnhancementCount;
    return l_GetDriveEnhancementCount_0(v3, "GlitchedDrive") + l_GetDriveEnhancementCount_0(v3, "RedDrive") + l_GetDriveEnhancementCount_0(v3, "BlueDrive") + l_GetDriveEnhancementCount_0(v3, "WhiteDrive") >= v0.MAX_DRIVE_ENHANCEMENTS;
end;
return v0;