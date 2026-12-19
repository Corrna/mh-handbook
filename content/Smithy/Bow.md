# Bow Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]] | [[Coating for bow]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Damage Dice** — replaces the base 1d8 from your class.
- **Shot Type** — Rapid (volley of arrows), Pierce (single shaft through multiple hit zones), or Spread (burst across a wide zone). Fixed at forging; see [[Bow]] for combat mechanics.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
- **Affinity** — your crit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

**Coatings** are consumable arrow compounds applied at the start of an attack. Power Coating and Close Range Coating are compatible with every bow in the roster. Elemental, Status, and Blast Coatings are weapon-specific and noted in the stats tables. See [[Coating for bow]] for what each coating does.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Zinogre), and eight Elder Dragon trees that open at Master tier.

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

### Aerial Aim

_Bow • 3 AP • Cooldown 3 rounds_

You kick off a surface, spin through the air and fire your most powerful shot at the peak of the arc.

**Effect:** Launch yourself into an aerial position and immediately fire a **Lv3 Charged Shot** from the air. This attack counts as airborne, gains the Airborne bonus if equipped, and does not require the normal charging sequence — you arrive at Lv3 automatically as part of the skill. Land after the shot and continue your turn from the aerial landing position.

*The bow's best shot is always the one nobody expects.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronBowI["Iron Bow I -- 1d8 | Rapid | -- | 0%"]
  IronBowII["Iron Bow II -- 1d8 | Rapid | -- | 0%"]
  IronBowIII["Iron Bow III -- 1d10 | Rapid | -- | 0%"]
  HuntersBowI["Hunter's Bow I -- 1d10 | Rapid | -- | 0% | Slot1"]
  HuntersBowII["Hunter's Bow II -- 1d12 | Rapid | -- | 0% | Slot2"]
  DrachenBow["Drachen Bow -- 2d8 | Rapid | -- | +5% | Slot3"]

  TobiBowI["Tobi Bow I -- 1d8 | Rapid | Thunder5 | 0%"]
  StormStringer["Storm Stringer -- 2d6 | Rapid | Thunder10 | +5% | Slot1"]
  ThunderVolley["Thunder Volley -- 2d8 | Rapid | Thunder15 | +10% | Slot2"]

  LegianaBowI["Legiana Bow I -- 1d8 | Pierce | Ice5 | +5%"]
  FrostArc["Frost Arc -- 2d6 | Pierce | Ice10 | +10% | Slot1"]
  FrostPierce["Frost Pierce -- 2d6 | Pierce | Ice15 | +15% | Slot2"]
  BitingCold["Biting Cold -- 2d8 | Pierce | Ice18 | +20%"]

  JagrasBowI["Jagras Bow I -- 1d8 | Rapid | Para20 | -10%"]
  JagrasStringer["Jagras Stringer -- 2d6 | Rapid | Para50 | -5% | Slot1"]
  AcidStinger["Acid Stinger -- 2d6 | Rapid | Para70 | 0% | Slot2"]

  IronBowI --> IronBowII --> IronBowIII
  IronBowIII --> HuntersBowI --> HuntersBowII --> DrachenBow
  IronBowIII --> TobiBowI --> StormStringer --> ThunderVolley
  IronBowIII --> LegianaBowI --> FrostArc
  FrostArc --> FrostPierce
  FrostArc --> BitingCold
  IronBowIII --> JagrasBowI --> JagrasStringer --> AcidStinger
end

