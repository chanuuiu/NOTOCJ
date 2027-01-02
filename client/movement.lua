-- ==================================================
--    NOTOCJ | MTAX:SA
-- ==================================================
--    Author      : @chanuuiu
--    Copyright   : (c) 2027 @chanuuiu
--    License     : MIT
-- ==================================================
--    Resource    : notocj
--    Description : A pedestrian movement system that brings natural, varied walking animations to vanilla San Andreas pedestrians.
--    Version     : 1.0.0
-- ==================================================

local function applyLocalWalkingStyle()
    local player = localPlayer
    if not isElement(player) then
        return
    end

    local style = NOTOCJ_ResolveWalkingStyle(getElementModel(player))
    setPedWalkingStyle(player, style)
end

addEventHandler("onClientResourceStart", resourceRoot, function()
    applyLocalWalkingStyle()
end)

addEventHandler("onClientPlayerJoin", root, function()
    if source == localPlayer then
        applyLocalWalkingStyle()
    end
end)

addEventHandler("onClientPlayerSpawn", root, function()
    if source == localPlayer then
        applyLocalWalkingStyle()
    end
end)

addEventHandler("onClientElementModelChange", root, function(oldModel, newModel)
    if source == localPlayer then
        applyLocalWalkingStyle()
    end
end)
