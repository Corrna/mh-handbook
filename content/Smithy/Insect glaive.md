# Insect Glaive Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Damage Dice** — replaces the base die from your class. See [[Insect glaive]] for aerial attack rules and how the die changes based on stance.
- **Kinsect Bonus** — the extract colour this weapon enhances. Red boosts attack, White boosts movement, Orange grants defence. The bonus is passive and always active as long as you hold the relevant extract. See [[Weapon class/Insect glaive|Insect glaive]] for extract collection and duration rules.
- **Element / Status** — flat bonus added after the dice roll on all hits. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Rathalos), and eight Elder Dragon or Apex trees that open at Master tier.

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

### Diving Wyvern

_Insect Glaive • 3 AP • Cooldown 4 rounds_

You launch yourself skyward and come straight down like a javelin.

**Effect:** Launch yourself to maximum aerial height and plunge down onto the target, dealing **2d6 + Proficiency Bonus** slashing damage. If you have all three Kinsect extract buffs active (Red, White and Orange) this attack deals **3d6 + Proficiency Bonus** instead. This attack always counts as airborne.

*The glaive was built to go up. Diving Wyvern is the reminder that coming down is also an option.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronGlaiveI["Iron Glaive I -- 1d6 | Red | -- | 0%"]
  IronGlaiveII["Iron Glaive II -- 1d6 | Red | -- | 0%"]
  IronGlaiveIII["Iron Glaive III -- 1d8 | Red | -- | 0%"]
  GlaiveBladeI["Glaive Blade I -- 1d8 | Red | -- | 0%"]
  GlaiveBladeII["Glaive Blade II -- 2d6 | Red | -- | 0% | Slot1"]
  ChromeGlaive["Chrome Glaive -- 2d8 | Red | -- | 0% | Slot2"]

  ThunderGlaiveI["Thunder Glaive I -- 1d6 | White | Thunder5 | -10%"]
  StormGlaive["Storm Glaive -- 2d4 | White | Thunder10 | 0% | Slot1"]
  VoltGlaive["Volt Glaive -- 2d6 | White | Thunder15 | 0% | Slot2"]

  FrostGlaiveI["Frost Glaive I -- 1d6 | White | Ice5 | -5%"]
  FrostGlaiveII["Frost Glaive II -- 2d4 | White | Ice10 | 0% | Slot1"]
  IcicleGlaive["Icicle Glaive -- 2d6 | White | Ice15 | 0% | Slot1"]
  GlacialGlaive["Glacial Glaive -- 2d8 | White | Ice18 | +15%"]

  JagrasGlaiveI["Jagras Glaive I -- 1d6 | Orange | Para20 | -15%"]
  JagrasGlaiveII["Jagras Glaive II -- 2d4 | Orange | Para40 | -15% | Slot2"]
  AcidGlaive["Acid Glaive -- 2d6 | Orange | Para70 | -10% | Slot2"]

  IronGlaiveI --> IronGlaiveII --> IronGlaiveIII
  IronGlaiveIII --> GlaiveBladeI --> GlaiveBladeII --> ChromeGlaive
  IronGlaiveIII --> ThunderGlaiveI --> StormGlaive --> VoltGlaive
  IronGlaiveIII --> FrostGlaiveI --> FrostGlaiveII
  FrostGlaiveII --> IcicleGlaive
  FrostGlaiveII --> GlacialGlaive
  IronGlaiveIII --> JagrasGlaiveI --> JagrasGlaiveII --> AcidGlaive
end

