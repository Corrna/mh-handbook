# Lance Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has four stats:

- **Damage Dice** — replaces the base 1d8 from your class.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

Each Lance also has a **Guard Rating (1–5)** that determines how effectively the shield blocks incoming attacks. Higher Guard Ratings reduce blocked damage further and allow partial mitigation of Super Attacks. Guard Rating is a Lance-exclusive stat; full block mechanics are in the [[Lance]] class file.

**Guard Rating Reference:**

| Guard | Effect |
|-------|--------|
| 1–2 | Blocks standard attacks, reduces incoming damage |
| 3–4 | Can partially block some Super Attacks (take 50% damage) |
| 5 | Can partially block any attack including all Super Attacks |

Guard 5 is exclusive to **Vaal Lance II** — the only way to reduce damage from every Super Attack in the game.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Banbaro), and eight Elder Dragon or Apex trees that open at Master tier.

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

### Anchor Rage

_Lance • 2 AP • Reaction • Cooldown 3 rounds_

When the monster hits you, you do not move. You answer.

**Effect:** Declare as a reaction when you take damage. You do not move, flinch or lose any combo progress from the hit. Your next attack on your following turn gains **+15 Affinity** and **+4 flat damage** as a direct response to the blow you absorbed. You must make that attack — if you do not attack on your next turn the bonus is lost.

*The Lance does not dodge. It receipts.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef dragon  fill:#1a0a0a,stroke:#5a2020,color:#c06060

subgraph ORE["ORE TREE"]
  IronLanceI["Iron Lance I -- 1d8 | -- | 0%"]
  IronLanceII["Iron Lance II -- 1d8 | -- | 0%"]
  IronLanceIII["Iron Lance III -- 1d8 | -- | 0%"]
  BusterLanceI["Buster Lance I -- 1d8 | -- | 0%"]
  HeavyBusterI["Heavy Buster I -- 2d6 | -- | +5% | Slot1"]
  HeavyBusterII["Heavy Buster II -- 2d8 | -- | +5% | Slot2"]

  BoltLanceI["Bolt Lance I -- 1d8 | Thunder5 | 0%"]
  BoltLanceII["Bolt Lance II -- 2d6 | Thunder10 | +5% | Slot1"]
  BoltLanceIII["Bolt Lance III -- 2d8 | Thunder15 | +10% | Slot2"]

  FrostLanceI["Frost Lance I -- 1d8 | Ice5 | +5%"]
  IceStingerI["Ice Stinger I -- 2d6 | Ice10 | +10% | Slot1"]
  IceStingerII["Ice Stinger II -- 2d8 | Ice15 | +15% | Slot1"]
  GlacialSpike["Glacial Spike -- 2d8 | Ice18 | +15%"]

  DarkLanceI["Dark Lance I -- 1d8 | Dragon5 | -10%"]
  ReaverLanceI["Reaver Lance I -- 2d6 | Dragon10 | 0% | Slot1"]
  ReaverLanceII["Reaver Lance II -- 2d8 | Dragon15 | +5% | Slot2"]

  IronLanceI --> IronLanceII --> IronLanceIII
  IronLanceIII --> BusterLanceI --> HeavyBusterI --> HeavyBusterII
  IronLanceIII --> BoltLanceI --> BoltLanceII --> BoltLanceIII
  IronLanceIII --> FrostLanceI --> IceStingerI
  IceStingerI --> IceStingerII
  IceStingerI --> GlacialSpike
  IronLanceIII --> DarkLanceI --> ReaverLanceI --> ReaverLanceII
end

