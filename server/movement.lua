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

local function applyWalkingStyle(player, skin)
    if not isElement(player) or getElementType(player) ~= "player" then
        return false
    end

    local style = NOTOCJ_ResolveWalkingStyle(skin or getElementModel(player))
    if getPedWalkingStyle(player) == style then
        return false
    end

    return setPedWalkingStyle(player, style)
end

local function applyCurrentWalkingStyle(player)
    if not isElement(player) or getElementType(player) ~= "player" then
        return false
    end
    return applyWalkingStyle(player, getElementModel(player))
end

addEventHandler("onElementModelChange", root, function(oldModel, newModel)
    if getElementType(source) == "player" then
        applyWalkingStyle(source, newModel)
    end
end)

addEventHandler("onPlayerSpawn", root, function()
    applyCurrentWalkingStyle(source)
end)

addEventHandler("onPlayerJoin", root, function()
    applyCurrentWalkingStyle(source)
end)

addEventHandler("onResourceStart", resourceRoot, function()
    for _, player in ipairs(getElementsByType("player")) do
        applyCurrentWalkingStyle(player)
    end
end)
