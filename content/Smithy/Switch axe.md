# Switch Axe Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Sword/Axe Dice** — Sword Mode uses the first die (smaller); Axe Mode uses the second (larger). Phial effects only activate in Sword Mode. See [[Switch axe]] for mode-switching rules.
- **Phial** — the bonus effect active in Sword Mode. Power adds +15% raw damage. Element amplifies elemental damage. Para/Poison/Exhaust build their respective status on each Sword Mode hit. Dragon adds Dragon element in Sword Mode.
- **Element / Status** — flat bonus added after the dice roll on all hits. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Zinogre), and eight Elder Dragon or Apex trees that open at Master tier.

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

### Invincible Gambit

_Switch Axe • 3 AP • Cooldown 4 rounds_

You enter a brief frenzy, moving through attacks that should stop you entirely.

**Effect:** For **1 round** you cannot be interrupted, staggered or knocked back by any attack regardless of their power. At the end of this round make one **Sword Mode** attack dealing **2d10 + Proficiency Bonus** slashing damage plus your current phial effect. This final attack rolls the D100 Affinity check as normal.

You still take full damage from all attacks during the frenzy — Invincible Gambit makes you unmoveable, not untouchable.

*It does not protect you. It just refuses to let anything slow you down. There is a difference and it matters.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronAxeI["Iron Axe I -- 1d6/1d8 | Power | -- | 0%"]
  IronAxeII["Iron Axe II -- 1d6/1d8 | Power | -- | 0%"]
  IronAxeIII["Iron Axe III -- 1d8/1d10 | Power | -- | 0%"]
  BusterAxeI["Buster Axe I -- 1d8/1d10 | Power | -- | 0%"]
  BusterAxeII["Buster Axe II -- 2d6/2d8 | Power | -- | 0% | Slot1"]
  ChromeAxe["Chrome Axe -- 2d8/2d10 | Power | -- | 0% | Slot2"]

  ThunderAxeI["Thunder Axe I -- 1d6/1d8 | Element | Thunder5 | -5%"]
  StormAxe["Storm Axe -- 2d4/2d6 | Element | Thunder10 | 0% | Slot1"]
  VoltSlicer["Volt Slicer -- 2d6/2d8 | Element | Thunder15 | +5% | Slot2"]

  FrostAxeI["Frost Axe I -- 1d6/1d8 | Element | Ice5 | -5%"]
  FrostAxeII["Frost Axe II -- 2d4/2d6 | Element | Ice10 | 0% | Slot1"]
  IceSlicer["Ice Slicer -- 2d6/2d8 | Element | Ice15 | 0% | Slot1"]
  GlacialAxe["Glacial Axe -- 2d8/2d10 | Element | Ice18 | +15%"]

  JagrasAxeI["Jagras Axe I -- 1d6/1d8 | Para | Para20 | -15%"]
  JagrasAxeII["Jagras Axe II -- 2d4/2d6 | Para | Para40 | -15% | Slot2"]
  AcidSlicer["Acid Slicer -- 2d6/2d8 | Para | Para70 | -10% | Slot2"]

  IronAxeI --> IronAxeII --> IronAxeIII
  IronAxeIII --> BusterAxeI --> BusterAxeII --> ChromeAxe
  IronAxeIII --> ThunderAxeI --> StormAxe --> VoltSlicer
  IronAxeIII --> FrostAxeI --> FrostAxeII
  FrostAxeII --> IceSlicer
  FrostAxeII --> GlacialAxe
  IronAxeIII --> JagrasAxeI --> JagrasAxeII --> AcidSlicer
end

