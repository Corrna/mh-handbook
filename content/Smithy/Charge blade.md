# Charge Blade Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

The Charge Blade operates in two modes, each with its own base damage die. Weapons are forged and upgraded at the Smithy. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Sword Dice / Axe Dice** — two values separated by `/`. Sword Mode uses the first (1d8 base); Axe Mode and the Ultra Burst (SAED) use the second (1d10 base). See [[Charge blade]] for full mode mechanics.
- **Phial Type** — Impact or Element. Determines what phial discharges during SAED add. Impact phials deal bonus fixed KO blunt damage regardless of element. Element phials deal bonus elemental damage equal to the weapon's element value. See [[Charge blade]] for SAED rules.
- **Element / Status** — flat bonus added after the dice roll. Applied on normal sword and axe hits, and on Element phial discharges. Never doubled on a critical hit.
- **Affinity** — your crit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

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

### Morphing Advance

_Charge Blade • 2 AP • Cooldown 3 rounds_

The switch is the attack. The attack is the switch.

**Effect:** Switch modes (Sword to Axe or Axe to Sword) and immediately make a basic attack in the new mode at no additional AP cost. If the attack lands while your phials are at maximum charge, one phial discharges for free as part of the strike without consuming your phial release action. This does not trigger a Concentration Check if you are mid-combo.

*The weapon is most dangerous at the moment it changes. Morphing Advance is that moment on demand.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  ShellAxeI["Shell Axe I -- 1d8/1d10 | Impact | -- | 0%"]
  ShellAxeII["Shell Axe II -- 1d8/1d10 | Impact | -- | 0%"]
  ShellAxeIII["Shell Axe III -- 1d8/1d10 | Impact | -- | 0%"]
  BusterShieldI["Buster Shield I -- 1d8/1d10 | Impact | -- | -5% | Slot1"]
  BusterShieldII["Buster Shield II -- 1d10/2d8 | Impact | -- | 0% | Slot1"]
  ChromeShield["Chrome Shield -- 1d10/2d8 | Impact | -- | 0% | Slot2"]
  TyrantBlade["Tyrant Blade -- 2d8/2d10 | Impact | -- | +5% | Slot3"]

  ThunderShieldI["Thunder Shield I -- 1d8/1d10 | Element | Thunder5 | 0%"]
  StormAxe["Storm Axe -- 2d6/2d8 | Element | Thunder10 | +5% | Slot1"]
  VoltCrusher["Volt Crusher -- 2d6/2d8 | Element | Thunder15 | +10% | Slot2"]

  FrostShieldI["Frost Shield I -- 1d8/1d10 | Element | Ice5 | +5%"]
  FrostAxe["Frost Axe -- 2d6/2d8 | Element | Ice10 | +10% | Slot1"]
  FrostPierceCB["Frost Pierce CB -- 2d6/2d8 | Element | Ice15 | +15% | Slot2"]
  BitingGuard["Biting Guard -- 2d8/2d10 | Element | Ice18 | +20%"]

  JagrasShieldI["Jagras Shield I -- 1d8/1d10 | Impact | Para20 | -10%"]
  JagrasBreaker["Jagras Breaker -- 2d6/2d8 | Impact | Para50 | -5% | Slot1"]
  AcidShredderCB["Acid Shredder CB -- 2d6/2d8 | Impact | Para70 | 0% | Slot2"]

  ShellAxeI --> ShellAxeII --> ShellAxeIII
  ShellAxeIII --> BusterShieldI --> BusterShieldII --> ChromeShield --> TyrantBlade
  ShellAxeIII --> ThunderShieldI --> StormAxe --> VoltCrusher
  ShellAxeIII --> FrostShieldI --> FrostAxe
  FrostAxe --> FrostPierceCB
  FrostAxe --> BitingGuard
  ShellAxeIII --> JagrasShieldI --> JagrasBreaker --> AcidShredderCB
end

