# Gunlance Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]] | [[Shells]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has five stats:

- **Damage Dice** — replaces the base 1d8 from your class.
- **Shell** — the shell type (Normal, Long, or Wide) and level (1–6). Shell attacks deal fixed damage that ignores all defence, never rolls dice, and cannot critically hit. See [[Shells]] for firing rules.
- **Element / Status** — flat bonus added after the dice roll on melee hits. Never doubled on a critical hit.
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

### Bullet Barrage

_Gunlance • 4 AP • Cooldown 4 rounds_

You abandon all pretense of structure and fire every shell you have loaded in rapid succession.

**Effect:** Fire all remaining loaded shells simultaneously, each dealing their normal shell damage. If you have 3 shells loaded you deal 3 shell hits. If 1 shell remains you deal 1 hit. After Bullet Barrage your weapon is empty and requires a Reload before shells can be used again. This action does not consume AP for the reload — the reload happens automatically after the barrage ends.

*Every shell goes. All at once. The reload is a problem for the next round.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  IronGLI["Iron GL I -- 1d8 | Normal Lv1 | -- | 0%"]
  IronGLII["Iron GL II -- 1d8 | Normal Lv1 | -- | 0%"]
  IronGLIII["Iron GL III -- 1d8 | Normal Lv2 | -- | 0%"]
  BusterGLI["Buster GL I -- 1d8 | Normal Lv3 | -- | 0%"]
  BusterGLII["Buster GL II -- 1d10 | Normal Lv4 | -- | 0% | Slot1"]
  ChromeGL["Chrome GL -- 2d8 | Normal Lv5 | -- | 0% | Slot2"]

  ThunderGLI["Thunder GL I -- 1d8 | Normal Lv3 | Thunder5 | -10%"]
  ThunderGLII["Thunder GL II -- 1d10 | Normal Lv4 | Thunder10 | -5% | Slot1"]
  StormBlaster["Storm Blaster -- 2d6 | Normal Lv5 | Thunder15 | 0% | Slot2"]

  FrostGLI["Frost GL I -- 1d8 | Long Lv3 | Ice5 | -5%"]
  FrostGLII["Frost GL II -- 2d6 | Long Lv4 | Ice10 | 0% | Slot1"]
  IcicleGL["Icicle GL -- 2d6 | Long Lv5 | Ice15 | 0% | Slot1"]
  GlacialCannon["Glacial Cannon -- 2d8 | Long Lv5 | Ice18 | +15%"]

  JagrasGLI["Jagras GL I -- 1d8 | Wide Lv3 | Para20 | -15%"]
  JagrasGLII["Jagras GL II -- 2d6 | Wide Lv4 | Para40 | -15% | Slot2"]
  AcidGL["Acid GL -- 2d6 | Wide Lv5 | Para70 | -10% | Slot2"]

  IronGLI --> IronGLII --> IronGLIII
  IronGLIII --> BusterGLI --> BusterGLII --> ChromeGL
  IronGLIII --> ThunderGLI --> ThunderGLII --> StormBlaster
  IronGLIII --> FrostGLI --> FrostGLII
  FrostGLII --> IcicleGL
  FrostGLII --> GlacialCannon
  IronGLIII --> JagrasGLI --> JagrasGLII --> AcidGL
end

