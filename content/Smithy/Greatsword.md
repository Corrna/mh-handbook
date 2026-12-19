# Greatsword Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has four stats:

- **Damage Dice** — replaces the base 1d10 from your class.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. The Greatsword starts at -20%. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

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

### Adamant Charge

_Greatsword • 2 AP • Cooldown 4 rounds_

You lower your shoulder and move. Nothing stops you.

**Effect:** You charge in a straight line up to your full movement speed. During this movement you cannot be interrupted, staggered, flinched or knocked back by any attack. At the end of the charge you deliver a heavy slam dealing **2d10 + Proficiency Bonus** bludgeoning damage to the first target in your path. This attack ignores the standard D100 Affinity check — it deals full normal damage with no crit and no weak hit possible.

*The Adamant Charge does not negotiate with Affinity. It simply arrives.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  BusterSwordI["Buster Sword I -- 1d10 | -- | -20%"]
  BusterSwordII["Buster Sword II -- 1d10 | -- | -20%"]
  BusterSwordIII["Buster Sword III -- 1d12 | -- | -20%"]
  BusterBladeI["Buster Blade I -- 1d12 | -- | -15% | Slot1"]
  BusterBladeII["Buster Blade II -- 2d8 | -- | -10% | Slot1"]
  ChromeRazorI["Chrome Razor I -- 2d8 | -- | -10% | Slot2"]
  ChromeDeathscythe["Chrome Deathscythe -- 2d10 | -- | -10% | Slot3"]

  ThunderBladeI["Thunder Blade I -- 1d10 | Thunder5 | -15%"]
  LightningPunisherI["Lightning Punisher I -- 2d6 | Thunder10 | -10% | Slot1"]
  SeveringBolt["Severing Bolt -- 2d8 | Thunder15 | -5% | Slot2"]

  FreezeBladeI["Freeze Blade I -- 1d10 | Ice5 | -10%"]
  FrostBlazeI["Frost Blaze I -- 2d6 | Ice10 | -5% | Slot1"]
  IcicleFang["Icicle Fang -- 2d8 | Ice15 | 0% | Slot1"]
  GlacialDemon["Glacial Demon -- 2d10 | Ice18 | +15%"]

  JagrasBladeI["Jagras Blade I -- 1d10 | Para20 | -20%"]
  JagrasHackerI["Jagras Hacker I -- 2d8 | Para40 | -20% | Slot2"]
  AcidShredder["Acid Shredder -- 2d8 | Para70 | -15% | Slot2"]

  BusterSwordI --> BusterSwordII --> BusterSwordIII
  BusterSwordIII --> BusterBladeI --> BusterBladeII --> ChromeRazorI --> ChromeDeathscythe
  BusterSwordIII --> ThunderBladeI --> LightningPunisherI --> SeveringBolt
  BusterSwordIII --> FreezeBladeI --> FrostBlazeI
  FrostBlazeI --> IcicleFang
  FrostBlazeI --> GlacialDemon
  BusterSwordIII --> JagrasBladeI --> JagrasHackerI --> AcidShredder
end

