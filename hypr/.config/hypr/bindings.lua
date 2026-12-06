-- Personal keybinding overrides (ported from pre-Quattro bindings.conf).
-- See current bindings: omarchy menu keybindings --print

-- Unbind Omarchy defaults whose keys are repurposed below.
hl.unbind("SUPER + F")              -- was: Full screen -> File manager
hl.unbind("SUPER + SHIFT + F")      -- was: File manager (Folio) -> Flea, bound by the flea --default block below
hl.unbind("SUPER + G")              -- was: Toggle window grouping -> GitHub
hl.unbind("SUPER + S")              -- was: Toggle scratchpad -> Screenshot (edit)
hl.unbind("SUPER + SHIFT + S")      -- was: Google Maps -> Screenshot (clipboard)
hl.unbind("SUPER + P")              -- was: Pseudo window -> PhpStorm
hl.unbind("SUPER + C")              -- was: Universal copy -> Calendar
hl.unbind("SUPER + X")              -- was: Universal cut -> X
hl.unbind("SUPER + SHIFT + X")      -- was: X -> X Post
hl.unbind("SUPER + SHIFT + B")      -- was: Browser -> Browser (private)
hl.unbind("SUPER + SHIFT + RETURN") -- was: Browser -> app launcher
hl.unbind("SUPER + Q")              -- was: Close window (SUPER + W still closes) -> Previous workspace

-- Applications
o.bind("SUPER + F", "File manager", { launch = "flea --gui" })
o.bind("SUPER + B", "Browser", { omarchy = "browser" })
o.bind("SUPER + SHIFT + B", "Browser (private)", { omarchy = "browser --private" })
o.bind("SUPER + P", "PhpStorm",
    { launch = os.getenv("HOME") .. "/.local/share/JetBrains/Toolbox/apps/phpstorm/bin/phpstorm.sh" })
-- Old SUPER + SHIFT + RETURN binding, replaced by the omacast launcher below:
-- o.bind("SUPER + SHIFT + RETURN", "Omarchy menu", "omarchy-menu toggle")
o.bind("SUPER + SHIFT + RETURN", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })
-- While omacast is open it switches Hyprland to this submap, so Super+J/K reach the launcher.
hl.define_submap("omacast", function()
  hl.bind("SUPER + F24", hl.dsp.no_op()) -- a submap needs one bind to exist
end)
-- Blur behind the launcher under Glassy Windows.
hl.layer_rule({ match = { namespace = "^omacast$" }, blur = true, ignore_alpha = 0.3 })

-- Web apps
o.bind("SUPER + G", "GitHub", { webapp = "https://github.com" })
o.bind("SUPER + C", "Calendar", { webapp = "https://app.hey.com/calendar/weeks/" })
o.bind("SUPER + E", "Email", { webapp = "https://app.hey.com" })
o.bind("SUPER + Y", "YouTube", { webapp = "https://youtube.com/" })
o.bind("SUPER + X", "X", { webapp = "https://x.com/" })
o.bind("SUPER + SHIFT + X", "X Post", { webapp = "https://x.com/compose/post" })

-- Screenshots (region; edit with tensaku / straight to clipboard)
o.bind(
    "SUPER + S",
    "Screenshot region (edit)",
    [[bash -c 'F=$(omarchy-capture-screenshot region save) && tensaku-edit "$F"']]
)
o.bind("SUPER + SHIFT + S", "Screenshot region (clipboard)", "omarchy-capture-screenshot region copy")

-- Workspaces and fullscreen
o.bind("SUPER + Q", "Previous workspace", hl.dsp.focus({ workspace = "previous" }))
o.bind("SHIFT + F11", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- >>> rig >>>  Added at your request — yours to edit or remove.
o.bind("SUPER + R", "Rig", "omarchy-shell shell toggle omarchy.menu '{\"menu\":\"trigger.rig\"}'")
-- <<< rig <<<

-- >>> jot >>>  Added at your request — yours to edit or remove.
o.bind("SUPER + N", "Jot", "omarchy-shell shell toggle yordanbuilds.jot '{}'")
-- <<< jot <<<

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = 'flea --gui' })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
-- flea --default: end.

-- flea --picker: begin. Written by `flea --picker`; `flea --picker off` removes the block whole.
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.
