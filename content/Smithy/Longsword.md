# Longsword Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has four stats:

- **Damage Dice** — replaces the base 1d10 from your class.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

**Spirit Gauge:** The Longsword maintains a Spirit Gauge that fills as you land hits. When the gauge is full you can spend it on Spirit Blade combos, which deal bonus damage and advance the gauge level (White → Yellow → Red). Higher gauge levels add a flat damage bonus to all attacks. The gauge drains if you sheathe the weapon or take heavy damage. Full gauge rules are in the [[Longsword]] class file.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Glavenus), and eight Elder Dragon or Apex trees that open at Master tier.

---

## Gate System

Every monster-specific branch is gated by a **rare drop** — a low-chance material obtainable only from hunting that monster. Common materials (scales, hide, claws) let you forge the entry weapon. The rare drop lets you advance.

Rare gate items are marked **★** in the materials column. You cannot forge that weapon without it regardless of other materials.

**Escalating rarity within each branch:**
- Branch entry (Veteran): common drops only — no gate
- Mid-branch (Master): ★ uncommon rare — Plate, Ruby, or unique part
- Branch cap (Sapphire★): ★ Gem — the rarest drop, always low percentage

Ore and Bone baseline upgrades use only ore or bone materials with no rare gate.

---

## Active Skill

### Soaring Kick

_Longsword • 3 AP • Cooldown 3 rounds_

You use the flat of your blade to launch off the monster's flank, redirecting your momentum into a sky-high position before dropping back in with your full weight behind the next slash.

**Effect:** You lunge at the monster and propel yourself into an aerial position. Your next attack this turn is treated as airborne and flows directly into a **Spirit Blade Combo** without paying the initiation AP cost. The Spirit Blade Combo's first hit also gains **+10 Affinity** from the aerial momentum.

*The Long Sword is always looking for the next entry into the combo. Soaring Kick is the one you do not need the monster's permission to start.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef dragon  fill:#1a0a0a,stroke:#5a2020,color:#c06060

subgraph ORE["ORE TREE"]
  IronKatanaI["Iron Katana I -- 1d8 | -- | 0%"]
  IronKatanaII["Iron Katana II -- 1d8 | -- | 0%"]
  IronKatanaIII["Iron Katana III -- 1d10 | -- | 0%"]
  EagerCleaverI["Eager Cleaver I -- 1d10 | -- | 0%"]
  DecimationClawI["Decimation Claw I -- 2d6 | -- | 0% | Slot1"]
  DecimationClawII["Decimation Claw II -- 2d8 | -- | 0% | Slot2"]

  ThunderSlashI["Thunder Slash I -- 1d10 | Thunder5 | 0%"]
  StormSlashI["Storm Slash I -- 2d6 | Thunder10 | +5% | Slot1"]
  StormSlashII["Storm Slash II -- 2d8 | Thunder15 | +10% | Slot2"]

  FrostEdgeI["Frost Edge I -- 1d10 | Ice5 | +5%"]
  BlizzardSlashI["Blizzard Slash I -- 2d6 | Ice10 | +10% | Slot1"]
  BlizzardSlashII["Blizzard Slash II -- 2d8 | Ice15 | +15% | Slot1"]
  GlacialGlaive["Glacial Glaive -- 2d8 | Ice18 | +20%"]

  DarkClawI["Dark Claw I -- 1d10 | Dragon5 | -10%"]
  ReaverCalamityI["Reaver Calamity I -- 2d6 | Dragon10 | 0% | Slot1"]
  ReaverCalamityII["Reaver Calamity II -- 2d8 | Dragon15 | +5% | Slot2"]

  IronKatanaI --> IronKatanaII --> IronKatanaIII
  IronKatanaIII --> EagerCleaverI --> DecimationClawI --> DecimationClawII
  IronKatanaIII --> ThunderSlashI --> StormSlashI --> StormSlashII
  IronKatanaIII --> FrostEdgeI --> BlizzardSlashI
  BlizzardSlashI --> BlizzardSlashII
  BlizzardSlashI --> GlacialGlaive
  IronKatanaIII --> DarkClawI --> ReaverCalamityI --> ReaverCalamityII
end