class IronGLI,IronGLII,IronGLIII,BusterGLI,BusterGLII,ChromeGL raw
class ThunderGLI,ThunderGLII,StormBlaster thunder
class FrostGLI,FrostGLII,IcicleGL,GlacialCannon ice
class JagrasGLI,JagrasGLII,AcidGL para
```

> **Node key:** Name -- Dmg Dice | Shell | Element | Affinity | Slots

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
  BoneGLI["Bone GL I -- 1d8 | Wide Lv1 | -- | 0%"]
  BoneGLII["Bone GL II -- 1d8 | Wide Lv2 | -- | 0%"]
  BoneGLIII["Bone GL III -- 1d8 | Wide Lv2 | -- | 0%"]

  DiablosGLI["Diablos GL I -- 1d8 | Wide Lv3 | -- | -30%"]
  DiablosGLII["Diablos GL II -- 1d10 | Wide Lv4 | -- | -30% | Slot1"]
  TrueDiablosGL["True Diablos GL -- 2d8 | Wide Lv5 | -- | -35% | Slot1"]

  RathalosGLI["Rathalos GL I -- 1d8 | Wide Lv3 | Fire5 | -15%"]
  RathBlasterI["Rath Blaster I -- 1d10 | Wide Lv4 | Fire10 | -10% | Slot2"]
  RathBlasterII["Rath Blaster II -- 2d6 | Wide Lv5 | Fire15 | +5% | Slot2"]

  PukeiGLI["Pukei GL I -- 1d8 | Wide Lv3 | Poison20 | -10%"]
  PukeiGLII["Pukei GL II -- 1d10 | Wide Lv4 | Poison50 | -5% | Slot1"]
  PukeiBlaster["Pukei Blaster -- 2d6 | Wide Lv5 | Poison90 | 0% | Slot1"]

  BrachyGLI["Brachy GL I -- 1d8 | Normal Lv3 | Blast20 | -10%"]
  BrachyGLII["Brachy GL II -- 1d10 | Normal Lv4 | Blast40 | 0% | Slot1"]
  BrachydiosGL["Brachydios GL -- 2d6 | Normal Lv5 | Blast60 | 0% | Slot2"]

  KhezuGLI["Khezu GL I -- 1d8 | Long Lv3 | Sleep20 | -5%"]
  KhezuGLII["Khezu GL II -- 1d10 | Long Lv4 | Sleep40 | 0% | Slot1"]
  KhezuWebGL["Khezu Web GL -- 2d6 | Long Lv5 | Sleep70 | 0% | Slot1"]

  BoneGLI --> BoneGLII --> BoneGLIII
  BoneGLIII --> DiablosGLI --> DiablosGLII --> TrueDiablosGL
  BoneGLIII --> RathalosGLI --> RathBlasterI --> RathBlasterII
  BoneGLIII --> PukeiGLI --> PukeiGLII --> PukeiBlaster
  BoneGLIII --> BrachyGLI --> BrachyGLII --> BrachydiosGL
  BoneGLIII --> KhezuGLI --> KhezuGLII --> KhezuWebGL
end

class BoneGLI,BoneGLII,BoneGLIII bone
class DiablosGLI,DiablosGLII,TrueDiablosGL raw
class RathalosGLI,RathBlasterI,RathBlasterII fire
class PukeiGLI,PukeiGLII,PukeiBlaster poison
class BrachyGLI,BrachyGLII,BrachydiosGL blast
class KhezuGLI,KhezuGLII,KhezuWebGL sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. Rewards aggressive dodge-into-shell play.

**Weapon Property — Phantom Shell:** After a successful dodge followed by a Shell attack in the same turn, fire one additional shell of the same type at no additional AP cost.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaGLI["Narga GL I -- 1d8 | Wide Lv3 | -- | +20% | Slot1"]
  TrueNargaGLI["True Narga GL I -- 1d10 | Wide Lv4 | -- | +25% | Slot2"]
  TrueNargaGLII["True Narga GL II -- 2d6 | Wide Lv5 | -- | +30% | Slot2"]
  NargaGLI --> TrueNargaGLI --> TrueNargaGLII
end

class NargaGLI,TrueNargaGLI,TrueNargaGLII narga
```

> Narga GL I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Thunder element. Every individual shell fired — including each of Normal Burst Fire's three shots — deals bonus Thunder damage. The highest shell-based Thunder output in the tree.

**Weapon Property — Thunder Shells:** Each individual shell fired deals an additional +5 Thunder damage regardless of melee element. Normal Burst Fire's three shells each trigger this bonus separately.

