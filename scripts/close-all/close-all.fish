#!/usr/bin/env fish

for id in (niri msg --json windows | jaq -r '.[].id')
    niri msg action close-window --id $id
end
