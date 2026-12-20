-- =============================================================================
-- Caelestia User Variables Override (~/.config/caelestia/hypr-vars.lua)
-- =============================================================================
-- Any setting placed in this table overrides the defaults in ~/.config/hypr/variables.lua.
-- After modifying this file, reload Hyprland with: hyprctl reload
-- =============================================================================

return {
    -------------------------------------------------------------------------
    -- Default Applications
    -------------------------------------------------------------------------
    editor                     = "code",          -- Uses official VS Code (/usr/bin/code)
    -- terminal                = "foot",
    -- browser                 = "firefox",
    -- fileExplorer            = "thunar",
    -- audioSettings           = "pwvucontrol",

    -------------------------------------------------------------------------
    -- Window Styling & Borders
    -------------------------------------------------------------------------
    -- windowOpacity           = 0.95,
    -- windowRounding          = 15,
    -- windowBorderSize        = 1,
    -- windowGapsIn            = 5,
    -- windowGapsOut           = 10,
    -- workspaceGaps           = 20,

    -------------------------------------------------------------------------
    -- Blur & Shadows
    -------------------------------------------------------------------------
    -- blurEnabled             = true,
    -- blurSize                = 8,
    -- blurPasses              = 2,
    -- shadowEnabled           = true,
    -- shadowRange             = 15,

    -------------------------------------------------------------------------
    -- Touchpad & Gestures
    -------------------------------------------------------------------------
    -- touchpadDisableTyping   = true,
    -- touchpadScrollFactor    = 0.3,
    -- gestureFingers          = 3,
    -- workspaceSwipeFingers   = 4,

    -------------------------------------------------------------------------
    -- Keybinds Overrides
    -------------------------------------------------------------------------
    -- kbEditor                = "SUPER + C",     -- Launch default editor
    -- kbTerminal              = "SUPER + T",     -- Launch terminal
    -- kbBrowser               = "SUPER + W",     -- Launch browser
    -- kbFileExplorer          = "SUPER + E",     -- Launch file explorer
}
