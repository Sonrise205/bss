local v14 = {
    RotatePoint = function(v0, v1, v2, v3, v4) --[[ Line: 8 ]] --[[ Name: RotatePoint ]]
        local v5 = math.cos(v4);
        local v6 = math.sin(v4);
        local v7 = v2 - v0;
        local v8 = v3 - v1;
        return v0 + v5 * v7 - v6 * v8, v1 + v6 * v7 + v5 * v8;
    end, 
    RotateVector = function(v9, v10, v11) --[[ Line: 26 ]] --[[ Name: RotateVector ]]
        local v12 = math.cos(v11);
        local v13 = math.sin(v11);
        return v12 * v9 - v13 * v10, v13 * v9 + v12 * v10;
    end
};
v14.RotateVector2 = function(v15, v16) --[[ Line: 36 ]] --[[ Name: RotateVector2 ]]
    -- upvalues: v14 (copy)
    local v17, v18 = v14.RotateVector(v15.X, v15.Y, v16);
    return Vector2.new(v17, v18);
end;
v14.RandomVector = function(v19, v20, v21) --[[ Line: 44 ]] --[[ Name: RandomVector ]]
    -- upvalues: v14 (copy)
    if not v21 then
        v21 = math.random;
    end;
    if not v19 then
        v19 = 360;
    end;
    local v22 = nil;
    local v23 = nil;
    if v20 then
        v22 = v20.X;
        v23 = v20.Y;
    else
        v22 = 1;
        v23 = 0;
    end;
    local v24 = v21() * (v19 or 360);
    local v25 = math.rad(-0.5 * v19 + v24);
    local v26, v27 = v14.RotatePoint(0, 0, 1, 0, v25);
    return Vector2.new(v26, v27);
end;
v14.LineSegmentIntersection = function(v28, v29, v30, v31) --[[ Line: 74 ]] --[[ Name: LineSegmentIntersection ]]
    local v32 = v29.Y - v28.Y;
    local v33 = v28.X - v29.X;
    local v34 = v31.Y - v30.Y;
    local v35 = v30.X - v31.X;
    local v36 = v32 * v35 - v34 * v33;
    if v36 == 0 then
        return nil;
    else
        local v37 = v34 * v30.X + v35 * v30.Y;
        local v38 = v32 * v28.X + v33 * v28.Y;
        local v39 = 1 / v36;
        return Vector2.new((v35 * v38 - v33 * v37) * v39, (v32 * v37 - v34 * v38) * v39);
    end;
end;
v14.LineSecRectIntersectionOld = function(v40, v41, v42, v43, v44, v45) --[[ Line: 104 ]] --[[ Name: LineSecRectIntersectionOld ]]
    -- upvalues: v14 (copy)
    local v46 = nil;
    if v41.X < v42 then
        if v43 < v41.Y and v41.Y < v45 then
            return v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v43), Vector2.new(v42, v45));
        elseif v41.Y < v43 then
            v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v43), Vector2.new(v44, v43));
            if v46 == nil then
                v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v43), Vector2.new(v42, v45));
            end;
            return v46;
        else
            v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v45), Vector2.new(v44, v45));
            if v46 == nil then
                v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v43), Vector2.new(v42, v45));
            end;
            return v46;
        end;
    elseif v44 < v41.X then
        if v43 < v41.Y and v41.Y < v45 then
            return v14.LineSegmentIntersection(v40, v41, Vector2.new(v44, v43), Vector2.new(v44, v45));
        elseif v41.Y < v43 then
            v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v43), Vector2.new(v44, v43));
            if v46 == nil then
                v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v44, v43), Vector2.new(v44, v45));
            end;
            return v46;
        else
            v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v45), Vector2.new(v44, v45));
            if v46 == nil then
                v46 = v14.LineSegmentIntersection(v40, v41, Vector2.new(v44, v43), Vector2.new(v44, v45));
            end;
            return v46;
        end;
    elseif v41.Y < v43 then
        return v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v43), Vector2.new(v44, v43));
    elseif v45 < v41.Y then
        return v14.LineSegmentIntersection(v40, v41, Vector2.new(v42, v45), Vector2.new(v44, v45));
    else
        return v46;
    end;
