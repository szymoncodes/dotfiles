---@diagnostic disable: undefined-global

-- Loading custom actions
require("session_dispenser")

-- Config
rex.bind("cmd+r", "client.config.reload")

-- Modes
rex.bind("control+space>[", "pane.copy_mode.enter")

-- Sessions
rex.bind("cmd+x", "session.close")
rex.bind("cmd+s", "session_dispenser")

-- Tabs
rex.bind("control+space>l", "client.tab.next")
rex.bind("control+space>h", "client.tab.previous")
rex.bind("control+space>x", "client.tab.close")
rex.bind("control+space>c", "client.tab.new")

-- Panes
rex.bind("control+space>f", "pane.zoom")
rex.bind("control+space>.", "pane.float")

