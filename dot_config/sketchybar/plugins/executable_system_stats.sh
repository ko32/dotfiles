#!/bin/bash

cpu=$(top -l 2 -n 0 | awk '/CPU usage/ { for (i = 1; i <= NF; i++) if ($i == "idle") { idle = $(i - 1); gsub(/%/, "", idle); usage = 100 - idle } } END { if (usage != "") printf "%d", usage }')
memory=$(vm_stat | awk -v total="$(sysctl -n hw.memsize)" '
  BEGIN {
    pagesize = 4096
    pages["Pages free"] = pages["Pages inactive"] = pages["Pages speculative"] = 0
  }
  {
    if (index($0, "page size of ") > 0) {
      pagesize = $0
      sub(/^.*page size of /, "", pagesize)
      sub(/ bytes.*$/, "", pagesize)
    }
    for (name in pages) if (index($0, name ":") == 1) {
      value = $0
      gsub(/[^0-9]/, "", value)
      pages[name] = value
    }
  }
  END {
    reclaimable = pages["Pages free"] + pages["Pages inactive"] + pages["Pages speculative"]
    printf "%d", 100 * (total - reclaimable * pagesize) / total
  }
')

sketchybar --set cpu label="CPU ${cpu:-—}%" --set memory label="MEM ${memory:-—}%"
