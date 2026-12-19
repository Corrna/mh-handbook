# Light Bowgun Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]] | [[Bowgun Ammo]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Damage Dice** — replaces the base die from your class. Applied to each individual shot. See [[Light bowgun]] for reload, ammo capacity, and mobility rules.
- **Rapid Fire** — the ammo type this weapon fires twice per action at no extra cost. Only one ammo type benefits per weapon. All other ammo types fire once normally.
- **Element / Status** — flat bonus added after the dice roll on each hit. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

Available ammo types are listed in [[Bowgun Ammo]]. All LBGs also carry three Wyvernblast mines regardless of weapon line — mechanics are defined in [[Light bowgun]].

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

### Fanning Vault

_Light Bowgun • 2 AP • Reaction • Cooldown 4 rounds_

You vault over the incoming attack and fire in the same motion.

**Effect:** Declare as a reaction when a monster targets you with an attack. You automatically evade the attack — no D20 roll required. At the peak of your vault immediately fire one shot of your currently loaded ammo. This shot deals normal damage and makes a D100 Affinity check as normal.

*The Light Bowgun does not stand still. Not even when it is being hit.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronLBGI["Iron LBG I -- 1d6 | Normal RF | -- | 0%"]
  IronLBGII["Iron LBG II -- 1d6 | Normal RF | -- | 0%"]
  IronLBGIII["Iron LBG III -- 1d8 | Normal RF | -- | 0%"]
  BusterShotI["Buster Shot I -- 1d8 | Normal RF | -- | 0%"]
  BusterShotII["Buster Shot II -- 2d4 | Normal RF | -- | 0% | Slot1"]
  ChromeRifle["Chrome Rifle -- 2d6 | Normal RF | -- | 0% | Slot2"]

  ThunderShotI["Thunder Shot I -- 1d6 | Thunder RF | Thunder5 | -5%"]
  TobiShotII["Tobi Shot II -- 2d4 | Thunder RF | Thunder10 | 0% | Slot1"]
  StormRifle["Storm Rifle -- 2d6 | Thunder RF | Thunder15 | +5% | Slot2"]

  LegianaShotI["Legiana Shot I -- 1d6 | Pierce RF | Ice5 | -5%"]
  LegianaShotII["Legiana Shot II -- 2d4 | Pierce RF | Ice10 | 0% | Slot1"]
  IceRifle["Ice Rifle -- 2d6 | Pierce RF | Ice15 | 0% | Slot1"]
  GlacialShot["Glacial Shot -- 2d8 | Pierce RF | Ice18 | +15%"]

  JagrasShotI["Jagras Shot I -- 1d6 | Para RF | Para20 | -10%"]
  JagrasShotII["Jagras Shot II -- 2d4 | Para RF | Para40 | -10% | Slot2"]
  AcidRifle["Acid Rifle -- 2d6 | Para RF | Para70 | -5% | Slot2"]

  IronLBGI --> IronLBGII --> IronLBGIII
  IronLBGIII --> BusterShotI --> BusterShotII --> ChromeRifle
  IronLBGIII --> ThunderShotI --> TobiShotII --> StormRifle
  IronLBGIII --> LegianaShotI --> LegianaShotII
  LegianaShotII --> IceRifle
  LegianaShotII --> GlacialShot
  IronLBGIII --> JagrasShotI --> JagrasShotII --> AcidRifle
end

