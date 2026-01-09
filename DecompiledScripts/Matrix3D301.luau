local v45 = {
    new = function() --[[ Line: 6 ]] --[[ Name: new ]]
        return {
            1, 
            0, 
            0, 
            0, 
            0, 
            1, 
            0, 
            0, 
            0, 
            0, 
            1, 
            0, 
            0, 
            0, 
            0, 
            1
        };
    end, 
    Clone = function(v0) --[[ Line: 17 ]] --[[ Name: Clone ]]
        return {
            v0[1], 
            v0[2], 
            v0[3], 
            v0[4], 
            v0[5], 
            v0[6], 
            v0[7], 
            v0[8], 
            v0[9], 
            v0[10], 
            v0[11], 
            v0[12], 
            v0[13], 
            v0[14], 
            v0[15], 
            v0[16]
        };
    end, 
    SetPosition = function(v1, v2) --[[ Line: 22 ]] --[[ Name: SetPosition ]]
        v1[13] = v2.X;
        v1[14] = v2.Y;
        v1[15] = v2.Z;
    end, 
    GetPosition = function(v3) --[[ Line: 28 ]] --[[ Name: GetPosition ]]
        return (Vector3.new(v3[13], v3[14], v3[15]));
    end, 
    Append = function(v4, v5) --[[ Line: 32 ]] --[[ Name: Append ]]
        local v6 = v4[1];
        local v7 = v4[5];
        local v8 = v4[9];
        local v9 = v4[13];
        local v10 = v4[2];
        local v11 = v4[6];
        local v12 = v4[10];
        local v13 = v4[14];
        local v14 = v4[3];
        local v15 = v4[7];
        local v16 = v4[11];
        local v17 = v4[15];
        local v18 = v4[4];
        local v19 = v4[8];
        local v20 = v4[12];
        local v21 = v4[16];
        local v22 = v5[1];
        local v23 = v5[5];
        local v24 = v5[9];
        local v25 = v5[13];
        local v26 = v5[2];
        local v27 = v5[6];
        local v28 = v5[10];
        local v29 = v5[14];
        local v30 = v5[3];
        local v31 = v5[7];
        local v32 = v5[11];
        local v33 = v5[15];
        local v34 = v5[4];
        local v35 = v5[8];
        local v36 = v5[12];
        local v37 = v5[16];
        v4[1] = v6 * v22 + v10 * v23 + v14 * v24 + v18 * v25;
        v4[2] = v6 * v26 + v10 * v27 + v14 * v28 + v18 * v29;
        v4[3] = v6 * v30 + v10 * v31 + v14 * v32 + v18 * v33;
        v4[4] = v6 * v34 + v10 * v35 + v14 * v36 + v18 * v37;
        v4[5] = v7 * v22 + v11 * v23 + v15 * v24 + v19 * v25;
        v4[6] = v7 * v26 + v11 * v27 + v15 * v28 + v19 * v29;
        v4[7] = v7 * v30 + v11 * v31 + v15 * v32 + v19 * v33;
        v4[8] = v7 * v34 + v11 * v35 + v15 * v36 + v19 * v37;
        v4[9] = v8 * v22 + v12 * v23 + v16 * v24 + v20 * v25;
        v4[10] = v8 * v26 + v12 * v27 + v16 * v28 + v20 * v29;
        v4[11] = v8 * v30 + v12 * v31 + v16 * v32 + v20 * v33;
        v4[12] = v8 * v34 + v12 * v35 + v16 * v36 + v20 * v37;
        v4[13] = v9 * v22 + v13 * v23 + v17 * v24 + v21 * v25;
        v4[14] = v9 * v26 + v13 * v27 + v17 * v28 + v21 * v29;
        v4[15] = v9 * v30 + v13 * v31 + v17 * v32 + v21 * v33;
        v4[16] = v9 * v34 + v13 * v35 + v17 * v36 + v21 * v37;
    end, 
    Identity = function(v38) --[[ Line: 67 ]] --[[ Name: Identity ]]
        v38[1] = 1;
        v38[2] = 0;
        v38[3] = 0;
        v38[4] = 0;
        v38[5] = 0;
        v38[6] = 1;
        v38[7] = 0;
        v38[8] = 0;
        v38[9] = 0;
        v38[10] = 0;
        v38[11] = 1;
        v38[12] = 0;
        v38[13] = 0;
        v38[14] = 0;
        v38[15] = 0;
        v38[16] = 1;
    end, 
    GetDeterminant = function(v39) --[[ Line: 88 ]] --[[ Name: GetDeterminant ]]
        return -1 * ((v39[1] * v39[6] - v39[5] * v39[2]) * (v39[11] * v39[16] - v39[15] * v39[12]) - (v39[1] * v39[10] - v39[9] * v39[2]) * (v39[7] * v39[16] - v39[15] * v39[8]) + (v39[1] * v39[14] - v39[13] * v39[2]) * (v39[7] * v39[12] - v39[11] * v39[8]) + (v39[5] * v39[10] - v39[9] * v39[6]) * (v39[3] * v39[16] - v39[15] * v39[4]) - (v39[5] * v39[14] - v39[13] * v39[6]) * (v39[3] * v39[12] - v39[11] * v39[4]) + (v39[9] * v39[14] - v39[13] * v39[10]) * (v39[3] * v39[8] - v39[7] * v39[4]));
    end, 
    TransformVector = function(v40, v41) --[[ Line: 98 ]] --[[ Name: TransformVector ]]
        local l_x_0 = v41.x;
        local l_y_0 = v41.y;
        local l_z_0 = v41.z;
        return (Vector3.new(l_x_0 * v40[1] + l_y_0 * v40[5] + l_z_0 * v40[9] + v40[13], l_x_0 * v40[2] + l_y_0 * v40[6] + l_z_0 * v40[10] + v40[14], l_x_0 * v40[3] + l_y_0 * v40[7] + l_z_0 * v40[11] + v40[15]));
    end
};
v45.AppendRotation = function(v46, v47, v48, v49) --[[ Line: 112 ]] --[[ Name: AppendRotation ]]
    -- upvalues: v45 (copy)
    local v50 = v45.GetAxisRotation(v48.X, v48.Y, v48.Z, v47);
    if v49 then
        v45.AppendTranslation(v50, v49.X, v49.Y, v49.Z);
    end;
    v45.Append(v46, v50);