class IronBowI,IronBowII,IronBowIII,HuntersBowI,HuntersBowII,DrachenBow raw
class TobiBowI,StormStringer,ThunderVolley thunder
class LegianaBowI,FrostArc,FrostPierce,BitingCold ice
class JagrasBowI,JagrasStringer,AcidStinger para
```

> **Node key:** Name -- Dmg Dice | Shot Type | Element | Affinity | Slots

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
  BoneBowI["Bone Bow I -- 1d8 | Rapid | -- | 0%"]
  BoneBowII["Bone Bow II -- 1d8 | Rapid | -- | 0%"]
  BoneBowIII["Bone Bow III -- 1d10 | Rapid | -- | 0%"]

  DiablosBowI["Diablos Bow I -- 1d10 | Rapid | -- | -25%"]
  DiablosBreakerBow["Diablos Breaker Bow -- 2d8 | Rapid | -- | -30% | Slot1"]
  TrueDiablosBow["True Diablos Bow -- 2d10 | Rapid | -- | -35% | Slot1"]

  RathBowI["Rath Bow I -- 1d8 | Spread | Fire5 | -10%"]
  RathalosArcI["Rathalos Arc I -- 2d6 | Spread | Fire10 | -5% | Slot2"]
  AzureStriker["Azure Striker -- 2d8 | Spread | Fire15 | +5% | Slot2"]

  PukeiBowI["Pukei Bow I -- 1d8 | Pierce | Poison20 | 0%"]
  PukeiStringer["Pukei Stringer -- 2d6 | Pierce | Poison50 | 0% | Slot1"]
  PukeiLongbow["Pukei Longbow -- 2d6 | Pierce | Poison80 | +5% | Slot1"]

  BrachyBowI["Brachy Bow I -- 1d8 | Rapid | Blast20 | 0%"]
  BrachyStringer["Brachy Stringer -- 2d6 | Rapid | Blast40 | 0% | Slot1"]
  BrachydiosArc["Brachydios Arc -- 2d6 | Rapid | Blast60 | 0% | Slot2"]

  KhezuBowI["Khezu Bow I -- 1d8 | Pierce | Sleep20 | 0%"]
  KhezuSpikeBow["Khezu Spike Bow -- 2d6 | Pierce | Sleep40 | 0% | Slot1"]
  KhezuWebBow["Khezu Web Bow -- 2d6 | Pierce | Sleep70 | 0% | Slot1"]

  BoneBowI --> BoneBowII --> BoneBowIII
  BoneBowIII --> DiablosBowI --> DiablosBreakerBow --> TrueDiablosBow
  BoneBowIII --> RathBowI --> RathalosArcI --> AzureStriker
  BoneBowIII --> PukeiBowI --> PukeiStringer --> PukeiLongbow
  BoneBowIII --> BrachyBowI --> BrachyStringer --> BrachydiosArc
  BoneBowIII --> KhezuBowI --> KhezuSpikeBow --> KhezuWebBow
end

class BoneBowI,BoneBowII,BoneBowIII bone
class DiablosBowI,DiablosBreakerBow,TrueDiablosBow raw
class RathBowI,RathalosArcI,AzureStriker fire
class PukeiBowI,PukeiStringer,PukeiLongbow poison
class BrachyBowI,BrachyStringer,BrachydiosArc blast
class KhezuBowI,KhezuSpikeBow,KhezuWebBow sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. The opposite philosophy from the Diablos line — high crit consistency over raw ceiling.

**Weapon Property — Phantom Shot:** After a successful dodge followed by an attack in the same turn, that attack is made with advantage on the damage roll. Stacks with Tenderize — a dodged shot into a Tenderized zone rolls three dice and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaBowI["Narga Bow I -- 1d8 | Pierce | -- | +20% | Slot1"]
  TrueNargaBowI["True Narga Bow I -- 2d6 | Pierce | -- | +25% | Slot2"]
  TrueNargaBowII["True Narga Bow II -- 2d8 | Pierce | -- | +30% | Slot2"]
  NargaBowI --> TrueNargaBowI --> TrueNargaBowII
end

class NargaBowI,TrueNargaBowI,TrueNargaBowII narga
```

> Narga Bow I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Thunder element. The only Bow line whose weapon property specifically rewards landing critical hits.

**Weapon Property — Arc Discharge:** On a critical hit, the shot discharges a static arc dealing an additional +5 Thunder damage. This bonus cannot crit and is not doubled. The discharge triggers even if the main damage roll is reduced by a wound or zone penalty — the bonus is always flat.

```mermaid
graph TD
classDef zinogre fill:#0a0a1a,stroke:#303060,color:#a0a0f0

subgraph ZINO["ZINOGRE TREE"]
  ZinogreBowI["Zinogre Bow I -- 1d8 | Rapid | Thunder5 | +10% | Slot1"]
  ThunderlordBowI["Thunderlord Bow I -- 2d6 | Rapid | Thunder10 | +15% | Slot2"]
  ThunderlordBowII["Thunderlord Bow II -- 2d8 | Rapid | Thunder15 | +20% | Slot2"]
  ZinogreBowI --> ThunderlordBowI --> ThunderlordBowII
end

class ZinogreBowI,ThunderlordBowI,ThunderlordBowII zinogre
```