class IronAxeI,IronAxeII,IronAxeIII,BusterAxeI,BusterAxeII,ChromeAxe raw
class ThunderAxeI,StormAxe,VoltSlicer thunder
class FrostAxeI,FrostAxeII,IceSlicer,GlacialAxe ice
class JagrasAxeI,JagrasAxeII,AcidSlicer para
```

> **Node key:** Name -- Sword/Axe Dice | Phial | Element | Affinity | Slots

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
  BoneAxeI["Bone Axe I -- 1d6/1d8 | Para | -- | 0%"]
  BoneAxeII["Bone Axe II -- 1d6/1d8 | Para | -- | 0%"]
  BoneAxeIII["Bone Axe III -- 1d8/1d10 | Para | -- | 0%"]

  DiablosAxeI["Diablos Axe I -- 1d8/1d10 | Power | -- | -30%"]
  DiablosSlicer["Diablos Slicer -- 2d6/2d8 | Power | -- | -30% | Slot1"]
  TrueDiablosAxe["True Diablos Axe -- 2d8/2d10 | Power | -- | -35% | Slot1"]

  RathAxeI["Rath Axe I -- 1d6/1d8 | Element | Fire5 | -10%"]
  RathSlicerI["Rath Slicer I -- 2d4/2d6 | Element | Fire10 | -5% | Slot2"]
  RathSlicerII["Rath Slicer II -- 2d6/2d8 | Element | Fire15 | +5% | Slot2"]

  PukeiAxeI["Pukei Axe I -- 1d6/1d8 | Poison | Poison20 | -10%"]
  PukeiSlicer["Pukei Slicer -- 2d4/2d6 | Poison | Poison50 | -5% | Slot1"]
  PukeiDemolisher["Pukei Demolisher -- 2d6/2d8 | Poison | Poison90 | 0% | Slot1"]

  BrachyAxeI["Brachy Axe I -- 1d6/1d8 | Power | Blast20 | -5%"]
  BrachySlicer["Brachy Slicer -- 2d4/2d6 | Power | Blast40 | 0% | Slot1"]
  BrachydiosAxe["Brachydios Axe -- 2d6/2d8 | Power | Blast60 | 0% | Slot2"]

  KhezuAxeI["Khezu Axe I -- 1d6/1d8 | Element | Sleep20 | -5%"]
  KhezuSlicer["Khezu Slicer -- 2d4/2d6 | Element | Sleep40 | 0% | Slot1"]
  KhezuWebAxe["Khezu Web Axe -- 2d6/2d8 | Element | Sleep70 | 0% | Slot1"]

  BoneAxeI --> BoneAxeII --> BoneAxeIII
  BoneAxeIII --> DiablosAxeI --> DiablosSlicer --> TrueDiablosAxe
  BoneAxeIII --> RathAxeI --> RathSlicerI --> RathSlicerII
  BoneAxeIII --> PukeiAxeI --> PukeiSlicer --> PukeiDemolisher
  BoneAxeIII --> BrachyAxeI --> BrachySlicer --> BrachydiosAxe
  BoneAxeIII --> KhezuAxeI --> KhezuSlicer --> KhezuWebAxe
end

class BoneAxeI,BoneAxeII,BoneAxeIII bone
class DiablosAxeI,DiablosSlicer,TrueDiablosAxe raw
class RathAxeI,RathSlicerI,RathSlicerII fire
class PukeiAxeI,PukeiSlicer,PukeiDemolisher poison
class BrachyAxeI,BrachySlicer,BrachydiosAxe blast
class KhezuAxeI,KhezuSlicer,KhezuWebAxe sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity with Power Phial. The consistency option over True Diablos Axe's raw ceiling.

**Weapon Property — Phantom Slash:** After a successful dodge, the next Sword Mode attack is made with advantage on the damage roll. Stacks with Tenderize — a dodged counter into a Tenderized part rolls three dice and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaAxeI["Narga Axe I -- 1d8/1d10 | Power | -- | +20% | Slot1"]
  TrueNargaAxeI["True Narga Axe I -- 2d6/2d8 | Power | -- | +25% | Slot2"]
  TrueNargaAxeII["True Narga Axe II -- 2d8/2d10 | Power | -- | +30% | Slot2"]
  NargaAxeI --> TrueNargaAxeI --> TrueNargaAxeII
end

class NargaAxeI,TrueNargaAxeI,TrueNargaAxeII narga
```

> Narga Axe I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Thunder element with Element Phial. The Voltphial property makes Element Discharge deal Thunder bonus damage regardless of the weapon's actual phial type.

**Weapon Property — Voltphial:** Element Discharge deals an additional +5 Thunder damage regardless of the weapon's phial type. This applies to the Discharge detonation only, not to standard Sword Mode hits.

```mermaid
graph TD
classDef zino fill:#0a0e18,stroke:#304070,color:#80a0e0

subgraph ZINO["ZINOGRE TREE"]
  ZinogreAxeI["Zinogre Axe I -- 1d8/1d10 | Element | Thunder5 | +10% | Slot1"]
  ZinogreSlicer["Zinogre Slicer -- 2d6/2d8 | Element | Thunder10 | +15% | Slot2"]
  VoltphialAxe["Voltphial Axe -- 2d8/2d10 | Element | Thunder15 | +20% | Slot2"]
  ZinogreAxeI --> ZinogreSlicer --> VoltphialAxe
end

class ZinogreAxeI,ZinogreSlicer,VoltphialAxe zino
```