```mermaid
graph TD
classDef zino fill:#0a0e18,stroke:#304070,color:#80a0e0

subgraph ZINO["ZINOGRE TREE"]
  ZinogreGLI["Zinogre GL I -- 1d8 | Normal Lv3 | Thunder5 | +10% | Slot1"]
  ZinogreGLII["Zinogre GL II -- 1d10 | Normal Lv4 | Thunder10 | +15% | Slot2"]
  ThunderBlaster["Thunder Blaster -- 2d6 | Normal Lv5 | Thunder15 | +20% | Slot2"]
  ZinogreGLI --> ZinogreGLII --> ThunderBlaster
end

class ZinogreGLI,ZinogreGLII,ThunderBlaster zino
```

> Zinogre GL I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  NergalGLI["Nergal GL I -- 2d6 | Normal Lv5 | Dragon12 | -30% | Slot1"]
  RuinousGL["Ruinous GL -- 2d8 | Normal Lv6 | Dragon20 | -30% | Slot2"]
  NergalGLI --> RuinousGL
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerGLI["Ruiner GL I -- 2d6 | Normal Lv5 | Dragon12 | -35% | Slot1"]
  RuinerGLII["Ruiner GL II -- 2d8 | Normal Lv6 | Dragon20 | -35% | Slot2"]
  RuinerGLI --> RuinerGLII
end

subgraph TEO["TEOSTRA"]
  TeostraGLI["Teostra GL I -- 2d6 | Wide Lv5 | Fire12+Blast | +10% | Slot1"]
  TeostraGLII["Teostra GL II -- 2d8 | Wide Lv6 | Fire20+Blast | +15% | Slot2"]
  TeostraGLI --> TeostraGLII
end

subgraph KD["KUSHALA DAORA"]
  DaoraGLI["Daora GL I -- 2d4 | Long Lv5 | Ice12 | +20% | Slot1"]
  DaoraGLII["Daora GL II -- 2d6 | Long Lv6 | Ice20 | +30% | Slot2"]
  DaoraGLI --> DaoraGLII
end

subgraph VH["VAAL HAZAK"]
  VaalGLI["Vaal GL I -- 2d6 | Long Lv5 | Effluvium40 | -10% | Slot1"]
  DeathStenchGL["Death Stench GL -- 2d8 | Long Lv6 | Effluvium80 | 0% | Slot2"]
  VaalGLI --> DeathStenchGL
end

subgraph VELK["VELKHANA"]
  VelkhanaGLI["Velkhana GL I -- 2d4 | Long Lv5 | Ice12 | -5% | Slot1"]
  KeltusGL["Keltus GL -- 2d6 | Long Lv6 | Ice20 | 0% | Slot2"]
  VelkhanaGLI --> KeltusGL
end

subgraph NAMI["NAMIELLE"]
  NamielleGLI["Namielle GL I -- 2d4 | Normal Lv5 | Water12 | +5% | Slot1"]
  LightbreakGL["Lightbreak GL -- 2d6 | Normal Lv6 | Water20 | +10% | Slot2"]
  NamielleGLI --> LightbreakGL
end

subgraph RAJ["RAJANG"]
  RajangGLI["Rajang GL I -- 2d6 | Normal Lv5 | Thunder12 | 0% | Slot1"]
  TrueRajangGL["True Rajang GL -- 2d8 | Normal Lv6 | Thunder20 | +5% | Slot2"]
  RajangGLI --> TrueRajangGL
end

