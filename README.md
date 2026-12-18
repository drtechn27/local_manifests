# LineageOS 24.0 Local Manifests — Infinix HOT 40 Pro (`X6837`) [STAGING]

This `staging` branch tracks `revision="staging"` on `drtechn27/*` device/vendor/kernel/IMS/Dolby repositories for testing upstream updates or experimental changes before promoting them to `lineage-24.0` (release).

## Usage on Build Server (Staging)

```bash
curl -fsSL https://raw.githubusercontent.com/drtechn27/local_manifests/staging/setup_server.sh | bash
```

## Promoting Staging to Release (`lineage-24.0`)

Once a `staging` build compiles and boots cleanly, merge or fast-forward each tested `staging` branch into `lineage-24.0` (via GitHub Pull Request or `git push`).