end;
v45.AppendScale = function(v51, v52, v53) --[[ Line: 128 ]] --[[ Name: AppendScale ]]
    -- upvalues: v45 (copy)
    v45.Append(v51, {
        v51, 
        0, 
        0, 
        0, 
        0, 
        v52, 
        0, 
        0, 
        0, 
        0, 
        v53, 
        0, 
        0, 
        0, 
        0, 
        1
    });
end;
v45.AppendTranslation = function(v54, v55, v56, v57) --[[ Line: 135 ]] --[[ Name: AppendTranslation ]]
    v54[13] = v54[13] + v55;
    v54[14] = v54[14] + v56;
    v54[15] = v54[15] + v57;
end;
v45.Invert = function(v58) --[[ Line: 144 ]] --[[ Name: Invert ]]
    -- upvalues: v45 (copy)
    local v59 = v45.GetDeterminant(v58);
    local v60 = math.abs(v59) > 1.0E-11;
    if v60 then
        v59 = -1 / v59;
        local v61 = v58[1];
        local v62 = v58[5];
        local v63 = v58[9];
        local v64 = v58[13];
        local v65 = v58[2];
        local v66 = v58[6];
        local v67 = v58[10];
        local v68 = v58[14];
        local v69 = v58[3];
        local v70 = v58[7];
        local v71 = v58[11];
        local v72 = v58[15];
        local v73 = v58[4];
        local v74 = v58[8];
        local v75 = v58[12];
        local v76 = v58[16];
        v58[1] = v59 * (v66 * (v71 * v76 - v72 * v75) - v67 * (v70 * v76 - v72 * v74) + v68 * (v70 * v75 - v71 * v74));
        v58[2] = -v59 * (v65 * (v71 * v76 - v72 * v75) - v67 * (v69 * v76 - v72 * v73) + v68 * (v69 * v75 - v71 * v73));
        v58[3] = v59 * (v65 * (v70 * v76 - v72 * v74) - v66 * (v69 * v76 - v72 * v73) + v68 * (v69 * v74 - v70 * v73));
        v58[4] = -v59 * (v65 * (v70 * v75 - v71 * v74) - v66 * (v69 * v75 - v71 * v73) + v67 * (v69 * v74 - v70 * v73));
        v58[5] = -v59 * (v62 * (v71 * v76 - v72 * v75) - v63 * (v70 * v76 - v72 * v74) + v64 * (v70 * v75 - v71 * v74));
        v58[6] = v59 * (v61 * (v71 * v76 - v72 * v75) - v63 * (v69 * v76 - v72 * v73) + v64 * (v69 * v75 - v71 * v73));
        v58[7] = -v59 * (v61 * (v70 * v76 - v72 * v74) - v62 * (v69 * v76 - v72 * v73) + v64 * (v69 * v74 - v70 * v73));
        v58[8] = v59 * (v61 * (v70 * v75 - v71 * v74) - v62 * (v69 * v75 - v71 * v73) + v63 * (v69 * v74 - v70 * v73));
        v58[9] = v59 * (v62 * (v67 * v76 - v68 * v75) - v63 * (v66 * v76 - v68 * v74) + v64 * (v66 * v75 - v67 * v74));
        v58[10] = -v59 * (v61 * (v67 * v76 - v68 * v75) - v63 * (v65 * v76 - v68 * v73) + v64 * (v65 * v75 - v67 * v73));
        v58[11] = v59 * (v61 * (v66 * v76 - v68 * v74) - v62 * (v65 * v76 - v68 * v73) + v64 * (v65 * v74 - v66 * v73));
        v58[12] = -v59 * (v61 * (v66 * v75 - v67 * v74) - v62 * (v65 * v75 - v67 * v73) + v63 * (v65 * v74 - v66 * v73));
        v58[13] = -v59 * (v62 * (v67 * v72 - v68 * v71) - v63 * (v66 * v72 - v68 * v70) + v64 * (v66 * v71 - v67 * v70));
        v58[14] = v59 * (v61 * (v67 * v72 - v68 * v71) - v63 * (v65 * v72 - v68 * v69) + v64 * (v65 * v71 - v67 * v69));
        v58[15] = -v59 * (v61 * (v66 * v72 - v68 * v70) - v62 * (v65 * v72 - v68 * v69) + v64 * (v65 * v70 - v66 * v69));
        v58[16] = v59 * (v61 * (v66 * v71 - v67 * v70) - v62 * (v65 * v71 - v67 * v69) + v63 * (v65 * v70 - v66 * v69));
    end;
    return v60;
