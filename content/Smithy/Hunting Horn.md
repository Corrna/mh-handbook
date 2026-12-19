# Hunting Horn Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has four stats:

- **Damage Dice** — replaces the base 1d10 from your class.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

Each Hunting Horn also has a **Note Set** — the combination of colored notes it produces. Your note set determines which songs you can perform. Song rules (note sequences, activation timing, duration) are in the [[Hunting Horn]] class file.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Kirin), and eight Elder Dragon or Apex trees that open at Master tier.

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

### Earthshaker

_Hunting Horn • 3 AP • Cooldown 4 rounds_

You bring your horn down into the earth with the force of a collapsing ceiling, sending a shockwave out through the ground in all directions.

**Effect:** Slam your horn into the ground. All targets within **20 feet** take **2d8 + Proficiency Bonus** bludgeoning damage and receive **+3 Stun stacks**. Allies within the radius are not affected. This does not require a performance sequence and does not generate or consume melody progress.

*Sometimes the melody is the impact.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef fire    fill:#180e06,stroke:#6a3020,color:#e07040

subgraph ORE["ORE TREE"]
  OreHornI["Ore Horn I -- 1d8 | -- | 0%"]
  OreHornII["Ore Horn II -- 1d8 | -- | 0%"]
  OreHornIII["Ore Horn III -- 1d10 | -- | 0%"]
  TigrexHornI["Tigrex Horn I -- 1d10 | -- | 0%"]
  TigrexRoarI["Tigrex Roar I -- 2d6 | -- | +5% | Slot1"]
  TigrexRoarII["Tigrex Roar II -- 2d8 | -- | +5% | Slot2"]

  KirinBoltI["Kirin Bolt I -- 1d10 | Thunder5 | 0%"]
  KirinThunderI["Kirin Thunder I -- 2d6 | Thunder10 | 0% | Slot1"]
  KirinThunderII["Kirin Thunder II -- 2d8 | Thunder15 | +5% | Slot2"]

  RathRoarI["Rath Roar I -- 1d10 | Fire5 | -5%"]
  RathHellhornI["Rath Hellhorn I -- 2d6 | Fire10 | 0% | Slot1"]
  RathHellhornII["Rath Hellhorn II -- 2d8 | Fire15 | +5% | Slot2"]

  JagrasBeaterI["Jagras Beater I -- 1d10 | Para20 | 0%"]
  ParalysisHornI["Paralysis Horn I -- 2d6 | Para50 | 0% | Slot1"]
  ParalysisHornII["Paralysis Horn II -- 2d8 | Para80 | 0% | Slot2"]

  OreHornI --> OreHornII --> OreHornIII
  OreHornIII --> TigrexHornI --> TigrexRoarI --> TigrexRoarII
  OreHornIII --> KirinBoltI --> KirinThunderI --> KirinThunderII
  OreHornIII --> RathRoarI --> RathHellhornI --> RathHellhornII
  OreHornIII --> JagrasBeaterI --> ParalysisHornI --> ParalysisHornII
end

class OreHornI,OreHornII,OreHornIII,TigrexHornI,TigrexRoarI,TigrexRoarII raw
class KirinBoltI,KirinThunderI,KirinThunderII thunder
class RathRoarI,RathHellhornI,RathHellhornII fire
class JagrasBeaterI,ParalysisHornI,ParalysisHornII para
```

> **Node key:** Name -- Dmg Dice | Element | Affinity | Slots

---

## Bone Tree

```mermaid
graph TD

classDef bone   fill:#141008,stroke:#4a4020,color:#c0a870
classDef raw    fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef ice    fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef poison fill:#0e0a18,stroke:#3a2a50,color:#b070e0
classDef blast  fill:#1a1008,stroke:#5a3a18,color:#d08030
classDef sleep  fill:#0a0a18,stroke:#2a2060,color:#8080d0

