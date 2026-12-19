# Heavy Bowgun Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]] | [[Bowgun Ammo]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Damage Dice** — replaces the base 1d8 from your class.
- **Special Ammo** — Wyvernheart (sustained siege barrage) or Wyvern Snipe (single penetrating shot). Fixed at forging. See [[Heavy bowgun]] for mechanics.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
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

### Counter Shot

_Heavy Bowgun • 2 AP • Reaction • Cooldown 4 rounds_

You take the hit and answer it with a round that hits back harder.

**Effect:** Declare as a reaction when a monster targets you with an attack. Before the attack resolves, fire one shot of your currently loaded ammo. If the shot deals damage, reduce the incoming attack's damage by the shot's total damage result (minimum 0). You still take any remaining damage after the reduction.

*The Heavy Bowgun does not dodge. It negotiates damage on its own terms.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronHBGI["Iron HBG I -- 1d6 | Wyvernheart | -- | 0%"]
  IronHBGII["Iron HBG II -- 1d6 | Wyvernheart | -- | 0%"]
  IronHBGIII["Iron HBG III -- 1d8 | Wyvernheart | -- | 0%"]
  BusterHBGI["Buster HBG I -- 1d8 | Wyvernheart | -- | 0%"]
  BusterHBGII["Buster HBG II -- 2d6 | Wyvernheart | -- | 0% | Slot1"]
  Devastator["Devastator -- 2d10 | Wyvernheart | -- | 0% | Slot2"]

  ThunderCannonI["Thunder Cannon I -- 1d8 | Wyvern Snipe | Thunder5 | -5%"]
  ThunderCannonII["Thunder Cannon II -- 2d6 | Wyvern Snipe | Thunder10 | 0% | Slot1"]
  StormCannon["Storm Cannon -- 2d8 | Wyvern Snipe | Thunder15 | +5% | Slot2"]

  FrostCannonI["Frost Cannon I -- 1d8 | Wyvernheart | Ice5 | 0%"]
  FrostCannonII["Frost Cannon II -- 2d6 | Wyvernheart | Ice10 | +5% | Slot1"]
  IceCannon["Ice Cannon -- 2d6 | Wyvernheart | Ice15 | +5% | Slot1"]
  GlacialHBG["Glacial HBG -- 2d8 | Wyvernheart | Ice18 | +15%"]

  JagrasHBGI["Jagras HBG I -- 1d8 | Wyvern Snipe | Para20 | -10%"]
  JagrasHBGII["Jagras HBG II -- 2d6 | Wyvern Snipe | Para40 | -10% | Slot2"]
  AcidCannon["Acid Cannon -- 2d6 | Wyvern Snipe | Para70 | -5% | Slot2"]

  IronHBGI --> IronHBGII --> IronHBGIII
  IronHBGIII --> BusterHBGI --> BusterHBGII --> Devastator
  IronHBGIII --> ThunderCannonI --> ThunderCannonII --> StormCannon
  IronHBGIII --> FrostCannonI --> FrostCannonII
  FrostCannonII --> IceCannon
  FrostCannonII --> GlacialHBG
  IronHBGIII --> JagrasHBGI --> JagrasHBGII --> AcidCannon
end