class IronKatanaI,IronKatanaII,IronKatanaIII,EagerCleaverI,DecimationClawI,DecimationClawII raw
class ThunderSlashI,StormSlashI,StormSlashII thunder
class FrostEdgeI,BlizzardSlashI,BlizzardSlashII,GlacialGlaive ice
class DarkClawI,ReaverCalamityI,ReaverCalamityII dragon
```

> **Node key:** Name -- Dmg Dice | Element | Affinity | Slots

---

## Bone Tree

```mermaid
graph TD

classDef bone   fill:#141008,stroke:#4a4020,color:#c0a870
classDef raw    fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef fire   fill:#180e06,stroke:#6a3020,color:#e07040
classDef poison fill:#0e0a18,stroke:#3a2a50,color:#b070e0
classDef blast  fill:#1a1008,stroke:#5a3a18,color:#d08030
classDef sleep  fill:#0a0a18,stroke:#2a2060,color:#8080d0

subgraph BONE["BONE TREE"]
  BoneKatanaI["Bone Katana I -- 1d8 | -- | 0%"]
  BoneKatanaII["Bone Katana II -- 1d8 | -- | 0%"]
  BoneKatanaIII["Bone Katana III -- 1d10 | -- | 0%"]

  DiablosGlaiveI["Diablos Glaive I -- 1d10 | -- | -25%"]
  DiablosBladeI["Diablos Blade I -- 2d6 | -- | -25% | Slot1"]
  TrueDiablosGlaive["True Diablos Glaive -- 2d8 | -- | -30% | Slot1"]

  RathalosBladeI["Rathalos Blade I -- 1d10 | Fire5 | -10%"]
  RathalosGlaiveI["Rathalos Glaive I -- 2d6 | Fire10 | 0% | Slot2"]
  RathalosGlaiveII["Rathalos Glaive II -- 2d8 | Fire15 | +5% | Slot2"]

  PukeiSaberI["Pukei Saber I -- 1d10 | Poison20 | +5%"]
  PukeiBladeI["Pukei Blade I -- 2d6 | Poison50 | +10% | Slot1"]
  PukeiBladeII["Pukei Blade II -- 2d8 | Poison80 | +10% | Slot1"]

  BrachyGlaiveI["Brachy Glaive I -- 1d10 | Blast20 | -5%"]
  BrachyBladeI["Brachy Blade I -- 2d6 | Blast40 | 0% | Slot1"]
  BrachydiosGlaive["Brachydios Glaive -- 2d8 | Blast60 | 0% | Slot2"]

  KhezuGlaiveI["Khezu Glaive I -- 1d10 | Sleep20 | -5%"]
  KhezuBladeI["Khezu Blade I -- 2d6 | Sleep40 | 0% | Slot1"]
  KhezuNetGlaive["Khezu Net Glaive -- 2d8 | Sleep70 | 0% | Slot1"]

  BoneKatanaI --> BoneKatanaII --> BoneKatanaIII
  BoneKatanaIII --> DiablosGlaiveI --> DiablosBladeI --> TrueDiablosGlaive
  BoneKatanaIII --> RathalosBladeI --> RathalosGlaiveI --> RathalosGlaiveII
  BoneKatanaIII --> PukeiSaberI --> PukeiBladeI --> PukeiBladeII
  BoneKatanaIII --> BrachyGlaiveI --> BrachyBladeI --> BrachydiosGlaive
  BoneKatanaIII --> KhezuGlaiveI --> KhezuBladeI --> KhezuNetGlaive
end

class BoneKatanaI,BoneKatanaII,BoneKatanaIII bone
class DiablosGlaiveI,DiablosBladeI,TrueDiablosGlaive raw
class RathalosBladeI,RathalosGlaiveI,RathalosGlaiveII fire
class PukeiSaberI,PukeiBladeI,PukeiBladeII poison
class BrachyGlaiveI,BrachyBladeI,BrachydiosGlaive blast
class KhezuGlaiveI,KhezuBladeI,KhezuNetGlaive sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity with a spirit gauge synergy. Fast attacks fill the gauge quickly, and Phantom Spirit lets a perfect counter vault straight to Red Spirit.