class BusterSwordI,BusterSwordII,BusterSwordIII,BusterBladeI,BusterBladeII,ChromeRazorI,ChromeDeathscythe raw
class ThunderBladeI,LightningPunisherI,SeveringBolt thunder
class FreezeBladeI,FrostBlazeI,IcicleFang,GlacialDemon ice
class JagrasBladeI,JagrasHackerI,AcidShredder para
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
  BoneBladeI["Bone Blade I -- 1d10 | -- | -20%"]
  BoneBladeII["Bone Blade II -- 1d10 | -- | -15%"]
  BoneBladeIII["Bone Blade III -- 1d12 | -- | -15%"]

  DiablosBladeI["Diablos Blade I -- 1d12 | -- | -30%"]
  DiablosBreakerI["Diablos Breaker I -- 2d8 | -- | -30% | Slot1"]
  TrueDiablosBreaker["True Diablos Breaker -- 2d12 | -- | -35% | Slot1"]

  RathalosBladeI["Rathalos Blade I -- 1d10 | Fire5 | -15%"]
  RathalosGlaiveI["Rathalos Glaive I -- 2d6 | Fire10 | -10% | Slot2"]
  RathalosGlaiveII["Rathalos Glaive II -- 2d8 | Fire15 | +5% | Slot2"]

  PukeiBladeI["Pukei Blade I -- 1d10 | Poison20 | -15%"]
  PukeiScytheI["Pukei Scythe I -- 2d6 | Poison50 | -10% | Slot1"]
  PukeiExecutioner["Pukei Executioner -- 2d8 | Poison90 | 0% | Slot1"]

  BrachydiosBladeI["Brachydios Blade I -- 1d10 | Blast20 | -15%"]
  BrachySmasherI["Brachy Smasher I -- 2d6 | Blast40 | 0% | Slot1"]
  BrachydiosGlaive["Brachydios Glaive -- 2d8 | Blast60 | 0% | Slot2"]

  KhezuBladeI["Khezu Blade I -- 1d10 | Sleep20 | -10%"]
  KhezuSpikeI["Khezu Spike I -- 2d6 | Sleep40 | -5% | Slot1"]
  KhezuWeb["Khezu Web -- 2d8 | Sleep70 | 0% | Slot1"]

  BoneBladeI --> BoneBladeII --> BoneBladeIII
  BoneBladeIII --> DiablosBladeI --> DiablosBreakerI --> TrueDiablosBreaker
  BoneBladeIII --> RathalosBladeI --> RathalosGlaiveI --> RathalosGlaiveII
  BoneBladeIII --> PukeiBladeI --> PukeiScytheI --> PukeiExecutioner
  BoneBladeIII --> BrachydiosBladeI --> BrachySmasherI --> BrachydiosGlaive
  BoneBladeIII --> KhezuBladeI --> KhezuSpikeI --> KhezuWeb
end

class BoneBladeI,BoneBladeII,BoneBladeIII bone
class DiablosBladeI,DiablosBreakerI,TrueDiablosBreaker raw
class RathalosBladeI,RathalosGlaiveI,RathalosGlaiveII fire
class PukeiBladeI,PukeiScytheI,PukeiExecutioner poison
class BrachydiosBladeI,BrachySmasherI,BrachydiosGlaive blast
class KhezuBladeI,KhezuSpikeI,KhezuWeb sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. The opposite philosophy from Diablos — high crit consistency over raw ceiling.

**Weapon Property — Phantom Edge:** After a successful dodge followed by an attack in the same turn, that attack is made with advantage on the damage roll. Stacks with Tenderize — a dodged counter into a Tenderized part rolls three dice and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargacugaBladeI["Nargacuga Blade I -- 1d10 | -- | +20% | Slot1"]
  TrueNargaBladeI["True Narga Blade I -- 2d6 | -- | +25% | Slot2"]
  TrueNargaBladeII["True Narga Blade II -- 2d8 | -- | +30% | Slot2"]
  NargacugaBladeI --> TrueNargaBladeI --> TrueNargaBladeII
end

class NargacugaBladeI,TrueNargaBladeI,TrueNargaBladeII narga
```

> Nargacuga Blade I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Glavenus Tree

Fire element. The only GS line whose weapon property specifically rewards landing a True Charged Slash.

**Weapon Property — Whetstone Burst:** On a True Charged Slash, the fire element value is doubled for that hit only. Elemental damage is still never doubled on a critical hit — Whetstone Burst applies before the crit calculation, then only the dice are multiplied.

```mermaid
graph TD
classDef glav fill:#180a00,stroke:#602010,color:#e08030

