# Stremio Web — LG webOS Homebrew Repository

Ovaj repozitorij sadrži Stremio Web wrapper za LG webOS televizore putem Homebrew Channel-a.

## Instalacija putem Homebrew Channel

1. Otvori **Homebrew Channel** na svom LG TV-u
2. Idi na **Settings → Add Repository**
3. Upiši URL:
   ```
   https://raw.githubusercontent.com/YOUR_GITHUB_USER/stremio-webos/main/webosbrew/apps.json
   ```
4. Vrati se na listu aplikacija i instaliraj **Stremio Web**

## Kako buildati IPK

### Na Linuxu / WSL-u:

```bash
bash build-ipk.sh
```

Potrebni alati: `tar`, `gzip`, `ar` (standardni na Linuxu)

### Ručno

Ako nemaš Linux, možeš koristiti [webOS Dev Manager](https://github.com/webosbrew/dev-manager-desktop)
ili [ares-cli](https://webostv.developer.lge.com/develop/tools/cli-installation) da pakuješ i instaliraš direktno.

## Struktura fajlova

```
stremio-webos/
├── webosbrew/
│   ├── apps.json                    ← Homebrew Channel repository lista
│   ├── stremio-web.manifest.json    ← App manifest
│   └── com.stremio.webos_1.0.0_all.ipk  ← (generisati sa build-ipk.sh)
├── ipk-source/
│   ├── CONTROL/
│   │   └── control
│   └── usr/palm/applications/
│       └── com.stremio.webos/
│           ├── appinfo.json         ← webOS app konfiguracija
│           └── index.html           ← Web wrapper → web.stremio.com
└── build-ipk.sh                     ← Build skripta
```

## Napomena

Ova aplikacija je wrapper koji otvara **web.stremio.com** unutar webOS web engine-a.
Za instalaciju Torrentio add-ona i Real-Debrid, konfiguriši ih unutar samog Stremio Web sučelja.