**Weapon Property — Phantom Spirit:** When you land a successful Foresight Slash counter while the Spirit Gauge is at Yellow or higher, the gauge immediately advances to Red and refills completely. Usable once per combat encounter.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  PhantomKatanaI["Phantom Katana I -- 1d10 | -- | +20% | Slot1"]
  TruePhantomKatanaI["True Phantom Katana I -- 2d6 | -- | +25% | Slot2"]
  TruePhantomKatanaII["True Phantom Katana II -- 2d8 | -- | +30% | Slot2"]
  PhantomKatanaI --> TruePhantomKatanaI --> TruePhantomKatanaII
end

class PhantomKatanaI,TruePhantomKatanaI,TruePhantomKatanaII narga
```

> Phantom Katana I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Glavenus Tree

Fire element. The Longsword naturally extends into Glavenus's tail-sharpening fantasy — the Whetstone Burst property rewards the Helm Breaker finisher with a fire spike.

**Weapon Property — Whetstone Burst:** When you land a Helm Breaker finisher (the spirit combo capstone), double the fire element bonus for that single attack. The doubling applies before any elemental multipliers from weakness or Decorations.

```mermaid
graph TD
classDef glav fill:#180e06,stroke:#6a3020,color:#e07040

subgraph GLAV["GLAVENUS TREE"]
  GlavenusBladeI["Glavenus Blade I -- 1d10 | Fire5 | 0% | Slot1"]
  AcidicBladeI["Acidic Blade I -- 2d6 | Fire10 | 0% | Slot2"]
  TrueGlavenusBlade["True Glavenus Blade -- 2d8 | Fire15 | +5% | Slot2"]
  GlavenusBladeI --> AcidicBladeI --> TrueGlavenusBlade
end

class GlavenusBladeI,AcidicBladeI,TrueGlavenusBlade glav
```

> Glavenus Blade I is its own entry point at Veteran tier. Hunting Acidic Glavenus (for Acidic Blade I) is a separate hunt requirement from standard Glavenus.

---

## Elder Dragon and Apex Trees

Unlocked at **Master** tier. Each requires the named monster to have been hunted before the base weapon can be forged. These trees do not connect to the Ore or Bone trees.

Rajang is not an Elder Dragon but its weapons open at Master tier due to the difficulty of the hunt.

```mermaid
graph TD

classDef dragon    fill:#1a0a0a,stroke:#5a2020,color:#c06060
classDef ruiner    fill:#2a0a0a,stroke:#702828,color:#e07070
classDef blast     fill:#1a1008,stroke:#5a3a18,color:#d08030
classDef wind      fill:#0a1414,stroke:#204040,color:#60c8c0
classDef effluvium fill:#141408,stroke:#404020,color:#a8a840
classDef velk      fill:#0a1020,stroke:#203060,color:#70a8e0
classDef nami      fill:#080e18,stroke:#102848,color:#60c0ff
classDef rajang    fill:#180c00,stroke:#604020,color:#e0a040

subgraph NERG["NERGIGANTE"]
  NergalReaperI["Nergal Reaper I -- 2d6 | Dragon12 | -20% | Slot1"]
  NergalReaperII["Nergal Reaper II -- 2d8 | Dragon20 | -20% | Slot2"]
  NergalReaperI --> NergalReaperII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerReaperI["Ruiner Reaper I -- 2d6 | Dragon12 | -25% | Slot1"]
  RuinerReaperII["Ruiner Reaper II -- 2d8 | Dragon20 | -20% | Slot2"]
  RuinerReaperI --> RuinerReaperII
end

subgraph TEO["TEOSTRA"]
  FlameTempestI["Flame Tempest I -- 2d6 | Fire12+Blast | +15% | Slot1"]
  FlameTempestII["Flame Tempest II -- 2d8 | Fire20+Blast | +20% | Slot2"]
  FlameTempestI --> FlameTempestII
end

subgraph KD["KUSHALA DAORA"]
  DaorasFangI["Daora's Fang I -- 2d6 | Ice12 | +25% | Slot1"]
  DaorasFangII["Daora's Fang II -- 2d8 | Ice20 | +30% | Slot2"]
  DaorasFangI --> DaorasFangII
end

