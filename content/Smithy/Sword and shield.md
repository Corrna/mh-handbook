# Sword and Shield Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has four stats:

- **Damage Dice** — replaces the base 1d6 from your class.
- **Element / Status** — flat bonus added after the dice roll. Never doubled on a critical hit.
- **Affinity** — your crit/weak hit threshold. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

The Sword and Shield can use consumable items without sheathing. Using a potion, whetstone, or trap item costs 1 AP when your weapon is drawn.

There are two standard trees (Ore and Bone), two monster-specific trees (Nargacuga and Odogaron), and eight Elder Dragon or Apex trees that open at Master tier.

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

### Windmill

_Sword and Shield • 3 AP • Cooldown 3 rounds_

A rapid spinning combination of sword and shield that hits low, high and everywhere in between.

**Effect:** Deliver **3 rapid strikes** to a single target — two sword hits and one shield bash — each dealing **1d6 + Proficiency Bonus** damage (sword hits deal slashing, shield bash deals bludgeoning). After the third strike you may immediately use one item at no AP cost. This does not trigger a Concentration Check if you are mid-combo.

*Three hits and then a potion. The SnS is the only weapon that rewards you for doing both at once.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronSwordI["Iron Sword I -- 1d6 | -- | 0%"]
  IronSwordII["Iron Sword II -- 1d6 | -- | 0%"]
  IronSwordIII["Iron Sword III -- 1d8 | -- | 0%"]
  HuntersKnifeI["Hunter's Knife I -- 1d8 | -- | 0%"]
  SteelKnifeI["Steel Knife I -- 2d4 | -- | 0% | Slot1"]
  ChromeKatana["Chrome Katana -- 2d6 | -- | 0% | Slot2"]

  ThunderEdgeI["Thunder Edge I -- 1d6 | Thunder5 | -10%"]
  StormEdgeI["Storm Edge I -- 2d4 | Thunder10 | -5% | Slot1"]
  StormSlasher["Storm Slasher -- 2d6 | Thunder15 | 0% | Slot2"]

  FrostSaberI["Frost Saber I -- 1d6 | Ice5 | -5%"]
  IceSaberI["Ice Saber I -- 2d4 | Ice10 | 0% | Slot1"]
  CrystalSaber["Crystal Saber -- 2d6 | Ice15 | 0% | Slot1"]
  GlacialKnife["Glacial Knife -- 2d8 | Ice18 | +15%"]

  JagrasEdgeI["Jagras Edge I -- 1d6 | Para20 | -15%"]
  JagrasHackerSnS["Jagras Hacker SnS -- 2d4 | Para40 | -15% | Slot2"]
  AcidShredderSnS["Acid Shredder SnS -- 2d6 | Para70 | -10% | Slot2"]

  IronSwordI --> IronSwordII --> IronSwordIII
  IronSwordIII --> HuntersKnifeI --> SteelKnifeI --> ChromeKatana
  IronSwordIII --> ThunderEdgeI --> StormEdgeI --> StormSlasher
  IronSwordIII --> FrostSaberI --> IceSaberI
  IceSaberI --> CrystalSaber
  IceSaberI --> GlacialKnife
  IronSwordIII --> JagrasEdgeI --> JagrasHackerSnS --> AcidShredderSnS
end