class IronHBGI,IronHBGII,IronHBGIII,BusterHBGI,BusterHBGII,Devastator raw
class ThunderCannonI,ThunderCannonII,StormCannon thunder
class FrostCannonI,FrostCannonII,IceCannon,GlacialHBG ice
class JagrasHBGI,JagrasHBGII,AcidCannon para
```

> **Node key:** Name -- Dmg Dice | Special Ammo | Element | Affinity | Slots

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
  BoneHBGI["Bone HBG I -- 1d6 | Wyvernheart | -- | 0%"]
  BoneHBGII["Bone HBG II -- 1d6 | Wyvernheart | -- | 0%"]
  BoneHBGIII["Bone HBG III -- 1d8 | Wyvernheart | -- | 0%"]

  DiablosHBGI["Diablos HBG I -- 1d8 | Wyvern Snipe | -- | -25%"]
  DiablosHBGII["Diablos HBG II -- 2d8 | Wyvern Snipe | -- | -30% | Slot1"]
  BlackCannon["Black Cannon -- 2d12 | Wyvern Snipe | -- | -35% | Slot1"]

  RathCannonI["Rath Cannon I -- 1d8 | Wyvernheart | Fire5 | -10%"]
  RathCannonII["Rath Cannon II -- 2d6 | Wyvernheart | Fire10 | -5% | Slot2"]
  InfernoCannon["Inferno Cannon -- 2d8 | Wyvernheart | Fire15 | +5% | Slot2"]

  PukeiHBGI["Pukei HBG I -- 1d8 | Wyvern Snipe | Poison20 | -10%"]
  PukeiHBGII["Pukei HBG II -- 2d6 | Wyvern Snipe | Poison50 | -5% | Slot1"]
  PukeiCannon["Pukei Cannon -- 2d8 | Wyvern Snipe | Poison90 | 0% | Slot1"]

  BrachyHBGI["Brachy HBG I -- 1d8 | Wyvern Snipe | Blast20 | -5%"]
  BrachyHBGII["Brachy HBG II -- 2d6 | Wyvern Snipe | Blast40 | 0% | Slot1"]
  BrachydiosCannon["Brachydios Cannon -- 2d8 | Wyvern Snipe | Blast60 | 0% | Slot2"]

  KhezuHBGI["Khezu HBG I -- 1d8 | Wyvernheart | Sleep20 | -5%"]
  KhezuHBGII["Khezu HBG II -- 2d6 | Wyvernheart | Sleep40 | 0% | Slot1"]
  KhezuWebHBG["Khezu Web HBG -- 2d8 | Wyvernheart | Sleep70 | 0% | Slot1"]

  BoneHBGI --> BoneHBGII --> BoneHBGIII
  BoneHBGIII --> DiablosHBGI --> DiablosHBGII --> BlackCannon
  BoneHBGIII --> RathCannonI --> RathCannonII --> InfernoCannon
  BoneHBGIII --> PukeiHBGI --> PukeiHBGII --> PukeiCannon
  BoneHBGIII --> BrachyHBGI --> BrachyHBGII --> BrachydiosCannon
  BoneHBGIII --> KhezuHBGI --> KhezuHBGII --> KhezuWebHBG
end

class BoneHBGI,BoneHBGII,BoneHBGIII bone
class DiablosHBGI,DiablosHBGII,BlackCannon raw
class RathCannonI,RathCannonII,InfernoCannon fire
class PukeiHBGI,PukeiHBGII,PukeiCannon poison
class BrachyHBGI,BrachyHBGII,BrachydiosCannon blast
class KhezuHBGI,KhezuHBGII,KhezuWebHBG sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. The only HBG line that can hold Wyvernheart siege without breaking stance on a dodge.

**Weapon Property — Shadow Cannon:** While in Wyvernheart siege mode, a successful dodge does not end siege stance. Other movement still ends it normally.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  ShadowCannonI["Shadow Cannon I -- 1d8 | Wyvernheart | -- | +20% | Slot1"]
  TrueShadowCannonI["True Shadow Cannon I -- 2d6 | Wyvernheart | -- | +25% | Slot2"]
  TrueShadowCannonII["True Shadow Cannon II -- 2d8 | Wyvernheart | -- | +30% | Slot2"]
  ShadowCannonI --> TrueShadowCannonI --> TrueShadowCannonII
end

class ShadowCannonI,TrueShadowCannonI,TrueShadowCannonII narga
```

> Shadow Cannon I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Thunder element with positive affinity. Every hit during Wyvernheart siege mode deals bonus Thunder damage, rewarding sustained siege play above all other lines.

**Weapon Property — Thunder Ballista:** Each hit during Wyvernheart siege mode deals an additional +5 Thunder damage. This bonus does not apply to standard shots outside siege mode.