class IronLBGI,IronLBGII,IronLBGIII,BusterShotI,BusterShotII,ChromeRifle raw
class ThunderShotI,TobiShotII,StormRifle thunder
class LegianaShotI,LegianaShotII,IceRifle,GlacialShot ice
class JagrasShotI,JagrasShotII,AcidRifle para
```

> **Node key:** Name -- Dmg Dice | Rapid Fire | Element | Affinity | Slots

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
  BoneLBGI["Bone LBG I -- 1d6 | Normal RF | -- | 0%"]
  BoneLBGII["Bone LBG II -- 1d6 | Normal RF | -- | 0%"]
  BoneLBGIII["Bone LBG III -- 1d8 | Normal RF | -- | 0%"]

  DiablosShotI["Diablos Shot I -- 1d8 | Normal RF | -- | -25%"]
  DiablosRifle["Diablos Rifle -- 2d4 | Normal RF | -- | -25% | Slot1"]
  BlackRifle["Black Rifle -- 2d6 | Normal RF | -- | -30% | Slot1"]

  RathShotI["Rath Shot I -- 1d6 | Fire RF | Fire5 | -10%"]
  RathShotII["Rath Shot II -- 2d4 | Fire RF | Fire10 | -5% | Slot2"]
  InfernoRifle["Inferno Rifle -- 2d6 | Fire RF | Fire15 | +5% | Slot2"]

  PukeiPufferI["Pukei Puffer I -- 1d6 | Poison RF | Poison20 | -10%"]
  PukeiPufferII["Pukei Puffer II -- 2d4 | Poison RF | Poison50 | -5% | Slot1"]
  ToxinRifle["Toxin Rifle -- 2d6 | Poison RF | Poison90 | 0% | Slot1"]

  BrachyShotI["Brachy Shot I -- 1d6 | Normal RF | Blast20 | -5%"]
  BrachyShotII["Brachy Shot II -- 2d4 | Normal RF | Blast40 | 0% | Slot1"]
  BrachydiosRifle["Brachydios Rifle -- 2d6 | Normal RF | Blast60 | 0% | Slot2"]

  KhezuShotI["Khezu Shot I -- 1d6 | Sleep RF | Sleep20 | -5%"]
  KhezuShotII["Khezu Shot II -- 2d4 | Sleep RF | Sleep40 | 0% | Slot1"]
  KhezuWebRifle["Khezu Web Rifle -- 2d6 | Sleep RF | Sleep70 | 0% | Slot1"]

  BoneLBGI --> BoneLBGII --> BoneLBGIII
  BoneLBGIII --> DiablosShotI --> DiablosRifle --> BlackRifle
  BoneLBGIII --> RathShotI --> RathShotII --> InfernoRifle
  BoneLBGIII --> PukeiPufferI --> PukeiPufferII --> ToxinRifle
  BoneLBGIII --> BrachyShotI --> BrachyShotII --> BrachydiosRifle
  BoneLBGIII --> KhezuShotI --> KhezuShotII --> KhezuWebRifle
end

class BoneLBGI,BoneLBGII,BoneLBGIII bone
class DiablosShotI,DiablosRifle,BlackRifle raw
class RathShotI,RathShotII,InfernoRifle fire
class PukeiPufferI,PukeiPufferII,ToxinRifle poison
class BrachyShotI,BrachyShotII,BrachydiosRifle blast
class KhezuShotI,KhezuShotII,KhezuWebRifle sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. High affinity with Pierce RF. Shadow Fire makes Rapid Fire Pierce ammo apply Bleeding on every pass — the premier bleed setup in the LBG roster.

**Weapon Property — Shadow Fire:** While using Rapid Fire, Pierce ammo applies **Bleeding 10** per pass through the target. Both Rapid Fire shots apply Bleeding independently. See [[Ailments]] for Bleeding threshold and effect rules.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  ShadowRifleI["Shadow Rifle I -- 1d6 | Pierce RF | -- | +20% | Slot1"]
  TrueShadowRifleI["True Shadow Rifle I -- 2d4 | Pierce RF | -- | +25% | Slot2"]
  TrueShadowRifleII["True Shadow Rifle II -- 2d6 | Pierce RF | -- | +30% | Slot2"]
  ShadowRifleI --> TrueShadowRifleI --> TrueShadowRifleII
end

class ShadowRifleI,TrueShadowRifleI,TrueShadowRifleII narga
```

