#!/usr/bin/env bash
#
# pomo.sh - a single-file Pomodoro timer
#
# Dependencies: bash, sleep, notify-send (libnotify).
# The script reads no config files, creates no files, and changes no system
# settings while it runs.

set -u

APP_NAME="Pomodoro"

program=${0##*/}
work_seconds=1500
break_seconds=300
rounds=4
use_tty=0
notify_warned=0

if [ -t 1 ]; then
    use_tty=1
fi

usage() {
    cat <<EOF
$program - Pomodoro timer

Usage:
  $program [options]

Options:
  -w, --work <duration>    Focus duration (default: 25 minutes)
  -b, --break <duration>   Break duration (default: 5 minutes)
  -r, --rounds <count>     Number of pomodoros (default: 4)
  -h, --help               Show this help

Duration format:
  25 or 25m                25 minutes
  90s                      90 seconds
  --work=20m and --break=5s are also accepted

Examples:
  $program                       4 pomodoros (25 minutes focus, 5 minutes break)
  $program -w 50 -b 10           Custom focus and break durations
  $program -w 90s -b 20s -r 2    Two quick pomodoros
  $program -w 30m -b 10m -r 1    A single 30-minute pomodoro

A break follows every pomodoro except the last one.
Press Ctrl-C to stop at any time. No files are created and no system settings
are changed while the timer runs.
EOF
}

die() {
    printf '%s: %s\n\n' "$program" "$1" >&2
    usage >&2
    exit 2
}

parse_duration() {
    local raw=$1
    local number
    local unit

    case $raw in
        *s|*S)
            number=${raw%?}
            unit=1
            ;;
        *m|*M)
            number=${raw%?}
            unit=60
            ;;
        *)
            number=$raw
            unit=60
            ;;
    esac

    case $number in
        ''|*[!0-9]*)
            return 1
            ;;
    esac

    number=$((10#$number))
    if [ "$number" -le 0 ]; then
        return 1
    fi

    printf '%s\n' "$((number * unit))"
}

parse_rounds() {
    local raw=$1
    local number

    case $raw in
        ''|*[!0-9]*)
            return 1
            ;;
    esac

    number=$((10#$raw))
    if [ "$number" -le 0 ]; then
        return 1
    fi

    printf '%s\n' "$number"
}

while [ "$#" -gt 0 ]; do
    case $1 in
        -h|--help)
            usage
            exit 0
            ;;
        -w|--work)
            if [ "$#" -lt 2 ]; then
                die "option $1 requires a duration"
            fi
            if ! work_seconds=$(parse_duration "$2"); then
                die "invalid focus duration: $2"
            fi
            shift 2
            ;;
        --work=*)
            if ! work_seconds=$(parse_duration "${1#*=}"); then
                die "invalid focus duration: ${1#*=}"
            fi
            shift
            ;;
        -b|--break)
            if [ "$#" -lt 2 ]; then
                die "option $1 requires a duration"
            fi
            if ! break_seconds=$(parse_duration "$2"); then
                die "invalid break duration: $2"
            fi
            shift 2
            ;;
        --break=*)
            if ! break_seconds=$(parse_duration "${1#*=}"); then
                die "invalid break duration: ${1#*=}"
            fi
            shift
            ;;
        -r|--rounds)
            if [ "$#" -lt 2 ]; then
                die "option $1 requires a positive integer"
            fi
            if ! rounds=$(parse_rounds "$2"); then
                die "invalid pomodoro count: $2"
            fi
            shift 2
            ;;
        --rounds=*)
            if ! rounds=$(parse_rounds "${1#*=}"); then
                die "invalid pomodoro count: ${1#*=}"
            fi
            shift
            ;;
        --)
            shift
            if [ "$#" -gt 0 ]; then
                die "unexpected positional argument: $1"
            fi
            ;;
        -*)
            die "unknown option: $1"
            ;;
        *)
            die "unexpected positional argument: $1"
            ;;
    esac
done

if ! command -v notify-send >/dev/null 2>&1; then
    printf '%s: notify-send not found. Install libnotify first.\n' "$program" >&2
    exit 1
fi

