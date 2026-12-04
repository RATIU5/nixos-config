-- bobrwm config, deployed to ~/.config/bobrwm/init.lua

bobrwm.settings.set{
  start_at_login = true,
}

-- Drop the default Option-based binds; navigation is Control-only below.
bobrwm.keymap.del("alt+1")
bobrwm.keymap.del("alt+2")
bobrwm.keymap.del("alt+3")
bobrwm.keymap.del("alt+4")
bobrwm.keymap.del("alt+5")
bobrwm.keymap.del("alt+6")
bobrwm.keymap.del("alt+7")
bobrwm.keymap.del("alt+8")
bobrwm.keymap.del("alt+9")
bobrwm.keymap.del("alt+shift+1")
bobrwm.keymap.del("alt+shift+2")
bobrwm.keymap.del("alt+shift+3")
bobrwm.keymap.del("alt+shift+4")
bobrwm.keymap.del("alt+shift+5")
bobrwm.keymap.del("alt+shift+6")
bobrwm.keymap.del("alt+shift+7")
bobrwm.keymap.del("alt+shift+8")
bobrwm.keymap.del("alt+shift+9")
bobrwm.keymap.del("alt+h")
bobrwm.keymap.del("alt+j")
bobrwm.keymap.del("alt+k")
bobrwm.keymap.del("alt+l")
bobrwm.keymap.del("alt+return")
bobrwm.keymap.del("alt+shift+h")
bobrwm.keymap.del("alt+shift+j")
bobrwm.keymap.del("alt+shift+k")
bobrwm.keymap.del("alt+shift+l")
bobrwm.keymap.del("alt+shift+r")

-- ctrl+1..9 focus workspace (macOS ^1..^9 desktop shortcuts are disabled in
-- hosts/darwin/default.nix so bobrwm receives these keys).
bobrwm.keymap.set("ctrl+1", "focus_workspace", { workspace = 1 })
bobrwm.keymap.set("ctrl+2", "focus_workspace", { workspace = 2 })
bobrwm.keymap.set("ctrl+3", "focus_workspace", { workspace = 3 })
bobrwm.keymap.set("ctrl+4", "focus_workspace", { workspace = 4 })
bobrwm.keymap.set("ctrl+5", "focus_workspace", { workspace = 5 })
bobrwm.keymap.set("ctrl+6", "focus_workspace", { workspace = 6 })
bobrwm.keymap.set("ctrl+7", "focus_workspace", { workspace = 7 })
bobrwm.keymap.set("ctrl+8", "focus_workspace", { workspace = 8 })
bobrwm.keymap.set("ctrl+9", "focus_workspace", { workspace = 9 })

-- ctrl+shift+1..9 move window to workspace
bobrwm.keymap.set("ctrl+shift+1", "move_to_workspace", { workspace = 1 })
bobrwm.keymap.set("ctrl+shift+2", "move_to_workspace", { workspace = 2 })
bobrwm.keymap.set("ctrl+shift+3", "move_to_workspace", { workspace = 3 })
bobrwm.keymap.set("ctrl+shift+4", "move_to_workspace", { workspace = 4 })
bobrwm.keymap.set("ctrl+shift+5", "move_to_workspace", { workspace = 5 })
bobrwm.keymap.set("ctrl+shift+6", "move_to_workspace", { workspace = 6 })
bobrwm.keymap.set("ctrl+shift+7", "move_to_workspace", { workspace = 7 })
bobrwm.keymap.set("ctrl+shift+8", "move_to_workspace", { workspace = 8 })
bobrwm.keymap.set("ctrl+shift+9", "move_to_workspace", { workspace = 9 })

-- focus direction
bobrwm.keymap.set("ctrl+h", "focus_left")
bobrwm.keymap.set("ctrl+j", "focus_down")
bobrwm.keymap.set("ctrl+k", "focus_up")
bobrwm.keymap.set("ctrl+l", "focus_right")

-- swap focused window with its neighbor
bobrwm.keymap.set("ctrl+shift+h", "swap_left")
bobrwm.keymap.set("ctrl+shift+j", "swap_down")
bobrwm.keymap.set("ctrl+shift+k", "swap_up")
bobrwm.keymap.set("ctrl+shift+l", "swap_right")

bobrwm.keymap.set("ctrl+return", "toggle_split")
bobrwm.keymap.set("ctrl+f", "toggle_float")
bobrwm.keymap.set("ctrl+shift+r", "reload_config")
