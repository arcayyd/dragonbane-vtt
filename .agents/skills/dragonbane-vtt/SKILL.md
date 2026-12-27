---
name: dragonbane-vtt
description: >
  Project-specific skill for the Dragonbane VTT (Virtual Tabletop) built with Flutter Web.
  Activates automatically when working on the calm-babbage project. Provides instant
  context on architecture, file map, and the exact workflow for common tasks — eliminating
  the need to explore the codebase at the start of every session.
---

# Dragonbane VTT — Project Skill

## What this project is

A Flutter Web VTT (Virtual Tabletop) for the TTRPG module *Il Segreto dell'Imperatore Drago* (Dragonbane system).
It has a GM view and a player view, synchronized in real-time via `MockSyncService` (simulated WebSocket).
Built with Flutter, served as a static web app from `build/web/`.

## Architecture at a glance

```
lib/
  main.dart                  # Router: Login → OverworldMap → SubMap, tab navigation
  core/
    sync/
      sync_interface.dart    # VttSyncService abstract class (the contract)
      mock_sync.dart         # In-memory implementation with _sceneMaxIndex map
    theme.dart               # VttTheme colors
  models/
    game_room.dart           # GameRoom: activeMapId, revealedHandouts, tokens, players
    character.dart           # Character/token model
    map_node.dart            # MapNode (overworld pins)
  views/
    overworld_map_view.dart  # Main map with pins; tapping a pin calls changeActiveMap()
    sub_map_view.dart        # Scene viewer + tactical grid. Core logic here (~2100 lines)
    gm_dashboard_view.dart   # GM admin panel
    character_sheet_view.dart
  scenes/
    scene_models.dart        # Pure data classes: SceneConfig, SceneData, StatBlockData…
    scene_registry.dart      # THE ONLY FILE to edit when adding scenes/locations
    scene_engine.dart        # Reads registry data → builds widgets (never edit for content)
    vtt_scene_widgets.dart   # Low-level UI helpers (handoutCard, gmSidePanel, statRow…)
```

## The data-driven scene system (KEY CONCEPT)

**To add a new location or scene: edit ONLY `scene_registry.dart`.**
No widget code needed. The engine handles everything.

### SceneData fields (all optional):
- `showCinematic: bool` — false = show tactical grid instead of cinematic background
- `backgroundAsset: String?` — overrides location default background
- `overlay: SceneOverlay?` — `.none | .sunlight | .smoke`
- `introText: String?` — small text card at bottom of screen (e.g. opening quote)
- `handout: HandoutData?` — image card shown to players
- `gmNotes: GmNotesData?` — GM side panel with narrative + read-aloud + body text
- `gmStatBlock: StatBlockData?` — NPC stat block in GM panel (compact layout matching manual)
- `gmToggle: GmToggleData?` — extra GM button to reveal/hide an extra handout
- `subMapAsset: String?` — **interactive zoomable sub-location map** with pin overlay
- `mapPins: List<MapPinData>` — clickable numbered pins on the sub-map (GM gets popup)

### ⚠️ IMPORTANT — Apostrophes in Dart strings

**Always use double-quoted strings** (`"..."`) for any description text containing Italian apostrophes (`'`).
Using single-quoted strings with `'` inside causes a parse error.

```dart
// WRONG — breaks the Dart parser:
description: 'L'acqua proviene da...',

// CORRECT — use double quotes:
description: "L'acqua proviene da...",
```

### Template for adding a new location:

```dart
// In scene_registry.dart, add to the Map:
'my_new_location_id': SceneConfig(
  mapId: 'my_new_location_id',
  defaultBackground: 'assets/images/my_location_bg.jpg',
  defaultOverlay: SceneOverlay.none,  // or .smoke or .sunlight
  scenes: [
    // Scene 0: cinematic intro + optional handout + optional statblock
    SceneData(
      gmNotes: GmNotesData(
        sectionTitle: 'NOME SEZIONE',
        narrative: 'Testo narrativo in corsivo...',
        readAloud: 'Testo da leggere ai giocatori...',
        bodyText: 'Note aggiuntive GM...',
      ),
    ),
    // Scene 1: handout + statblock NPC
    SceneData(
      handout: HandoutData(
        title: 'NOME NPC',
        asset: 'assets/images/npc_portrait.jpg',
      ),
      gmStatBlock: StatBlockData(
        name: 'NOME NPC',
        description: 'Descrizione...',
        // StatEntry order matters for compact layout:
        // stats[0]=Movimento, [1]=DannoBonus, [2]=PF, [3]=Armatura, [4]=PV
        stats: [StatEntry('Movimento','10'), StatEntry('Danno Bonus FOR','+D4'),
                StatEntry('PF','12'), StatEntry('Armatura','Cuoio (2)'), StatEntry('PV','10')],
        skills: [StatEntry('Combattimento', '14')],
        abilities: ['Abilità speciale'],
        weapons: [WeaponEntry('Spada', '14', '2D6')],
      ),
    ),
    // Scene 2: interactive sub-location map (see pin workflow below)
    SceneData(
      subMapAsset: 'assets/images/my_location_map.jpg',
      mapPins: [
        MapPinData(label:'1', name:'Nome luogo', description:"Descrizione GM.", xFraction:0.5, yFraction:0.5),
        // ... più pin
      ],
    ),
  ],
),

// Also add to mock_sync.dart _sceneMaxIndex:
'my_new_location_id': 2,  // = scenes.length - 1
```

