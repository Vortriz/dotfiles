#!/usr/bin/env fish

niri msg --json focused-output | jaq -er '
    .name,
    ([1.0, 1.5] as $scales |
        .logical.scale as $cur |
        $scales[(($scales | index($cur)) + 1) % ($scales | length)])
' | read -lL display scale

and niri msg output $display scale $scale

and notify-send --app-name=Niri Display "Changed scale to $scale"
or exit 1