class ShellAxeI,ShellAxeII,ShellAxeIII,BusterShieldI,BusterShieldII,ChromeShield,TyrantBlade raw
class ThunderShieldI,StormAxe,VoltCrusher thunder
class FrostShieldI,FrostAxe,FrostPierceCB,BitingGuard ice
class JagrasShieldI,JagrasBreaker,AcidShredderCB para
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
  BoneShieldAxeI["Bone Shield Axe I -- 1d8/1d10 | Impact | -- | 0%"]
  BoneShieldAxeII["Bone Shield Axe II -- 1d8/1d10 | Impact | -- | 0%"]
  BoneShieldAxeIII["Bone Shield Axe III -- 1d8/1d10 | Impact | -- | 0%"]

  DiablosShieldAxeI["Diablos Shield Axe I -- 1d10/2d8 | Impact | -- | -25%"]
  DiablosBreakerCB["Diablos Breaker CB -- 2d8/2d10 | Impact | -- | -30% | Slot1"]
  TrueDiablosCB["True Diablos CB -- 2d10/2d10 | Impact | -- | -35% | Slot1"]

  RathShieldAxeI["Rath Shield Axe I -- 1d8/1d10 | Element | Fire5 | -10%"]
  RathalosBladeCB["Rathalos Blade CB -- 2d6/2d8 | Element | Fire10 | -5% | Slot2"]
  AzureCrusher["Azure Crusher -- 2d8/2d10 | Element | Fire15 | +5% | Slot2"]

  PukeiShieldAxeI["Pukei Shield Axe I -- 1d8/1d10 | Element | Poison20 | 0%"]
  PukeiShredder["Pukei Shredder -- 2d6/2d8 | Element | Poison50 | 0% | Slot1"]
  PukeiPulverizer["Pukei Pulverizer -- 2d6/2d8 | Element | Poison80 | +5% | Slot1"]

  BrachyShieldAxeI["Brachy Shield Axe I -- 1d8/1d10 | Impact | Blast20 | 0%"]
  BrachyBuster["Brachy Buster -- 2d6/2d8 | Impact | Blast40 | 0% | Slot1"]
  BrachydiosCrusher["Brachydios Crusher -- 2d6/2d8 | Impact | Blast60 | 0% | Slot2"]

  KhezuShieldAxeI["Khezu Shield Axe I -- 1d8/1d10 | Element | Sleep20 | 0%"]
  KhezuSpikeCB["Khezu Spike CB -- 2d6/2d8 | Element | Sleep40 | 0% | Slot1"]
  KhezuPulser["Khezu Pulser -- 2d6/2d8 | Element | Sleep70 | 0% | Slot1"]

  BoneShieldAxeI --> BoneShieldAxeII --> BoneShieldAxeIII
  BoneShieldAxeIII --> DiablosShieldAxeI --> DiablosBreakerCB --> TrueDiablosCB
  BoneShieldAxeIII --> RathShieldAxeI --> RathalosBladeCB --> AzureCrusher
  BoneShieldAxeIII --> PukeiShieldAxeI --> PukeiShredder --> PukeiPulverizer
  BoneShieldAxeIII --> BrachyShieldAxeI --> BrachyBuster --> BrachydiosCrusher
  BoneShieldAxeIII --> KhezuShieldAxeI --> KhezuSpikeCB --> KhezuPulser
end

class BoneShieldAxeI,BoneShieldAxeII,BoneShieldAxeIII bone
class DiablosShieldAxeI,DiablosBreakerCB,TrueDiablosCB raw
class RathShieldAxeI,RathalosBladeCB,AzureCrusher fire
class PukeiShieldAxeI,PukeiShredder,PukeiPulverizer poison
class BrachyShieldAxeI,BrachyBuster,BrachydiosCrusher blast
class KhezuShieldAxeI,KhezuSpikeCB,KhezuPulser sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

Impact phial. No element. Pure affinity. Equivalent philosophy to the Nargacuga GS line — trade element and phial power for consistent crit output.

**Weapon Property — Phantom Guard:** After a successful dodge, your next Axe Mode attack (including SAED) in the same turn has advantage on the damage roll. Stacks with Tenderize — a dodged axe hit into a Tenderized zone rolls three dice and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaShieldAxeI["Narga Shield Axe I -- 1d8/1d10 | Impact | -- | +20% | Slot1"]
  TrueNargaShieldAxeI["True Narga Shield Axe I -- 2d6/2d8 | Impact | -- | +25% | Slot2"]
  TrueNargaShieldAxeII["True Narga Shield Axe II -- 2d8/2d10 | Impact | -- | +30% | Slot2"]
  NargaShieldAxeI --> TrueNargaShieldAxeI --> TrueNargaShieldAxeII
end

class NargaShieldAxeI,TrueNargaShieldAxeI,TrueNargaShieldAxeII narga
```

> Narga Shield Axe I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Element phial. Thunder element. The only CB line whose weapon property specifically rewards performing an SAED.

**Weapon Property — Voltburst:** When you perform an SAED, each phial discharge deals an additional +5 Thunder damage. This bonus cannot crit and is not doubled. It fires regardless of phial type — Zinogre weapons always discharge Thunder on SAED, even in Impact phial mode if you switch.

```mermaid
graph TD
classDef zinogre fill:#0a0a1a,stroke:#303060,color:#a0a0f0