> Zinogre Bow I is its own entry point at Veteran tier, separate from the Ore and Bone trees. You must have hunted Zinogre at least once before it appears.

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
  NergalBowI["Nergal Bow I -- 2d6 | Rapid | Dragon12 | -20% | Slot1"]
  NergalBowII["Nergal Bow II -- 2d8 | Rapid | Dragon20 | -20% | Slot2"]
  NergalBowI --> NergalBowII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerBowI["Ruiner Bow I -- 2d6 | Spread | Dragon12 | -25% | Slot1"]
  RuinerBowII["Ruiner Bow II -- 2d8 | Spread | Dragon20 | -25% | Slot2"]
  RuinerBowI --> RuinerBowII
end

subgraph TEO["TEOSTRA"]
  TeostraBowI["Teostra Bow I -- 2d6 | Spread | Fire12+Blast | +15% | Slot1"]
  TeostraBowII["Teostra Bow II -- 2d8 | Spread | Fire20+Blast | +20% | Slot2"]
  TeostraBowI --> TeostraBowII
end

subgraph KD["KUSHALA DAORA"]
  DaorasArrowI["Daora's Arrow I -- 2d6 | Pierce | Ice12 | +25% | Slot1"]
  DaorasArrowII["Daora's Arrow II -- 2d8 | Pierce | Ice20 | +30% | Slot2"]
  DaorasArrowI --> DaorasArrowII
end

subgraph VH["VAAL HAZAK"]
  VaalBowI["Vaal Bow I -- 2d6 | Spread | Effluvium40 | -5% | Slot1"]
  VaalBowII["Vaal Bow II -- 2d8 | Spread | Effluvium80 | 0% | Slot2"]
  VaalBowI --> VaalBowII
end

subgraph VELK["VELKHANA"]
  VelkhanaBowI["Velkhana Bow I -- 2d6 | Pierce | Ice12 | -5% | Slot1"]
  KeltusArc["Keltus Arc -- 2d8 | Pierce | Ice20 | 0% | Slot2"]
  VelkhanaBowI --> KeltusArc
end

subgraph NAMI["NAMIELLE"]
  NamielleBowI["Namielle Bow I -- 2d6 | Pierce | Water12 | +10% | Slot1"]
  LightbreakBow["Lightbreak Bow -- 2d8 | Pierce | Water20 | +15% | Slot2"]
  NamielleBowI --> LightbreakBow
end

subgraph RAJ["RAJANG"]
  RajangBowI["Rajang Bow I -- 2d6 | Rapid | Thunder12 | +5% | Slot1"]
  TrueRajangBow["True Rajang Bow -- 2d8 | Rapid | Thunder20 | +10% | Slot2"]
  RajangBowI --> TrueRajangBow
end

class NergalBowI,NergalBowII dragon
class RuinerBowI,RuinerBowII ruiner
class TeostraBowI,TeostraBowII blast
class DaorasArrowI,DaorasArrowII wind
class VaalBowI,VaalBowII effluvium
class VelkhanaBowI,KeltusArc velk
class NamielleBowI,LightbreakBow nami
class RajangBowI,TrueRajangBow rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional piercing damage attack at no AP cost. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. Spread shots contacting multiple zones accelerate Blast threshold build-up.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana bow applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle bows deal an additional +5 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Shot Type | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-----------|---------|----------|-------|--------|---------------|
| Iron Bow I | Apprentice | 1d8 | Rapid | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron Bow II | Novice | 1d8 | Rapid | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron Bow III | Novice | 1d10 | Rapid | — | 0% | 0 | — | Dragonite ×2, Machalite ×4 |
| Hunter's Bow I | Veteran | 1d10 | Rapid | — | 0% | 1 | — | Carbalite ×3, Fucium ×2 |
| Hunter's Bow II | Master | 1d12 | Rapid | — | 0% | 2 | — | Carbalite ×5, Hard Bone ×3 |
| Drachen Bow | Sapphire★ | 2d8 | Rapid | — | +5% | 3 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×5 |
| Tobi Bow I | Veteran | 1d8 | Rapid | ⚡ 5 | 0% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Storm Stringer | Master | 2d6 | Rapid | ⚡ 10 | +5% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Thunder Volley | Sapphire★ | 2d8 | Rapid | ⚡ 15 | +10% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Legiana Bow I | Veteran | 1d8 | Pierce | ❄ 5 | +5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Frost Arc | Master | 2d6 | Pierce | ❄ 10 | +10% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Frost Pierce | Sapphire★ | 2d6 | Pierce | ❄ 15 | +15% | 2 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Biting Cold | Sapphire★ | 2d8 | Pierce | ❄ 18 | +20% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras Bow I | Veteran | 1d8 | Rapid | Para 20 | −10% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Stringer | Master | 2d6 | Rapid | Para 50 | −5% | 1 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Stinger | Sapphire★ | 2d6 | Rapid | Para 70 | 0% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Frost Pierce and Biting Cold both branch from Frost Arc. Frost Pierce offers two deco slots and solid element. Biting Cold sacrifices all slots for maximum element and peak affinity. Pick based on whether your build needs socket space.