class NergalGLI,RuinousGL dragon
class RuinerGLI,RuinerGLII ruiner
class TeostraGLI,TeostraGLII blast
class DaoraGLI,DaoraGLII wind
class VaalGLI,DeathStenchGL effluvium
class VelkhanaGLI,KeltusGL velk
class NamielleGLI,LightbreakGL nami
class RajangGLI,TrueRajangGL rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional piercing damage attack at no AP cost. The bonus attack follows all normal weapon rules and does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc and requires no action. Shell hits that trigger Blast also receive the Fire bonus.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. Shell hits do not apply Iceblight — melee hits only. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. This bonus cannot crit and is not doubled. Applies to melee hits only — shell hits cannot crit.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage. Shell hits do not roll dice and are not affected — melee hits only. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Shell | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-------|---------|----------|-------|--------|---------------|
| Iron GL I | Apprentice | 1d8 | Normal Lv1 | — | 0% | 0 | — | Iron Ore ×3, Bone ×2 |
| Iron GL II | Novice | 1d8 | Normal Lv1 | — | 0% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Iron GL III | Novice | 1d8 | Normal Lv2 | — | 0% | 0 | — | Dragonite ×2, Machalite ×3 |
| Buster GL I | Veteran | 1d8 | Normal Lv3 | — | 0% | 0 | — | Carbalite ×2, Fucium ×1 |
| Buster GL II | Master | 1d10 | Normal Lv4 | — | 0% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Chrome GL | Sapphire★ | 2d8 | Normal Lv5 | — | 0% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder GL I | Veteran | 1d8 | Normal Lv3 | ⚡ 5 | −10% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Thunder GL II | Master | 1d10 | Normal Lv4 | ⚡ 10 | −5% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Storm Blaster | Sapphire★ | 2d6 | Normal Lv5 | ⚡ 15 | 0% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost GL I | Veteran | 1d8 | Long Lv3 | ❄ 5 | −5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Frost GL II | Master | 2d6 | Long Lv4 | ❄ 10 | 0% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Icicle GL | Sapphire★ | 2d6 | Long Lv5 | ❄ 15 | 0% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Cannon | Sapphire★ | 2d8 | Long Lv5 | ❄ 18 | +15% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras GL I | Veteran | 1d8 | Wide Lv3 | Para 20 | −15% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras GL II | Master | 2d6 | Wide Lv4 | Para 40 | −15% | 2 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid GL | Sapphire★ | 2d6 | Wide Lv5 | Para 70 | −10% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Icicle GL and Glacial Cannon both branch from Frost GL II. Icicle GL keeps a deco slot and neutral affinity. Glacial Cannon has the highest element (Long 18) and positive affinity but zero slots.

> **Thunder cap:** Storm Blaster gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required regardless of Thunder GL II progress.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Shell | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-------|---------|----------|-------|--------|---------------|
| Bone GL I | Apprentice | 1d8 | Wide Lv1 | — | 0% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone GL II | Novice | 1d8 | Wide Lv2 | — | 0% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone GL III | Novice | 1d8 | Wide Lv2 | — | 0% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos GL I | Veteran | 1d8 | Wide Lv3 | — | −30% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos GL II | Master | 1d10 | Wide Lv4 | — | −30% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos GL | Sapphire★ | 2d8 | Wide Lv5 | — | −35% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rathalos GL I | Veteran | 1d8 | Wide Lv3 | 🔥 5 | −15% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Blaster I | Master | 1d10 | Wide Lv4 | 🔥 10 | −10% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Rath Blaster II | Sapphire★ | 2d6 | Wide Lv5 | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei GL I | Veteran | 1d8 | Wide Lv3 | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei GL II | Master | 1d10 | Wide Lv4 | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Blaster | Sapphire★ | 2d6 | Wide Lv5 | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy GL I | Veteran | 1d8 | Normal Lv3 | Blast 20 | −10% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy GL II | Master | 1d10 | Normal Lv4 | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios GL | Sapphire★ | 2d6 | Normal Lv5 | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu GL I | Veteran | 1d8 | Long Lv3 | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu GL II | Master | 1d10 | Long Lv4 | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web GL | Sapphire★ | 2d6 | Long Lv5 | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

> **Diablos cap:** True Diablos GL requires Black Diablos specifically — a separate hunt from the standard variant.

