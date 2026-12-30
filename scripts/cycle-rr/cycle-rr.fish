#!/usr/bin/env fish

niri msg --json focused-output | jaq -er '
    .name,
    (.modes[(.current_mode + 1) % (.modes | length)] |
        "\(.width)x\(.height)@\(.refresh_rate / 1000)",
        "\(.refresh_rate / 1000 | round)")
' | read -lL display mode refresh_hz

and niri msg output $display mode $mode

and sleep 1

and notify-send --app-name=niri Display "Changed refresh rate to "$refresh_hz"Hz"
or exit 1