end;
v45.Prepend = function(v77, v78) --[[ Line: 183 ]] --[[ Name: Prepend ]]
    local v79 = v78[1];
    local v80 = v78[5];
    local v81 = v78[9];
    local v82 = v78[13];
    local v83 = v78[2];
    local v84 = v78[6];
    local v85 = v78[10];
    local v86 = v78[14];
    local v87 = v78[3];
    local v88 = v78[7];
    local v89 = v78[11];
    local v90 = v78[15];
    local v91 = v78[4];
    local v92 = v78[8];
    local v93 = v78[12];
    local v94 = v78[16];
    local v95 = v77[1];
    local v96 = v77[5];
    local v97 = v77[9];
    local v98 = v77[13];
    local v99 = v77[2];
    local v100 = v77[6];
    local v101 = v77[10];
    local v102 = v77[14];
    local v103 = v77[3];
    local v104 = v77[7];
    local v105 = v77[11];
    local v106 = v77[15];
    local v107 = v77[4];
    local v108 = v77[8];
    local v109 = v77[12];
    local v110 = v77[16];
    v77[1] = v79 * v95 + v83 * v96 + v87 * v97 + v91 * v98;
    v77[2] = v79 * v99 + v83 * v100 + v87 * v101 + v91 * v102;
    v77[3] = v79 * v103 + v83 * v104 + v87 * v105 + v91 * v106;
    v77[4] = v79 * v107 + v83 * v108 + v87 * v109 + v91 * v110;
    v77[5] = v80 * v95 + v84 * v96 + v88 * v97 + v92 * v98;
    v77[6] = v80 * v99 + v84 * v100 + v88 * v101 + v92 * v102;
    v77[7] = v80 * v103 + v84 * v104 + v88 * v105 + v92 * v106;
    v77[8] = v80 * v107 + v84 * v108 + v88 * v109 + v92 * v110;
    v77[9] = v81 * v95 + v85 * v96 + v89 * v97 + v93 * v98;
    v77[10] = v81 * v99 + v85 * v100 + v89 * v101 + v93 * v102;
    v77[11] = v81 * v103 + v85 * v104 + v89 * v105 + v93 * v106;
    v77[12] = v81 * v107 + v85 * v108 + v89 * v109 + v93 * v110;
    v77[13] = v82 * v95 + v86 * v96 + v90 * v97 + v94 * v98;
    v77[14] = v82 * v99 + v86 * v100 + v90 * v101 + v94 * v102;
    v77[15] = v82 * v103 + v86 * v104 + v90 * v105 + v94 * v106;
    v77[16] = v82 * v107 + v86 * v108 + v90 * v109 + v94 * v110;