Also add a pin in `overworld_map_view.dart` pointing to the new mapId.

---

## 🗺️ Workflow ottimizzato per le sottomappe (MIN TOKEN)

> Aggiungere una nuova sottomappa richiede **solo 3 passi** — nessuna esplorazione di file.

### Passo 1 — Genera la mappa (se necessario)

Usa `generate_image` con un prompt dettagliato. Copia il file in `assets/images/`.

### Passo 2 — Aggiungi le coordinate pin in `assets/submaps/pin_coords.json`

```json
"nome_location_id": [
  { "label": "1",  "name": "Cancello",  "x": 0.50, "y": 0.84 },
  { "label": "2",  "name": "Locanda",   "x": 0.35, "y": 0.60 }
]
```

Le coordinate `x`/`y` sono frazioni 0.0–1.0 dell'immagine (0,0 = angolo top-left).
**Stima iniziale** delle posizioni guardando l'immagine: raffina dopo build se necessario.

### Passo 3 — In scene_registry.dart usa la lista pin compatta

```dart
SceneData(
  subMapAsset: 'assets/images/nome_location_map.jpg',
  mapPins: [
    MapPinData(label:'1', name:'Cancello', xFraction:0.50, yFraction:0.84),
    MapPinData(label:'2', name:'Locanda',  xFraction:0.35, yFraction:0.60),
  ],
),
```

Per le descrizioni GM (opzionali) usa **SEMPRE doppi apici** se il testo ha apostrofi:
```dart
description: "L'acqua proviene da...",  // CORRETTO
```

### Calibrazione coordinate pin

Dopo il build, se i pin non sono sui numeri giusti della mappa:
1. Apri `assets/submaps/pin_coords.json` — aggiusta `x` e `y`
2. Aggiorna le stesse coordinate in `scene_registry.dart` (stesso valore)
3. Rebuild

---

## Sync system

- `changeActiveMap(mapId)` → broadcasts to all clients, resets sceneIndex to 0
- `revealHandout(mapId)` → increments sceneIndex (capped by `_sceneMaxIndex`)
- `hideHandout(mapId)` → decrements sceneIndex
- All state lives in `GameRoom` model, distributed via `notifyListeners()`
- Players see scene changes automatically via `Provider.of<VttSyncService>`

## Build & run

```powershell
# Assicurati che Flutter e MinGit siano nel PATH:
$env:PATH = "C:\Users\eleon\dev\flutter\bin;C:\Users\eleon\dev\mingit\cmd;$env:PATH"

# Build web (pubspec.yaml include già intere directory assets/images/, assets/maps/, assets/submaps/, assets/data/):
flutter build web

# Serve locally (multi-thread dual-stack IPv4+IPv6 con API /api/room/[code] persistita in sessions/):
python serve.py
```

---

## 🏰 Workflow Avanzato per Dungeon Multi-Stanza + Mappa Interattiva (Modello Caverna dell'Oracolo)

Quando si costruisce un nuovo dungeon con più stanze e una mappa tattica dedicata (come `caverna_oracolo`), seguire questo schema standard:

### 1. Registrazione Scene & Navigazione Segreta GM (`scene_registry.dart` + `mock_sync.dart`)
- Registrare il dungeon in `sceneRegistry` con `mapId: '<dungeon_id>'` e aggiornare `_sceneMaxIndex['<dungeon_id>'] = scenes.length - 1` in `mock_sync.dart`.
- Aggiungere `case '<dungeon_id>': return "Nome Dungeon";` in `_getSubMapName` (`sub_map_view.dart`).
- **Testo segreto GM**: usare `readAloud` per il titolo/descrizione iniziale della stanza e `bodyText` per i punti elenco `✦` segreti del GM.
- **Pulsanti visibili SOLO al GM** (viola, invisibili ai giocatori): inserirli sempre in `gmActions: [DirectionButtonData(...)]` invece che in `directions`.
- **Azioni speciali GM** (intercettate in `onSelectDirection` di `sub_map_view.dart`):
  - **Tiro Evento Casuale (D10)**: `DirectionButtonData(label: "Tira evento casuale", targetSceneIndex: currentIdx, icon: Icons.casino)` -> apre un `AlertDialog` animato locale al GM con la tabella dell'area.
  - **Toggle Sfondo Sincronizzato** (es. `"Rivela Matriarca"` / `"Nascondi Matriarca"`): usa `room.revealedHandouts['<key>'] == 1` con `revealHandout` / `hideHandout` per cambiare l'immagine di sfondo in tempo reale a GM e giocatori.
  - **Uscita verso altra mappa Overworld**: `actionLabel` intercettato per chiamare `syncService.changeActiveMap('<target_map_id>')`.