```mermaid
graph TD
classDef zino fill:#0a0e18,stroke:#304070,color:#80a0e0

subgraph ZINO["ZINOGRE TREE"]
  ZinogreHBGI["Zinogre HBG I -- 1d8 | Wyvernheart | Thunder5 | +10% | Slot1"]
  ZinogreHBGII["Zinogre HBG II -- 2d6 | Wyvernheart | Thunder10 | +15% | Slot2"]
  ThunderBallista["Thunder Ballista -- 2d8 | Wyvernheart | Thunder15 | +20% | Slot2"]
  ZinogreHBGI --> ZinogreHBGII --> ThunderBallista
end

class ZinogreHBGI,ZinogreHBGII,ThunderBallista zino
```

> Zinogre HBG I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalCannonI["Nergal Cannon I -- 2d6 | Wyvern Snipe | Dragon12 | -25% | Slot1"]
  RuinousCannon["Ruinous Cannon -- 2d8 | Wyvern Snipe | Dragon20 | -25% | Slot2"]
  NergalCannonI --> RuinousCannon
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerCannonI["Ruiner Cannon I -- 2d6 | Wyvern Snipe | Dragon12 | -30% | Slot1"]
  RuinerCannonII["Ruiner Cannon II -- 2d8 | Wyvern Snipe | Dragon20 | -30% | Slot2"]
  RuinerCannonI --> RuinerCannonII
end

subgraph TEO["TEOSTRA"]
  TeostraCannonI["Teostra Cannon I -- 2d6 | Wyvernheart | Fire12+Blast | +10% | Slot1"]
  TeostraCannonII["Teostra Cannon II -- 2d8 | Wyvernheart | Fire20+Blast | +15% | Slot2"]
  TeostraCannonI --> TeostraCannonII
end

subgraph KD["KUSHALA DAORA"]
  DaoraCannonI["Daora Cannon I -- 2d4 | Wyvern Snipe | Ice12 | +20% | Slot1"]
  DaoraCannonII["Daora Cannon II -- 2d6 | Wyvern Snipe | Ice20 | +30% | Slot2"]
  DaoraCannonI --> DaoraCannonII
end

subgraph VH["VAAL HAZAK"]
  VaalCannonI["Vaal Cannon I -- 2d6 | Wyvernheart | Effluvium40 | -10% | Slot1"]
  DeathStenchHBG["Death Stench HBG -- 2d8 | Wyvernheart | Effluvium80 | 0% | Slot2"]
  VaalCannonI --> DeathStenchHBG
end

subgraph VELK["VELKHANA"]
  VelkhanaCannonI["Velkhana Cannon I -- 2d4 | Wyvern Snipe | Ice12 | -5% | Slot1"]
  KeltusCannon["Keltus Cannon -- 2d6 | Wyvern Snipe | Ice20 | 0% | Slot2"]
  VelkhanaCannonI --> KeltusCannon
end

subgraph NAMI["NAMIELLE"]
  NamielleCannonI["Namielle Cannon I -- 2d4 | Wyvernheart | Water12 | +5% | Slot1"]
  LightbreakCannon["Lightbreak Cannon -- 2d6 | Wyvernheart | Water20 | +10% | Slot2"]
  NamielleCannonI --> LightbreakCannon
end

subgraph RAJ["RAJANG"]
  RajangCannonI["Rajang Cannon I -- 2d6 | Wyvern Snipe | Thunder12 | 0% | Slot1"]
  TrueRajangCannon["True Rajang Cannon -- 2d8 | Wyvern Snipe | Thunder20 | +5% | Slot2"]
  RajangCannonI --> TrueRajangCannon
end