> Zinogre Axe I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalAxeI["Nergal Axe I -- 2d6/2d8 | Dragon | Dragon12 | -30% | Slot1"]
  RuinousAxe["Ruinous Axe -- 2d8/2d10 | Dragon | Dragon20 | -30% | Slot2"]
  NergalAxeI --> RuinousAxe
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerAxeI["Ruiner Axe I -- 2d6/2d8 | Dragon | Dragon12 | -35% | Slot1"]
  RuinerAxeII["Ruiner Axe II -- 2d8/2d10 | Dragon | Dragon20 | -35% | Slot2"]
  RuinerAxeI --> RuinerAxeII
end

subgraph TEO["TEOSTRA"]
  TeostraAxeI["Teostra Axe I -- 2d6/2d8 | Element | Fire12+Blast | +10% | Slot1"]
  TeostraAxeII["Teostra Axe II -- 2d8/2d10 | Element | Fire20+Blast | +15% | Slot2"]
  TeostraAxeI --> TeostraAxeII
end

subgraph KD["KUSHALA DAORA"]
  DaoraAxeI["Daora Axe I -- 2d4/2d6 | Element | Ice12 | +20% | Slot1"]
  DaoraAxeII["Daora Axe II -- 2d6/2d8 | Element | Ice20 | +30% | Slot2"]
  DaoraAxeI --> DaoraAxeII
end

subgraph VH["VAAL HAZAK"]
  VaalAxeI["Vaal Axe I -- 2d6/2d8 | Element | Effluvium40 | -10% | Slot1"]
  DeathStenchAxe["Death Stench Axe -- 2d8/2d10 | Element | Effluvium80 | 0% | Slot2"]
  VaalAxeI --> DeathStenchAxe
end

subgraph VELK["VELKHANA"]
  VelkhanaAxeI["Velkhana Axe I -- 2d4/2d6 | Element | Ice12 | -5% | Slot1"]
  KeltusAxe["Keltus Axe -- 2d6/2d8 | Element | Ice20 | 0% | Slot2"]
  VelkhanaAxeI --> KeltusAxe
end

subgraph NAMI["NAMIELLE"]
  NamielleAxeI["Namielle Axe I -- 2d4/2d6 | Element | Water12 | +5% | Slot1"]
  LightbreakAxe["Lightbreak Axe -- 2d6/2d8 | Element | Water20 | +10% | Slot2"]
  NamielleAxeI --> LightbreakAxe
end

subgraph RAJ["RAJANG"]
  RajangAxeI["Rajang Axe I -- 2d6/2d8 | Power | Thunder12 | 0% | Slot1"]
  TrueRajangAxe["True Rajang Axe -- 2d8/2d10 | Power | Thunder20 | +5% | Slot2"]
  RajangAxeI --> TrueRajangAxe
end

class NergalAxeI,RuinousAxe dragon
class RuinerAxeI,RuinerAxeII ruiner
class TeostraAxeI,TeostraAxeII blast
class DaoraAxeI,DaoraAxeII wind
class VaalAxeI,DeathStenchAxe effluvium
class VelkhanaAxeI,KeltusAxe velk
class NamielleAxeI,LightbreakAxe nami
class RajangAxeI,TrueRajangAxe rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional slashing damage attack at no AP cost. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc and requires no action.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Iron Axe I | Apprentice | 1d6/1d8 | Power | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron Axe II | Novice | 1d6/1d8 | Power | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron Axe III | Novice | 1d8/1d10 | Power | — | 0% | 0 | — | Dragonite ×2, Machalite ×3 |
| Buster Axe I | Veteran | 1d8/1d10 | Power | — | 0% | 0 | — | Carbalite ×2, Fucium ×1 |
| Buster Axe II | Master | 2d6/2d8 | Power | — | 0% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Chrome Axe | Sapphire★ | 2d8/2d10 | Power | — | 0% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder Axe I | Veteran | 1d6/1d8 | Element | ⚡ 5 | −5% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Storm Axe | Master | 2d4/2d6 | Element | ⚡ 10 | 0% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Volt Slicer | Sapphire★ | 2d6/2d8 | Element | ⚡ 15 | +5% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Axe I | Veteran | 1d6/1d8 | Element | ❄ 5 | −5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Frost Axe II | Master | 2d4/2d6 | Element | ❄ 10 | 0% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Ice Slicer | Sapphire★ | 2d6/2d8 | Element | ❄ 15 | 0% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Axe | Sapphire★ | 2d8/2d10 | Element | ❄ 18 | +15% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras Axe I | Veteran | 1d6/1d8 | Para | Para 20 | −15% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Axe II | Master | 2d4/2d6 | Para | Para 40 | −15% | 2 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Slicer | Sapphire★ | 2d6/2d8 | Para | Para 70 | −10% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Ice Slicer and Glacial Axe both branch from Frost Axe II. Ice Slicer keeps a deco slot and neutral affinity. Glacial Axe has Element 18 and positive affinity but zero slots.

