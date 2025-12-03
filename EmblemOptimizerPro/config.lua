--========================================================--
-- EmblemOptimizerPro - Config
--========================================================--

-- Tabla global de configuración (SavedVariables declarada en el .toc)
EmblemOptimizerDB = EmblemOptimizerDB or {}

-- Valores por defecto
local defaults = {
    window = {
        point = "CENTER",
        relativePoint = "CENTER",
        x = 0,
        y = 0,
    },
    options = {
        showMinimapButton = true,
    }
}

--========================================================--
-- Función: Inicializa la configuración con defaults
--========================================================--
function EOP_LoadConfig()
    -- Si no existe la tabla, créala con defaults
    if not EmblemOptimizerDB.window then
        EmblemOptimizerDB.window = defaults.window
    end

    if not EmblemOptimizerDB.options then
        EmblemOptimizerDB.options = defaults.options
    end
end

--========================================================--
-- Función: Guardar posición de la ventana
--========================================================--
function EOP_SaveWindowPosition(frame)
    local point, _, relativePoint, x, y = frame:GetPoint()

    EmblemOptimizerDB.window.point = point
    EmblemOptimizerDB.window.relativePoint = relativePoint
    EmblemOptimizerDB.window.x = x
    EmblemOptimizerDB.window.y = y
end

--========================================================--
-- Función: Restaurar posición de la ventana
--========================================================--
function EOP_RestoreWindowPosition(frame)
    local w = EmblemOptimizerDB.window
    frame:ClearAllPoints()
    frame:SetPoint(w.point, UIParent, w.relativePoint, w.x, w.y)
end
