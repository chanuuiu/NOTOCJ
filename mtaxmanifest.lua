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

resource_name    = "notocj"
resource_version = "1.0.0"
resource_author  = "@chanuuiu"

resource_info = {
    description = "A pedestrian movement system that brings natural, varied walking animations to vanilla San Andreas pedestrians.",
    license = "MIT",
    type = "script",
}

server_files = {
    ":mta/server/compat.lua",
    ":mta/server/migration.lua",
    ":mta/server/teams.lua",
    ":mta/server/text.lua",
    ":mta/server/radararea.lua",
    ":mta/server/bans.lua",
    ":mta/server/bind_aliases.lua",
    "server/movement.lua",
}

client_files = {
    ":mta/client/migration.lua",
    ":mta/client/core.lua",
    ":mta/client/widgets.lua",
    ":mta/client/radararea.lua",
    ":mta/client/bind_aliases.lua",
    "client/movement.lua",
}

shared_files = {
    ":mta/shared/migration.lua",
    ":mta/shared/warn.lua",
    ":mta/shared/compat.lua",
    ":mta/shared/aliases.lua",
    ":mta/shared/teams.lua",
    ":mta/shared/radararea.lua",
    ":mta/shared/text.lua",
    "shared/walking_styles.lua",
}