class IronGlaiveI,IronGlaiveII,IronGlaiveIII,GlaiveBladeI,GlaiveBladeII,ChromeGlaive raw
class ThunderGlaiveI,StormGlaive,VoltGlaive thunder
class FrostGlaiveI,FrostGlaiveII,IcicleGlaive,GlacialGlaive ice
class JagrasGlaiveI,JagrasGlaiveII,AcidGlaive para
```

> **Node key:** Name -- Dmg Dice | Kinsect Bonus | Element | Affinity | Slots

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
  BoneGlaiveI["Bone Glaive I -- 1d6 | Orange | -- | 0%"]
  BoneGlaiveII["Bone Glaive II -- 1d6 | Orange | -- | 0%"]
  BoneGlaiveIII["Bone Glaive III -- 1d8 | Orange | -- | 0%"]

  DiablosGlaiveI["Diablos Glaive I -- 1d8 | Red | -- | -30%"]
  DiablosGlaiveII["Diablos Glaive II -- 2d6 | Red | -- | -30% | Slot1"]
  TrueDiablosGlaive["True Diablos Glaive -- 2d8 | Red | -- | -35% | Slot1"]

  RathalosGlaiveI["Rathalos Glaive I -- 1d6 | Red | Fire5 | -10%"]
  RathGlaiveI["Rath Glaive I -- 2d4 | Red | Fire10 | -5% | Slot2"]
  RathGlaiveII["Rath Glaive II -- 2d6 | Red | Fire15 | +5% | Slot2"]

  PukeiGlaiveI["Pukei Glaive I -- 1d6 | Orange | Poison20 | -10%"]
  PukeiSpike["Pukei Spike -- 2d4 | Orange | Poison50 | -5% | Slot1"]
  PukeiPiercer["Pukei Piercer -- 2d6 | Orange | Poison90 | 0% | Slot1"]

  BrachyGlaiveI["Brachy Glaive I -- 1d6 | Orange | Blast20 | -5%"]
  BrachySpike["Brachy Spike -- 2d4 | Orange | Blast40 | 0% | Slot1"]
  BrachydiosGlaive["Brachydios Glaive -- 2d6 | Orange | Blast60 | 0% | Slot2"]

  KhezuGlaiveI["Khezu Glaive I -- 1d6 | White | Sleep20 | -5%"]
  KhezuSpike["Khezu Spike -- 2d4 | White | Sleep40 | 0% | Slot1"]
  KhezuWebGlaive["Khezu Web Glaive -- 2d6 | White | Sleep70 | 0% | Slot1"]

  BoneGlaiveI --> BoneGlaiveII --> BoneGlaiveIII
  BoneGlaiveIII --> DiablosGlaiveI --> DiablosGlaiveII --> TrueDiablosGlaive
  BoneGlaiveIII --> RathalosGlaiveI --> RathGlaiveI --> RathGlaiveII
  BoneGlaiveIII --> PukeiGlaiveI --> PukeiSpike --> PukeiPiercer
  BoneGlaiveIII --> BrachyGlaiveI --> BrachySpike --> BrachydiosGlaive
  BoneGlaiveIII --> KhezuGlaiveI --> KhezuSpike --> KhezuWebGlaive
end

class BoneGlaiveI,BoneGlaiveII,BoneGlaiveIII bone
class DiablosGlaiveI,DiablosGlaiveII,TrueDiablosGlaive raw
class RathalosGlaiveI,RathGlaiveI,RathGlaiveII fire
class PukeiGlaiveI,PukeiSpike,PukeiPiercer poison
class BrachyGlaiveI,BrachySpike,BrachydiosGlaive blast
class KhezuGlaiveI,KhezuSpike,KhezuWebGlaive sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity with Red Kinsect Bonus. The mobility option — Phantom Vault synergises with aerial playstyle for consistent advantage windows.

**Weapon Property — Phantom Vault:** After a successful dodge, the next aerial attack is made with advantage on the damage roll. Stacks with Tenderize — a dodged vault into a Tenderized part rolls three dice and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaGlaiveI["Narga Glaive I -- 1d8 | Red | -- | +20% | Slot1"]
  TrueNargaGlaiveI["True Narga Glaive I -- 2d6 | Red | -- | +25% | Slot2"]
  TrueNargaGlaiveII["True Narga Glaive II -- 2d8 | Red | -- | +30% | Slot2"]
  NargaGlaiveI --> TrueNargaGlaiveI --> TrueNargaGlaiveII
end

class NargaGlaiveI,TrueNargaGlaiveI,TrueNargaGlaiveII narga
```

> Narga Glaive I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Rathalos Tree

Fire element with Red Kinsect Bonus. The Aerial Fire property makes aerial crits deal bonus fire damage, rewarding the Insect Glaive's natural aerial dominance.

**Weapon Property — Aerial Fire:** On a critical hit made from an aerial attack, deal an additional +5 Fire damage after the standard crit calculation. This bonus cannot crit and is not doubled.