subgraph VH["VAAL HAZAK"]
  VaalBladeI["Vaal Blade I -- 2d6 | Effluvium40 | -5% | Slot1"]
  VaalBladeII["Vaal Blade II -- 2d8 | Effluvium80 | 0% | Slot2"]
  VaalBladeI --> VaalBladeII
end

subgraph VELK["VELKHANA"]
  VelkGlaiveI["Velk Glaive I -- 2d6 | Ice12 | -5% | Slot1"]
  KeltusGlaive["Keltus Glaive -- 2d8 | Ice20 | 0% | Slot2"]
  VelkGlaiveI --> KeltusGlaive
end

subgraph NAMI["NAMIELLE"]
  NamielleGlaiveI["Namielle Glaive I -- 2d6 | Water12 | +5% | Slot1"]
  LightbreakGlaive["Lightbreak Glaive -- 2d8 | Water20 | +10% | Slot2"]
  NamielleGlaiveI --> LightbreakGlaive
end

subgraph RAJ["RAJANG"]
  RajangGlaiveI["Rajang Glaive I -- 2d6 | Thunder12 | 0% | Slot1"]
  TrueRajangGlaive["True Rajang Glaive -- 2d8 | Thunder20 | +5% | Slot2"]
  RajangGlaiveI --> TrueRajangGlaive
end

class NergalReaperI,NergalReaperII dragon
class RuinerReaperI,RuinerReaperII ruiner
class FlameTempestI,FlameTempestII blast
class DaorasFangI,DaorasFangII wind
class VaalBladeI,VaalBladeII effluvium
class VelkGlaiveI,KeltusGlaive velk
class NamielleGlaiveI,LightbreakGlaive nami
class RajangGlaiveI,TrueRajangGlaive rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional slashing damage attack at no AP cost. A Foresight Slash counter that kills and breaks a part triggers Deathfang. The bonus attack does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc and requires no action.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. Spirit Blade combos still apply their gauge level bonus normally — Primal Fury stacks on top. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Iron Katana I | Apprentice | 1d8 | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron Katana II | Novice | 1d8 | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron Katana III | Novice | 1d10 | — | 0% | 0 | — | Dragonite ×2, Machalite ×3 |
| Eager Cleaver I | Veteran | 1d10 | — | 0% | 0 | — | Carbalite ×2, Fucium ×2 |
| Decimation Claw I | Master | 2d6 | — | 0% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Decimation Claw II | Sapphire★ | 2d8 | — | 0% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder Slash I | Veteran | 1d10 | ⚡ 5 | 0% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Storm Slash I | Master | 2d6 | ⚡ 10 | +5% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Storm Slash II | Sapphire★ | 2d8 | ⚡ 15 | +10% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Edge I | Veteran | 1d10 | ❄ 5 | +5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Blizzard Slash I | Master | 2d6 | ❄ 10 | +10% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Blizzard Slash II | Sapphire★ | 2d8 | ❄ 15 | +15% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Glaive | Sapphire★ | 2d8 | ❄ 18 | +20% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Dark Claw I | Veteran | 1d10 | Dragon 5 | −10% | 0 | — | Machalite ×2, Elder Dragon Blood ×2 |
| Reaver Calamity I | Master | 2d6 | Dragon 10 | 0% | 1 | ★ Elder Dragon Bone ×2 | Dragonvein Crystal ×2, Dragonite ×4 |
| Reaver Calamity II | Sapphire★ | 2d8 | Dragon 15 | +5% | 2 | ★ Xeno Jiiva Gem ×1 | Elder Dragon Blood ×3, Dragonvein Crystal ×3 |

