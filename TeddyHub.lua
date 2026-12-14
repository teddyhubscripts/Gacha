--// =========================================
--//          T E D D Y H U B
--//     BEAUTIFIED SCRIPT LOADER
--// =========================================

local TeddyHub = {}

--// Internal Configuration
local Configuration = {
    Repository = "teddyhubscripts",
    Project = "BypassGacha",
    Branch = "main",
    File = "TeddyHub.lua",
    Host = "https://raw.githubusercontent.com/"
}

--// Build Source
local function GetSource()
    return Configuration.Host
        .. Configuration.Repository .. "/"
        .. Configuration.Project .. "/"
        .. Configuration.Branch .. "/"
        .. Configuration.File
end

--// Execution Handler
function TeddyHub:Execute()
    local Success = pcall(function()
        local Source = game:HttpGet(GetSource())
        local Compiled = loadstring(Source)

        assert(Compiled)
        Compiled()
    end)

    return Success
end

--// Initialize
TeddyHub:Execute()

--// =========================================
--//              END TEDDY HUB
--// =========================================
