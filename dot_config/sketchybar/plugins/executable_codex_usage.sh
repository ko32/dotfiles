#!/bin/bash

provider=${NAME%_usage}
case "$provider" in
  codex) display_name=Codex ;;
  claude) display_name=Claude ;;
  opencode) provider=opencodego; display_name="OpenCode Go" ;;
  *) display_name=$provider ;;
esac

usage=$(/opt/homebrew/bin/codexbar usage --provider "$provider" --format json 2>/dev/null) || {
  sketchybar --set "$NAME" label="$display_name --"
  exit 0
}

label=$(printf '%s' "$usage" | /opt/homebrew/bin/jq -r '
  def percent($w):
    if ($w | type) != "object" then "—"
    else if ($w.usedPercent | type) == "number" then "\($w.usedPercent | round)%" else "—" end
    end;
  (if type == "array" then .[0] else . end) as $item
  | percent($item.usage.primary)
' 2>/dev/null) || label="--"

sketchybar --set "$NAME" label="$display_name $label"
