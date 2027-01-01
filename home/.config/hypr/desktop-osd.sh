#!/usr/bin/env bash

notify() {
    dunstify -a "Desktop OSD" -u low -t 1800 "$@"
}

case "${1:-}" in
    volume)
        volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) || exit 1

        if [[ $volume == *'[MUTED]'* ]]; then
            title="Volume muted"
            percent=0
        else
            percent=$(awk '{printf "%.0f", $2 * 100}' <<< "$volume")
            title="Volume ${percent}%"
        fi

        bar=$percent
        (( bar > 100 )) && bar=100
        notify -h string:x-dunst-stack-tag:desktop-volume \
               -h "int:value:$bar" "$title"
        ;;

    media)
        # Give Brave a moment to publish the new playback state.
        sleep 0.2
        status=$(playerctl -p brave status) || exit 1
        title=$(playerctl -p brave metadata title 2>/dev/null)
        notify -h string:x-dunst-stack-tag:desktop-media \
               "$status" "${title:-Brave}"
        ;;

    caps)
        state=
        for led in /sys/class/leds/*::capslock/brightness; do
            [[ -r $led ]] || continue
            read -r value < "$led" || continue
            state="Off"
            if [[ $value == 1 ]]; then
                state="On"
                break
            fi
        done

        [[ -n $state ]] || exit 1
        notify -h string:x-dunst-stack-tag:desktop-caps "Caps Lock $state"
        ;;
esac