> Shadow Rifle I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Thunder element with Thunder RF. Storm Burst fires four shots per action instead of two under Rapid Fire, making it the highest volume weapon in the entire LBG roster.

**Weapon Property — Storm Burst:** This weapon's Thunder Rapid Fire fires **4 shots** per action instead of the standard 2. Each shot deals full damage and rolls element independently. See [[Light bowgun]] for action economy and reload rules when Storm Burst triggers.

```mermaid
graph TD
classDef zino fill:#0a0e18,stroke:#304070,color:#80a0e0

subgraph ZINO["ZINOGRE TREE"]
  ZinogreShotI["Zinogre Shot I -- 1d6 | Thunder RF | Thunder5 | +10% | Slot1"]
  ZinogreRifle["Zinogre Rifle -- 2d4 | Thunder RF | Thunder10 | +15% | Slot2"]
  StormBurst["Storm Burst -- 2d6 | Thunder RF | Thunder15 | +20% | Slot2"]
  ZinogreShotI --> ZinogreRifle --> StormBurst
end

class ZinogreShotI,ZinogreRifle,StormBurst zino
```

> Zinogre Shot I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalShooterI["Nergal Shooter I -- 2d4 | Normal RF | Dragon12 | -20% | Slot1"]
  RuinousShooter["Ruinous Shooter -- 2d6 | Normal RF | Dragon20 | -20% | Slot2"]
  NergalShooterI --> RuinousShooter
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerShooterI["Ruiner Shooter I -- 2d4 | Normal RF | Dragon12 | -25% | Slot1"]
  RuinerShooterII["Ruiner Shooter II -- 2d6 | Normal RF | Dragon20 | -25% | Slot2"]
  RuinerShooterI --> RuinerShooterII
end

subgraph TEO["TEOSTRA"]
  TeostraShotI["Teostra Shot I -- 2d4 | Fire RF | Fire12+Blast | +10% | Slot1"]
  TeostraShotII["Teostra Shot II -- 2d6 | Fire RF | Fire20+Blast | +15% | Slot2"]
  TeostraShotI --> TeostraShotII
end

subgraph KD["KUSHALA DAORA"]
  DaoraRifleI["Daora Rifle I -- 2d4 | Pierce RF | Ice12 | +20% | Slot1"]
  DaoraRifleII["Daora Rifle II -- 2d6 | Pierce RF | Ice20 | +30% | Slot2"]
  DaoraRifleI --> DaoraRifleII
end

subgraph VH["VAAL HAZAK"]
  VaalRifleI["Vaal Rifle I -- 2d4 | Exhaust RF | Effluvium40 | -5% | Slot1"]
  DeathStenchRifle["Death Stench Rifle -- 2d6 | Exhaust RF | Effluvium80 | 0% | Slot2"]
  VaalRifleI --> DeathStenchRifle
end

subgraph VELK["VELKHANA"]
  VelkhanaRifleI["Velkhana Rifle I -- 2d4 | Pierce RF | Ice12 | -5% | Slot1"]
  KeltusRifle["Keltus Rifle -- 2d6 | Pierce RF | Ice20 | 0% | Slot2"]
  VelkhanaRifleI --> KeltusRifle
end

subgraph NAMI["NAMIELLE"]
  NamielleRifleI["Namielle Rifle I -- 2d4 | Thunder RF | Water12 | +5% | Slot1"]
  LightbreakRifle["Lightbreak Rifle -- 2d6 | Thunder RF | Water20 | +10% | Slot2"]
  NamielleRifleI --> LightbreakRifle
end

subgraph RAJ["RAJANG"]
  RajangShotI["Rajang Shot I -- 2d4 | Thunder RF | Thunder12 | 0% | Slot1"]
  TrueRajangRifle["True Rajang Rifle -- 2d6 | Thunder RF | Thunder20 | +5% | Slot2"]
  RajangShotI --> TrueRajangRifle
end