> **Thunder cap:** Volt Slicer gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Storm Axe progress.

---

### Bone Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Bone Axe I | Apprentice | 1d6/1d8 | Para | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Axe II | Novice | 1d6/1d8 | Para | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Axe III | Novice | 1d8/1d10 | Para | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Axe I | Veteran | 1d8/1d10 | Power | — | −30% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Slicer | Master | 2d6/2d8 | Power | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Axe | Sapphire★ | 2d8/2d10 | Power | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Axe I | Veteran | 1d6/1d8 | Element | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Slicer I | Master | 2d4/2d6 | Element | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Rath Slicer II | Sapphire★ | 2d6/2d8 | Element | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Axe I | Veteran | 1d6/1d8 | Poison | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Slicer | Master | 2d4/2d6 | Poison | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Demolisher | Sapphire★ | 2d6/2d8 | Poison | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Axe I | Veteran | 1d6/1d8 | Power | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Slicer | Master | 2d4/2d6 | Power | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Axe | Sapphire★ | 2d6/2d8 | Power | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Axe I | Veteran | 1d6/1d8 | Element | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Slicer | Master | 2d4/2d6 | Element | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web Axe | Sapphire★ | 2d6/2d8 | Element | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos Axe requires Black Diablos specifically — a separate hunt from the standard variant.

> **Fire cap:** Rath Slicer II requires Azure Rathalos materials. The Ruby gates Rath Slicer I; the Azure hunt and Gem gate Rath Slicer II.

> **Pukei cap:** Pukei Demolisher requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

---

### Nargacuga Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Narga Axe I | Veteran | 1d8/1d10 | Power | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Axe I | Master | 2d6/2d8 | Power | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Axe II | Sapphire★ | 2d8/2d10 | Power | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Zinogre Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Zinogre Axe I | Veteran | 1d8/1d10 | Element | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Zinogre Slicer | Master | 2d6/2d8 | Element | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Voltphial Axe | Sapphire★ | 2d8/2d10 | Element | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Nergal Axe I | Master | 2d6/2d8 | Dragon | Dragon 12 | −30% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous Axe | Sapphire★ | 2d8/2d10 | Dragon | Dragon 20 | −30% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Axe I | Master | 2d6/2d8 | Dragon | Dragon 12 | −35% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Axe II | Sapphire★ | 2d8/2d10 | Dragon | Dragon 20 | −35% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Axe I | Master | 2d6/2d8 | Element | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Axe II | Sapphire★ | 2d8/2d10 | Element | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Axe I | Master | 2d4/2d6 | Element | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Axe II | Sapphire★ | 2d6/2d8 | Element | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Axe I | Master | 2d6/2d8 | Element | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench Axe | Sapphire★ | 2d8/2d10 | Element | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Axe I | Master | 2d4/2d6 | Element | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Axe | Sapphire★ | 2d6/2d8 | Element | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Axe I | Master | 2d4/2d6 | Element | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Axe | Sapphire★ | 2d6/2d8 | Element | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Axe I | Master | 2d6/2d8 | Power | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Axe | Sapphire★ | 2d8/2d10 | Power | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Phial effects only activate in Sword Mode.** Power adds +15% raw damage. Element amplifies elemental bonus. Para/Poison/Exhaust build their respective status on each Sword Mode hit independently.

**True Diablos Axe** is the raw ceiling at 2d8/2d10 with Power Phial — the highest Axe dice in the standard trees. The −35% affinity penalty demands Affinity Decorations or a build that ignores crits.

**Nargacuga vs. Diablos** — Narga Axe caps at +30% with Power Phial and Phantom Slash for dodge-crit windows. True Diablos Axe has the highest raw but severe affinity penalty. Consistency vs. ceiling.

**Ice fork:** Ice Slicer and Glacial Axe both branch from Frost Axe II. Ice Slicer keeps a deco slot. Glacial Axe has Element 18 and positive affinity but zero slots.

**Voltphial** — the +5 Thunder on Element Discharge is additive with Element Phial's amplification. Running the Zinogre line gives both bonuses on Discharge.

**Teostra Axe II** carries Fire and Blast simultaneously. Element Phial amplifies Fire in Sword Mode. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. See [[Blights]] for Iceblight effects.

**Namielle Thundersurge** applies to melee crits only. Element Discharge detonations do not receive the +20 Thunder bonus.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.