> **Fire cap:** Rath Blaster II requires Azure Rathalos materials. The Rathalos Ruby gates Rath Blaster I; the Azure hunt and Rathalos Gem gate Rath Blaster II.

> **Pukei cap:** Pukei Blaster requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Shell | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-------|---------|----------|-------|--------|---------------|
| Narga GL I | Veteran | 1d8 | Wide Lv3 | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga GL I | Master | 1d10 | Wide Lv4 | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga GL II | Sapphire★ | 2d6 | Wide Lv5 | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Zinogre Tree

| Weapon | Tier | Dmg Dice | Shell | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-------|---------|----------|-------|--------|---------------|
| Zinogre GL I | Veteran | 1d8 | Normal Lv3 | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Zinogre GL II | Master | 1d10 | Normal Lv4 | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Thunder Blaster | Sapphire★ | 2d6 | Normal Lv5 | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

> Thunder Shells trigger on every individual shell — Normal Burst Fire's three shots each add +5 Thunder, totalling +15 Thunder per burst action.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Shell | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|-------|---------|----------|-------|--------|---------------|
| Nergal GL I | Master | 2d6 | Normal Lv5 | Dragon 12 | −30% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Ruinous GL | Sapphire★ | 2d8 | Normal Lv6 | Dragon 20 | −30% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner GL I | Master | 2d6 | Normal Lv5 | Dragon 12 | −35% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner GL II | Sapphire★ | 2d8 | Normal Lv6 | Dragon 20 | −35% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Teostra GL I | Master | 2d6 | Wide Lv5 | 🔥 12+Blast | +10% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra GL II | Sapphire★ | 2d8 | Wide Lv6 | 🔥 20+Blast | +15% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora GL I | Master | 2d4 | Long Lv5 | ❄ 12 | +20% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora GL II | Sapphire★ | 2d6 | Long Lv6 | ❄ 20 | +30% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal GL I | Master | 2d6 | Long Lv5 | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench GL | Sapphire★ | 2d8 | Long Lv6 | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velkhana GL I | Master | 2d4 | Long Lv5 | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus GL | Sapphire★ | 2d6 | Long Lv6 | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle GL I | Master | 2d4 | Normal Lv5 | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak GL | Sapphire★ | 2d6 | Normal Lv6 | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang GL I | Master | 2d6 | Normal Lv5 | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang GL | Sapphire★ | 2d8 | Normal Lv6 | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Shell damage ignores all defence.** Shell attacks never roll dice and cannot critically hit — the damage is always the fixed value for that shell level. Only the melee hit uses dice and affinity.

**Shell type determines firing mode.** Normal fires three shells in a burst (each hits separately). Long fires one shell at double the fixed damage. Wide fires one shell hitting all targets in a 90° cone. Shell type is fixed at forging.

**Nargacuga vs. Zinogre** — Narga GL caps at +30% affinity with Phantom Shell rewarding dodge-forward play. Zinogre GL has Thunder 15 with positive affinity, and Thunder Shells add +15 Thunder per Normal Burst action. Against thunder-weak targets, Zinogre's shell output pulls ahead. Against anything else, Narga's raw consistency wins.

**Ice fork:** Icicle GL and Glacial Cannon both branch from Frost GL II. Icicle GL keeps a deco slot and neutral affinity. Glacial Cannon has Long 18 element and positive affinity but zero slots.

**True Diablos GL** is the Bone tree raw ceiling at 2d8 Wide with −35% affinity. Requires Black Diablos specifically — standard Diablos cannot cap this line.

**Teostra GL II** carries Fire and Blast simultaneously. Wide Sweep Blast hitting multiple targets can trigger Blast on all of them from one shell. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every melee hit. Shell hits do not apply Iceblight. See [[Blights]] for Iceblight effects.

**Namielle Thundersurge** applies to melee crits only. Shell hits cannot crit and do not receive the +20 Thunder bonus.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. Shell damage is always fixed regardless of element.