class NergalCannonI,RuinousCannon dragon
class RuinerCannonI,RuinerCannonII ruiner
class TeostraCannonI,TeostraCannonII blast
class DaoraCannonI,DaoraCannonII wind
class VaalCannonI,DeathStenchHBG effluvium
class VelkhanaCannonI,KeltusCannon velk
class NamielleCannonI,LightbreakCannon nami
class RajangCannonI,TrueRajangCannon rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional piercing damage attack at no AP cost. Wyvern Snipe that causes a part break triggers Deathfang. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. Each Wyvernheart siege hit builds the Blast threshold — Dust of Destruction fires when the threshold breaks.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +5 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled. Does not interact with Thunder Ballista — both bonuses apply independently on a crit during Wyvernheart mode.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. Each individual Wyvernheart siege hit receives the bonus. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Special Ammo | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|--------------|---------|----------|-------|--------|---------------|
| Iron HBG I | Apprentice | 1d6 | Wyvernheart | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron HBG II | Novice | 1d6 | Wyvernheart | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron HBG III | Novice | 1d8 | Wyvernheart | — | 0% | 0 | — | Dragonite ×2, Machalite ×3 |
| Buster HBG I | Veteran | 1d8 | Wyvernheart | — | 0% | 0 | — | Carbalite ×2, Fucium ×1 |
| Buster HBG II | Master | 2d6 | Wyvernheart | — | 0% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Devastator | Sapphire★ | 2d10 | Wyvernheart | — | 0% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder Cannon I | Veteran | 1d8 | Wyvern Snipe | ⚡ 5 | −5% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Thunder Cannon II | Master | 2d6 | Wyvern Snipe | ⚡ 10 | 0% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Storm Cannon | Sapphire★ | 2d8 | Wyvern Snipe | ⚡ 15 | +5% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Cannon I | Veteran | 1d8 | Wyvernheart | ❄ 5 | 0% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Frost Cannon II | Master | 2d6 | Wyvernheart | ❄ 10 | +5% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Ice Cannon | Sapphire★ | 2d6 | Wyvernheart | ❄ 15 | +5% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial HBG | Sapphire★ | 2d8 | Wyvernheart | ❄ 18 | +15% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras HBG I | Veteran | 1d8 | Wyvern Snipe | Para 20 | −10% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras HBG II | Master | 2d6 | Wyvern Snipe | Para 40 | −10% | 2 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Cannon | Sapphire★ | 2d6 | Wyvern Snipe | Para 70 | −5% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Ice Cannon and Glacial HBG both branch from Frost Cannon II. Ice Cannon keeps a deco slot. Glacial HBG has Ice 18 and positive affinity but zero slots.

> **Thunder cap:** Storm Cannon gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Thunder Cannon II progress.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Special Ammo | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|--------------|---------|----------|-------|--------|---------------|
| Bone HBG I | Apprentice | 1d6 | Wyvernheart | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone HBG II | Novice | 1d6 | Wyvernheart | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone HBG III | Novice | 1d8 | Wyvernheart | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos HBG I | Veteran | 1d8 | Wyvern Snipe | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos HBG II | Master | 2d8 | Wyvern Snipe | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| Black Cannon | Sapphire★ | 2d12 | Wyvern Snipe | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Cannon I | Veteran | 1d8 | Wyvernheart | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Cannon II | Master | 2d6 | Wyvernheart | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Inferno Cannon | Sapphire★ | 2d8 | Wyvernheart | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei HBG I | Veteran | 1d8 | Wyvern Snipe | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei HBG II | Master | 2d6 | Wyvern Snipe | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Cannon | Sapphire★ | 2d8 | Wyvern Snipe | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy HBG I | Veteran | 1d8 | Wyvern Snipe | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy HBG II | Master | 2d6 | Wyvern Snipe | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Cannon | Sapphire★ | 2d8 | Wyvern Snipe | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu HBG I | Veteran | 1d8 | Wyvernheart | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu HBG II | Master | 2d6 | Wyvernheart | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web HBG | Sapphire★ | 2d8 | Wyvernheart | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** Black Cannon requires Black Diablos specifically — a separate hunt from the standard variant.

> **Fire cap:** Inferno Cannon requires Azure Rathalos materials. The Rathalos Ruby gates Rath Cannon II; the Azure hunt and Rathalos Gem gate Inferno Cannon.

