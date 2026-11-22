-- Rex config, migrated from zellij.

------------------------------------------------------------------------
-- zellij (~/.config/zellij/config.kdl), clear-defaults=true
------------------------------------------------------------------------
rex.action{
  name  = "then_normal",
  title = "Run an action and return to normal mode",
  args  = { action = "string", args = "object?" },
  run   = function(ctx, args)
    rex.client.queue(args.action, args.args or {})
    rex.client.queue("client.mode.exit_all")
  end,
}

-- Modes the user stays in until they leave them.
rex.mode("pane", { exclusive = true })
rex.mode("tab", { exclusive = true })
rex.mode("resize", { exclusive = true })
rex.mode("move", { exclusive = true })
-- locked is NOT exclusive: in zellij it passes every key to the program.
-- Its zellij keys are sent on to the program below instead.

local modes = { "pane", "tab", "resize", "move" }

local function bind_in(names, key, action, args)
  for _, m in ipairs(names) do rex.bind(m .. "/" .. key, action, args) end
end

-- shared (every mode, locked included): normal + the exclusive modes.
-- shared_except "locked": the same, plus passthrough in locked.
local shared = {
  { "alt+h", "pane.focus", { direction = "left" } },   -- config.kdl:139
  { "alt+j", "pane.focus", { direction = "down" } },   -- config.kdl:140
  { "alt+k", "pane.focus", { direction = "up" } },     -- config.kdl:141
  { "alt+l", "pane.focus", { direction = "right" } },  -- config.kdl:142
  { "alt+z", "pane.zoom" },                            -- config.kdl:143
}
local shared_except_locked = {
  { "alt+i", "client.tab.move", { direction = "backward" } }, -- config.kdl:157
  { "alt+n", "pane.split", { direction = "auto" } },       -- config.kdl:158
  { "alt+o", "client.tab.move", { direction = "forward" } },  -- config.kdl:159
}
for _, b in ipairs(shared) do
  rex.bind(b[1], b[2], b[3])
  bind_in(modes, b[1], b[2], b[3])
end
for _, b in ipairs(shared_except_locked) do
  rex.bind(b[1], b[2], b[3])
  bind_in(modes, b[1], b[2], b[3])
  rex.bind("locked/" .. b[1], "pane.send_key", { key = b[1] })
end

-- Mode switches (shared_except "locked" "<mode>"), config.kdl:155,165,174,177,180
local switches = {
  { "ctrl+`", "locked" },
  { "ctrl+h", "move" },
  { "ctrl+t", "tab" },
  { "ctrl+p", "pane" },
  { "ctrl+n", "resize" },
}
for _, s in ipairs(switches) do
  local key, target = s[1], s[2]
  rex.bind(key, "client.mode.enter", { name = target })
  for _, m in ipairs(modes) do
    if m ~= target then rex.bind(m .. "/" .. key, "client.mode.enter", { name = target }) end
  end
  if target ~= "locked" then
    rex.bind("locked/" .. key, "pane.send_key", { key = key })
  end
end
rex.bind("locked/ctrl+`", "client.mode.exit_all")   -- config.kdl:3
rex.bind("pane/ctrl+p", "client.mode.exit_all")     -- config.kdl:21
rex.bind("tab/ctrl+t", "client.mode.exit_all")      -- config.kdl:52
rex.bind("resize/ctrl+n", "client.mode.exit_all")   -- config.kdl:72
rex.bind("move/ctrl+h", "client.mode.exit_all")     -- config.kdl:80

-- enter and esc return to normal, config.kdl:183,186
bind_in(modes, "enter", "client.mode.exit_all")
bind_in(modes, "esc", "client.mode.exit_all")

-- pane mode, config.kdl:5-27
rex.bind("pane/left", "pane.focus", { direction = "left" })
rex.bind("pane/down", "pane.focus", { direction = "down" })
rex.bind("pane/up", "pane.focus", { direction = "up" })
rex.bind("pane/right", "pane.focus", { direction = "right" })
rex.bind("pane/c", "then_normal", { action = "pane.rename" })
rex.bind("pane/d", "then_normal", { action = "pane.split", args = { direction = "down" } })
rex.bind("pane/f", "then_normal", { action = "pane.zoom" })
rex.bind("pane/h", "pane.focus", { direction = "left" })
rex.bind("pane/j", "pane.focus", { direction = "down" })
rex.bind("pane/k", "pane.focus", { direction = "up" })
rex.bind("pane/l", "pane.focus", { direction = "right" })
rex.bind("pane/n", "then_normal", { action = "pane.split", args = { direction = "auto" } })
rex.bind("pane/p", "pane.focus_next")
rex.bind("pane/r", "then_normal", { action = "pane.split", args = { direction = "right" } })
rex.bind("pane/x", "then_normal", { action = "pane.close" })

-- tab mode, config.kdl:28-55
rex.bind("tab/left", "client.tab.previous")
rex.bind("tab/down", "client.tab.next")
rex.bind("tab/up", "client.tab.previous")
rex.bind("tab/right", "client.tab.next")
for i = 1, 9 do
  rex.bind("tab/" .. i, "then_normal", { action = "client.tab.goto", args = { index = i } })
end
rex.bind("tab/b", "then_normal", { action = "pane.move_to_new_tab" })
rex.bind("tab/h", "client.tab.previous")
rex.bind("tab/j", "client.tab.next")
rex.bind("tab/k", "client.tab.previous")
rex.bind("tab/l", "client.tab.next")
rex.bind("tab/n", "then_normal", { action = "client.tab.new" })
rex.bind("tab/r", "then_normal", { action = "client.tab.rename" })
rex.bind("tab/x", "then_normal", { action = "client.tab.close" })
rex.bind("tab/tab", "client.tab.recent")

-- resize mode, config.kdl:56-73
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })

-- move mode, config.kdl:74-87
rex.bind("move/left", "pane.move", { direction = "left" })
rex.bind("move/down", "pane.move", { direction = "down" })
rex.bind("move/up", "pane.move", { direction = "up" })
rex.bind("move/right", "pane.move", { direction = "right" })
rex.bind("move/h", "pane.move", { direction = "left" })
rex.bind("move/j", "pane.move", { direction = "down" })
rex.bind("move/k", "pane.move", { direction = "up" })
rex.bind("move/l", "pane.move", { direction = "right" })

-- Reload the config
rex.bind("shift+cmd+r", "client.config.reload")
