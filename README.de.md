# gbomacfly/homebrew-tap

[English](README.md) · **Deutsch**

Ein [Homebrew](https://brew.sh)-Tap für diese Programme. Updates kommen dann mit `brew upgrade`.

| Formel | | |
|---|---|---|
| [`groovelint`](https://github.com/gbomacfly/groovelint) | bringt eine Musiksammlung in Ordnung | macOS |
| [`rbtop`](https://github.com/gbomacfly/rbtop) | zeigt, was dein Rechner gerade macht | macOS, Linux |
| [`watchyourlan`](https://github.com/gbomacfly/WatchYourLAN) | zeigt die Geräte in deinem Netz | Linux |

> [!WARNING]
> **Von einer KI geschrieben.** Die Dateien hier, groovelint, rbtop und die Änderungen im Fork von WatchYourLAN hat eine KI
> geschrieben (Claude, Anthropic). **Kein Mensch hat den Code Zeile für Zeile geprüft.** Das ursprüngliche WatchYourLAN
> stammt von [aceberg](https://github.com/aceberg/WatchYourLAN), dafür gilt das nicht. Nutzung auf eigene Gefahr, siehe [LICENSE](LICENSE).

```sh
brew install gbomacfly/tap/groovelint   # oder rbtop, watchyourlan
```

Unter Debian, Ubuntu und Proxmox VE gibt es alle drei auch aus einer gemeinsamen [apt-Paketquelle](https://github.com/gbomacfly/apt).

In `Formula/` wird nichts von Hand geändert: Die CI jedes Projekts schreibt ihre Datei bei jedem Release neu, Änderungen hier gehen verloren.
Fehler bitte im Projekt des jeweiligen Programms melden.

## Lizenz

[Apache-2.0](LICENSE). Sie gilt für die Dateien hier. Die Programme haben die Lizenzen ihrer Projekte.
