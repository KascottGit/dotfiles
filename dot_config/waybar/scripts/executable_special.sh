#!/usr/bin/env bash
# Special workspace button (custom/special in config.jsonc), toggles special:magic.
#
# Class "active" while special:magic is shown on this bar's output. Re-run on
# SIGRTMIN+8, sent from ~/.config/hypr/modules/waybar.lua.

name=special:magic

hyprctl --batch "j/workspaces;j/monitors" | jq -sc --arg name "$name" --arg out "$WAYBAR_OUTPUT_NAME" '
    .[0] as $ws | .[1] as $mons
    | ([$ws[] | select(.name == $name) | .windows] | add // 0) as $windows
    | { text: "\uf0d0",  # nf-fa-magic
        tooltip: "Scratchpad (\($windows) window\(if $windows == 1 then "" else "s" end))",
        class: [ if any($mons[]; .name == $out and .specialWorkspace.name == $name) then "active" else empty end ] }'
