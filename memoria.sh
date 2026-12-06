#!/bin/zsh
# memoria.sh — ¿Por qué va lenta mi Mac? Muestra la presión de memoria, el swap
# y qué apps consumen más (sumando todos sus procesos). Solo lectura: no cambia nada.
#
# Uso:
#   ./memoria.sh               Reporte una vez.
#   ./memoria.sh --vigilar 5   Repite cada 5 segundos (Ctrl+C para salir).

intervalo=0
case $1 in
  --vigilar) intervalo=${2:-5}; [[ $intervalo == <-> && $intervalo -gt 0 ]] || { echo "--vigilar necesita segundos (ej. 5)"; exit 1; } ;;
  -h|--help) sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) echo "Opción desconocida: $1  (usa --help)"; exit 1 ;;
esac

gb() { awk -v b="$1" 'BEGIN { printf "%.1f GB", b/1073741824 }'; }

reporte() {
  local total pagina vm activas cableadas comprimidas libres swap_usado nivel dias
  total=$(sysctl -n hw.memsize)
  pagina=$(sysctl -n hw.pagesize)
  vm=$(vm_stat)
  pag() { print -r -- "$vm" | awk -F: -v k="$1" '$1 == k { gsub(/[ .]/, "", $2); print $2 }'; }
  activas=$(pag "Pages active"); cableadas=$(pag "Pages wired down")
  comprimidas=$(pag "Pages occupied by compressor"); libres=$(pag "Pages free")

  nivel=$(sysctl -n kern.memorystatus_vm_pressure_level 2>/dev/null)
  case $nivel in
    1) semaforo="🟢 Normal: tu Mac tiene memoria suficiente." ;;
    2) semaforo="🟡 Alta: la Mac está comprimiendo memoria y puede sentirse lenta." ;;
    4) semaforo="🔴 Crítica: cierra apps o pestañas ya." ;;
    *) semaforo="⚪ No se pudo leer." ;;
  esac
  swap_usado=$(sysctl -n vm.swapusage | awk '{ for (i=1;i<=NF;i++) if ($i=="used") { v=$(i+2); u=substr(v,length(v)); sub(/[MGK]$/,"",v); if (u=="G") v*=1024; if (u=="K") v/=1024; printf "%d", v } }')
  dias=$(( ( $(date +%s) - $(sysctl -n kern.boottime | sed -E 's/^[{] sec = ([0-9]+).*/\1/') ) / 86400 ))

  echo "🧠 Memoria de tu Mac — $(date '+%H:%M:%S')"
  echo
  echo "  Presión de memoria: $semaforo"
  echo "  Total:              $(gb $total)"
  echo "  Usada por apps:     $(gb $(( activas * pagina )))"
  echo "  Del sistema:        $(gb $(( cableadas * pagina )))"
  echo "  Comprimida:         $(gb $(( comprimidas * pagina )))"
  echo "  Libre:              $(gb $(( libres * pagina )))"
  echo "  Swap en disco:      ${swap_usado:-0} MB"
  echo "  Encendida hace:     $dias días"
  echo
  echo "  Apps que más memoria usan (aprox., suma de todos sus procesos):"
  ps -axo rss=,comm= | awk '
    { rss = $1; $1 = ""; sub(/^ /, ""); p = $0; n = p
      if (match(p, /[^\/]+\.app\//)) n = substr(p, RSTART, RLENGTH - 5); else sub(/.*\//, "", n)
      s[n] += rss; c[n]++ }
    END { for (k in s) printf "%d\t%d\t%s\n", s[k], c[k], k }' |
    sort -t$'\t' -k1,1nr | head -10 |
    awk -F'\t' '{ printf "    %6.0f MB  %s%s\n", $1/1024, $3, ($2 > 1 ? "  (" $2 " procesos)" : "") }'

  echo
  echo "  Consejos:"
  local hubo=0
  if [[ $nivel == 2 || $nivel == 4 ]]; then echo "   • Cierra las apps de arriba que no estés usando."; hubo=1; fi
  if (( ${swap_usado:-0} > 2048 )); then echo "   • Usas más de 2 GB de swap: tu Mac se queda corta de RAM. Cierra pestañas del navegador."; hubo=1; fi
  if (( dias >= 7 )); then echo "   • Lleva $dias días encendida: reiníciala para liberar memoria."; hubo=1; fi
  local agentes=(~/Library/LaunchAgents/*.plist(N))
  if (( ${#agentes} > 5 )); then echo "   • Tienes ${#agentes} programas que arrancan solos. Revísalos en Ajustes › General › Ítems de inicio."; hubo=1; fi
  (( hubo )) || echo "   • Todo en orden. 👌"
}

if (( intervalo > 0 )); then
  while true; do clear; reporte; sleep $intervalo; done
else
  reporte
fi
