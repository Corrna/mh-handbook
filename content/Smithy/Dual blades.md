# Dual Blades Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

Weapons are forged and upgraded at the Smithy using monster parts and zenny. Your **class tier** determines which weapons you can access. Each weapon has four stats:

- **Damage Dice** — replaces the base 1d4×2 from your class. Each standard attack strikes with both blades; roll the listed die twice and sum the results.
- **Element / Status** — flat bonus added after each die roll. Both blade hits trigger element and status independently — Dual Blades builds ailments faster than any other weapon.
- **Affinity** — your crit/weak hit threshold. Affinity rolls once per full attack, not once per blade. See [[Damage]] for the full roll mechanic.
- **Deco Slots** — the number of decoration gems you can socket.

**Demon Mode:** Spend 1 AP to activate Demon Mode. While active, all Dual Blades attacks deal an additional +2 damage per blade hit and you gain access to the Blades of Fury combo. Maintaining Demon Mode costs 1 AP per turn. Demon Mode ends when you deactivate it or you cannot pay the upkeep.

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

### Shrouded Vault

_Dual Blades • 2 AP • Cooldown 3 rounds_

You dash through the monster in a single explosive burst, blades spinning.

**Effect:** Dash through the target dealing **3 hits** of **1d4 + Proficiency Bonus** slashing damage. Each hit rolls the D100 Affinity check independently. If Demon Mode is active when Shrouded Vault is used, add your current Demon Mode damage bonus to each hit. You exit on the opposite side of the monster and may continue your turn from that position.

*Three hits through the monster. You end up where they were not expecting you.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  DualBladesI["Dual Blades I -- 1d4x2 | -- | +10%"]
  DualBladesII["Dual Blades II -- 1d4x2 | -- | +10%"]
  DualBladesIII["Dual Blades III -- 1d6x2 | -- | +10%"]
  HuntersFangsI["Hunter's Fangs I -- 1d6x2 | -- | +10%"]
  SteelTwinsI["Steel Twins I -- 1d8x2 | -- | +10% | Slot1"]
  ChromeFangs["Chrome Fangs -- 2d4x2 | -- | +10% | Slot2"]

  ThunderBladesI["Thunder Blades I -- 1d4x2 | Thunder5 | +5%"]
  StormTwinsI["Storm Twins I -- 1d6x2 | Thunder10 | +10% | Slot1"]
  StormDancer["Storm Dancer -- 1d6x2 | Thunder15 | +15% | Slot2"]

  FrostBladesI["Frost Blades I -- 1d4x2 | Ice5 | +5%"]
  IceTwinsI["Ice Twins I -- 1d6x2 | Ice10 | +10% | Slot1"]
  CrystalBlades["Crystal Blades -- 1d6x2 | Ice15 | +10% | Slot1"]
  GlacialFangs["Glacial Fangs -- 1d8x2 | Ice18 | +25%"]

  JagrasBladesI["Jagras Blades I -- 1d4x2 | Para20 | -15%"]
  JagrasHackerDB["Jagras Hacker DB -- 1d6x2 | Para40 | -15% | Slot2"]
  AcidShredderDB["Acid Shredder DB -- 1d6x2 | Para70 | -10% | Slot2"]

  DualBladesI --> DualBladesII --> DualBladesIII
  DualBladesIII --> HuntersFangsI --> SteelTwinsI --> ChromeFangs
  DualBladesIII --> ThunderBladesI --> StormTwinsI --> StormDancer
  DualBladesIII --> FrostBladesI --> IceTwinsI
  IceTwinsI --> CrystalBlades
  IceTwinsI --> GlacialFangs
  DualBladesIII --> JagrasBladesI --> JagrasHackerDB --> AcidShredderDB
end