> **Thunder cap:** Thunder Volley gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Storm Stringer progress.

> **Coatings:** Raw line — Power, Close Range, Blast. Thunder line — Power, Close Range, Elemental. Ice line — Power, Close Range, Elemental. Para line — Power, Close Range, Paralysis.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Shot Type | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-----------|---------|----------|-------|--------|---------------|
| Bone Bow I | Apprentice | 1d8 | Rapid | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Bow II | Novice | 1d8 | Rapid | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Bow III | Novice | 1d10 | Rapid | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Bow I | Veteran | 1d10 | Rapid | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Breaker Bow | Master | 2d8 | Rapid | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Bow | Sapphire★ | 2d10 | Rapid | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Bow I | Veteran | 1d8 | Spread | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rathalos Arc I | Master | 2d6 | Spread | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Azure Striker | Sapphire★ | 2d8 | Spread | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Bow I | Veteran | 1d8 | Pierce | Psn 20 | 0% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Stringer | Master | 2d6 | Pierce | Psn 50 | 0% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Longbow | Sapphire★ | 2d6 | Pierce | Psn 80 | +5% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Bow I | Veteran | 1d8 | Rapid | Blast 20 | 0% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Stringer | Master | 2d6 | Rapid | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Arc | Sapphire★ | 2d6 | Rapid | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Bow I | Veteran | 1d8 | Pierce | Sleep 20 | 0% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Spike Bow | Master | 2d6 | Pierce | Sleep 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web Bow | Sapphire★ | 2d6 | Pierce | Sleep 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos Bow requires Black Diablos specifically — a separate hunt from the standard variant. Hunting Black Diablos is the gate, not just acquiring the gem.

> **Fire cap:** Rathalos Arc I gates at Rathalos Ruby; Azure Striker requires Azure Rathalos materials. The Azure hunt and Rathalos Gem gate the cap.

> **Pukei cap:** Pukei Longbow requires the Nightshade Pukei Sac, obtainable only from the Nightshade variant. It cannot be obtained from standard Pukei-Pukei.

> **Khezu note:** Khezu Pale Extract is a unique material exclusive to Khezu with a moderate drop rate. It cannot be purchased or found elsewhere.

> **Coatings:** Diablos line — Power, Close Range, Blast. Fire line — Power, Close Range, Elemental, Blast. Poison line — Power, Close Range, Poison. Blast line — Power, Close Range, Blast. Sleep line — Power, Close Range, Sleep.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Shot Type | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-----------|---------|----------|-------|--------|---------------|
| Narga Bow I | Veteran | 1d8 | Pierce | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Bow I | Master | 2d6 | Pierce | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Bow II | Sapphire★ | 2d8 | Pierce | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

> **Coatings:** Power, Close Range, Blast.

---

### Zinogre Tree

| Weapon | Tier | Dmg Dice | Shot Type | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-----------|---------|----------|-------|--------|---------------|
| Zinogre Bow I | Veteran | 1d8 | Rapid | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Thunderlord Bow I | Master | 2d6 | Rapid | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Thunderlord Bow II | Sapphire★ | 2d8 | Rapid | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