format_clock() {
    local total=$1
    local hours minutes seconds

    hours=$((total / 3600))
    minutes=$(((total % 3600) / 60))
    seconds=$((total % 60))

    if [ "$hours" -gt 0 ]; then
        printf '%d:%02d:%02d' "$hours" "$minutes" "$seconds"
    else
        printf '%02d:%02d' "$minutes" "$seconds"
    fi
}

print_quantity() {
    local value=$1
    local unit=$2
    local prefix=$3

    if [ "$value" -eq 1 ]; then
        printf '%s%d %s' "$prefix" "$value" "$unit"
    else
        printf '%s%d %ss' "$prefix" "$value" "$unit"
    fi
}

format_duration() {
    local total=$1
    local hours minutes seconds
    local printed=0

    hours=$((total / 3600))
    minutes=$(((total % 3600) / 60))
    seconds=$((total % 60))

    if [ "$hours" -gt 0 ]; then
        print_quantity "$hours" hour ""
        printed=1
    fi

    if [ "$minutes" -gt 0 ]; then
        if [ "$printed" -eq 1 ]; then
            print_quantity "$minutes" minute " "
        else
            print_quantity "$minutes" minute ""
            printed=1
        fi
    fi

    if [ "$seconds" -gt 0 ]; then
        if [ "$printed" -eq 1 ]; then
            print_quantity "$seconds" second " "
        else
            print_quantity "$seconds" second ""
        fi
    fi
}

on_interrupt() {
    local code=$1

    if [ "$use_tty" -eq 1 ]; then
        printf '\r\033[K\n'
    fi
    printf 'Pomodoro stopped.\n' >&2
    exit "$code"
}

trap 'on_interrupt 130' INT
trap 'on_interrupt 143' TERM

notify() {
    local title=$1
    local body=$2

    if ! notify-send --app-name="$APP_NAME" "$title" "$body" >/dev/null 2>&1; then
        if [ "$notify_warned" -eq 0 ]; then
            printf 'Warning: could not send a desktop notification; check that a notification service is running. The timer will continue.\n' >&2
            notify_warned=1
        fi
    fi
}

run_phase() {
    local kind=$1
    local total=$2
    local round=$3
    local label
    local remaining

    case $kind in
        work) label="Focus" ;;
        break) label="Break" ;;
        *) return 1 ;;
    esac

    if [ "$use_tty" -eq 1 ]; then
        remaining=$total
        while [ "$remaining" -gt 0 ]; do
            printf '\r\033[K[%d/%d] %s - %s remaining' \
                "$round" "$rounds" "$label" "$(format_clock "$remaining")"
            sleep 1
            remaining=$((remaining - 1))
        done
        printf '\r\033[K[%d/%d] %s complete (%s)\n' \
            "$round" "$rounds" "$label" "$(format_duration "$total")"
    else
        printf '[%d/%d] %s started: %s\n' \
            "$round" "$rounds" "$label" "$(format_duration "$total")"
        sleep "$total"
        printf '[%d/%d] %s finished\n' "$round" "$rounds" "$label"
    fi
}

work_text=$(format_duration "$work_seconds")
break_text=$(format_duration "$break_seconds")
total_focus_text=$(format_duration "$((work_seconds * rounds))")

if [ "$rounds" -eq 1 ]; then
    rounds_word="pomodoro"
else
    rounds_word="pomodoros"
fi

printf 'Pomodoro: focus %s / break %s / %d %s\n' \
    "$work_text" "$break_text" "$rounds" "$rounds_word"
printf 'Press Ctrl-C to stop at any time.\n\n'

round=1
while [ "$round" -le "$rounds" ]; do
    notify "Focus started" "Pomodoro $round of $rounds - focus for $work_text"
    run_phase work "$work_seconds" "$round"

    if [ "$round" -lt "$rounds" ]; then
        notify "Break time" "Pomodoro $round complete - break for $break_text"
        run_phase break "$break_seconds" "$round"
        round=$((round + 1))
    else
        break
    fi
done

notify "All done" "Completed $rounds $rounds_word with $total_focus_text of focus."

if [ "$use_tty" -eq 1 ]; then
    printf '\n'
fi
printf 'Done: %d %s completed, %s of total focus.\n' \
    "$rounds" "$rounds_word" "$total_focus_text"

trap - INT TERM
exit 0
