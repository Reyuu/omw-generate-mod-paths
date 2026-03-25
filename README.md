## What?
Generates mod paths from the mod archives for the use with OpenMW.

Requires `zsh`.

## Why?
Lazy. I'd rather delete lines in text editor than do GUI clickfest.

## How?
`bash` and `zsh` magic.

Put mods in `mods/`. Usable archives are `zip`, `rar` and `7z`.
```bash
chmod +x openmw-gen-path.sh
./openmw-gen-path.sh
```

### Cleanup
```bash
chmod +x openmw-gen-path.sh
./openmw-path-clean-up.sh
```