```mermaid
graph TD
classDef rath fill:#180e06,stroke:#6a3020,color:#e07040

subgraph RATH["RATHALOS TREE"]
  RathalosGlaiveI["Rathalos Glaive I -- 1d8 | Red | Fire5 | -5% | Slot1"]
  RathalosGlaiveII["Rathalos Glaive II -- 2d6 | Red | Fire10 | 0% | Slot2"]
  RathalosGlaiveIII["Rathalos Glaive III -- 2d8 | Red | Fire15 | +5% | Slot2"]
  RathalosGlaiveI --> RathalosGlaiveII --> RathalosGlaiveIII
end

class RathalosGlaiveI,RathalosGlaiveII,RathalosGlaiveIII rath
```

> Rathalos Glaive I is its own entry point at Veteran tier, separate from the Bone Tree Rathalos branch. You must have hunted Rathalos at least once before it appears at the Smithy.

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
  NergalPikeI["Nergal Pike I -- 2d6 | Red | Dragon12 | -20% | Slot1"]
  RuinousPike["Ruinous Pike -- 2d8 | Red | Dragon20 | -20% | Slot2"]
  NergalPikeI --> RuinousPike
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerPikeI["Ruiner Pike I -- 2d6 | Red | Dragon12 | -25% | Slot1"]
  RuinerPikeII["Ruiner Pike II -- 2d8 | Red | Dragon20 | -25% | Slot2"]
  RuinerPikeI --> RuinerPikeII
end

subgraph TEO["TEOSTRA"]
  TeostraGlaiveI["Teostra Glaive I -- 2d6 | Red | Fire12+Blast | +10% | Slot1"]
  TeostraGlaiveII["Teostra Glaive II -- 2d8 | Red | Fire20+Blast | +15% | Slot2"]
  TeostraGlaiveI --> TeostraGlaiveII
end

subgraph KD["KUSHALA DAORA"]
  DaoraGlaiveI["Daora Glaive I -- 2d4 | White | Ice12 | +20% | Slot1"]
  DaoraGlaiveII["Daora Glaive II -- 2d6 | White | Ice20 | +30% | Slot2"]
  DaoraGlaiveI --> DaoraGlaiveII
end

subgraph VH["VAAL HAZAK"]
  VaalGlaiveI["Vaal Glaive I -- 2d6 | Orange | Effluvium40 | -10% | Slot1"]
  DeathStenchGlaive["Death Stench Glaive -- 2d8 | Orange | Effluvium80 | 0% | Slot2"]
  VaalGlaiveI --> DeathStenchGlaive
end

subgraph VELK["VELKHANA"]
  VelkhanaGlaiveI["Velkhana Glaive I -- 2d4 | White | Ice12 | -5% | Slot1"]
  KeltusGlaive["Keltus Glaive -- 2d6 | White | Ice20 | 0% | Slot2"]
  VelkhanaGlaiveI --> KeltusGlaive
end

subgraph NAMI["NAMIELLE"]
  NamielleGlaiveI["Namielle Glaive I -- 2d4 | Orange | Water12 | +5% | Slot1"]
  LightbreakGlaive["Lightbreak Glaive -- 2d6 | Orange | Water20 | +10% | Slot2"]
  NamielleGlaiveI --> LightbreakGlaive
end

subgraph RAJ["RAJANG"]
  RajangGlaiveI["Rajang Glaive I -- 2d6 | Red | Thunder12 | 0% | Slot1"]
  TrueRajangGlaive["True Rajang Glaive -- 2d8 | Red | Thunder20 | +5% | Slot2"]
  RajangGlaiveI --> TrueRajangGlaive
end

