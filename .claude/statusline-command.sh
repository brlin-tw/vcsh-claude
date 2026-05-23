#!/bin/bash
input=$(cat)
cwd=$(echo "$input" | jq -r '.cwd')
model=$(echo "$input" | jq -r '.model.display_name // empty')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
five_hour=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
seven_day=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')

# Base prompt: cwd (squash $HOME to ~)
display_cwd="$cwd"
case "$cwd" in
    "$HOME") display_cwd="~" ;;
    "$HOME"/*) display_cwd="~${cwd#$HOME}" ;;
esac
printf "\033[01;34m%s\033[00m" "$display_cwd"

# Model name
[ -n "$model" ] && printf " \033[01;33m%s\033[00m" "$model"

# Context window usage percentage
[ -n "$used" ] && printf " \033[00;36mCtx:%s%%\033[00m" "$(printf '%.0f' "$used")"

# Rate limits
rate_out=""
[ -n "$five_hour" ] && rate_out="5h:$(printf '%.0f' "$five_hour")%"
[ -n "$seven_day" ] && rate_out="$rate_out 7d:$(printf '%.0f' "$seven_day")%"
[ -n "$rate_out" ] && printf " \033[00;35m%s\033[00m" "$rate_out"
