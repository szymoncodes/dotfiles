---@diagnostic disable: undefined-global

-- Loading custom actions
require("session_dispenser")
require("repo_travel")

-- Config
rex.bind("cmd+r", "client.config.reload")

-- Modes
rex.bind("control+space>[", "pane.copy_mode.enter")

-- Sessions
rex.bind("cmd+x", "session.close")
rex.bind("cmd+s", "session_dispenser")

-- Tabs
rex.bind("cmd+shift+[", "client.tab.next")
rex.bind("cmd+shift+]", "client.tab.previous")

-- Panes
rex.bind("control+space>f", "pane.zoom")
rex.bind("control+space>.", "pane.float")

