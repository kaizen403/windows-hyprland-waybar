#!/usr/bin/env bash

get_mem() {
  awk -v key="$1" '$1 == key":" { print $2 }' /proc/meminfo
}

mem_total_kb=$(get_mem MemTotal)
mem_free_kb=$(get_mem MemFree)
mem_avail_kb=$(get_mem MemAvailable)
mem_buffers_kb=$(get_mem Buffers)
mem_cached_kb=$(get_mem Cached)
mem_sreclaim_kb=$(get_mem SReclaimable)
swap_total_kb=$(get_mem SwapTotal)
swap_free_kb=$(get_mem SwapFree)

mem_used_kb=$((mem_total_kb - mem_free_kb - mem_buffers_kb - mem_cached_kb - mem_sreclaim_kb))
buff_cache_kb=$((mem_buffers_kb + mem_cached_kb + mem_sreclaim_kb))
swap_used_kb=$((swap_total_kb - swap_free_kb))

mem_pct=$(awk -v u="$mem_used_kb" -v t="$mem_total_kb" 'BEGIN{ printf "%.0f", (u/t)*100 }')
swap_pct=0
[ "$swap_total_kb" -gt 0 ] && swap_pct=$(awk -v u="$swap_used_kb" -v t="$swap_total_kb" 'BEGIN{ printf "%.0f", (u/t)*100 }')

to_gb() { awk -v v="$1" 'BEGIN{ printf "%.1f", v/1048576 }'; }

mem_total=$(to_gb "$mem_total_kb")
mem_used=$(to_gb "$mem_used_kb")
mem_avail=$(to_gb "$mem_avail_kb")
buff_cache=$(to_gb "$buff_cache_kb")
swap_total=$(to_gb "$swap_total_kb")
swap_used=$(to_gb "$swap_used_kb")
swap_free=$(to_gb "$((swap_total_kb - swap_used_kb))")

bar_len=20
filled=$((mem_pct * bar_len / 100))
empty=$((bar_len - filled))
bar=""
[ "$filled" -gt 0 ] && bar=$(printf '█%.0s' $(seq 1 $filled))
[ "$empty" -gt 0 ] && bar="${bar}$(printf '░%.0s' $(seq 1 $empty))"

swap_filled=$((swap_pct * bar_len / 100))
swap_empty=$((bar_len - swap_filled))
swap_bar=""
[ "$swap_filled" -gt 0 ] && swap_bar=$(printf '█%.0s' $(seq 1 $swap_filled))
[ "$swap_empty" -gt 0 ] && swap_bar="${swap_bar}$(printf '░%.0s' $(seq 1 $swap_empty))"

top_procs=$(ps -eo comm,%mem,rss --sort=-%mem | head -6 | tail -5 | \
  awk '{ printf "   %-18s  %5.1f%%  %5.0f MB\n", substr($1,1,18), $2, $3/1024 }')

content=$(cat <<EOF
 
   󰘚  MEMORY                       $mem_pct%
   $bar
 
   Used         $mem_used GB
   Available    $mem_avail GB
   Buff/Cache   $buff_cache GB
   Total        $mem_total GB
 
   󰋊  SWAP                         $swap_pct%
   $swap_bar
 
   Used         $swap_used GB / $swap_total GB
   Free         $swap_free GB
 
   󰍛  TOP PROCESSES
$top_procs
 
EOF
)

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "$content" | rofi -dmenu -i \
  -p "" \
  -mesg "  System Memory · $(date '+%H:%M')" \
  -theme "$SCRIPT_DIR/ram-info.rasi" \
  -no-custom \
  > /dev/null 2>&1