class DualBladesI,DualBladesII,DualBladesIII,HuntersFangsI,SteelTwinsI,ChromeFangs raw
class ThunderBladesI,StormTwinsI,StormDancer thunder
class FrostBladesI,IceTwinsI,CrystalBlades,GlacialFangs ice
class JagrasBladesI,JagrasHackerDB,AcidShredderDB para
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
  BoneBladesI["Bone Blades I -- 1d4x2 | -- | +10%"]
  BoneBladesII["Bone Blades II -- 1d4x2 | -- | +10%"]
  BoneBladesIII["Bone Blades III -- 1d6x2 | -- | +10%"]

  DiablosClubsI["Diablos Clubs I -- 1d6x2 | -- | -25%"]
  DiablosSmashers["Diablos Smashers -- 1d8x2 | -- | -25% | Slot1"]
  TrueDiablosClubs["True Diablos Clubs -- 2d4x2 | -- | -30% | Slot1"]

  RathalosWingsI["Rathalos Wings I -- 1d4x2 | Fire5 | -10%"]
  AzureWingsI["Azure Wings I -- 1d6x2 | Fire10 | -5% | Slot2"]
  AzureWingsII["Azure Wings II -- 1d6x2 | Fire15 | +5% | Slot2"]

  PukeiBladesI["Pukei Blades I -- 1d4x2 | Poison20 | -10%"]
  PukeiStingers["Pukei Stingers -- 1d6x2 | Poison50 | -5% | Slot1"]
  PukeiVenomDB["Pukei Venom DB -- 1d6x2 | Poison90 | 0% | Slot1"]

  BrachyClubsI["Brachy Clubs I -- 1d4x2 | Blast20 | -5%"]
  BrachySmashers["Brachy Smashers -- 1d6x2 | Blast40 | 0% | Slot1"]
  BrachydiosDestroyers["Brachydios Destroyers -- 1d6x2 | Blast60 | 0% | Slot2"]

  KhezuBladesI["Khezu Blades I -- 1d4x2 | Sleep20 | -5%"]
  KhezuClubs["Khezu Clubs -- 1d6x2 | Sleep40 | 0% | Slot1"]
  KhezuNetDB["Khezu Net DB -- 1d6x2 | Sleep70 | 0% | Slot1"]

  BoneBladesI --> BoneBladesII --> BoneBladesIII
  BoneBladesIII --> DiablosClubsI --> DiablosSmashers --> TrueDiablosClubs
  BoneBladesIII --> RathalosWingsI --> AzureWingsI --> AzureWingsII
  BoneBladesIII --> PukeiBladesI --> PukeiStingers --> PukeiVenomDB
  BoneBladesIII --> BrachyClubsI --> BrachySmashers --> BrachydiosDestroyers
  BoneBladesIII --> KhezuBladesI --> KhezuClubs --> KhezuNetDB
end

class BoneBladesI,BoneBladesII,BoneBladesIII bone
class DiablosClubsI,DiablosSmashers,TrueDiablosClubs raw
class RathalosWingsI,AzureWingsI,AzureWingsII fire
class PukeiBladesI,PukeiStingers,PukeiVenomDB poison
class BrachyClubsI,BrachySmashers,BrachydiosDestroyers blast
class KhezuBladesI,KhezuClubs,KhezuNetDB sleep
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. Pure affinity. Maximum crit rate with a dodge-into-attack reward. Combined with the ×2 hit rate, every percentage point of affinity is worth double compared to single-hit weapons.

**Weapon Property — Phantom Flurry:** After a successful dodge followed by attacks this turn, all blade hits in that turn are made with advantage on the damage rolls. Stacks with Tenderize — a Phantom Flurry hit on a Tenderized part rolls three dice per blade and takes the highest.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaBladesI["Narga Blades I -- 1d4x2 | -- | +20% | Slot1"]
  TrueNargaBladesI["True Narga Blades I -- 1d6x2 | -- | +25% | Slot2"]
  TrueNargaBladesII["True Narga Blades II -- 1d8x2 | -- | +30% | Slot2"]
  NargaBladesI --> TrueNargaBladesI --> TrueNargaBladesII