class IronSwordI,IronSwordII,IronSwordIII,HuntersKnifeI,SteelKnifeI,ChromeKatana raw
class ThunderEdgeI,StormEdgeI,StormSlasher thunder
class FrostSaberI,IceSaberI,CrystalSaber,GlacialKnife ice
class JagrasEdgeI,JagrasHackerSnS,AcidShredderSnS para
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
  BoneSwordI["Bone Sword I -- 1d6 | -- | 0%"]
  BoneSwordII["Bone Sword II -- 1d6 | -- | 0%"]
  BoneSwordIII["Bone Sword III -- 1d8 | -- | 0%"]

  DiablosKnifeI["Diablos Knife I -- 1d8 | -- | -25%"]
  DiablosBladeSnS["Diablos Blade SnS -- 2d4 | -- | -25% | Slot1"]
  TrueDiablosKnife["True Diablos Knife -- 2d6 | -- | -30% | Slot1"]

  RathalosEdgeI["Rathalos Edge I -- 1d6 | Fire5 | -10%"]
  AzureKnifeI["Azure Knife I -- 2d4 | Fire10 | -5% | Slot2"]
  AzureKnifeII["Azure Knife II -- 2d6 | Fire15 | +5% | Slot2"]

  PukeiEdgeI["Pukei Edge I -- 1d6 | Poison20 | -10%"]
  PukeiKnifeI["Pukei Knife I -- 2d4 | Poison50 | -5% | Slot1"]
  PukeiStinger["Pukei Stinger -- 2d6 | Poison90 | 0% | Slot1"]

  BrachyEdgeI["Brachy Edge I -- 1d6 | Blast20 | -5%"]
  BrachyKnifeI["Brachy Knife I -- 2d4 | Blast40 | 0% | Slot1"]
  BrachydiosSlasher["Brachydios Slasher -- 2d6 | Blast60 | 0% | Slot2"]

  KhezuEdgeI["Khezu Edge I -- 1d6 | Sleep20 | -5%"]
  KhezuKnifeI["Khezu Knife I -- 2d4 | Sleep40 | 0% | Slot1"]
  KhezuWebSnS["Khezu Web SnS -- 2d6 | Sleep70 | 0% | Slot1"]

  BoneSwordI --> BoneSwordII --> BoneSwordIII
  BoneSwordIII --> DiablosKnifeI --> DiablosBladeSnS --> TrueDiablosKnife
  BoneSwordIII --> RathalosEdgeI --> AzureKnifeI --> AzureKnifeII
  BoneSwordIII --> PukeiEdgeI --> PukeiKnifeI --> PukeiStinger
  BoneSwordIII --> BrachyEdgeI --> BrachyKnifeI --> BrachydiosSlasher
  BoneSwordIII --> KhezuEdgeI --> KhezuKnifeI --> KhezuWebSnS
end

class BoneSwordI,BoneSwordII,BoneSwordIII bone
class DiablosKnifeI,DiablosBladeSnS,TrueDiablosKnife raw
class RathalosEdgeI,AzureKnifeI,AzureKnifeII fire
class PukeiEdgeI,PukeiKnifeI,PukeiStinger poison
class BrachyEdgeI,BrachyKnifeI,BrachydiosSlasher blast
class KhezuEdgeI,KhezuKnifeI,KhezuWebSnS sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. Consistent crit output with a dodge-counter reward.

**Weapon Property — Phantom Edge:** After a successful dodge followed by an attack in the same turn, that attack is made with advantage on the damage roll. Stacks with Tenderize — a dodged counter into a Tenderized part rolls three dice and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaEdgeI["Narga Edge I -- 1d6 | -- | +20% | Slot1"]
  TrueNargaEdgeI["True Narga Edge I -- 2d4 | -- | +25% | Slot2"]
  TrueNargaEdgeII["True Narga Edge II -- 2d6 | -- | +30% | Slot2"]
  NargaEdgeI --> TrueNargaEdgeI --> TrueNargaEdgeII
end

class NargaEdgeI,TrueNargaEdgeI,TrueNargaEdgeII narga
```

> Narga Edge I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Odogaron Tree

No element. High affinity with a bleed property on crits. Built for aggressive, relentless offense.

**Weapon Property — Rabid Fang:** On a critical hit, the target gains Bleeding 20. Bleeding deals ongoing damage at the start of the target's turn. See [[Ailments]] for Bleeding rules and duration.

```mermaid
graph TD
classDef odo fill:#1a0408,stroke:#601828,color:#e06080

subgraph ODO["ODOGARON TREE"]
  OdogaronEdgeI["Odogaron Edge I -- 1d6 | -- | +15% | Slot1"]
  DoguardEdgeI["Doguard Edge I -- 2d4 | -- | +20% | Slot2"]
  DoguardEdgeII["Doguard Edge II -- 2d6 | -- | +25% | Slot2"]
  OdogaronEdgeI --> DoguardEdgeI --> DoguardEdgeII
end