> **Coatings:** Power, Close Range, Elemental.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Shot Type | Element | Affinity | Slots | Key Materials |
|--------|------|----------|-----------|---------|----------|-------|---------------|
| Nergal Bow I | Master | 2d6 | Rapid | Dragon 12 | −20% | 1 | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Nergal Bow II | Sapphire★ | 2d8 | Rapid | Dragon 20 | −20% | 2 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Bow I | Master | 2d6 | Spread | Dragon 12 | −25% | 1 | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Bow II | Sapphire★ | 2d8 | Spread | Dragon 20 | −25% | 2 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Bow I | Master | 2d6 | Spread | 🔥 12+Blast | +15% | 1 | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Bow II | Sapphire★ | 2d8 | Spread | 🔥 20+Blast | +20% | 2 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora's Arrow I | Master | 2d6 | Pierce | ❄ 12 | +25% | 1 | Kushala Scale ×3, Kushala Claw ×2 |
| Daora's Arrow II | Sapphire★ | 2d8 | Pierce | ❄ 20 | +30% | 2 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Bow I | Master | 2d6 | Spread | Effluvium 40 | −5% | 1 | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Vaal Bow II | Sapphire★ | 2d8 | Spread | Effluvium 80 | 0% | 2 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Bow I | Master | 2d6 | Pierce | ❄ 12 | −5% | 1 | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Arc | Sapphire★ | 2d8 | Pierce | ❄ 20 | 0% | 2 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Bow I | Master | 2d6 | Pierce | 💧 12 | +10% | 1 | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Bow | Sapphire★ | 2d8 | Pierce | 💧 20 | +15% | 2 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Bow I | Master | 2d6 | Rapid | ⚡ 12 | +5% | 1 | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Bow | Sapphire★ | 2d8 | Rapid | ⚡ 20 | +10% | 2 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Highest raw in the roster** is True Diablos Bow at 2d10 with −35% affinity. Like its GS counterpart, building into it means committing to raw damage through Resentment or Heroics rather than affinity-based crits. The ceiling is enormous; the floor is punishing.

**Nargacuga vs. Zinogre** is the central Bow philosophy question at Veteran tier. True Narga Bow II offers +30% affinity and no element on Pierce — reliable crits, no elemental commitment. Thunderlord Bow II offers +20% affinity and Thunder15 on Rapid — Arc Discharge fires on every crit, creating a loop where crits generate bonus damage independently of element scaling. Neither build is wrong.

**Ice fork at Frost Arc:** Frost Pierce (two slots, Ice15, +15%) vs. Biting Cold (no slots, Ice18, +20%). Frost Pierce is the better decoration platform. Biting Cold wins when your skill set is already complete and you want every last point of element and affinity with no flexibility required.

**Daora's Arrow II vs. Keltus Arc** — Both are ice Pierce options at Sapphire tier. Daora's Arrow II (+30%, Ice20, two slots) has the highest affinity of any Pierce bow and is the premier crit-elemental platform. Keltus Arc (0%, Ice20) gives up all affinity for Frost Shroud — Iceblight buildup on every arrow regardless of hit count. Against targets where Iceblight lands reliably, Keltus Arc's debuff compounds the damage of every other hunter in the party. Against blight-immune targets, Daora's Arrow wins unconditionally.

**Teostra Bow** carries Fire and Blast simultaneously. Spread shot type means multiple arrow contacts per action against a large target, accelerating Blast threshold build-up faster than any other bow in the roster. See [[Status effects]] for Blast detonation rules.

**Teostra Bow vs. Brachydios Arc** — Both are Blast-capable. Teostra Bow II (Elder tier) surpasses Brachydios Arc in raw dice, element, and affinity. Brachydios Arc remains relevant before Elder tier access.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Rajang** is classified alongside Elder Dragon trees for unlock purposes. Its weapons open at Master tier and Rajang Bow I requires at least one Rajang hunt before it appears at the Smithy.

**Khezu Web Bow** is the only bow with Sleep element. Sleep enables Mega Barrel Bomb setups on a downed monster for a guaranteed high-damage wakeup hit. See [[Ailments]] for sleep threshold rules.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception. Coating damage bonuses follow the same rule.