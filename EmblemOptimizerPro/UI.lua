--========================================================--
-- EmblemOptimizerPro - User Interface
--========================================================--

-- Crear tabla global del UI
EOP_UI = EOP_UI or {}
local UI = EOP_UI

UI.frame = nil

--========================================================--
-- Crear ventana principal
--========================================================--
function UI.CreateMainWindow()
    if UI.frame then return end

    local f = CreateFrame("Frame", "EOP_MainWindow", UIParent)

    f:SetSize(260, 180)
    f:SetFrameStrata("MEDIUM")

    f:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 14,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })

    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    f.title:SetPoint("TOP", 0, -10)
    f.title:SetText("Emblem Optimizer")

    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        EOP_SaveWindowPosition(self)
    end)

    EOP_RestoreWindowPosition(f)

    f.emblemsText = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.emblemsText:SetPoint("TOPLEFT", 20, -50)
    f.emblemsText:SetText("Emblemas: 0")

    f.refreshBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.refreshBtn:SetSize(80, 24)
    f.refreshBtn:SetPoint("TOPRIGHT", -20, -45)
    f.refreshBtn:SetText("Actualizar")
    f.refreshBtn:SetScript("OnClick", function() EOP_UpdateEmblems() end)

    f.convertBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.convertBtn:SetSize(140, 24)
    f.convertBtn:SetPoint("BOTTOM", 0, 20)
    f.convertBtn:SetText("Convertir Máximo")
    f.convertBtn:SetScript("OnClick", function() EOP_ConvertMax() end)

    UI.frame = f
end

--========================================================--
-- Cambiar texto
--========================================================--
function UI.SetEmblemText(amount)
    if UI.frame then
        UI.frame.emblemsText:SetText("Emblemas: " .. tostring(amount))
    end
end