class IronLanceI,IronLanceII,IronLanceIII,BusterLanceI,HeavyBusterI,HeavyBusterII raw
class BoltLanceI,BoltLanceII,BoltLanceIII thunder
class FrostLanceI,IceStingerI,IceStingerII,GlacialSpike ice
class DarkLanceI,ReaverLanceI,ReaverLanceII dragon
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
  BoneLanceI["Bone Lance I -- 1d8 | -- | 0%"]
  BoneLanceII["Bone Lance II -- 1d8 | -- | 0%"]
  BoneLanceIII["Bone Lance III -- 1d8 | -- | 0%"]

  DiablosLanceI["Diablos Lance I -- 1d8 | -- | -25%"]
  DiablosTuskI["Diablos Tusk I -- 2d6 | -- | -25% | Slot1"]
  TrueDiablosLance["True Diablos Lance -- 2d8 | -- | -30% | Slot1"]

  RathSkewerI["Rath Skewer I -- 1d8 | Fire5 | -10%"]
  RathSkewerII["Rath Skewer II -- 2d6 | Fire10 | 0% | Slot2"]
  RathSkewerIII["Rath Skewer III -- 2d8 | Fire15 | +5% | Slot2"]

  PukeiSpikeI["Pukei Spike I -- 1d8 | Poison20 | +5%"]
  PukeiSpikeII["Pukei Spike II -- 2d6 | Poison50 | +5% | Slot1"]
  PukeiSpikeIII["Pukei Spike III -- 2d8 | Poison80 | +10% | Slot1"]

  BrachyLanceI["Brachy Lance I -- 1d8 | Blast20 | -5%"]
  BrachySpikeI["Brachy Spike I -- 2d6 | Blast40 | 0% | Slot1"]
  BrachydiosTusk["Brachydios Tusk -- 2d8 | Blast60 | 0% | Slot2"]

  KhezuLanceI["Khezu Lance I -- 1d8 | Sleep20 | -5%"]
  KhezuSpikeI["Khezu Spike I -- 2d6 | Sleep40 | 0% | Slot1"]
  KhezuNetLance["Khezu Net Lance -- 2d8 | Sleep70 | 0% | Slot1"]

  BoneLanceI --> BoneLanceII --> BoneLanceIII
  BoneLanceIII --> DiablosLanceI --> DiablosTuskI --> TrueDiablosLance
  BoneLanceIII --> RathSkewerI --> RathSkewerII --> RathSkewerIII
  BoneLanceIII --> PukeiSpikeI --> PukeiSpikeII --> PukeiSpikeIII
  BoneLanceIII --> BrachyLanceI --> BrachySpikeI --> BrachydiosTusk
  BoneLanceIII --> KhezuLanceI --> KhezuSpikeI --> KhezuNetLance
end

class BoneLanceI,BoneLanceII,BoneLanceIII bone
class DiablosLanceI,DiablosTuskI,TrueDiablosLance raw
class RathSkewerI,RathSkewerII,RathSkewerIII fire
class PukeiSpikeI,PukeiSpikeII,PukeiSpikeIII poison
class BrachyLanceI,BrachySpikeI,BrachydiosTusk blast
class KhezuLanceI,KhezuSpikeI,KhezuNetLance sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. Phantom Counter rewards perfect-reaction guard play — the moment a block lands precisely on the hit frame, the follow-up counter carries advantage on both rolls.

**Weapon Property — Phantom Counter:** After a successful Perfect Block (blocking at the exact moment of impact), your next Thrust action this turn is made with advantage on both the attack roll and the damage roll.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaLanceI["Narga Lance I -- 1d8 | -- | +20% | Slot1"]
  TrueNargaLanceI["True Narga Lance I -- 2d6 | -- | +25% | Slot2"]
  TrueNargaLanceII["True Narga Lance II -- 2d8 | -- | +30% | Slot2"]
  NargaLanceI --> TrueNargaLanceI --> TrueNargaLanceII
end

class NargaLanceI,TrueNargaLanceI,TrueNargaLanceII narga
```

> Narga Lance I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Banbaro Tree

Ice element. Moderate affinity. Frost Counter turns a blocked hit into an ice spike — the counter damage spikes significantly on ice-weak targets, making this the strongest single counter-hit weapon in the game on the right target.

**Weapon Property — Frost Counter:** When you land a Counter Thrust (the attack that follows a successful block reaction), deal an additional +5 Ice damage on top of the counter's normal damage. This bonus applies before elemental weakness multipliers.

```mermaid
graph TD
classDef ban fill:#0a1820,stroke:#2a4060,color:#60a8e0