end

class NargaBladesI,TrueNargaBladesI,TrueNargaBladesII narga
```

> Narga Blades I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

---

### Zinogre Tree

Thunder element. Moderate affinity. The Volt Flurry property rewards Demon Mode uptime with bonus Thunder damage on every blade hit — the highest sustained thunder output in the game.

**Weapon Property — Volt Flurry:** While Demon Mode is active, each individual blade hit deals an additional +5 Thunder damage on top of the weapon's listed element. This bonus applies to both hits per attack.

```mermaid
graph TD
classDef zin fill:#121208,stroke:#5a5a20,color:#d4c040

subgraph ZIN["ZINOGRE TREE"]
  ZinogreBladesI["Zinogre Blades I -- 1d4x2 | Thunder5 | +10% | Slot1"]
  ZinogreBladesII["Zinogre Blades II -- 1d6x2 | Thunder10 | +15% | Slot2"]
  ThunderfangDB["Thunderfang DB -- 1d6x2 | Thunder15 | +20% | Slot2"]
  ZinogreBladesI --> ZinogreBladesII --> ThunderfangDB
end

class ZinogreBladesI,ZinogreBladesII,ThunderfangDB zin
```

> Zinogre Blades I is its own entry point at Veteran tier, separate from the Ore and Bone trees.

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
  DeathHooksI["Death Hooks I -- 1d6x2 | Dragon12 | -15% | Slot1"]
  DeathHooksII["Death Hooks II -- 1d8x2 | Dragon20 | -10% | Slot2"]
  DeathHooksI --> DeathHooksII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerHooksI["Ruiner Hooks I -- 1d6x2 | Dragon12 | -20% | Slot1"]
  RuinerHooksII["Ruiner Hooks II -- 1d8x2 | Dragon20 | -15% | Slot2"]
  RuinerHooksI --> RuinerHooksII
end

subgraph TEO["TEOSTRA"]
  HellfireBladesI["Hellfire Blades I -- 1d6x2 | Fire12+Blast | +15% | Slot1"]
  HellfireBladesII["Hellfire Blades II -- 1d6x2 | Fire20+Blast | +20% | Slot2"]
  HellfireBladesI --> HellfireBladesII
end

subgraph KD["KUSHALA DAORA"]
  DaorasFangsI["Daora's Fangs I -- 1d6x2 | Ice12 | +25% | Slot1"]
  DaorasFangsII["Daora's Fangs II -- 1d6x2 | Ice20 | +35% | Slot2"]
  DaorasFangsI --> DaorasFangsII
end

subgraph VH["VAAL HAZAK"]
  VaalBladesI["Vaal Blades I -- 1d6x2 | Effluvium40 | -10% | Slot1"]
  DeathStenchBlades["Death Stench Blades -- 1d8x2 | Effluvium80 | 0% | Slot2"]
  VaalBladesI --> DeathStenchBlades
end

subgraph VELK["VELKHANA"]
  VelkBladesI["Velk Blades I -- 1d6x2 | Ice50 | -5% | Slot1"]
  KeltusFangs["Keltus Fangs -- 1d6x2 | Ice90 | 0% | Slot2"]
  VelkBladesI --> KeltusFangs
end

subgraph NAMI["NAMIELLE"]
  NamielleBladesI["Namielle Blades I -- 1d6x2 | Water50 | +5% | Slot1"]
  LightbreakBlades["Lightbreak Blades -- 1d6x2 | Water80 | +10% | Slot2"]
  NamielleBladesI --> LightbreakBlades
end

subgraph RAJ["RAJANG"]
  RajangBladesI["Rajang Blades I -- 1d6x2 | Thunder40 | 0% | Slot1"]
  TrueRajangBlades["True Rajang Blades -- 1d8x2 | Thunder80 | +5% | Slot2"]
  RajangBladesI --> TrueRajangBlades
end

class DeathHooksI,DeathHooksII dragon
class RuinerHooksI,RuinerHooksII ruiner
class HellfireBladesI,HellfireBladesII blast
class DaorasFangsI,DaorasFangsII wind
class VaalBladesI,DeathStenchBlades effluvium
class VelkBladesI,KeltusFangs velk
class NamielleBladesI,LightbreakBlades nami
class RajangBladesI,TrueRajangBlades rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional slashing damage attack at no AP cost. The bonus attack strikes with both blades and follows all normal weapon rules. It does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage (one extra blade hit's worth). This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc. The ×2 hit rate makes Blast threshold reach the fastest of any weapon — Dust of Destruction fires more frequently than on any other melee weapon.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. The ×2 hit rate accelerates Effluvium buildup faster than any other melee weapon. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every blade hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. The ×2 hit rate makes Iceblight onset faster here than on any other Velkhana weapon. See [[Blights]] for Iceblight effects.

**Namielle — Thundersurge:** Critical hits from Namielle weapons deal an additional +20 Thunder damage after the standard crit calculation. Because Affinity rolls once per full attack (not per blade), this bonus applies once per turn on a crit — not twice.

**Rajang — Primal Fury:** While you are at or below half your maximum HP, all attacks with this weapon deal an additional die of the weapon's base damage per full attack. This bonus applies once per full attack and does not double because both blades hit. This bonus persists until you are healed above half HP.

---

## Full Stats Reference

### Ore Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Dual Blades I | Apprentice | 1d4×2 | — | +10% | 0 | — | Iron Ore ×4, Bone ×2 |
| Dual Blades II | Novice | 1d4×2 | — | +10% | 0 | — | Machalite ×3, Iron Ore ×4 |
| Dual Blades III | Novice | 1d6×2 | — | +10% | 0 | — | Dragonite ×2, Machalite ×3 |
| Hunter's Fangs I | Veteran | 1d6×2 | — | +10% | 0 | — | Carbalite ×2, Fucium ×2 |
| Steel Twins I | Master | 1d8×2 | — | +10% | 1 | — | Carbalite ×4, Hard Bone ×2 |
| Chrome Fangs | Sapphire★ | 2d4×2 | — | +10% | 2 | ★ Xeno Crystal ×2 | Elder Dragon Bone ×3, Dragonite ×4 |
| Thunder Blades I | Veteran | 1d4×2 | ⚡ 5 | +5% | 0 | — | Machalite ×2, Tobi Scale ×3, Tobi Hide ×2 |
| Storm Twins I | Master | 1d6×2 | ⚡ 10 | +10% | 1 | ★ Tobi-Kadachi Plate ×1 | Tobi Claw ×2, Tobi Membrane ×2 |
| Storm Dancer | Sapphire★ | 1d6×2 | ⚡ 15 | +15% | 2 | ★ Zinogre Gem ×1 | Zinogre Claw ×2, Zinogre Jasper ×1 |
| Frost Blades I | Veteran | 1d4×2 | ❄ 5 | +5% | 0 | — | Machalite ×2, Legiana Scale ×3, Legiana Hide ×2 |
| Ice Twins I | Master | 1d6×2 | ❄ 10 | +10% | 1 | ★ Legiana Plate ×1 | Legiana Claw ×2, Legiana Wing ×2 |
| Crystal Blades | Sapphire★ | 1d6×2 | ❄ 15 | +10% | 1 | ★ Legiana Gem ×1 | Legiana Claw ×3, Banbaro Scale ×2 |
| Glacial Fangs | Sapphire★ | 1d8×2 | ❄ 18 | +25% | 0 | ★ Banbaro Gem ×1 | Banbaro Claw ×3, Beotodus Scale ×2 |
| Jagras Blades I | Veteran | 1d4×2 | Para 20 | −15% | 0 | — | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Hacker DB | Master | 1d6×2 | Para 40 | −15% | 2 | ★ Jagras Gem ×1 | Jagras Hide ×3, Jagras Claw ×3 |
| Acid Shredder DB | Sapphire★ | 1d6×2 | Para 70 | −10% | 2 | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1 |

> **Ice fork:** Crystal Blades and Glacial Fangs both branch from Ice Twins I. Crystal Blades keeps a deco slot at the same affinity. Glacial Fangs trades slots for the highest element in the Ore tree and the highest affinity of any Ore branch.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Bone Blades I | Apprentice | 1d4×2 | — | +10% | 0 | — | Bone ×4, Monster Bone S ×2 |
| Bone Blades II | Novice | 1d4×2 | — | +10% | 0 | — | Monster Bone M ×3, Bone ×4 |
| Bone Blades III | Novice | 1d6×2 | — | +10% | 0 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Clubs I | Veteran | 1d6×2 | — | −25% | 0 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Smashers | Master | 1d8×2 | — | −25% | 1 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Clubs | Sapphire★ | 2d4×2 | — | −30% | 1 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rathalos Wings I | Veteran | 1d4×2 | 🔥 5 | −10% | 0 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Azure Wings I | Master | 1d6×2 | 🔥 10 | −5% | 2 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Rath Scale ×2 |
| Azure Wings II | Sapphire★ | 1d6×2 | 🔥 15 | +5% | 2 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Pukei Blades I | Veteran | 1d4×2 | Psn 20 | −10% | 0 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Stingers | Master | 1d6×2 | Psn 50 | −5% | 1 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Venom DB | Sapphire★ | 1d6×2 | Psn 90 | 0% | 1 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |
| Brachy Clubs I | Veteran | 1d4×2 | Blast 20 | −5% | 0 | — | Brachydios Scale ×3, Brachy Slime ×2, Monster Bone L ×1 |
| Brachy Smashers | Master | 1d6×2 | Blast 40 | 0% | 1 | ★ Brachydios Plate ×1 | Brachy Shell ×2, Brachy Slime ×3 |
| Brachydios Destroyers | Sapphire★ | 1d6×2 | Blast 60 | 0% | 2 | ★ Brachydios Gem ×1 | Brachy Plate ×1, Brachy Slime ×4 |
| Khezu Blades I | Veteran | 1d4×2 | Slp 20 | −5% | 0 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Clubs | Master | 1d6×2 | Slp 40 | 0% | 1 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Net DB | Sapphire★ | 1d6×2 | Slp 70 | 0% | 1 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Narga Blades I | Veteran | 1d4×2 | — | +20% | 1 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Blades I | Master | 1d6×2 | — | +25% | 2 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Blades II | Sapphire★ | 1d8×2 | — | +30% | 2 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Zinogre Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Zinogre Blades I | Veteran | 1d4×2 | ⚡ 5 | +10% | 1 | — | Zinogre Scale ×3, Zinogre Pelt ×3 |
| Zinogre Blades II | Master | 1d6×2 | ⚡ 10 | +15% | 2 | ★ Zinogre Plate ×1 | Zinogre Claw ×2, Zinogre Tail ×1 |
| Thunderfang DB | Sapphire★ | 1d6×2 | ⚡ 15 | +20% | 2 | ★ Zinogre Gem ×1 | Zinogre Pelt+ ×2, Zinogre Claw+ ×2 |

> Volt Flurry stacks with any existing thunder element on the weapon — Zinogre Blades in Demon Mode output the highest per-hit thunder of any weapon in the roster.

---

### Elder Dragon and Apex Trees

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|--------|---------------|
| Death Hooks I | Master | 1d6×2 | Dragon 12 | −15% | 1 | — | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3 |
| Death Hooks II | Sapphire★ | 1d8×2 | Dragon 20 | −10% | 2 | ★ Nerg Gem ×1 | Nerg Plate ×2, Nerg Talon ×4 |
| Ruiner Hooks I | Master | 1d6×2 | Dragon 12 | −20% | 1 | — | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3 |
| Ruiner Hooks II | Sapphire★ | 1d8×2 | Dragon 20 | −15% | 2 | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4 |
| Hellfire Blades I | Master | 1d6×2 | 🔥 12+Blast | +15% | 1 | — | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Hellfire Blades II | Sapphire★ | 1d6×2 | 🔥 20+Blast | +20% | 2 | ★ Teostra Gem ×1 | Teostra Mane ×2, Teostra Claw ×3 |
| Daora's Fangs I | Master | 1d6×2 | ❄ 12 | +25% | 1 | — | Kushala Scale ×3, Kushala Claw ×2 |
| Daora's Fangs II | Sapphire★ | 1d6×2 | ❄ 20 | +35% | 2 | ★ Kushala Gem ×1 | Kushala Hide ×3, Kushala Claw ×2 |
| Vaal Blades I | Master | 1d6×2 | Effluvium 40 | −10% | 1 | — | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3 |
| Death Stench Blades | Sapphire★ | 1d8×2 | Effluvium 80 | 0% | 2 | ★ Vaal Gem ×1 | Vaal Fang ×3, Vaal Plate ×1 |
| Velk Blades I | Master | 1d6×2 | ❄ 12 | −5% | 1 | — | Velkhana Scale ×3, Velkhana Claw ×2 |
| Keltus Fangs | Sapphire★ | 1d6×2 | ❄ 20 | 0% | 2 | ★ Velkhana Gem ×1 | Velkhana Plate ×1, Velkhana Claw ×3 |
| Namielle Blades I | Master | 1d6×2 | 💧 12 | +5% | 1 | — | Namielle Scale ×3, Namielle Wing ×2 |
| Lightbreak Blades | Sapphire★ | 1d6×2 | 💧 20 | +10% | 2 | ★ Namielle Gem ×1 | Namielle Plate ×1, Namielle Tail ×2 |
| Rajang Blades I | Master | 1d6×2 | ⚡ 12 | 0% | 1 | — | Rajang Pelt ×2, Rajang Claw ×2 |
| True Rajang Blades | Sapphire★ | 1d8×2 | ⚡ 20 | +5% | 2 | ★ Rajang Gem ×1 | Rajang Tail ×1, Rajang Hardfang ×2 |

---

## Notes

**Fastest ailment stacking in the game.** Both blade hits trigger element and status rolls independently each turn. A DB user with Paralysis Sac weapons lands twice the buildup of a Longsword with the same element value. Plan monster encounters around putting targets to sleep, then waking them for Blast or Para follow-up.

**Daora's Fangs II** caps at +35% Affinity — the highest in the roster. In Demon Mode with Affinity Decorations, effective crit rate can exceed 60%. Combined with Phantom Flurry from a Nargacuga pair, sustained damage output on dodge-heavy fights is extreme.

**True Diablos Clubs** require Black Diablos specifically. Both Diablos and Black Diablos must be hunted separately; the standard Diablos Plate cannot substitute. The −30% Affinity penalty is the worst in the Bone tree — offset with Resentment or Weakness Exploit Decorations before Sapphire.

**Hellfire Blades** carry both Fire and Blast. The ×2 hit rate makes Blast threshold shorter than on any other weapon. Fire damage stacks per blade hit. See [[Status effects]] for Blast detonation threshold rules.

**Volt Flurry note:** The +5 Thunder bonus per blade hits both strikes of a standard attack, adding +10 Thunder total per turn while in Demon Mode. With Zinogre Blades II at Thunder 10, Demon Mode pulls total per-turn Thunder to 20 before element multipliers.

**Ice fork:** Crystal Blades and Glacial Fangs both branch from Ice Twins I. Crystal Blades keeps Slot1 for a gem. Glacial Fangs has the highest element (18) and the highest affinity of any Ore branch (+25%), but zero slots. On fights where you need a decoration for a specific skill, Crystal Blades is correct; otherwise Glacial Fangs outputs more damage.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. Affinity crits apply once per full attack even though both blades hit.