class NergalPikeI,RuinousPike dragon
class RuinerPikeI,RuinerPikeII ruiner
class TeostraGlaiveI,TeostraGlaiveII blast
class DaoraGlaiveI,DaoraGlaiveII wind
class VaalGlaiveI,DeathStenchGlaive effluvium
class VelkhanaGlaiveI,KeltusGlaive velk
class NamielleGlaiveI,LightbreakGlaive nami
class RajangGlaiveI,TrueRajangGlaive rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional slashing damage attack at no AP cost. Aerial attacks can trigger Deathfang. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc and requires no action.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled. Applies to melee crits only — Kinsect hits do not receive the bonus.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. Applies to both ground and aerial hits. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon           | Tier       | Dmg Dice | Kinsect Bonus | Element | Affinity | Slots | Gate ★                   | Key Materials                                         |
| ---------------- | ---------- | -------- | -------------- | ------- | -------- | ----- | ------------------------ | ----------------------------------------------------- |
| Iron Glaive I    | Apprentice | 1d6      | Red           | —       | 0%       | 0     | —                        | Iron Ore ×3, Bone ×2                                  |
| Iron Glaive II   | Novice     | 1d6      | Red           | —       | 0%       | 0     | —                        | Machalite ×3, Iron Ore ×4                             |
| Iron Glaive III  | Novice     | 1d8      | Red           | —       | 0%       | 0     | —                        | Dragonite ×2, Machalite ×3                            |
| Glaive Blade I   | Veteran    | 1d8      | Red           | —       | 0%       | 0     | —                        | Carbalite ×2, Fucium ×1                               |
| Glaive Blade II  | Master     | 2d6      | Red           | —       | 0%       | 1     | —                        | Carbalite ×4, Hard Bone ×2                            |
| Chrome Glaive    | Sapphire★  | 2d8      | Red           | —       | 0%       | 2     | ★ Xeno Crystal ×2        | Elder Dragon Bone ×3, Dragonite ×4                    |
| Thunder Glaive I | Veteran    | 1d6      | White         | ⚡ 5    | −10%     | 0     | —                        | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2             |
| Storm Glaive     | Master     | 2d4      | White         | ⚡ 10    | 0%       | 1     | ★ Tobi-Kadachi Plate ×1  | Tobi Claw ×2, Tobi Membrane ×2                        |
| Volt Glaive      | Sapphire★  | 2d6      | White         | ⚡ 15    | 0%       | 2     | ★ Zinogre Gem ×1         | Zinogre Claw ×2, Zinogre Jasper ×1                    |
| Frost Glaive I   | Veteran    | 1d6      | White         | ❄ 5    | −5%      | 0     | —                        | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2       |
| Frost Glaive II  | Master     | 2d4      | White         | ❄ 10    | 0%       | 1     | ★ Legiana Plate ×1       | Legiana Claw ×2, Legiana Wing ×2                      |
| Icicle Glaive    | Sapphire★  | 2d6      | White         | ❄ 15    | 0%       | 1     | ★ Legiana Gem ×1         | Legiana Claw ×3, Banbaro Scale ×2                     |
| Glacial Glaive   | Sapphire★  | 2d8      | White         | ❄ 18   | +15%     | 0     | ★ Banbaro Gem ×1         | Banbaro Claw ×3, Beotodus Scale ×2                    |
| Jagras Glaive I  | Veteran    | 1d6      | Orange        | Para 20 | −15%     | 0     | —                        | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Glaive II | Master     | 2d4      | Orange        | Para 40 | −15%     | 2     | ★ Jagras Gem ×1          | Jagras Hide ×3, Jagras Claw ×3                        |
| Acid Glaive      | Sapphire★  | 2d6      | Orange        | Para 70 | −10%     | 2     | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1             |

> **Ice fork:** Icicle Glaive and Glacial Glaive both branch from Frost Glaive II. Icicle Glaive keeps a deco slot. Glacial Glaive has Element 18 and positive affinity but zero slots.

> **Thunder cap:** Volt Glaive gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Storm Glaive progress.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Kinsect Bonus | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------------|---------|----------|-------|--------|---------------|
| Bone Glaive I | Apprentice | 1d6 | Orange | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Glaive II | Novice | 1d6 | Orange | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Glaive III | Novice | 1d8 | Orange | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Glaive I | Veteran | 1d8 | Red | — | −30% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Glaive II | Master | 2d6 | Red | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Glaive | Sapphire★ | 2d8 | Red | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rathalos Glaive I | Veteran | 1d6 | Red | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Glaive I | Master | 2d4 | Red | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Rath Glaive II | Sapphire★ | 2d6 | Red | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Glaive I | Veteran | 1d6 | Orange | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Spike | Master | 2d4 | Orange | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Piercer | Sapphire★ | 2d6 | Orange | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Glaive I | Veteran | 1d6 | Orange | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Spike | Master | 2d4 | Orange | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Glaive | Sapphire★ | 2d6 | Orange | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Glaive I | Veteran | 1d6 | White | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Spike | Master | 2d4 | White | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web Glaive | Sapphire★ | 2d6 | White | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos Glaive requires Black Diablos specifically — a separate hunt from the standard variant.