end;
v45.PrependRotation = function(v111, v112, v113, v114) --[[ Line: 215 ]] --[[ Name: PrependRotation ]]
    -- upvalues: v45 (copy)
    local v115 = v45.getAxisRotation(v113.X, v113.Y, v113.Z, v112);
    if v114 then
        v45.AppendTranslation(v115, v114.X, v114.Y, v114.Z);
    end;
    v45.Prepend(v111, v115);
end;
v45.PrependScale = function(v116, v117, v118, v119) --[[ Line: 231 ]] --[[ Name: PrependScale ]]
    -- upvalues: v45 (copy)
    v45.Prepend(v116, {
        v117, 
        0, 
        0, 
        0, 
        0, 
        v118, 
        0, 
        0, 
        0, 
        0, 
        v119, 
        0, 
        0, 
        0, 
        0, 
        1
    });
end;
v45.PrependTranslation = function(v120, v121, v122, v123) --[[ Line: 238 ]] --[[ Name: PrependTranslation ]]
    -- upvalues: v45 (copy)
    local v124 = v45.new();
    v45.SetPosition(v124, (Vector3.new(v121, v122, v123)));
    v45.Prepend(v120, v124);
end;
v45.FromCFrame = function(v125) --[[ Line: 248 ]] --[[ Name: FromCFrame ]]
    local l_v125_Components_0, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137 = v125:GetComponents();
    return {
        v129, 
        v130, 
        v131, 
        1, 
        v132, 
        v133, 
        v134, 
        1, 
        v135, 
        v136, 
        v137, 
        1, 
        l_v125_Components_0, 
        v127, 
        v128, 
        1
    };
end;
v45.ToCFrame = function(v138) --[[ Line: 280 ]] --[[ Name: ToCFrame ]]
    return CFrame.new(v138[13], v138[14], v138[15], v138[1], v138[2], v138[3], v138[5], v138[6], v138[7], v138[9], v138[10], v138[11]);
end;
v45.GetAxisRotation = function(v139, v140, v141, v142) --[[ Line: 293 ]] --[[ Name: GetAxisRotation ]]
    -- upvalues: v45 (copy)
    local v143 = v45.new();
    local v144 = {
        x = v139, 
        y = v140, 
        z = v141
    };
    local v145 = -v142 * 0.017453292519943295;
    local v146 = math.cos(v145);
    local v147 = math.sin(v145);
    local v148 = 1 - v146;
    v143[1] = v146 + v144.x * v144.x * v148;
    v143[6] = v146 + v144.y * v144.y * v148;
    v143[11] = v146 + v144.z * v144.z * v148;
    local v149 = v144.x * v144.y * v148;
    local v150 = v144.z * v147;
    v143[5] = v149 + v150;
    v143[2] = v149 - v150;
    v149 = v144.x * v144.z * v148;
    v150 = v144.y * v147;
    v143[9] = v149 - v150;
    v143[3] = v149 + v150;
    v149 = v144.y * v144.z * v148;
    v150 = v144.x * v147;
    v143[10] = v149 + v150;
    v143[7] = v149 - v150;
    return v143;
end;
return v45;