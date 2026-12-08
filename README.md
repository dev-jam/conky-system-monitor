# conky-system-monitor

A Conky system monitor that scales with the display. It shows the display
resolution and scale, the CPU (model, cores, temperature, power draw,
frequencies, scaling driver, governor, EPP), RAM usage, the top five
processes by CPU and by memory, and up to four network interfaces, each
with download and upload bars scaled to its link speed.

A display watcher restarts Conky when the resolution, refresh rate or
scaling factor changes (KScreen or xrandr), so the widget is redrawn at
the right size.

## Files

| File | Role |
| --- | --- |
| `conky.conf` | Conky configuration and text template (Lua) |
| `toolbox.lua` | Lua helpers called from the template; scale detection |
| `display_watcher.sh` | Restarts Conky on a display change; started by Conky itself |

All three are read from `~/.config/conky/`.

## Requirements

* Conky 1.19 or later, built with X11, Xft and Lua (the config does not use
  Conky's native Wayland output; on a Wayland session it runs through
  XWayland).
* `xrdb` and `xrandr` (scale and display modes outside KDE Plasma).
* The DejaVu Sans Mono font (process list).
* Optional: `kscreen-doctor` and `jq`. When both are present the watcher
  uses KScreen; otherwise it uses xrandr.
* Optional: read access to the RAPL counters
  (`/sys/class/powercap/intel-rapl:*/energy_uj`) for the power draw. Recent
  kernels make them root-only; without access the value shows `N/A`.
* Linux sysfs and procfs. CPU temperature is read from hwmon (`coretemp`,
  `k10temp`, `zenpower`, `cpu_thermal`); `lm-sensors` is not needed.

## Install

For your own user:

```sh
make install-user      # copies the files to ~/.config/conky
conky &
```

System-wide copy, for example for packaging:

```sh
make install PREFIX=/usr                     # /usr/share/conky-system-monitor
make install DESTDIR=/tmp/stage PREFIX=/usr  # staged
```

The system-wide copy is not used by Conky directly; copy or link it into
`~/.config/conky` per user.

`make check` runs `bash -n` on the watcher and `luac -p` on the Lua files
when `luac` is installed.

## Packages

* Debian: `devjam-conky-system-monitor` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-devjam-sources/tree/main/devjam-conky-system-monitor>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE).
