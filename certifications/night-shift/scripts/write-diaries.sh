#!/bin/sh
# The diary of tonight and the one of yesterday. In each one, who writes the most does not have the
# longest run of lines, so counting without sorting before gives the other name.
set -eu

write() {
  awk -v calms="$1" -v storms="$2" -v most="$3" -v other="$4" 'BEGIN {
    turns = "MMOOOMMOMMO"
    for (line = 0; line < calms + storms; line++) {
      minutes = 20 * 60 + line * 5
      sea = line < calms ? "calma" : "temporal"
      name = substr(turns, line % length(turns) + 1, 1) == "M" ? most : other
      printf "%02d:%02d %s %s\n", minutes / 60 % 24, minutes % 60, sea, name
    }
  }'
}

write "$VAR_CALMS" "$VAR_STORMS" "$VAR_USER" olga > /srv/diario.txt
write 5 4 olga "$VAR_USER" > /srv/diario-ayer.txt
