{
  "$schema": "https://raw.githubusercontent.com/LGUG2Z/komorebi/v0.1.37/schema.json",
  "app_specific_configuration_path": "$Env:USERPROFILE/applications.json",

  "window_hiding_behaviour": "Cloak",
  "cross_monitor_move_behaviour": "Insert",

  // --- GAPLESS ---
  "default_workspace_padding": 0,
  "default_container_padding": -1,

  // --- THIN FOCUS BORDER (no gap) ---
  "border": true,
  "border_width": 1,
  "border_offset": -1,

  "theme": {
    "palette": "Base16",
    "name": "Ashes",
    "unfocused_border": "Base03",
    "bar_accent": "Base0D"
  },

  "default_layout": {
    "type": "grid",
    "rotation": 0
  },
  "max_tiled_windows": 4,
  "rules": [
    {
      "process_name": "*",
      "floating": true,
      "when": "exceeds_max"
    }
  ],
}