> **Pukei cap:** Pukei Cannon requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Special Ammo | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|--------------|---------|----------|-------|--------|---------------|
| Shadow Cannon I | Veteran | 1d8 | Wyvernheart | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Shadow Cannon I | Master | 2d6 | Wyvernheart | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Shadow Cannon II | Sapphire★ | 2d8 | Wyvernheart | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Zinogre Tree

| Weapon | Tier | Dmg Dice | Special Ammo | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|--------------|---------|----------|-------|--------|---------------|
| Zinogre HBG I | Veteran | 1d8 | Wyvernheart | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Zinogre HBG II | Master | 2d6 | Wyvernheart | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Thunder Ballista | Sapphire★ | 2d8 | Wyvernheart | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

> Thunder Ballista's +5 Thunder applies to every individual siege hit. Against thunder-weak monsters this is the highest sustained damage HBG in the tree.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Special Ammo | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|--------------|---------|----------|-------|--------|---------------|
| Nergal Cannon I | Master | 2d6 | Wyvern Snipe | Dragon 12 | −25% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous Cannon | Sapphire★ | 2d8 | Wyvern Snipe | Dragon 20 | −25% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Cannon I | Master | 2d6 | Wyvern Snipe | Dragon 12 | −30% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Cannon II | Sapphire★ | 2d8 | Wyvern Snipe | Dragon 20 | −30% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Cannon I | Master | 2d6 | Wyvernheart | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Cannon II | Sapphire★ | 2d8 | Wyvernheart | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Cannon I | Master | 2d4 | Wyvern Snipe | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Cannon II | Sapphire★ | 2d6 | Wyvern Snipe | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Cannon I | Master | 2d6 | Wyvernheart | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench HBG | Sapphire★ | 2d8 | Wyvernheart | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Cannon I | Master | 2d4 | Wyvern Snipe | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Cannon | Sapphire★ | 2d6 | Wyvern Snipe | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Cannon I | Master | 2d4 | Wyvernheart | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Cannon | Sapphire★ | 2d6 | Wyvernheart | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Cannon I | Master | 2d6 | Wyvern Snipe | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Cannon | Sapphire★ | 2d8 | Wyvern Snipe | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Wyvernheart vs. Wyvern Snipe is a forging decision, not a loadout choice.** The Special Ammo type is fixed when the weapon is made. Wyvernheart lines (Buster, Frost, Rath, Nargacuga, Zinogre, Teostra, Vaal, Namielle) favour sustained siege damage. Wyvern Snipe lines (Thunder, Para, Diablos, Pukei, Brachy, Nergigante, Kushala, Velkhana, Rajang) favour a single devastating penetrating shot.

**Black Cannon** is the raw ceiling of the entire HBG roster at 2d12 Wyvern Snipe with −35% affinity. When the monster is toppled and tenderised, this is the single hardest-hitting shot available. Requires Black Diablos specifically.

**Devastator** is the raw-Wyvernheart ceiling: 2d10, two deco slots, no element penalty. The best platform for a sustained siege raw damage build.

**Nargacuga vs. Zinogre** — Shadow Cannon allows dodging inside siege mode, making it uniquely safe for sustained Wyvernheart output. Zinogre's Thunder Ballista adds +5 Thunder per siege hit — against thunder-weak monsters this pulls ahead in raw damage output despite the lower affinity ceiling.

**Ice fork:** Ice Cannon and Glacial HBG both branch from Frost Cannon II. Ice Cannon keeps a deco slot. Glacial HBG has Ice 18 and higher affinity but zero slots.

**Teostra Cannon II** carries Fire and Blast simultaneously. Each Wyvernheart siege hit builds Blast threshold. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. See [[Blights]] for Iceblight effects.

**Namielle Thundersurge** — the +5 Thunder bonus on crits is a flat post-calculation add. Does not interact with Thunder Ballista — both bonuses apply independently on a crit during Wyvernheart mode.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.