class NergalShooterI,RuinousShooter dragon
class RuinerShooterI,RuinerShooterII ruiner
class TeostraShotI,TeostraShotII blast
class DaoraRifleI,DaoraRifleII wind
class VaalRifleI,DeathStenchRifle effluvium
class VelkhanaRifleI,KeltusRifle velk
class NamielleRifleI,LightbreakRifle nami
class RajangShotI,TrueRajangRifle rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional piercing damage attack at no AP cost. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. Fire RF shots build Blast threshold — Dust of Destruction fires when it breaks.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. Exhaust RF hits build Effluvium threshold. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +5 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. Each individual Rapid Fire shot receives the bonus — Storm Burst fires four shots, all four receive it. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Rapid Fire | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|------------|---------|----------|-------|--------|---------------|
| Iron LBG I | Apprentice | 1d6 | Normal | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron LBG II | Novice | 1d6 | Normal | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron LBG III | Novice | 1d8 | Normal | — | 0% | 0 | — | Dragonite ×2, Machalite ×3 |
| Buster Shot I | Veteran | 1d8 | Normal | — | 0% | 0 | — | Carbalite ×2, Fucium ×1 |
| Buster Shot II | Master | 2d4 | Normal | — | 0% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Chrome Rifle | Sapphire★ | 2d6 | Normal | — | 0% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder Shot I | Veteran | 1d6 | Thunder | ⚡ 5 | −5% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Tobi Shot II | Master | 2d4 | Thunder | ⚡ 10 | 0% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Storm Rifle | Sapphire★ | 2d6 | Thunder | ⚡ 15 | +5% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Legiana Shot I | Veteran | 1d6 | Pierce | ❄ 5 | −5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Legiana Shot II | Master | 2d4 | Pierce | ❄ 10 | 0% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Ice Rifle | Sapphire★ | 2d6 | Pierce | ❄ 15 | 0% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Shot | Sapphire★ | 2d8 | Pierce | ❄ 18 | +15% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras Shot I | Veteran | 1d6 | Para | Para 20 | −10% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Shot II | Master | 2d4 | Para | Para 40 | −10% | 2 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Rifle | Sapphire★ | 2d6 | Para | Para 70 | −5% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Ice Rifle and Glacial Shot both branch from Legiana Shot II. Ice Rifle keeps a deco slot. Glacial Shot has Element 18 and positive affinity but zero slots.

> **Thunder cap:** Storm Rifle gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Tobi Shot II progress.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Rapid Fire | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|------------|---------|----------|-------|--------|---------------|
| Bone LBG I | Apprentice | 1d6 | Normal | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone LBG II | Novice | 1d6 | Normal | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone LBG III | Novice | 1d8 | Normal | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Shot I | Veteran | 1d8 | Normal | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Rifle | Master | 2d4 | Normal | — | −25% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| Black Rifle | Sapphire★ | 2d6 | Normal | — | −30% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Shot I | Veteran | 1d6 | Fire | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Shot II | Master | 2d4 | Fire | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Inferno Rifle | Sapphire★ | 2d6 | Fire | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Puffer I | Veteran | 1d6 | Poison | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Puffer II | Master | 2d4 | Poison | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Toxin Rifle | Sapphire★ | 2d6 | Poison | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Shot I | Veteran | 1d6 | Normal | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Shot II | Master | 2d4 | Normal | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Rifle | Sapphire★ | 2d6 | Normal | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Shot I | Veteran | 1d6 | Sleep | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Shot II | Master | 2d4 | Sleep | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web Rifle | Sapphire★ | 2d6 | Sleep | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** Black Rifle requires Black Diablos specifically — a separate hunt from the standard variant.

> **Fire cap:** Inferno Rifle requires Azure Rathalos materials. The Ruby gates Rath Shot II; the Azure hunt and Gem gate Inferno Rifle.

> **Pukei cap:** Toxin Rifle requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Rapid Fire | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|------------|---------|----------|-------|--------|---------------|
| Shadow Rifle I | Veteran | 1d6 | Pierce | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Shadow Rifle I | Master | 2d4 | Pierce | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Shadow Rifle II | Sapphire★ | 2d6 | Pierce | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Zinogre Tree

