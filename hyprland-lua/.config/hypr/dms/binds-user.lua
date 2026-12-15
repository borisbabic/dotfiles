-- Your keybinds. dms setup never overwrites this file.
-- Loaded after binds.lua: binding a stock key here replaces it, hl.unbind("SUPER + X") frees it.
-- Saving in the DMS keybind editor rewrites this file and keeps only hl.bind/hl.unbind lines.

hl.unbind("SUPER + ALT + A")
hl.bind("SUPER + ALT + A", hl.dsp.exec_cmd("dms ipc call audio cycleoutput"), { description = "Audio Output: Cycle" })
hl.unbind("SUPER + ALT + O")
hl.bind("SUPER + ALT + O", hl.dsp.exec_cmd("dms ipc outputs cycleProfile"))
