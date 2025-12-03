--========================================================--
-- EmblemOptimizerPro - Main Logic
--========================================================--

-- Dependencias globales del UI y Config
local UI = EOP_UI

--========================================================--
-- IDs de moneda en WotLK 3.3.5a
-- (Para emblemas de triufo, heroísmo, escarcha, etc.)
--========================================================--
local EMBLEM_ID = 47241 -- Emblem of Triumph (por defecto)
-- Si quieres otro tipo de emblema, cambia esto más adelante.

--========================================================--
-- Obtener cantidad de emblemas del jugador
--========================================================--
function EOP_GetEmblemCount()
    local count = GetItemCount(EMBLEM_ID)
    return count or 0
end

--========================================================--
-- Actualizar texto en UI
--========================================================--
function EOP_UpdateEmblems()
    local amount = EOP_GetEmblemCount()
    UI.SetEmblemText(amount)
end

--========================================================--
-- Convertir máximo
-- (aquí defines lo que significa "convertir") 
--========================================================--
function EOP_ConvertMax()
    local amount = EOP_GetEmblemCount()

    if amount == 0 then
        print("|cffff5555[EOP]|r No tienes emblemas para convertir.")
        return
    end

    -- Acción simulada (aquí meteremos la conversión real si lo quieres)
    print("|cff55ff55[EOP]|r Convertirías un total de: " .. amount .. " emblemas.")

    -- Aquí iría la función real si la conversion es vía NPC/Gossip/Eventos/etc.
end

--========================================================--
-- Mostrar ventana
--========================================================--
function EOP_Show()
    if not UI.frame then
        UI.CreateMainWindow()
    end
    UI.frame:Show()
    EOP_UpdateEmblems()
end

--========================================================--
-- Slash command
--========================================================--
SLASH_EOP1 = "/eop"
SlashCmdList["EOP"] = function(msg)
    if msg == "show" or msg == "" then
        EOP_Show()
    elseif msg == "hide" then
        if UI.frame then UI.frame:Hide() end
    else
        print("|cffffcc00[EOP]|r Comandos disponibles:")
        print("/eop → Abre la ventana")
        print("/eop hide → Oculta la ventana")
    end
end

--========================================================--
-- Evento: ADDON_LOADED
--========================================================--
local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")

frame:SetScript("OnEvent", function(self, event, addon)
    if addon == "EmblemOptimizerPro" then
        EOP_LoadConfig()
        EOP_Show()

        print("|cff88ff88[EOP]|r Add-on cargado. Usa /eop para abrir la ventana.")
    end
end)
