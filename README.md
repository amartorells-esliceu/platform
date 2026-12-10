# Platformer

Petit joc de plataformes 2D fet amb **Godot 4.7**.

## Controls

- **Moure's:** `A` / `D` o les fletxes `←` / `→`
- **Saltar:** `W`, `Espai` o `Enter`

## Requisits

- Godot 4.7 o superior (Forward+)

## Executar

Obre el projecte amb Godot i prem `F5`, o des de la terminal:

```bash
godot --path .
```

## Estructura

- `scenes/main.tscn` — nivell
- `scenes/player.tscn` — personatge
- `scripts/main.gd` — càmera i final del nivell
- `scripts/player.gd` — moviment i salt
- `assets/Tilemap/` — atles de tiles i personatges

## Crèdits

- Tiles i personatges: [Kenney](https://kenney.nl) — *Pixel Platformer* (vegeu `assets/License.txt`).
- Codi del joc: Andreu Martorell Serra.

## Llicència

MIT — vegeu [`LICENSE`](LICENSE).