end;
segmentVsSegment = function(v47, v48, v49, v50, v51, v52, v53, v54) --[[ Line: 178 ]] --[[ Name: segmentVsSegment ]]
    local v55 = v49 - v47;
    local v56 = v50 - v48;
    local v57 = v53 - v51;
    local v58 = v54 - v52;
    local v59 = v47 - v51;
    local v60 = v48 - v52;
    local v61 = v55 * v58 - v56 * v57;
    if v61 == 0 then
        return false;
    else
        local v62 = (v57 * v60 - v58 * v59) / v61;
        if v62 < 0 or v62 > 1 then
            return false;
        else
            local v63 = (v55 * v60 - v56 * v59) / v61;
            if v63 < 0 or v63 > 1 then
                return false;
            else
                return true, v47 + v62 * v55, v48 + v62 * v56;
            end;
        end;
    end;
end;
v14.LineSegmentsIntersect = function(v64, v65, v66, v67) --[[ Line: 198 ]] --[[ Name: LineSegmentsIntersect ]]
    local l_X_0 = v64.X;
    local l_Y_0 = v64.Y;
    local l_X_1 = v65.X;
    local l_Y_1 = v65.Y;
    local l_X_2 = v66.X;
    local l_Y_2 = v66.Y;
    local l_X_3 = v67.X;
    local l_Y_3 = v67.Y;
    local v76 = l_X_1 - l_X_0;
    local v77 = l_Y_1 - l_Y_0;
    local v78 = l_X_3 - l_X_2;
    local v79 = l_Y_3 - l_Y_2;
    local v80 = l_X_0 - l_X_2;
    local v81 = l_Y_0 - l_Y_2;
    local v82 = v76 * v79 - v77 * v78;
    if v82 == 0 then
        return false;
    else
        local v83 = (v78 * v81 - v79 * v80) / v82;
        if v83 < 0 or v83 > 1 then
            return false;
        else
            local v84 = (v76 * v81 - v77 * v80) / v82;
            if v84 < 0 or v84 > 1 then
                return false;
            else
                return true;
            end;
        end;
    end;
end;
v14.LineSecRectIntersection = function(v85, v86, v87, v88, v89, v90) --[[ Line: 232 ]] --[[ Name: LineSecRectIntersection ]]
    local v91 = {
        {
            Vector2.new(v87, v88), 
            Vector2.new(v89, v88)
        }, 
        {
            Vector2.new(v87, v88), 
            Vector2.new(v87, v90)
        }, 
        {
            Vector2.new(v87, v90), 
            Vector2.new(v89, v90)
        }, 
        {
            Vector2.new(v89, v88), 
            Vector2.new(v89, v90)
        }
    };
    local v92 = nil;
    local v93 = nil;
    local v94 = 1e999;
    for _, v96 in ipairs(v91) do
        local v97, v98, v99 = segmentVsSegment(v85.X, v85.Y, v86.X, v86.Y, v96[1].X, v96[1].Y, v96[2].X, v96[2].Y);
        if v97 then
            local v100 = Vector2.new(v98, v99);
            local v101 = v100 - v85;
            local v102 = v101:Dot(v101);
            if v102 < v94 then
                v94 = v102;
                v93 = v101;
                v92 = v100;
            end;
        end;
    end;
    return v92, v93, v94;
end;
v14.ClosestPointOnLineSegment = function(v103, v104, v105, v106, v107, v108) --[[ Line: 259 ]] --[[ Name: ClosestPointOnLineSegment ]]
    local v109 = v107 - v105;
    local v110 = v108 - v106;
    local v111 = math.sqrt(v109 * v109 + v110 * v110);
    v109 = v109 / v111;
    v110 = v110 / v111;
    local v112 = math.min(v111, (math.max(0, v109 * (v103 - v105) + v110 * (v104 - v106))));
    return v105 + v112 * v109, v106 + v112 * v110;
end;
return v14;