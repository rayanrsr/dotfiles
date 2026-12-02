-- Hermes (Noctalia plugin rayanrsr/hermes). Hold SUPER+T to talk, release to send.
local plugin = "noctalia msg plugin rayanrsr/hermes:status all "

-- Push-to-talk: press starts recording, release stops, transcribes locally and sends.
hl.bind("SUPER + T", hl.dsp.exec_cmd(plugin .. "ptt-start"))
hl.bind("SUPER + T", hl.dsp.exec_cmd(plugin .. "ptt-stop"), { release = true })

-- Open the Hermes panel.
hl.bind("SUPER + ALT + H", hl.dsp.exec_cmd("noctalia msg panel-toggle rayanrsr/hermes:panel"))

-- Quick capture to Hermes: clipboard, selected text, screenshot region.
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd(plugin .. "capture clipboard"))
hl.bind("SUPER + ALT + V", hl.dsp.exec_cmd(plugin .. "capture selection"))
hl.bind("SUPER + ALT + S", hl.dsp.exec_cmd(plugin .. "capture screen"))

-- Ask Hermes about the focused window: screenshot + question, answer appears in the voice popup.
hl.bind("SUPER + ALT + A", hl.dsp.exec_cmd(plugin .. "ask-screen"))