> **Ice fork:** Blizzard Slash II and Glacial Glaive both branch from Blizzard Slash I. Blizzard Slash II keeps Slot1 at lower element. Glacial Glaive is the highest ice element in the Ore tree with the best affinity, but zero slots.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Bone Katana I | Apprentice | 1d8 | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Katana II | Novice | 1d8 | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Katana III | Novice | 1d10 | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Glaive I | Veteran | 1d10 | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Blade I | Master | 2d6 | — | −25% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Glaive | Sapphire★ | 2d8 | — | −30% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rathalos Blade I | Veteran | 1d10 | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rathalos Glaive I | Master | 2d6 | 🔥 10 | 0% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Rathalos Glaive II | Sapphire★ | 2d8 | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Saber I | Veteran | 1d10 | Psn 20 | +5% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Blade I | Master | 2d6 | Psn 50 | +10% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Blade II | Sapphire★ | 2d8 | Psn 80 | +10% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Glaive I | Veteran | 1d10 | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Blade I | Master | 2d6 | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Glaive | Sapphire★ | 2d8 | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Glaive I | Veteran | 1d10 | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Blade I | Master | 2d6 | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Net Glaive | Sapphire★ | 2d8 | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Phantom Katana I | Veteran | 1d10 | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Phantom Katana I | Master | 2d6 | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Phantom Katana II | Sapphire★ | 2d8 | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Glavenus Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Glavenus Blade I | Veteran | 1d10 | 🔥 5 | 0% | 1 | — | Glavenus Scale ×3, Glavenus Tail ×2 |
| Acidic Blade I | Master | 2d6 | 🔥 10 | 0% | 2 | ★ Glavenus Plate ×1 | Glavenus Scale ×4, A. Glavenus Scale ×3 |
| True Glavenus Blade | Sapphire★ | 2d8 | 🔥 15 | +5% | 2 | ★ Glavenus Gem ×1 | A. Glavenus Tail ×1, Glavenus Scale+ ×3 |

> Acidic Blade I requires Acidic Glavenus specifically. Standard Glavenus materials cannot substitute for the Master gate. Hunting both variants is required to cap this line.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Nergal Reaper I | Master | 2d6 | Dragon 12 | −20% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Nergal Reaper II | Sapphire★ | 2d8 | Dragon 20 | −20% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Reaper I | Master | 2d6 | Dragon 12 | −25% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Reaper II | Sapphire★ | 2d8 | Dragon 20 | −20% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Flame Tempest I | Master | 2d6 | 🔥 12+Blast | +15% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Flame Tempest II | Sapphire★ | 2d8 | 🔥 20+Blast | +20% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora's Fang I | Master | 2d6 | ❄ 12 | +25% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora's Fang II | Sapphire★ | 2d8 | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Blade I | Master | 2d6 | Effluvium 40 | −5% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Vaal Blade II | Sapphire★ | 2d8 | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velk Glaive I | Master | 2d6 | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Glaive | Sapphire★ | 2d8 | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Glaive I | Master | 2d6 | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Glaive | Sapphire★ | 2d8 | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Glaive I | Master | 2d6 | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Glaive | Sapphire★ | 2d8 | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Spirit Gauge and weapon choice.** The gauge fills faster with longer combo strings. High-element weapons (Pukei Blade II, Rathalos Glaive II) reward you for staying in the same combo — each Spirit Blade hit stacks element buildup on top of the gauge progression. Raw weapons (Decimation Claw II, True Diablos Glaive) maximize the bonus damage on Spirit Blade levels themselves.

**Phantom Spirit timing.** The Foresight Slash counter is a 0-cost reversal; landing it at Yellow Spirit vaults you to Red immediately. This is roughly equivalent to landing fifteen standard hits' worth of gauge fills in one move. Best paired with high-affinity weapons (True Phantom Katana II at +30%) so the counter itself has a meaningful chance to crit.

**Whetstone Burst + Rathalos.** If you have the Glavenus tree but want maximum fire damage, note that Flame Tempest II (Teostra) carries Fire+Blast and higher raw. Whetstone Burst makes True Glavenus Blade competitive by doubling the fire on the Helm Breaker finisher specifically — it is a burst mechanic, not a sustained output mechanic.

**True Diablos Glaive** has the highest raw in the Bone tree at 2d8, but −30% Affinity is the worst penalty in the roster. Spirit Blade levels already add flat damage bonuses; the negative affinity competes against those bonuses. Pair with Resentment Decorations.

**Flame Tempest II** is the only Teostra weapon where both Fire and Blast apply on every hit. In extended fights, Blast thresholds detonate multiple times — keep fire weaknesses and Blast timing in mind when selecting this for a specific hunt.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit, accelerating the target's Iceblight onset alongside the ice element. Velk Glaive I has modest stats by Master tier; Keltus Glaive at Sapphire is competitive on ice-weak targets.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies without exception across all trees.