subgraph GLAV["GLAVENUS TREE"]
  HellbladeBladeI["Hellblade Blade I -- 1d10 | Fire5 | -5% | Slot1"]
  HellbladeCleaverI["Hellblade Cleaver I -- 2d6 | Fire10 | 0% | Slot2"]
  HellbladeCleaverII["Hellblade Cleaver II -- 2d8 | Fire15 | 0% | Slot2"]
  HellbladeBladeI --> HellbladeCleaverI --> HellbladeCleaverII
end

class HellbladeBladeI,HellbladeCleaverI,HellbladeCleaverII glav
```

> Glavenus Blade I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalJudicator["Nergal Judicator -- 2d10 | Dragon12 | -30% | Slot1"]
  RuinousJudicator["Ruinous Judicator -- 2d12 | Dragon20 | -30% | Slot2"]
  NergalJudicator --> RuinousJudicator
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerJudicatorI["Ruiner Judicator I -- 2d10 | Dragon12 | -35% | Slot1"]
  RuinerJudicatorII["Ruiner Judicator II -- 2d12 | Dragon20 | -35% | Slot2"]
  RuinerJudicatorI --> RuinerJudicatorII
end

subgraph TEO["TEOSTRA"]
  TeostraBlaze["Teostra Blaze -- 2d8 | Fire12+Blast | +10% | Slot1"]
  TeostraHellblade["Teostra Hellblade -- 2d10 | Fire20+Blast | +15% | Slot2"]
  TeostraBlaze --> TeostraHellblade
end

subgraph KD["KUSHALA DAORA"]
  DaoraBladeI["Daora Blade I -- 2d6 | Ice12 | +20% | Slot1"]
  DaoraRazor["Daora Razor -- 2d8 | Ice20 | +30% | Slot2"]
  DaoraBladeI --> DaoraRazor
end

subgraph VH["VAAL HAZAK"]
  VaalScytheI["Vaal Scythe I -- 2d8 | Effluvium40 | -10% | Slot1"]
  DeathStenchHeel["Death Stench Heel -- 2d10 | Effluvium80 | 0% | Slot2"]
  VaalScytheI --> DeathStenchHeel
end

subgraph VELK["VELKHANA"]
  VelkhanaBladeI["Velkhana Blade I -- 2d6 | Ice12 | -5% | Slot1"]
  KeltusEdge["Keltus Edge -- 2d8 | Ice20 | 0% | Slot2"]
  VelkhanaBladeI --> KeltusEdge
end

subgraph NAMI["NAMIELLE"]
  NamielleBladeI["Namielle Blade I -- 2d6 | Water12 | +5% | Slot1"]
  LightbreakBlade["Lightbreak Blade -- 2d8 | Water20 | +10% | Slot2"]
  NamielleBladeI --> LightbreakBlade
end

subgraph RAJ["RAJANG"]
  RajangBladeI["Rajang Blade I -- 2d8 | Thunder12 | 0% | Slot1"]
  TrueRajangBlade["True Rajang Blade -- 2d10 | Thunder20 | +5% | Slot2"]
  RajangBladeI --> TrueRajangBlade
end

class NergalJudicator,RuinousJudicator dragon
class RuinerJudicatorI,RuinerJudicatorII ruiner
class TeostraBlaze,TeostraHellblade blast
class DaoraBladeI,DaoraRazor wind
class VaalScytheI,DeathStenchHeel effluvium
class VelkhanaBladeI,KeltusEdge velk
class NamielleBladeI,LightbreakBlade nami
class RajangBladeI,TrueRajangBlade rajang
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

| Weapon               | Tier       | Dmg Dice | Element | Affinity | Slots | Gate ★                   | Key Materials                                         |
| --------------------- | ---------- | -------- | ------- | -------- | ----- | ------------------------ | ----------------------------------------------------- |
| Buster Sword I       | Apprentice | 1d10     | —       | −20%     | 0     | —                        | Iron Ore ×3, Bone ×2                                  |
| Buster Sword II      | Novice     | 1d10     | —       | −20%     | 0     | —                        | Machalite ×3, Iron Ore ×5                             |
| Buster Sword III     | Novice     | 1d12     | —       | −20%     | 0     | —                        | Dragonite ×2, Machalite ×4                            |
| Buster Blade I       | Veteran    | 1d12     | —       | −15%     | 1     | —                        | Carbalite ×3, Fucium ×2                               |
| Buster Blade II      | Master     | 2d8      | —       | −10%     | 1     | —                        | Carbalite ×5, Hard Bone ×3                            |
| Chrome Razor I       | Master     | 2d8      | —       | −10%     | 2     | —                        | Dragonite ×4, Elder Dragon Blood ×1                   |
| Chrome Deathscythe   | Sapphire★  | 2d10     | —       | −10%     | 3     | ★ Xeno Crystal ×2        | Elder Dragon Bone ×3, Dragonite ×5                    |
| Thunder Blade I      | Veteran    | 1d10     | ⚡ 5    | −15%     | 0     | —                        | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2             |
| Lightning Punisher I | Master     | 2d6      | ⚡ 10    | −10%     | 1     | ★ Tobi-Kadachi Plate ×1  | Tobi Claw ×2, Tobi Membrane ×2                        |
| Severing Bolt        | Sapphire★  | 2d8      | ⚡ 15    | −5%      | 2     | ★ Zinogre Gem ×1         | Zinogre Claw ×2, Zinogre Jasper ×1                    |
| Freeze Blade I       | Veteran    | 1d10     | ❄ 5    | −10%     | 0     | —                        | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2       |
| Frost Blaze I        | Master     | 2d6      | ❄ 10    | −5%      | 1     | ★ Legiana Plate ×1       | Legiana Claw ×2, Legiana Wing ×2                      |
| Icicle Fang          | Sapphire★  | 2d8      | ❄ 15    | 0%       | 1     | ★ Legiana Gem ×1         | Legiana Claw ×3, Banbaro Scale ×2                     |
| Glacial Demon        | Sapphire★  | 2d10     | ❄ 18   | +15%     | 0     | ★ Banbaro Gem ×1         | Banbaro Claw ×3, Beotodus Scale ×2                    |
| Jagras Blade I       | Veteran    | 1d10     | Para 20 | −20%     | 0     | —                        | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Hacker I      | Master     | 2d8      | Para 40 | −20%     | 2     | ★ Jagras Gem ×1          | Jagras Hide ×3, Jagras Claw ×3                        |
| Acid Shredder        | Sapphire★  | 2d8      | Para 70 | −15%     | 2     | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1             |

> **Ice fork:** Icicle Fang and Glacial Demon both branch from Frost Blaze I. Icicle Fang is elemental — more element, a deco slot, neutral affinity. Glacial Demon is raw — highest element, massive raw, positive affinity, zero slots. Pick based on your build.

> **Thunder cap:** Severing Bolt gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Lightning Punisher progress.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Bone Blade I | Apprentice | 1d10 | — | −20% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Blade II | Novice | 1d10 | — | −15% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Blade III | Novice | 1d12 | — | −15% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Blade I | Veteran | 1d12 | — | −30% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Breaker I | Master | 2d8 | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Breaker | Sapphire★ | 2d12 | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rathalos Blade I | Veteran | 1d10 | 🔥 5 | −15% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rathalos Glaive I | Master | 2d6 | 🔥 10 | −10% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Rathalos Glaive II | Sapphire★ | 2d8 | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Blade I | Veteran | 1d10 | Psn 20 | −15% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Scythe I | Master | 2d6 | Psn 50 | −10% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Executioner | Sapphire★ | 2d8 | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachydios Blade I | Veteran | 1d10 | Blast 20 | −15% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Smasher I | Master | 2d6 | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Glaive | Sapphire★ | 2d8 | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Blade I | Veteran | 1d10 | Slp 20 | −10% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Spike I | Master | 2d6 | Slp 40 | −5% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web | Sapphire★ | 2d8 | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos Breaker requires Black Diablos specifically — a separate hunt from the standard variant. Hunting Black Diablos is the gate, not just acquiring the gem.

> **Fire cap:** Rathalos Glaive II requires Azure Rathalos materials. The Rathalos Ruby gates Glaive I; the Azure hunt and Rathalos Gem gate Glaive II.

> **Pukei cap:** Pukei Executioner requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

> **Khezu note:** Khezu Pale Extract is a unique material exclusive to Khezu with a moderate drop rate. It cannot be purchased or found elsewhere.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Nargacuga Blade I | Veteran | 1d10 | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Blade I | Master | 2d6 | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Blade II | Sapphire★ | 2d8 | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Glavenus Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Hellblade Blade I | Veteran | 1d10 | 🔥 5 | −5% | 1 | — | Glavenus Scale ×3, Glavenus Tail ×1 |
| Hellblade Cleaver I | Master | 2d6 | 🔥 10 | 0% | 2 | ★ Glavenus Gem ×1 | Glavenus Plate ×1, Glavenus Fang ×2 |
| Hellblade Cleaver II | Sapphire★ | 2d8 | 🔥 15 | 0% | 2 | ★ Glavenus Mantle ×1 | Glavenus Gem ×1, Glavenus Tail ×2 |

> Glavenus Mantle has a lower drop rate than a standard Gem. Expect multiple hunts.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Nergal Judicator | Master | 2d10 | Dragon 12 | −30% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous Judicator | Sapphire★ | 2d12 | Dragon 20 | −30% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Judicator I | Master | 2d10 | Dragon 12 | −35% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Judicator II | Sapphire★ | 2d12 | Dragon 20 | −35% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Blaze | Master | 2d8 | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Hellblade | Sapphire★ | 2d10 | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Blade I | Master | 2d6 | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Razor | Sapphire★ | 2d8 | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Scythe I | Master | 2d8 | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench Heel | Sapphire★ | 2d10 | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Blade I | Master | 2d6 | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Edge | Sapphire★ | 2d8 | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Blade I | Master | 2d6 | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Blade | Sapphire★ | 2d8 | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Blade I | Master | 2d8 | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Blade | Sapphire★ | 2d10 | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Highest raw in the roster** is shared by True Diablos Breaker and Ruiner Judicator II, both at 2d12. Both carry severe affinity penalties. Building into either means committing to raw damage through skills like Resentment or Heroics rather than affinity-based crits.

**Nargacuga vs. Diablos** is the central Greatsword philosophy question. +30% affinity and no element versus 2d12 and -35%. One expects crits and gets them reliably. The other accepts the floor in exchange for an enormous ceiling. Neither build is wrong.

**Glacial Demon vs. Daora Razor** — Both offer ice damage with positive affinity. Glacial Demon has higher element (18 vs 20 — Daora Razor actually edges it out now) but zero deco slots. Daora Razor has two slots and +30% affinity. The better pick depends on how much your build needs socket space.

**Teostra Hellblade** carries Fire and Blast simultaneously. Fire element adds to every hit directly. Blast builds a separate detonation threshold. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. Iceblight is a blight, not an ailment — see [[Blights]] for its full mechanical effects on the target.

**Namielle Thundersurge** — The +20 Thunder bonus on crits does not interact with Proficiency Bonus, Critical Boost, or elemental attack skills. It is a flat post-calculation add unique to Namielle weapons.

**Pukei Executioner** is the only Bone tree weapon that requires two separate monsters to complete — Pukei-Pukei for the Gem to reach Pukei Scythe, and Nightshade Pukei for the Sac to cap at Executioner.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Rajang** is classified alongside Elder Dragon trees for unlock purposes. Its weapons open at Master tier and Rajang Blade I requires at least one Rajang hunt before it appears at the Smithy.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.
