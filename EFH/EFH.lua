-- Namespace shared across all addon files loaded by the .toc
local addonName, ns = ...

-- SavedVariables table (persisted between sessions)
EFHDB = EFHDB or {}

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        -- First-run defaults
        if not EFHDB.initialized then
            EFHDB.initialized = true
        end

        ns:OnLogin()
        print("|cff00ccff[EFH]|r Loaded v0.1.0")
    end
end)

SLASH_EFH1 = "/efh"
SlashCmdList["EFH"] = function(msg)
    msg = strtrim(msg):lower()

    if msg == "" then
        print("|cff00ccff[EFH]|r Use /efh help for commands.")
    elseif msg == "help" then
        print("|cff00ccff[EFH]|r Commands:")
        print("  /efh help  – show this list")
    else
        print("|cff00ccff[EFH]|r Unknown command: " .. msg)
    end
end