subgraph BONE["BONE TREE"]
  BoneHornI["Bone Horn I -- 1d8 | -- | 0%"]
  BoneHornII["Bone Horn II -- 1d8 | -- | 0%"]
  BoneHornIII["Bone Horn III -- 1d10 | -- | 0%"]

  DiablosHornI["Diablos Horn I -- 1d10 | -- | -25%"]
  DiablosBarrothI["Diablos Barroth I -- 2d6 | -- | -25% | Slot1"]
  TrueDiablosHorn["True Diablos Horn -- 2d8 | -- | -30% | Slot1"]

  CrystalHornI["Crystal Horn I -- 1d10 | Ice5 | +5%"]
  CrystalResonanceI["Crystal Resonance I -- 2d6 | Ice10 | +10% | Slot1"]
  CrystalResonanceII["Crystal Resonance II -- 2d8 | Ice15 | +15% | Slot2"]

  PukeiWhistleI["Pukei Whistle I -- 1d10 | Poison20 | 0%"]
  PukeiPipeI["Pukei Pipe I -- 2d6 | Poison50 | 0% | Slot1"]
  PukeiPipeII["Pukei Pipe II -- 2d8 | Poison80 | 0% | Slot1"]

  BrachyHornI["Brachy Horn I -- 1d10 | Blast20 | -5%"]
  BrachyBarrothI["Brachy Barroth I -- 2d6 | Blast40 | 0% | Slot1"]
  BrachydiosHorn["Brachydios Horn -- 2d8 | Blast60 | 0% | Slot2"]

  KhezuWhistleI["Khezu Whistle I -- 1d10 | Sleep20 | -5%"]
  KhezuPipeI["Khezu Pipe I -- 2d6 | Sleep40 | 0% | Slot1"]
  KhezuNetHorn["Khezu Net Horn -- 2d8 | Sleep70 | 0% | Slot1"]

  BoneHornI --> BoneHornII --> BoneHornIII
  BoneHornIII --> DiablosHornI --> DiablosBarrothI --> TrueDiablosHorn
  BoneHornIII --> CrystalHornI --> CrystalResonanceI --> CrystalResonanceII
  BoneHornIII --> PukeiWhistleI --> PukeiPipeI --> PukeiPipeII
  BoneHornIII --> BrachyHornI --> BrachyBarrothI --> BrachydiosHorn
  BoneHornIII --> KhezuWhistleI --> KhezuPipeI --> KhezuNetHorn
end

class BoneHornI,BoneHornII,BoneHornIII bone
class DiablosHornI,DiablosBarrothI,TrueDiablosHorn raw
class CrystalHornI,CrystalResonanceI,CrystalResonanceII ice
class PukeiWhistleI,PukeiPipeI,PukeiPipeII poison
class BrachyHornI,BrachyBarrothI,BrachydiosHorn blast
class KhezuWhistleI,KhezuPipeI,KhezuNetHorn sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. Silent Song removes the audio tell from song activation — critical for hunts where the horn's sound cue would alert or enrage the target. The Narga Horn line is also the only source of Night Vision, fitting for a horn cut from a nocturnal ambush predator.

**Weapon Property — Silent Song:** Songs from this weapon activate without an audible performance cue. Monsters will not flinch, interrupt, or enter enraged state in response to song activation. Earplugs songs from this horn additionally suppress monster roar interrupts for the user regardless of Earplug level.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaHornI["Narga Horn I -- 1d10 | -- | +20% | Slot1"]
  TrueNargaHornI["True Narga Horn I -- 2d6 | -- | +25% | Slot2"]
  TrueNargaHornII["True Narga Horn II -- 2d8 | -- | +30% | Slot2"]
  NargaHornI --> TrueNargaHornI --> TrueNargaHornII
end

class NargaHornI,TrueNargaHornI,TrueNargaHornII narga
```

> Narga Horn I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Kirin Tree

Thunder element. The Thunder Hymn property makes the Attack Up song a critical hit amplifier — a mechanic unique to this weapon line that rewards both buffs and crits simultaneously.

**Weapon Property — Thunder Hymn:** While an Attack Up song from this weapon is active, critical hits deal an additional +5 Thunder damage on top of the standard crit calculation. This bonus applies for the full song duration and is not doubled on the crit.

```mermaid
graph TD
classDef kirin fill:#121208,stroke:#5a5a20,color:#d4c040

subgraph KIRIN["KIRIN TREE"]
  KirinHornI["Kirin Horn I -- 1d10 | Thunder5 | 0% | Slot1"]
  KirinGrandHorn["Kirin Grand Horn -- 2d6 | Thunder10 | 0% | Slot2"]
  KirinAzurehorn["Kirin Azurehorn -- 2d8 | Thunder15 | +5% | Slot2"]
  KirinHornI --> KirinGrandHorn --> KirinAzurehorn