subgraph BAN["BANBARO TREE"]
  BanbaroLanceI["Banbaro Lance I -- 1d8 | Ice5 | +5% | Slot1"]
  BanbaroLanceII["Banbaro Lance II -- 2d6 | Ice10 | +5% | Slot2"]
  TrueBanbaroLance["True Banbaro Lance -- 2d8 | Ice15 | +10% | Slot2"]
  BanbaroLanceI --> BanbaroLanceII --> TrueBanbaroLance
end

class BanbaroLanceI,BanbaroLanceII,TrueBanbaroLance ban
```

> Banbaro Lance I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalSpikeI["Nergal Spike I -- 2d6 | Dragon12 | -20% | Slot1"]
  NergalSpikeII["Nergal Spike II -- 2d8 | Dragon20 | -20% | Slot2"]
  NergalSpikeI --> NergalSpikeII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerSpikeI["Ruiner Spike I -- 2d6 | Dragon12 | -25% | Slot1"]
  RuinerSpikeII["Ruiner Spike II -- 2d8 | Dragon20 | -20% | Slot2"]
  RuinerSpikeI --> RuinerSpikeII
end

subgraph TEO["TEOSTRA"]
  TeostraSpearI["Teostra Spear I -- 2d6 | Fire12+Blast | +10% | Slot1"]
  TeostraSpearII["Teostra Spear II -- 2d8 | Fire20+Blast | +15% | Slot2"]
  TeostraSpearI --> TeostraSpearII
end

subgraph KD["KUSHALA DAORA"]
  DaorasPipeI["Daora's Pipe I -- 2d6 | Ice12 | +25% | Slot1"]
  DaorasPipeII["Daora's Pipe II -- 2d8 | Ice20 | +30% | Slot2"]
  DaorasPipeI --> DaorasPipeII
end

subgraph VH["VAAL HAZAK"]
  VaalLanceI["Vaal Lance I -- 2d6 | Effluvium40 | 0% | Slot1"]
  VaalLanceII["Vaal Lance II -- 2d8 | Effluvium80 | 0% | Slot2"]
  VaalLanceI --> VaalLanceII
end

subgraph VELK["VELKHANA"]
  VelkLanceI["Velk Lance I -- 2d6 | Ice12 | -5% | Slot1"]
  KeltusSpike["Keltus Spike -- 2d8 | Ice20 | 0% | Slot2"]
  VelkLanceI --> KeltusSpike
end

subgraph NAMI["NAMIELLE"]
  NamielleLanceI["Namielle Lance I -- 2d6 | Water12 | +5% | Slot1"]
  LightbreakLance["Lightbreak Lance -- 2d8 | Water20 | +10% | Slot2"]
  NamielleLanceI --> LightbreakLance
end

subgraph RAJ["RAJANG"]
  RajangLanceI["Rajang Lance I -- 2d6 | Thunder12 | 0% | Slot1"]
  TrueRajangLance["True Rajang Lance -- 2d8 | Thunder20 | +5% | Slot2"]
  RajangLanceI --> TrueRajangLance
end

class NergalSpikeI,NergalSpikeII dragon
class RuinerSpikeI,RuinerSpikeII ruiner
class TeostraSpearI,TeostraSpearII blast
class DaorasPipeI,DaorasPipeII wind
class VaalLanceI,VaalLanceII effluvium
class VelkLanceI,KeltusSpike velk
class NamielleLanceI,LightbreakLance nami
class RajangLanceI,TrueRajangLance rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional piercing damage attack at no AP cost. Counter Thrusts can trigger Deathfang on a killing counter. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc and requires no action.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. The Lance's guard already provides interrupt protection — Wind Shroud extends this to unblockable wind effects that bypass the shield. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. Counter Thrust hits apply Frost Shroud on each hit. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. This bonus persists until you are healed above half HP.

**Vaal Lance II — Guard 5:** The only weapon in the game with Guard 5. Can partially block any Super Attack including otherwise-unblockable moves. Effluvium 80 is the second-highest status value in the Elder Dragon tier.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Guard | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|-------|--------|---------------|
| Iron Lance I | Apprentice | 1d8 | — | 0% | 0 | 1 | — | Iron Ore ×3, Bone ×2 |
| Iron Lance II | Novice | 1d8 | — | 0% | 0 | 1 | — | Machalite ×3, Iron Ore ×4 |
| Iron Lance III | Novice | 1d8 | — | 0% | 0 | 2 | — | Dragonite ×2, Machalite ×3 |
| Buster Lance I | Veteran | 1d8 | — | 0% | 0 | 2 | — | Carbalite ×2, Fucium ×2 |
| Heavy Buster I | Master | 2d6 | — | +5% | 1 | 3 | — | Carbalite ×4, Hard Bone ×2 |
| Heavy Buster II | Sapphire★ | 2d8 | — | +5% | 2 | 4 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Bolt Lance I | Veteran | 1d8 | ⚡ 5 | 0% | 0 | 2 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Bolt Lance II | Master | 2d6 | ⚡ 10 | +5% | 1 | 3 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Bolt Lance III | Sapphire★ | 2d8 | ⚡ 15 | +10% | 2 | 4 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Lance I | Veteran | 1d8 | ❄ 5 | +5% | 0 | 2 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Ice Stinger I | Master | 2d6 | ❄ 10 | +10% | 1 | 3 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Ice Stinger II | Sapphire★ | 2d8 | ❄ 15 | +15% | 1 | 4 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Spike | Sapphire★ | 2d8 | ❄ 18 | +15% | 0 | 4 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Dark Lance I | Veteran | 1d8 | Dragon 5 | −10% | 0 | 2 | — | Machalite ×2, Elder Dragon Blood ×2 |
| Reaver Lance I | Master | 2d6 | Dragon 10 | 0% | 1 | 3 | ★ Elder Dragon Bone ×2 | Dragonvein Crystal ×2, Dragonite ×4 |
| Reaver Lance II | Sapphire★ | 2d8 | Dragon 15 | +5% | 2 | 4 | ★ Xeno Jiiva Gem ×1 | Elder Dragon Blood ×3, Dragonvein Crystal ×3 |

> **Ice fork:** Ice Stinger II and Glacial Spike both branch from Ice Stinger I. Ice Stinger II keeps Slot1 and Guard 4. Glacial Spike trades all slots for higher element (18) at the same Guard Rating.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Guard | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|-------|--------|---------------|
| Bone Lance I | Apprentice | 1d8 | — | 0% | 0 | 1 | — | Bone ×4, Monster Bone S ×2 |
| Bone Lance II | Novice | 1d8 | — | 0% | 0 | 1 | — | Monster Bone M ×3, Bone ×4 |
| Bone Lance III | Novice | 1d8 | — | 0% | 0 | 2 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Lance I | Veteran | 1d8 | — | −25% | 0 | 2 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Tusk I | Master | 2d6 | — | −25% | 1 | 3 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Lance | Sapphire★ | 2d8 | — | −30% | 1 | 4 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Skewer I | Veteran | 1d8 | 🔥 5 | −10% | 0 | 2 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Skewer II | Master | 2d6 | 🔥 10 | 0% | 2 | 3 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Rath Skewer III | Sapphire★ | 2d8 | 🔥 15 | +5% | 2 | 4 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Spike I | Veteran | 1d8 | Psn 20 | +5% | 0 | 2 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Spike II | Master | 2d6 | Psn 50 | +5% | 1 | 3 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Spike III | Sapphire★ | 2d8 | Psn 80 | +10% | 1 | 4 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Lance I | Veteran | 1d8 | Blast 20 | −5% | 0 | 2 | — | Brachy Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Spike I | Master | 2d6 | Blast 40 | 0% | 1 | 3 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Tusk | Sapphire★ | 2d8 | Blast 60 | 0% | 2 | 4 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Lance I | Veteran | 1d8 | Slp 20 | −5% | 0 | 2 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Spike I | Master | 2d6 | Slp 40 | 0% | 1 | 3 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Net Lance | Sapphire★ | 2d8 | Slp 70 | 0% | 1 | 4 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Guard | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|-------|--------|---------------|
| Narga Lance I | Veteran | 1d8 | — | +20% | 1 | 2 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Lance I | Master | 2d6 | — | +25% | 2 | 3 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Lance II | Sapphire★ | 2d8 | — | +30% | 2 | 4 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

> Phantom Counter and +30% Affinity combine to make this the highest single-counter burst in the Lance roster on non-elemental targets.

---

### Banbaro Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Guard | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|-------|--------|---------------|
| Banbaro Lance I | Veteran | 1d8 | ❄ 5 | +5% | 1 | 2 | — | Banbaro Scale ×3, Banbaro Pelt ×3 |
| Banbaro Lance II | Master | 2d6 | ❄ 10 | +5% | 2 | 3 | ★ Banbaro Plate ×1 | Banbaro Claw ×2, Banbaro Antler ×1 |
| True Banbaro Lance | Sapphire★ | 2d8 | ❄ 15 | +10% | 2 | 4 | ★ Banbaro Gem ×1 | Banbaro Pelt+ ×2, Banbaro Claw+ ×2 |

> Frost Counter's +5 Ice bonus applies before weakness multipliers, so it still gets noticeably better on ice-weak targets — it just no longer dwarfs the rest of the hit the way the old +30 did.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Guard | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|-------|--------|---------------|
| Nergal Spike I | Master | 2d6 | Dragon 12 | −20% | 1 | 3 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Nergal Spike II | Sapphire★ | 2d8 | Dragon 20 | −20% | 2 | 4 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Spike I | Master | 2d6 | Dragon 12 | −25% | 1 | 3 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Spike II | Sapphire★ | 2d8 | Dragon 20 | −20% | 2 | 4 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Spear I | Master | 2d6 | 🔥 12+Blast | +10% | 1 | 3 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Spear II | Sapphire★ | 2d8 | 🔥 20+Blast | +15% | 2 | 4 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora's Pipe I | Master | 2d6 | ❄ 12 | +25% | 1 | 3 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora's Pipe II | Sapphire★ | 2d8 | ❄ 20 | +30% | 2 | 4 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Lance I | Master | 2d6 | Effluvium 40 | 0% | 1 | 4 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Vaal Lance II | Sapphire★ | 2d8 | Effluvium 80 | 0% | 2 | **5** | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velk Lance I | Master | 2d6 | ❄ 12 | −5% | 1 | 3 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Spike | Sapphire★ | 2d8 | ❄ 20 | 0% | 2 | 4 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Lance I | Master | 2d6 | 💧 12 | +5% | 1 | 3 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Lance | Sapphire★ | 2d8 | 💧 20 | +10% | 2 | 4 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Lance I | Master | 2d6 | ⚡ 12 | 0% | 1 | 3 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Lance | Sapphire★ | 2d8 | ⚡ 20 | +5% | 2 | 4 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Guard Rating escalates with tier.** Apprentice and Novice weapons start at Guard 1–2. Every tier bump improves Guard by roughly one step. The only exception is **Vaal Lance II** at Guard 5 — one step above the Sapphire★ standard of Guard 4.

**Vaal Lance II** is the only weapon in the game capable of partially blocking every Super Attack. The Effluvium 80 status is also the second-highest status value in the Elder Dragon tier. The cost is zero affinity — pair with Resentment Decorations.

**Frost Counter vs. Daora's Pipe II.** Daora's Pipe II caps at Ice 20 with +30% Affinity — the best affinity in the Lance roster. Banbaro's True Banbaro Lance caps at Ice 15 with +10%, but Frost Counter adds +5 Ice on every counter. On ice-weak targets, Frost Counter closes the gap; on neutral targets, Daora's sustained crit output still wins.

**Nargacuga vs. Daora's Pipe II.** True Narga Lance II caps at +30% Affinity (matching Daora's) with no element and higher raw (2d8). Phantom Counter adds advantage on counter attacks. On non-elemental targets this is the strongest counter-hit Lance; on elemental targets Daora's or Banbaro pull ahead.

**True Diablos Lance.** The highest raw sustained DPS in the Bone tree at 2d8, −30% Affinity. The affinity penalty is the worst in the roster — this weapon rewards Weakness Exploit and Resentment Decorations heavily to convert its raw ceiling into actual damage output.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. Frost Counter's +5 Ice bonus is not subject to crit multiplication — it is always +5 flat (before weakness multipliers).