> **Fire cap:** Rath Glaive II requires Azure Rathalos materials. The Ruby gates Rath Glaive I; the Azure hunt and Gem gate Rath Glaive II.

> **Pukei cap:** Pukei Piercer requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Kinsect Bonus | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------------|---------|----------|-------|--------|---------------|
| Narga Glaive I | Veteran | 1d8 | Red | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Glaive I | Master | 2d6 | Red | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Glaive II | Sapphire★ | 2d8 | Red | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Rathalos Tree

| Weapon | Tier | Dmg Dice | Kinsect Bonus | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------------|---------|----------|-------|--------|---------------|
| Rathalos Glaive I | Veteran | 1d8 | Red | 🔥 5 | −5% | 1 | — | Rathalos Scale ×3, Rath Wing ×3 |
| Rathalos Glaive II | Master | 2d6 | Red | 🔥 10 | 0% | 2 | ★ Rathalos Ruby ×1 | Rath Claw ×2, Rath Head ×1 |
| Rathalos Glaive III | Sapphire★ | 2d8 | Red | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Plate ×1, Azure Rath Claw ×2 |

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Kinsect Bonus | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------------|---------|----------|-------|--------|---------------|
| Nergal Pike I | Master | 2d6 | Red | Dragon 12 | −20% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous Pike | Sapphire★ | 2d8 | Red | Dragon 20 | −20% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Pike I | Master | 2d6 | Red | Dragon 12 | −25% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Pike II | Sapphire★ | 2d8 | Red | Dragon 20 | −25% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Glaive I | Master | 2d6 | Red | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Glaive II | Sapphire★ | 2d8 | Red | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Glaive I | Master | 2d4 | White | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Glaive II | Sapphire★ | 2d6 | White | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Glaive I | Master | 2d6 | Orange | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench Glaive | Sapphire★ | 2d8 | Orange | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Glaive I | Master | 2d4 | White | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Glaive | Sapphire★ | 2d6 | White | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Glaive I | Master | 2d4 | Orange | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Glaive | Sapphire★ | 2d6 | Orange | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Glaive I | Master | 2d6 | Red | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Glaive | Sapphire★ | 2d8 | Red | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Kinsect Bonus** is passive and always active as long as you hold the relevant extract. Extracts must still be collected by directing your Kinsect during combat — the bonus does not grant extracts automatically. Extract mechanics, duration, and combination effects (Red + White + Orange = full triple buff) are detailed in [[Insect glaive]].

**Aerial Fire** (Rathalos tree) only triggers on aerial crits. Ground crits from Rathalos weapons deal normal crit damage with no fire bonus. Plan mount routes and aerial combo windows accordingly.

**Phantom Vault** (Nargacuga tree) stacks with all aerial attack modifiers. If you vault after a dodge into a Tenderized part, you roll at advantage and add the Tenderize bonus — the highest Insect Glaive burst window available.

**True Diablos Glaive** is the raw ceiling at 2d8 with Red Bonus — but the −35% affinity penalty demands Affinity Decorations or a build that ignores crits entirely.

**Ice fork:** Icicle Glaive and Glacial Glaive both branch from Frost Glaive II. Icicle Glaive keeps a deco slot. Glacial Glaive has Element 18 and positive affinity but zero slots.

**Teostra Glaive II** carries Fire and Blast simultaneously. Red Kinsect Bonus plus Fire element on aerial crits gives consistent damage output. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. See [[Blights]] for Iceblight effects.

**Namielle Thundersurge** applies to melee crits only — aerial or grounded. It does not apply to Kinsect hits.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.

Cross-links: [[Insect glaive]] | [[Status effects]] | [[Kinsects]] | [[Elements]] | [[Blights]]
