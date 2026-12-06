# 🧠 memoria-mac

![prueba en macOS](https://github.com/henocgreen/memoria-mac/actions/workflows/probar.yml/badge.svg)

**¿Por qué va lenta mi Mac?** Un comando que te dice, en español y con semáforo, si te falta memoria y qué app se la está comiendo.

Ideal para MacBook de **8 GB**: muestra la presión de memoria, el swap y las apps que más consumen, **sumando todos sus procesos**. Chrome, por ejemplo, abre decenas de procesos y el Monitor de Actividad los muestra por separado.

> **English:** A read-only zsh script that explains, in Spanish, why your Mac feels slow: memory pressure (traffic light), swap, uptime, and the apps using the most RAM with all their helper processes added up. Includes a live `--vigilar` mode.

```text
🧠 Memoria de tu Mac — 18:42:10

  Presión de memoria: 🟡 Alta: la Mac está comprimiendo memoria y puede sentirse lenta.
  Total:              8.0 GB
  Usada por apps:     3.1 GB
  Del sistema:        1.9 GB
  Comprimida:         2.2 GB
  Libre:              0.1 GB
  Swap en disco:      2650 MB
  Encendida hace:     12 días

  Apps que más memoria usan (aprox., suma de todos sus procesos):
      2310 MB  Google Chrome  (38 procesos)
       780 MB  WhatsApp  (3 procesos)
       540 MB  Spotify  (5 procesos)

  Consejos:
   • Cierra las apps de arriba que no estés usando.
   • Usas más de 2 GB de swap: tu Mac se queda corta de RAM. Cierra pestañas del navegador.
   • Lleva 12 días encendida: reiníciala para liberar memoria.
```

## 🚀 Cómo usarlo

Abre la app **Terminal** (Cmd + Espacio, escribe "Terminal") y pega:

```bash
git clone https://github.com/henocgreen/memoria-mac.git
cd memoria-mac
zsh memoria.sh
```

¿No tienes `git`? En esta página pulsa **Code › Download ZIP**, descomprímelo y luego:

```bash
cd ~/Downloads/memoria-mac-main
zsh memoria.sh
```

### Opciones

| Comando | Qué hace |
|---------|----------|
| `zsh memoria.sh` | Reporte una vez |
| `zsh memoria.sh --vigilar 5` | Se actualiza cada 5 segundos (Ctrl+C para salir) |

**Solo lee información; nunca cierra apps ni cambia ajustes.** Las cifras por app son aproximadas: la memoria compartida entre procesos puede contarse dos veces.

## 🛡️ Seguro por diseño

- Solo lectura: no mueve, borra ni cierra nada.
- Sin instalar nada, sin permisos de administrador y sin internet.
- Código corto y comentado en español.

## 🧰 Más herramientas para tu Mac

| Repo | Qué hace |
|------|----------|
| [limpia-cache-mac](https://github.com/henocgreen/limpia-cache-mac) | 🧹 Libera gigas de caché sin miedo |
| [memoria-mac](https://github.com/henocgreen/memoria-mac) | 🧠 ¿Por qué va lenta mi Mac? |
| [duplicados-mac](https://github.com/henocgreen/duplicados-mac) | 👯 Encuentra archivos repetidos |
| [ordena-escritorio-mac](https://github.com/henocgreen/ordena-escritorio-mac) | 🗂️ Escritorio ordenado en un comando |
| [mejora-tu-mac](https://github.com/henocgreen/mejora-tu-mac) | 🩺 Diagnóstico completo y reglas para agentes de IA |

Funciona en macOS 13 o más nuevo, con chip Apple (M1, M2, M3, M4…) o Intel.

## 📄 Licencia

[MIT](LICENSE): úsalo, cámbialo y compártelo.