class OdogaronEdgeI,DoguardEdgeI,DoguardEdgeII odo
```

> Odogaron Edge I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalEdge["Nergal Edge -- 2d4 | Dragon12 | -25% | Slot1"]
  RuinousEdge["Ruinous Edge -- 2d6 | Dragon20 | -25% | Slot2"]
  NergalEdge --> RuinousEdge
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerEdgeI["Ruiner Edge I -- 2d4 | Dragon12 | -30% | Slot1"]
  RuinerEdgeII["Ruiner Edge II -- 2d6 | Dragon20 | -30% | Slot2"]
  RuinerEdgeI --> RuinerEdgeII
end

subgraph TEO["TEOSTRA"]
  TeostraSaber["Teostra Saber -- 2d4 | Fire12+Blast | +10% | Slot1"]
  TeostraHellknife["Teostra Hellknife -- 2d6 | Fire20+Blast | +15% | Slot2"]
  TeostraSaber --> TeostraHellknife
end

subgraph KD["KUSHALA DAORA"]
  DaoraEdgeI["Daora Edge I -- 2d4 | Ice12 | +20% | Slot1"]
  DaoraEdgeII["Daora Edge II -- 2d6 | Ice20 | +30% | Slot2"]
  DaoraEdgeI --> DaoraEdgeII
end

subgraph VH["VAAL HAZAK"]
  VaalEdgeI["Vaal Edge I -- 2d4 | Effluvium40 | -10% | Slot1"]
  StenchKnife["Stench Knife -- 2d6 | Effluvium80 | 0% | Slot2"]
  VaalEdgeI --> StenchKnife
end

subgraph VELK["VELKHANA"]
  VelkhanaEdgeI["Velkhana Edge I -- 2d4 | Ice12 | -5% | Slot1"]
  KeltusKnife["Keltus Knife -- 2d6 | Ice20 | 0% | Slot2"]
  VelkhanaEdgeI --> KeltusKnife
end

subgraph NAMI["NAMIELLE"]
  NamielleEdgeI["Namielle Edge I -- 2d4 | Water12 | +5% | Slot1"]
  LightbreakEdge["Lightbreak Edge -- 2d6 | Water20 | +10% | Slot2"]
  NamielleEdgeI --> LightbreakEdge
end

subgraph RAJ["RAJANG"]
  RajangEdgeI["Rajang Edge I -- 2d4 | Thunder12 | 0% | Slot1"]
  TrueRajangEdge["True Rajang Edge -- 2d6 | Thunder20 | +5% | Slot2"]
  RajangEdgeI --> TrueRajangEdge
end

class NergalEdge,RuinousEdge dragon
class RuinerEdgeI,RuinerEdgeII ruiner
class TeostraSaber,TeostraHellknife blast
class DaoraEdgeI,DaoraEdgeII wind
class VaalEdgeI,StenchKnife effluvium
class VelkhanaEdgeI,KeltusKnife velk
class NamielleEdgeI,LightbreakEdge nami
class RajangEdgeI,TrueRajangEdge rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional slashing damage attack at no AP cost. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. The SnS's high hit rate accelerates Blast threshold build-up faster than any other melee weapon.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. The SnS's high hit rate means this bonus fires more often per round than on any other weapon. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Iron Sword I | Apprentice | 1d6 | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron Sword II | Novice | 1d6 | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron Sword III | Novice | 1d8 | — | 0% | 0 | — | Dragonite ×2, Machalite ×3 |
| Hunter's Knife I | Veteran | 1d8 | — | 0% | 0 | — | Carbalite ×2, Fucium ×2 |
| Steel Knife I | Master | 2d4 | — | 0% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Chrome Katana | Sapphire★ | 2d6 | — | 0% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder Edge I | Veteran | 1d6 | ⚡ 5 | −10% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Storm Edge I | Master | 2d4 | ⚡ 10 | −5% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Storm Slasher | Sapphire★ | 2d6 | ⚡ 15 | 0% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Saber I | Veteran | 1d6 | ❄ 5 | −5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Ice Saber I | Master | 2d4 | ❄ 10 | 0% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Crystal Saber | Sapphire★ | 2d6 | ❄ 15 | 0% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Knife | Sapphire★ | 2d8 | ❄ 18 | +15% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras Edge I | Veteran | 1d6 | Para 20 | −15% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Hacker SnS | Master | 2d4 | Para 40 | −15% | 2 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Shredder SnS | Sapphire★ | 2d6 | Para 70 | −10% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Crystal Saber and Glacial Knife both branch from Ice Saber I. Crystal Saber is elemental — a deco slot, neutral affinity. Glacial Knife is raw-hybrid — highest element, bigger dice, positive affinity, zero slots.

> **Thunder cap:** Storm Slasher gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Storm Edge progress.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Bone Sword I | Apprentice | 1d6 | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Sword II | Novice | 1d6 | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Sword III | Novice | 1d8 | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Knife I | Veteran | 1d8 | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Blade SnS | Master | 2d4 | — | −25% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Knife | Sapphire★ | 2d6 | — | −30% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rathalos Edge I | Veteran | 1d6 | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Azure Knife I | Master | 2d4 | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Azure Knife II | Sapphire★ | 2d6 | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Edge I | Veteran | 1d6 | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Knife I | Master | 2d4 | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Stinger | Sapphire★ | 2d6 | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Edge I | Veteran | 1d6 | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Knife I | Master | 2d4 | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Slasher | Sapphire★ | 2d6 | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Edge I | Veteran | 1d6 | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Knife I | Master | 2d4 | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web SnS | Sapphire★ | 2d6 | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos Knife requires Black Diablos specifically — a separate hunt from the standard variant.

> **Fire cap:** Azure Knife II requires Azure Rathalos materials. The Rathalos Ruby gates Azure Knife I; the Azure hunt and Rathalos Gem gate Azure Knife II.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Narga Edge I | Veteran | 1d6 | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Edge I | Master | 2d4 | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Edge II | Sapphire★ | 2d6 | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Odogaron Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Odogaron Edge I | Veteran | 1d6 | — | +15% | 1 | — | Odo Scale ×3, Odo Claw ×3 |
| Doguard Edge I | Master | 2d4 | — | +20% | 2 | ★ Odogaron Plate ×1 | Odo Fang ×2, Odo Sinew ×2 |
| Doguard Edge II | Sapphire★ | 2d6 | — | +25% | 2 | ★ Odogaron Gem ×1 | Odo Scale+ ×2, Odo Claw+ ×2 |

> Rabid Fang triggers on weapon damage crits only — not on elemental bonus hits or status detonations.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Nergal Edge | Master | 2d4 | Dragon 12 | −25% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous Edge | Sapphire★ | 2d6 | Dragon 20 | −25% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Edge I | Master | 2d4 | Dragon 12 | −30% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Edge II | Sapphire★ | 2d6 | Dragon 20 | −30% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra Saber | Master | 2d4 | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Hellknife | Sapphire★ | 2d6 | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora Edge I | Master | 2d4 | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora Edge II | Sapphire★ | 2d6 | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Edge I | Master | 2d4 | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Stench Knife | Sapphire★ | 2d6 | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana Edge I | Master | 2d4 | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Knife | Sapphire★ | 2d6 | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Edge I | Master | 2d4 | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Edge | Sapphire★ | 2d6 | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Edge I | Master | 2d4 | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Edge | Sapphire★ | 2d6 | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Fastest status buildup in the roster.** The SnS attacks more frequently than any other weapon. Poison, Sleep, Paralysis, and Blast trigger on each individual hit — the SnS maximises trigger rolls per hunt more than any other weapon type.

**Nargacuga vs. Odogaron** — both are affinity-focused with no element. Nargacuga caps at +30% with the Phantom Edge dodge bonus on top. Odogaron caps at +25% but adds Bleeding on every crit, which compounds over rounds. On mobile targets where dodges are frequent, Nargacuga pulls ahead. On targets where you're landing continuous attacks, Odogaron's Bleeding output adds up fast.

**Ice fork:** Crystal Saber and Glacial Knife both branch from Ice Saber I. Crystal Saber keeps the Slot1 for a gem and stays at neutral affinity — the safe elemental pick. Glacial Knife has the highest element in the Ore tree (18) and positive affinity, but zero slots. It mirrors the Banbaro design seen in other weapon types.

**True Diablos Knife** is the Bone tree raw ceiling at 2d6, but with a severe affinity penalty. Pair with Resentment or Affinity Decorations. Requires Black Diablos specifically — standard Diablos materials cannot cap this line.

**Teostra Hellknife** carries Fire and Blast simultaneously. Fire applies to every hit. Blast builds a detonation threshold independently. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. The SnS's hit count makes Iceblight onset faster here than on any other Velkhana weapon. See [[Blights]] for full effects.

**Namielle Thundersurge** — the +20 Thunder bonus on crits is a flat post-calculation add. With the SnS hitting frequently, expected Thundersurge damage per round is higher than on slower weapons despite the same per-crit value.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.
