local v0 = {
    Array = {
        "Sunflower Field", 
        "Dandelion Field", 
        "Mushroom Field", 
        "Blue Flower Field", 
        "Clover Field", 
        "Strawberry Field", 
        "Spider Field", 
        "Bamboo Field", 
        "Pineapple Patch", 
        "Stump Field", 
        "Cactus Field", 
        "Pumpkin Patch", 
        "Pine Tree Forest", 
        "Rose Field", 
        "Mountain Top Field", 
        "Ant Field", 
        "Pepper Patch", 
        "Coconut Field", 
        "Hub Field"
    }
};
v0.List = v0.Array;
v0.Map = {};
for _, v2 in ipairs(v0.Array) do
    v0.Map[v2] = true;
end;
return v0;