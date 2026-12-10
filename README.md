# Platformer

Petit joc de plataformes 2D fet amb **Godot 4.7**. L'objectiu és recórrer el nivell recollint tots els diamants disponibles sense perdre les 3 vides.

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

- `scenes/main.tscn` — nivell principal i interfície (comptadors de diamants i vides)
- `scenes/player.tscn` — escena i detector del personatge
- `scripts/main.gd` — càmera, puntuació, sistema de vides i reinici del nivell
- `scripts/player.gd` — moviment, salt i detecció de diamants
- `assets/` — atles de tiles i personatges

## Crèdits

- Tiles i personatges: [Kenney](https://kenney.nl) — *Pixel Platformer* (vegeu `assets/License.txt`).
- Codi del joc: Andreu Martorell Serra.

## Llicència

MIT