end

class KirinHornI,KirinGrandHorn,KirinAzurehorn kirin
```

> Kirin Horn I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalBarrothI["Nergal Barroth I -- 2d6 | Dragon12 | -20% | Slot1"]
  NergalBarrothII["Nergal Barroth II -- 2d8 | Dragon20 | -20% | Slot2"]
  NergalBarrothI --> NergalBarrothII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerBarrothI["Ruiner Barroth I -- 2d6 | Dragon12 | -25% | Slot1"]
  RuinerBarrothII["Ruiner Barroth II -- 2d8 | Dragon20 | -20% | Slot2"]
  RuinerBarrothI --> RuinerBarrothII
end

subgraph TEO["TEOSTRA"]
  TeostraWhistleI["Teostra Whistle I -- 2d6 | Fire12+Blast | +10% | Slot1"]
  TeostraWhistleII["Teostra Whistle II -- 2d8 | Fire20+Blast | +15% | Slot2"]
  TeostraWhistleI --> TeostraWhistleII
end

subgraph KD["KUSHALA DAORA"]
  DaorasHornI["Daora's Horn I -- 2d6 | Ice12 | +25% | Slot1"]
  DaorasHornII["Daora's Horn II -- 2d8 | Ice20 | +30% | Slot2"]
  DaorasHornI --> DaorasHornII
end

subgraph VH["VAAL HAZAK"]
  VaalMelodyI["Vaal Melody I -- 2d6 | Effluvium40 | -5% | Slot1"]
  VaalMelodyII["Vaal Melody II -- 2d8 | Effluvium80 | 0% | Slot2"]
  VaalMelodyI --> VaalMelodyII
end

subgraph VELK["VELKHANA"]
  VelkHornI["Velk Horn I -- 2d6 | Ice12 | -5% | Slot1"]
  KeltusHorn["Keltus Horn -- 2d8 | Ice20 | 0% | Slot2"]
  VelkHornI --> KeltusHorn
end

subgraph NAMI["NAMIELLE"]
  NamielleHornI["Namielle Horn I -- 2d6 | Water12 | +5% | Slot1"]
  LightbreakHorn["Lightbreak Horn -- 2d8 | Water20 | +10% | Slot2"]
  NamielleHornI --> LightbreakHorn
end

subgraph RAJ["RAJANG"]
  RajangHornI["Rajang Horn I -- 2d6 | Thunder12 | 0% | Slot1"]
  TrueRajangHorn["True Rajang Horn -- 2d8 | Thunder20 | +5% | Slot2"]
  RajangHornI --> TrueRajangHorn
end

class NergalBarrothI,NergalBarrothII dragon
class RuinerBarrothI,RuinerBarrothII ruiner
class TeostraWhistleI,TeostraWhistleII blast
class DaorasHornI,DaorasHornII wind
class VaalMelodyI,VaalMelodyII effluvium
class VelkHornI,KeltusHorn velk
class NamielleHornI,LightbreakHorn nami
class RajangHornI,TrueRajangHorn rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional bludgeoning damage attack at no AP cost. Song performances do not count — only melee swings can trigger Deathfang. The bonus attack does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. Song performances are not attacks — this bonus applies on the next melee swing after taking damage.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. The Blast Melody song boosts allies' Blast buildup — if an ally's weapon triggers Blast from that buff, Dust of Destruction does not apply to that proc. It only fires from Blast built by this weapon's own element.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. Song performances are also unaffected by wind pressure interrupts while playing this weapon. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +5 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled. Applies on melee attacks only — song performances do not crit and do not trigger Thundersurge.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all melee attacks with this weapon deal an additional die of the weapon's base damage. Song performances are not attacks and do not receive this bonus. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Note Set | Key Materials |
|--------|------|----------|---------|----------|-------|--------|----------|---------------|
| Ore Horn I | Apprentice | 1d8 | — | 0% | 0 | — | Atk Up · Def Up | Bone ×4, Iron Ore ×3 |
| Ore Horn II | Novice | 1d8 | — | 0% | 0 | — | Atk Up · Def Up | Machalite ×3, Iron Ore ×4 |
| Ore Horn III | Novice | 1d10 | — | 0% | 0 | — | Atk Up · Def Up · Stamina | Dragonite ×2, Machalite ×3 |
| Tigrex Horn I | Veteran | 1d10 | — | 0% | 0 | — | Atk Up L · Stamina · Earplugs | Tigrex Scale ×3, Tigrex Fang ×2 |
| Tigrex Roar I | Master | 2d6 | — | +5% | 1 | ★ Tigrex Ruby ×1 | Atk Up L · Affinity Up · Earplugs | Tigrex Scale ×4, Tigrex Ridge ×2 |
| Tigrex Roar II | Sapphire★ | 2d8 | — | +5% | 2 | ★ Tigrex Gem ×1 | Atk Up XL · Affinity Up · Earplugs L | Tigrex Scale+ ×3, Tigrex Plate ×1 |
| Kirin Bolt I | Veteran | 1d10 | ⚡ 5 | 0% | 0 | — | Thunder Res · Atk Up · Earplugs | Kirin Scale ×3, Kirin Thundertail ×2 |
| Kirin Thunder I | Master | 2d6 | ⚡ 10 | 0% | 1 | ★ Kirin Thundertail ×2 | Thunder Res L · Atk Up L · Earplugs | Kirin Scale+ ×3, Kirin Horn ×2 |
| Kirin Thunder II | Sapphire★ | 2d8 | ⚡ 15 | +5% | 2 | ★ Kirin Gem ×1 | Thunder Res L · Atk Up L · Earplugs | Kirin Azure Horn ×2, Kirin Thundertail+ ×1 |
| Rath Roar I | Veteran | 1d10 | 🔥 5 | −5% | 0 | — | Fire Res · Atk Up · HP Rec · Environment Resistance | Rathalos Scale ×3, Rathalos Wing ×2 |
| Rath Hellhorn I | Master | 2d6 | 🔥 10 | 0% | 1 | ★ Rathalos Ruby ×1 | Fire Res L · Atk Up L · HP Rec M · Environment Resistance | Rathalos Scale+ ×3, Rathalos Webbing ×2 |
| Rath Hellhorn II | Sapphire★ | 2d8 | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Fire Res L · Atk Up L · HP Rec L · Environment Resistance | Azure Rath Scale+ ×3, Rath Plate ×1 |
| Jagras Beater I | Veteran | 1d10 | Para 20 | 0% | 0 | — | Para Melody · Def Up · Stamina | Gr. Jagras Scale ×3, Paralysis Sac ×2 |
| Paralysis Horn I | Master | 2d6 | Para 50 | 0% | 1 | ★ Jagras Gem ×1 | Para Melody · Atk Up M · Def Up M | Gr. Jagras Scale+ ×3, Numb Sac ×2 |
| Paralysis Horn II | Sapphire★ | 2d8 | Para 80 | 0% | 2 | ★ Acidic Glavenus Gem ×1 | Para Melody · Atk Up L · Def Up L | A. Glavenus Scale ×3, King's Fang ×1 |

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Note Set | Key Materials |
|--------|------|----------|---------|----------|-------|--------|----------|---------------|
| Bone Horn I | Apprentice | 1d8 | — | 0% | 0 | — | Def Up · HP Rec | Bone ×4, Monster Bone S ×2 |
| Bone Horn II | Novice | 1d8 | — | 0% | 0 | — | Def Up · HP Rec | Monster Bone M ×3, Bone ×4 |
| Bone Horn III | Novice | 1d10 | — | 0% | 0 | — | Def Up M · HP Rec M | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Horn I | Veteran | 1d10 | — | −25% | 0 | — | Atk Up L · Stamina · Earplugs | Diablos Scale ×3, Diablos Hide ×3 |
| Diablos Barroth I | Master | 2d6 | — | −25% | 1 | ★ Diablos Plate ×1 | Atk Up XL · Stamina · Earplugs | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Horn | Sapphire★ | 2d8 | — | −30% | 1 | ★ Black Diablos Gem ×1 | Atk Up XL · Stamina L · Earplugs L | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Crystal Horn I | Veteran | 1d10 | ❄ 5 | +5% | 0 | — | Ice Res · Def Up M · Wind Resist · Environment Resistance | Legiana Scale ×3, Freezer Sac ×2 |
| Crystal Resonance I | Master | 2d6 | ❄ 10 | +10% | 1 | ★ Legiana Plate ×1 | Ice Res L · Def Up L · Wind Resist L · Environment Resistance | Legiana Scale+ ×3, Legiana Webbing ×2 |
| Crystal Resonance II | Sapphire★ | 2d8 | ❄ 15 | +15% | 2 | ★ Legiana Gem ×1 | Ice Res L · Def Up XL · Wind Resist L · Environment Resistance | Legiana Claw+ ×2, Legiana Thickscale ×2 |
| Pukei Whistle I | Veteran | 1d10 | Psn 20 | 0% | 0 | — | Poison Melody · HP Rec · Antidote | Pukei Scale ×3, Poison Sac ×2 |
| Pukei Pipe I | Master | 2d6 | Psn 50 | 0% | 1 | ★ Pukei Gem ×1 | Poison Melody · HP Rec L · Antidote | Pukei Scale+ ×3, Venom Sac ×2 |
| Pukei Pipe II | Sapphire★ | 2d8 | Psn 80 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | Poison Melody · HP Rec XL · Antidote | N. Pukei Scale+ ×2, Elder Poison Sac ×2 |
| Brachy Horn I | Veteran | 1d10 | Blast 20 | −5% | 0 | — | Blast Melody · Atk Up · Def Up | Brachy Scale ×3, Brachy Slime ×2 |
| Brachy Barroth I | Master | 2d6 | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Blast Melody · Atk Up L · Def Up | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Horn | Sapphire★ | 2d8 | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Blast Melody · Atk Up L · Def Up L | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Whistle I | Veteran | 1d10 | Slp 20 | −5% | 0 | — | Sleep Melody · HP Rec · Def Up | Khezu Scale ×3, Khezu Hide ×2 |
| Khezu Pipe I | Master | 2d6 | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Sleep Melody · HP Rec L · Def Up | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Net Horn | Sapphire★ | 2d8 | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Sleep Melody · HP Rec L · Def Up L | Khezu Scale+ ×2, Khezu Tail ×2 |

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Note Set | Key Materials |
|--------|------|----------|---------|----------|-------|--------|----------|---------------|
| Narga Horn I | Veteran | 1d10 | — | +20% | 1 | — | Atk Up L · Affinity Up · Earplugs · Night Vision | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Horn I | Master | 2d6 | — | +25% | 2 | ★ Nargacuga Plate ×1 | Atk Up L · Affinity Up · Earplugs · Night Vision | Narga Claw ×2, Narga Tail ×1 |
| True Narga Horn II | Sapphire★ | 2d8 | — | +30% | 2 | ★ Nargacuga Gem ×1 | Atk Up XL · Affinity Up · Earplugs L · Night Vision | Narga Pelt+ ×2, Narga Claw+ ×2 |

> Silent Song means all songs from this weapon — including the Affinity Up — activate silently. This makes the Narga Horn uniquely suited for solo hunts where song noise would otherwise disrupt positioning.

---

### Kirin Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Note Set | Key Materials |
|--------|------|----------|---------|----------|-------|--------|----------|---------------|
| Kirin Horn I | Veteran | 1d10 | ⚡ 5 | 0% | 1 | — | Thunder Res · Atk Up · Earplugs | Kirin Scale ×3, Kirin Thundertail ×2 |
| Kirin Grand Horn | Master | 2d6 | ⚡ 10 | 0% | 2 | ★ Kirin Thundertail ×2 | Thunder Res L · Atk Up L · Earplugs | Kirin Scale+ ×3, Kirin Horn ×2 |
| Kirin Azurehorn | Sapphire★ | 2d8 | ⚡ 15 | +5% | 2 | ★ Kirin Gem ×1 | Thunder Res L · Atk Up L · Earplugs | Kirin Azure Horn ×2, Kirin Thundertail+ ×1 |

> The Kirin tree shares note sets with the Ore thunder branch but gains the Thunder Hymn property. The +5 Thunder bonus on crits during Attack Up stacks with the weapon's listed ⚡15 element — Kirin Azurehorn outputs the highest per-crit thunder of any weapon in the roster.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Note Set | Key Materials |
|--------|------|----------|---------|----------|-------|--------|----------|---------------|
| Nergal Barroth I | Master | 2d6 | Dragon 12 | −20% | 1 | — | Dragon Res · Atk Up L · Earplugs | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Nergal Barroth II | Sapphire★ | 2d8 | Dragon 20 | −20% | 2 | ★ Nerg Gem ×1 | Dragon Res L · Atk Up XL · Earplugs L | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Barroth I | Master | 2d6 | Dragon 12 | −25% | 1 | — | Dragon Res · Atk Up L · Earplugs | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Barroth II | Sapphire★ | 2d8 | Dragon 20 | −20% | 2 | ★ Ruiner Nerg Gem ×1 | Dragon Res L · Atk Up XL · Earplugs L | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Whistle I | Master | 2d6 | 🔥 12+Blast | +10% | 1 | — | Fire Res L · Blast Melody · Atk Up L | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Whistle II | Sapphire★ | 2d8 | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Fire Res L · Blast Melody · Atk Up XL | Teostra Mane ×2, Teostra Claw ×3 |
| Daora's Horn I | Master | 2d6 | ❄ 12 | +25% | 1 | — | Wind Resist L · Def Up L · Earplugs | Kushala Scale ×3, Kushala Claw ×2 |
| Daora's Horn II | Sapphire★ | 2d8 | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Wind Resist XL · Def Up XL · Earplugs L | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Melody I | Master | 2d6 | Effluvium 40 | −5% | 1 | — | Effl Res · HP Boost L · HP Rec | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Vaal Melody II | Sapphire★ | 2d8 | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Effl Res L · HP Boost XL · HP Rec | Vaal Fang ×3, Vaal Plate ×1 |
| Velk Horn I | Master | 2d6 | ❄ 12 | −5% | 1 | — | Ice Res L · Wind Resist · Def Up | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Horn | Sapphire★ | 2d8 | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Ice Res L · Wind Resist L · Def Up L | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Horn I | Master | 2d6 | 💧 12 | +5% | 1 | — | Water Res · Atk Up L · HP Rec | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Horn | Sapphire★ | 2d8 | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Water Res L · Atk Up L · HP Rec L | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Horn I | Master | 2d6 | ⚡ 12 | 0% | 1 | — | Thunder Res · Atk Up L · Stamina | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Horn | Sapphire★ | 2d8 | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Thunder Res L · Atk Up XL · Stamina | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**All Hunting Horn damage is blunt.** This deals KO buildup on head hits, but at roughly half the Hammer's rate. Use a Horn when party support is worth more than raw KO pressure; use a Hammer when KO is the strategic priority.

**Note Set column key.** The Note Set column lists the primary songs each horn can play (abbreviated). Song activation sequences and durations are in the [[Hunting Horn]] class file. Resistance songs grant advantage on saves vs. that element for the song duration; see [[Elements]]. HP Rec restores hit points at the start of allies' turns.

**Blast Melody (Teostra Whistle, Brachy Horn lines).** The Blast Melody song applies a passive Blast buildup to all allies' melee attacks for the song duration. This stacks with any Blast already on the weapon doing the hitting. Blast threshold and detonation rules are in [[Status effects]].

**Para Melody / Poison Melody / Sleep Melody.** Status melody songs apply their status to the target directly via the performance — separate from any hit-based buildup the weapon provides. If a weapon also has the matching status element (e.g. Pukei Pipe II with Psn 80 + Poison Melody), both stacks accumulate independently and both count toward the threshold.

**Vaal Melody II** is the only weapon in the game with HP Boost XL and HP Recovery simultaneously. It is the premier sustain support weapon — pair with Def Up from a second horn in the party for maximum durability in long fights.

**Daora's Horn II** has the highest affinity of any Hunting Horn (+30%) and the best defensive song set in the game (Wind Resist XL + Def Up XL). It is the best all-around support weapon in the roster when affinity-based crits and party defense both matter.

**Thunder Hymn interactions.** The +5 Thunder bonus from Thunder Hymn applies when Attack Up is active from this weapon's own song. It does not apply from other sources of Attack Up (Argosy, items, other horns). The Kirin Azurehorn at +5% affinity and Thunder 15 outputs Thunder 15 + 5 = 20 effective Thunder on crits during Attack Up.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to all trees without exception.