| Weapon | Tier | Dmg Dice | Rapid Fire | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|------------|---------|----------|-------|--------|---------------|
| Zinogre Shot I | Veteran | 1d6 | Thunder | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Zinogre Rifle | Master | 2d4 | Thunder | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Storm Burst | Sapphire★ | 2d6 | Thunder | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Rapid Fire | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|------------|---------|----------|-------|--------|---------------|
| Nergal Shooter I | Master | 2d4 | Normal | Dragon 12 | −20% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous Shooter | Sapphire★ | 2d6 | Normal | Dragon 20 | −20% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Shooter I | Master | 2d4 | Normal | Dragon 12 | −25% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Shooter II | Sapphire★ | 2d6 | Normal | Dragon 20 | −25% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Shot I | Master | 2d4 | Fire | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Shot II | Sapphire★ | 2d6 | Fire | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Rifle I | Master | 2d4 | Pierce | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Rifle II | Sapphire★ | 2d6 | Pierce | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Rifle I | Master | 2d4 | Exhaust | Effluvium 40 | −5% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench Rifle | Sapphire★ | 2d6 | Exhaust | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Rifle I | Master | 2d4 | Pierce | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Rifle | Sapphire★ | 2d6 | Pierce | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Rifle I | Master | 2d4 | Thunder | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Rifle | Sapphire★ | 2d6 | Thunder | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Shot I | Master | 2d4 | Thunder | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Rifle | Sapphire★ | 2d6 | Thunder | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Damage dice represent a single shot.** Rapid Fire fires the listed ammo type twice per action. Storm Burst fires it four times. Both are defined in [[Light bowgun]]. The die value is always per-shot regardless of how many shots fire.

**Rapid Fire is ammo-type specific.** A weapon with Thunder RF fires thunder ammo twice (or four times for Storm Burst) but all other ammo types fire once normally. Switching ammo mid-combat to exploit a different RF type is not supported.

**Shadow Fire** (Nargacuga tree) — both Rapid Fire passes apply Bleeding 10 independently. A single action can therefore apply Bleeding 20 total against a Tenderized zone. See [[Ailments]] for Bleeding threshold and escalation.

**Storm Burst** (Zinogre) fires 4 Thunder RF shots per action. Each shot rolls the die and element independently. This is the highest hit-rate weapon in the LBG roster and excels against monsters weak to Thunder.

**Exhaust RF** (Vaal Rifle line) applies exhaustion buildup to the monster on each Exhaust Ammo hit fired under Rapid Fire. See [[Ailments]] for exhaustion threshold rules.

**Pierce RF** (Legiana, Ice Rifle, Glacial Shot, Nargacuga, Daora, Velkhana) pairs with pierce ammo that penetrates through the monster, hitting multiple zones in one pass. Two passes per action means two zone hits — uniquely effective on targets with multiple contiguous weak zones.

**Ice fork:** Ice Rifle and Glacial Shot both branch from Legiana Shot II. Ice Rifle keeps a deco slot. Glacial Shot has Element 18 and positive affinity but zero slots.

**Teostra Shot II** carries Fire and Blast simultaneously under Fire RF. Rapid Fire means Blast procs accumulate faster. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. See [[Blights]] for Iceblight effects.

**Namielle Thundersurge** applies to shot crits only. Element bonus from Water element on a crit is not doubled; only the +5 Thunder applies as a flat bonus after crit.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Wyvernblast mines** — all LBGs carry three Wyvernblast shells regardless of weapon line. Wyvernblast is not a Rapid Fire ammo type; it has its own action and trigger rules. See [[Light bowgun]].

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.

Cross-links: [[Light bowgun]] | [[Bowgun Ammo]] | [[Status effects]] | [[Elements]] | [[Ailments]] | [[Blights]]