### 2. Mappa Full-Art HD del Dungeon + Bollini Numerati Trascinabili
1. **Immagine mappa HD**: Usare `image-generator` sull'immagine sorgente per rimuovere eventuale testo stampato e riempire la pergamena in 16:9 HD full-art (`assets/images/<dungeon>_mappa.jpg`).
2. **Scena Mappa**: Aggiungere la mappa come ultima scena (`mapSceneIndex = scenes.length - 1`) in `scene_registry.dart`.
3. **Pulsante "VAI ALLA MAPPA" / "TORNA ALLA SCENA"** (in basso a sinistra in `sub_map_view.dart`):
   - Salvare l'ultima stanza visitata in una proprietà `static int last<Dungeon>SceneIndex = 0;` su `SubMapView` (così resiste anche ai cambi di tab).
   - Quando `sceneIndex == mapSceneIndex`:
     - Il pulsante in basso a sinistra mostra **"TORNA ALLA SCENA"** e riporta a `last<Dungeon>SceneIndex`.
     - Anche la freccia `<-` in AppBar torna a `last<Dungeon>SceneIndex` (mentre dalle altre stanze del dungeon torna a `'overworld'`).
     - Nascondere `gmSceneControls` (`SCENA PREC.`) su `sceneIndex == mapSceneIndex` per evitare ridondanza.
4. **Bollini Numerati Trascinabili e Isolati per Mappa**:
   - Renderizzare la mappa dentro `InteractiveViewer` -> `AspectRatio(aspectRatio: 16 / 9)` -> `LayoutBuilder` -> `Stack`.
   - Definire i bollini di default come `List<MapNode>` con `subMapId: '<dungeon>_mappa'` e `targetSubMap: '<sceneIndex>'` (supportando anche più bollini con lo stesso numero, es. `3a`, `3b`, `3c` o `5a`, `5b`).
   - Al `onPanUpdate` aggiornare un offset locale fluido; al `onPanEnd` salvare tramite `syncService.updateMapNodes([...otherNodes, ...updatedPins])` filtrando `n.subMapId != '<dungeon>_mappa'` per non toccare mai i bollini delle altre mappe.
   - Al `onTap` (solo GM): salvare `last<Dungeon>SceneIndex = targetIdx` e navigare con `syncService.changeActiveMap('<dungeon_id>', sceneIndex: targetIdx)`.

### 3. Isolamento Comandi Top-Bar
- Freccia `<-` AppBar: torna a `'villaggio_orlo'` solo se `subMapId.startsWith('orlo_') || subMapId.startsWith('locanda_tre_cervi')`; tutte le altre mappe tornano a `'overworld'`.
- Pulsanti specifici di una zona (`IL CAVALCAWARG`, `RIPRISTINA MAPPA` su `sentiero_iniziale`; `SIMBOLO MALADÛK` su `sentiero_iniziale` e `caverna_oracolo`) vanno sempre filtrati per `widget.subMapId`.

## Key conventions

- Colors: `kGold = #dfc48c`, `kDragonRed = #8a1c1c`, `kDarkBg = #141210`, `kPanelBg = #181513`
- Fonts: Cinzel (headings/titles), serif inline (read-aloud boxes)
- GM panel is always 450px wide, right side of screen
- `withOpacity()` is deprecated — use `.withValues(alpha: x)` for new code
- Animations: `AnimatedSmokeOverlay`, `AnimatedSunlightOverlay` are in `sub_map_view.dart`
- StatBlock layout: stats[0]=Movimento, [1]=DannoBonus, [2]=PF, [3]=Armatura, [4]=PV (ordine conta per layout compatto)

## Files NOT to touch for content changes

- `sub_map_view.dart` — only for structural/UI fixes
- `scene_engine.dart` — only if adding new widget capabilities
- `vtt_scene_widgets.dart` — only if adding new UI primitives
- `mock_sync.dart` — only the `_sceneMaxIndex` map needs updating when adding locations
- `assets/submaps/pin_coords.json` — reference for pin coordinates (human-readable, not loaded at runtime)