subgraph ZINO["ZINOGRE TREE"]
  ZinogreShieldAxeI["Zinogre Shield Axe I -- 1d8/1d10 | Element | Thunder5 | +10% | Slot1"]
  ThunderlordShieldAxeI["Thunderlord Shield Axe I -- 2d6/2d8 | Element | Thunder10 | +15% | Slot2"]
  ThunderlordShieldAxeII["Thunderlord Shield Axe II -- 2d8/2d10 | Element | Thunder15 | +20% | Slot2"]
  ZinogreShieldAxeI --> ThunderlordShieldAxeI --> ThunderlordShieldAxeII
end

class ZinogreShieldAxeI,ThunderlordShieldAxeI,ThunderlordShieldAxeII zinogre
```

> Zinogre Shield Axe I is its own entry point at Veteran tier, separate from the Ore and Bone trees. You must have hunted Zinogre at least once before it appears.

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
  NergalShieldI["Nergal Shield I -- 2d6/2d8 | Impact | Dragon12 | -25% | Slot1"]
  NergalShieldII["Nergal Shield II -- 2d8/2d10 | Impact | Dragon20 | -25% | Slot2"]
  NergalShieldI --> NergalShieldII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerShieldI["Ruiner Shield I -- 2d6/2d8 | Impact | Dragon12 | -30% | Slot1"]
  RuinerShieldII["Ruiner Shield II -- 2d8/2d10 | Impact | Dragon20 | -30% | Slot2"]
  RuinerShieldI --> RuinerShieldII
end

subgraph TEO["TEOSTRA"]
  TeostraShieldI["Teostra Shield I -- 2d6/2d8 | Element | Fire12+Blast | +15% | Slot1"]
  TeostraShieldII["Teostra Shield II -- 2d8/2d10 | Element | Fire20+Blast | +20% | Slot2"]
  TeostraShieldI --> TeostraShieldII
end

subgraph KD["KUSHALA DAORA"]
  DaoraShieldI["Daora Shield I -- 2d6/2d8 | Element | Ice12 | +20% | Slot1"]
  DaoraShieldII["Daora Shield II -- 2d8/2d10 | Element | Ice20 | +25% | Slot2"]
  DaoraShieldI --> DaoraShieldII
end

subgraph VH["VAAL HAZAK"]
  VaalShieldI["Vaal Shield I -- 2d6/2d8 | Impact | Effluvium40 | -5% | Slot1"]
  VaalShieldII["Vaal Shield II -- 2d8/2d10 | Impact | Effluvium80 | 0% | Slot2"]
  VaalShieldI --> VaalShieldII
end

subgraph VELK["VELKHANA"]
  VelkhanaShieldI["Velkhana Shield I -- 2d6/2d8 | Element | Ice12 | -5% | Slot1"]
  KeltusShield["Keltus Shield -- 2d8/2d10 | Element | Ice20 | 0% | Slot2"]
  VelkhanaShieldI --> KeltusShield
end

subgraph NAMI["NAMIELLE"]
  NamielleShieldI["Namielle Shield I -- 2d6/2d8 | Element | Water12 | +10% | Slot1"]
  LightbreakShield["Lightbreak Shield -- 2d8/2d10 | Element | Water20 | +15% | Slot2"]
  NamielleShieldI --> LightbreakShield
end

subgraph RAJ["RAJANG"]
  RajangShieldI["Rajang Shield I -- 2d6/2d8 | Impact | Thunder12 | +5% | Slot1"]
  TrueRajangShield["True Rajang Shield -- 2d8/2d10 | Impact | Thunder20 | +10% | Slot2"]
  RajangShieldI --> TrueRajangShield
end

class NergalShieldI,NergalShieldII dragon
class RuinerShieldI,RuinerShieldII ruiner
class TeostraShieldI,TeostraShieldII blast
class DaoraShieldI,DaoraShieldII wind
class VaalShieldI,VaalShieldII effluvium
class VelkhanaShieldI,KeltusShield velk
class NamielleShieldI,LightbreakShield nami
class RajangShieldI,TrueRajangShield rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional attack at no AP cost. SAED can trigger Deathfang. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's axe damage die. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. Element phial discharges during SAED accumulate Blast threshold — Dust of Destruction fires when the threshold breaks.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana CB applies Iceblight buildup to the target in addition to ice element damage. Applies on both sword and axe hits, and on Element phial discharges during SAED. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle CBs deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled. Applies on sword and axe hits.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. SAED phial discharges do not roll dice and are not affected — sword and axe hits only. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Shell Axe I | Apprentice | 1d8/1d10 | Impact | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Shell Axe II | Novice | 1d8/1d10 | Impact | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Shell Axe III | Novice | 1d8/1d10 | Impact | — | 0% | 0 | — | Dragonite ×2, Machalite ×4 |
| Buster Shield I | Veteran | 1d8/1d10 | Impact | — | −5% | 1 | — | Carbalite ×3, Fucium ×2 |
| Buster Shield II | Master | 1d10/2d8 | Impact | — | 0% | 1 | — | Carbalite ×5, Hard Bone ×3 |
| Chrome Shield | Master | 1d10/2d8 | Impact | — | 0% | 2 | — | Dragonite ×4, Elder Dragon Blood ×1 |
| Tyrant Blade | Sapphire★ | 2d8/2d10 | Impact | — | +5% | 3 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×5 |
| Thunder Shield I | Veteran | 1d8/1d10 | Element | ⚡ 5 | 0% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Storm Axe | Master | 2d6/2d8 | Element | ⚡ 10 | +5% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Volt Crusher | Sapphire★ | 2d6/2d8 | Element | ⚡ 15 | +10% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Shield I | Veteran | 1d8/1d10 | Element | ❄ 5 | +5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Frost Axe | Master | 2d6/2d8 | Element | ❄ 10 | +10% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Frost Pierce CB | Sapphire★ | 2d6/2d8 | Element | ❄ 15 | +15% | 2 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Biting Guard | Sapphire★ | 2d8/2d10 | Element | ❄ 18 | +20% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras Shield I | Veteran | 1d8/1d10 | Impact | Para 20 | −10% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Breaker | Master | 2d6/2d8 | Impact | Para 50 | −5% | 1 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Shredder CB | Sapphire★ | 2d6/2d8 | Impact | Para 70 | 0% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Frost Pierce CB and Biting Guard both branch from Frost Axe. Frost Pierce CB keeps two deco slots and solid element. Biting Guard sacrifices all slots for maximum element and the highest affinity of any ice CB. Pick based on whether your build needs socket space.

> **Thunder cap:** Volt Crusher gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Storm Axe progress.

---

### Bone Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Bone Shield Axe I | Apprentice | 1d8/1d10 | Impact | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Shield Axe II | Novice | 1d8/1d10 | Impact | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Shield Axe III | Novice | 1d8/1d10 | Impact | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Shield Axe I | Veteran | 1d10/2d8 | Impact | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Breaker CB | Master | 2d8/2d10 | Impact | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos CB | Sapphire★ | 2d10/2d10 | Impact | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Shield Axe I | Veteran | 1d8/1d10 | Element | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rathalos Blade CB | Master | 2d6/2d8 | Element | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Azure Crusher | Sapphire★ | 2d8/2d10 | Element | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Shield Axe I | Veteran | 1d8/1d10 | Element | Psn 20 | 0% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Shredder | Master | 2d6/2d8 | Element | Psn 50 | 0% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Pulverizer | Sapphire★ | 2d6/2d8 | Element | Psn 80 | +5% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Shield Axe I | Veteran | 1d8/1d10 | Impact | Blast 20 | 0% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Buster | Master | 2d6/2d8 | Impact | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Crusher | Sapphire★ | 2d6/2d8 | Impact | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Shield Axe I | Veteran | 1d8/1d10 | Element | Sleep 20 | 0% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Spike CB | Master | 2d6/2d8 | Element | Sleep 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Pulser | Sapphire★ | 2d6/2d8 | Element | Sleep 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos CB requires Black Diablos specifically. Its 2d10/2d10 dice are the highest Axe output in the entire roster but the −35% affinity is punishing without raw-support skills.

> **Fire cap:** Rathalos Blade CB gates at Rathalos Ruby; Azure Crusher requires Azure Rathalos materials. The Azure hunt and Rathalos Gem gate the cap.

> **Pukei cap:** Pukei Pulverizer requires the Nightshade Pukei Sac, obtainable only from the Nightshade variant.

> **Khezu note:** Khezu Pale Extract is a unique material exclusive to Khezu with a moderate drop rate. It cannot be purchased or found elsewhere.

---

### Nargacuga Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Narga Shield Axe I | Veteran | 1d8/1d10 | Impact | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Shield Axe I | Master | 2d6/2d8 | Impact | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Shield Axe II | Sapphire★ | 2d8/2d10 | Impact | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Zinogre Tree

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|--------|---------------|
| Zinogre Shield Axe I | Veteran | 1d8/1d10 | Element | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Thunderlord Shield Axe I | Master | 2d6/2d8 | Element | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Thunderlord Shield Axe II | Sapphire★ | 2d8/2d10 | Element | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Sword/Axe Dice | Phial | Element | Affinity | Slots | Key Materials |
|--------|------|----------------|-------|---------|----------|-------|---------------|
| Nergal Shield I | Master | 2d6/2d8 | Impact | Dragon 12 | −25% | 1 | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Nergal Shield II | Sapphire★ | 2d8/2d10 | Impact | Dragon 20 | −25% | 2 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Shield I | Master | 2d6/2d8 | Impact | Dragon 12 | −30% | 1 | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Shield II | Sapphire★ | 2d8/2d10 | Impact | Dragon 20 | −30% | 2 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Shield I | Master | 2d6/2d8 | Element | 🔥 12+Blast | +15% | 1 | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Shield II | Sapphire★ | 2d8/2d10 | Element | 🔥 20+Blast | +20% | 2 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Shield I | Master | 2d6/2d8 | Element | ❄ 12 | +20% | 1 | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Shield II | Sapphire★ | 2d8/2d10 | Element | ❄ 20 | +25% | 2 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Shield I | Master | 2d6/2d8 | Impact | Effluvium 40 | −5% | 1 | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Vaal Shield II | Sapphire★ | 2d8/2d10 | Impact | Effluvium 80 | 0% | 2 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Shield I | Master | 2d6/2d8 | Element | ❄ 12 | −5% | 1 | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Shield | Sapphire★ | 2d8/2d10 | Element | ❄ 20 | 0% | 2 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Shield I | Master | 2d6/2d8 | Element | 💧 12 | +10% | 1 | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Shield | Sapphire★ | 2d8/2d10 | Element | 💧 20 | +15% | 2 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Shield I | Master | 2d6/2d8 | Impact | ⚡ 12 | +5% | 1 | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Shield | Sapphire★ | 2d8/2d10 | Impact | ⚡ 20 | +10% | 2 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Impact vs Element Phial** is the central design question of every Charge Blade build. Impact phials deal bonus KO damage on SAED and accumulate stun buildup on the monster — better for crowd control and setting up topples. Element phials replicate the weapon's element value on every phial discharge — better against monsters with a defined elemental weakness where SAED can hit the weak zone repeatedly.

**True Diablos CB at 2d10/2d10** is the only weapon in the roster where both Sword and Axe dice reach 2d10. The −35% affinity penalty means every crit roll must overcome a severe threshold. It is the highest raw ceiling available and should be built around raw-support skills rather than crit builds.

**Nargacuga vs Zinogre** is the monster-specific philosophy split. True Narga Shield Axe II (+30%, Impact) maximizes SAED KO damage through affinity and Phantom Guard synergy — a dodged axe follow-up into an SAED is devastating. Thunderlord Shield Axe II (+20%, Element, Thunder15) runs Voltburst and stacks Element phial discharges — every SAED adds Thunder to each phial, making it extremely effective against Thunder-weak targets.

**Daora Shield II vs Keltus Shield** — Both are ice Element phial options at Sapphire tier. Daora Shield II (+25%, Ice20, two slots) has the higher affinity and is the better crit-elemental platform. Keltus Shield (0%, Ice20) trades all affinity for Frost Shroud — Iceblight on every hit from both modes. Against targets where Iceblight lands and compounds party damage, Keltus Shield has broader team value.

**Teostra Shield** carries Fire element and Blast simultaneously on an Element phial. SAED discharges add elemental damage and accumulate Blast buildup at the same time. See [[Status effects]] for Blast detonation rules.

**Teostra Shield vs Brachydios Crusher** — Both carry Blast. Teostra Shield II (Elder tier) surpasses Brachydios Crusher on dice and affinity. Brachydios Crusher remains the Blast Impact option for builds that want Impact phial KO rather than elemental SAED.

**Vaal Shield II** at 0% affinity is uniquely positioned as a utility Impact CB — Effluvium buildup on every hit disrupts the target's stamina and health recovery. Against Effluvium-susceptible monsters it degrades their combat effectiveness without the −35% tax of Diablos.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Rajang** is classified alongside Elder Dragon trees for unlock purposes. Its weapons open at Master tier and Rajang Shield I requires at least one Rajang hunt before it appears at the Smithy. True Rajang Shield is the only Impact Thunder CB in the Elder tier — it fills a niche against Thunder-weak targets where KO buildup is also viable.

**Element is never doubled on a critical hit.** Only the base dice multiply on a crit. This applies to Sword Mode hits, Axe Mode hits, and Element phial discharges without exception.
