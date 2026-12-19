# Hammer Weapon Tree

[[Ailments]] | [[Status effects]] | [[Elements]]

---

## How the Tree Works

The Hammer is a blunt weapon built around KO pressure. Every hit builds stun on the monster regardless of what body part is struck, though the GM may grant bonus KO for confirmed head-zone hits. **Damage Dice** replaces your class base die; **Element** is a flat bonus after the roll, never doubled on a crit; **Affinity** is your crit threshold, starting at −15%; **Deco Slots** are gem sockets; **KO Value** is the stun buildup applied per hit — the GM tracks this against the monster's KO threshold.

There are two standard trees (Ore and Bone), one monster-specific tree (Nargacuga), and eight Elder Dragon and Apex trees that open at Master tier.

---

## Gate System

Every monster-specific branch is gated by a **rare drop** — a low-chance material obtainable only from hunting that monster. Common materials let you forge the entry weapon. The rare drop lets you advance within the branch.

Rare gate items are marked **★** in the materials column. You cannot forge that weapon without it regardless of other materials.

**Escalating rarity within each branch:**
- Branch entry (Veteran): common drops only — no gate
- Mid-branch (Master): ★ uncommon rare — Plate, Ruby, or unique part
- Branch cap (Sapphire★): ★ Gem — the rarest drop, always low percentage

Ore and Bone baseline upgrades use only ore or bone materials with no rare gate.

---

## Active Skill

### Silkbind Spinning Bludgeon

_Hammer • 3 AP • Cooldown 4 rounds_

You spin in place like a top, building centrifugal force until you release it all at once into the monster's skull.

**Effect:** You spin in place striking all targets within reach on the first two rotations, each dealing **1d10 + Proficiency Bonus** bludgeoning damage. On the final rotation choose one target — that target takes **2d10 + Proficiency Bonus** bludgeoning damage and receives **+3 Stun stacks** in addition to any normal Stun buildup.

*The first two hits are the warning. The third is the point.*

---

## Ore Tree

```mermaid
graph TD

classDef raw     fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef thunder fill:#121208,stroke:#5a5a20,color:#d4c040
classDef ice     fill:#0a1820,stroke:#2a4060,color:#60a8e0
classDef para    fill:#0c1408,stroke:#3a5a20,color:#80c060

subgraph ORE["ORE TREE"]
  StoneHammerI["Stone Hammer I -- 1d10 | -- | -15% | -- | KO20"]
  StoneHammerII["Stone Hammer II -- 1d10 | -- | -15% | -- | KO20"]
  StoneHammerIII["Stone Hammer III -- 1d12 | -- | -15% | -- | KO25"]

  BoneCrusherI["Bone Crusher I -- 1d12 | -- | -10% | Slot1 | KO30"]
  BoneCrusherII["Bone Crusher II -- 1d12 | -- | -10% | Slot1 | KO35"]
  BoneCrusherIII["Bone Crusher III -- 2d8 | -- | -10% | Slot2 | KO45"]
  SkullCrusherI["Skull Crusher I -- 2d8 | -- | -5% | Slot2 | KO50"]
  SkullCrusherII["Skull Crusher II -- 2d10 | -- | -5% | Slot3 | KO60"]

  ThunderstruckI["Thunderstruck I -- 1d10 | Thunder5 | -15% | -- | KO25"]
  ThunderstruckII["Thunderstruck II -- 1d10 | Thunder7 | -10% | -- | KO25"]
  ThunderstruckIII["Thunderstruck III -- 2d6 | Thunder10 | -10% | Slot1 | KO30"]
  ThunderstruckIV["Thunderstruck IV -- 2d8 | Thunder15 | 0% | Slot2 | KO35"]

  FrostbreakerI["Frostbreaker I -- 1d10 | Ice5 | -10% | -- | KO25"]
  FrostbreakerII["Frostbreaker II -- 1d10 | Ice7 | -5% | -- | KO25"]
  FrostbreakerIII["Frostbreaker III -- 2d6 | Ice10 | -5% | Slot1 | KO30"]
  EternalGlacier["Eternal Glacier -- 2d8 | Ice15 | +5% | Slot2 | KO35"]

  JagrasHammerI["Jagras Hammer I -- 1d10 | Para20 | -20% | -- | KO30"]
  JagrasHammerII["Jagras Hammer II -- 1d10 | Para40 | -20% | Slot1 | KO30"]
  JagrasShockI["Jagras Shock I -- 2d6 | Para50 | -20% | Slot2 | KO35"]
  AcidHammer["Acid Hammer -- 2d8 | Para70 | -15% | Slot2 | KO40"]

  StoneHammerI --> StoneHammerII --> StoneHammerIII
  StoneHammerIII --> BoneCrusherI --> BoneCrusherII --> BoneCrusherIII --> SkullCrusherI --> SkullCrusherII
  StoneHammerIII --> ThunderstruckI --> ThunderstruckII --> ThunderstruckIII --> ThunderstruckIV
  StoneHammerIII --> FrostbreakerI --> FrostbreakerII --> FrostbreakerIII --> EternalGlacier
  StoneHammerIII --> JagrasHammerI --> JagrasHammerII --> JagrasShockI --> AcidHammer
end

class StoneHammerI,StoneHammerII,StoneHammerIII,BoneCrusherI,BoneCrusherII,BoneCrusherIII,SkullCrusherI,SkullCrusherII raw
class ThunderstruckI,ThunderstruckII,ThunderstruckIII,ThunderstruckIV thunder
class FrostbreakerI,FrostbreakerII,FrostbreakerIII,EternalGlacier ice
class JagrasHammerI,JagrasHammerII,JagrasShockI,AcidHammer para
```

> **Node key:** Name -- Dmg Dice | Element | Affinity | Slots | KO Value

---

## Bone Tree

```mermaid
graph TD

classDef bone   fill:#141008,stroke:#4a4020,color:#c0a870
classDef raw    fill:#1a1410,stroke:#6a5030,color:#d4a060
classDef fire   fill:#180e06,stroke:#6a3020,color:#e07040
classDef blast  fill:#1a1008,stroke:#5a3a18,color:#d08030
classDef sleep  fill:#0a0a18,stroke:#2a2060,color:#8080d0
classDef poison fill:#0e0a18,stroke:#3a2a50,color:#b070e0

subgraph BONE["BONE TREE"]
  BoneHammerI["Bone Hammer I -- 1d10 | -- | -15% | -- | KO20"]
  BoneHammerII["Bone Hammer II -- 1d10 | -- | -15% | -- | KO20"]
  BoneHammerIII["Bone Hammer III -- 1d12 | -- | -15% | -- | KO25"]

  DiablosHammerI["Diablos Hammer I -- 1d12 | -- | -30% | -- | KO35"]
  DiablosShattererI["Diablos Shatterer I -- 2d8 | -- | -30% | Slot1 | KO50"]
  TrueDiablosShatterer["True Diablos Shatterer -- 2d12 | -- | -35% | Slot1 | KO70"]

  RathSmashI["Rath Smash I -- 1d10 | Fire5 | -15% | -- | KO25"]
  RathSmashII["Rath Smash II -- 1d10 | Fire7 | -10% | -- | KO25"]
  RathSmashIII["Rath Smash III -- 2d6 | Fire10 | -10% | Slot1 | KO30"]
  RathSmashIV["Rath Smash IV -- 2d8 | Fire15 | -5% | Slot2 | KO35"]

  BazelHammerI["Bazel Hammer I -- 1d10 | Blast20 | -15% | -- | KO30"]
  BazelHammerII["Bazel Hammer II -- 1d10 | Blast40 | -10% | -- | KO30"]
  BazelBashI["Bazel Bash I -- 2d6 | Blast50 | -10% | Slot1 | KO40"]
  BazelBashII["Bazel Bash II -- 2d8 | Blast80 | 0% | Slot2 | KO50"]

  KhezuHammerI["Khezu Hammer I -- 1d10 | Sleep20 | -10% | -- | KO25"]
  KhezuSmasherI["Khezu Smasher I -- 2d6 | Sleep40 | -5% | Slot1 | KO30"]
  KhezuWebHammer["Khezu Web Hammer -- 2d8 | Sleep70 | 0% | Slot1 | KO35"]

  PukeiHammerI["Pukei Hammer I -- 1d10 | Poison20 | -15% | -- | KO25"]
  PukeiSmasherI["Pukei Smasher I -- 2d6 | Poison50 | -10% | Slot1 | KO30"]
  PukeiSmasherII["Pukei Smasher II -- 2d8 | Poison80 | 0% | Slot1 | KO30"]

  BoneHammerI --> BoneHammerII --> BoneHammerIII
  BoneHammerIII --> DiablosHammerI --> DiablosShattererI --> TrueDiablosShatterer
  BoneHammerIII --> RathSmashI --> RathSmashII --> RathSmashIII --> RathSmashIV
  BoneHammerIII --> BazelHammerI --> BazelHammerII --> BazelBashI --> BazelBashII
  BoneHammerIII --> KhezuHammerI --> KhezuSmasherI --> KhezuWebHammer
  BoneHammerIII --> PukeiHammerI --> PukeiSmasherI --> PukeiSmasherII
end

class BoneHammerI,BoneHammerII,BoneHammerIII bone
class DiablosHammerI,DiablosShattererI,TrueDiablosShatterer raw
class RathSmashI,RathSmashII,RathSmashIII,RathSmashIV fire
class BazelHammerI,BazelHammerII,BazelBashI,BazelBashII blast
class KhezuHammerI,KhezuSmasherI,KhezuWebHammer sleep
class PukeiHammerI,PukeiSmasherI,PukeiSmasherII poison
```

---

## Monster-Specific Trees

### Nargacuga Tree

No element. High affinity. The lowest KO values in the roster, compensated by the most consistent crit rate. A Nargacuga Hammer hunter bets on landing crits every swing rather than raw weight.

**Weapon Property — Swift Impact:** After a successful dodge followed by an attack in the same turn, that attack generates +10 additional KO stacks. Stacks with the Slugger passive skill.

```mermaid
graph TD
classDef narga fill:#0a0a0a,stroke:#404040,color:#c0c0c0

subgraph NARGA["NARGACUGA TREE"]
  NargaHammerI["Narga Hammer I -- 1d10 | -- | +20% | Slot1 | KO25"]
  TrueNargaHammerI["True Narga Hammer I -- 2d6 | -- | +25% | Slot2 | KO30"]
  TrueNargaHammerII["True Narga Hammer II -- 2d8 | -- | +30% | Slot2 | KO35"]
  NargaHammerI --> TrueNargaHammerI --> TrueNargaHammerII
end

class NargaHammerI,TrueNargaHammerI,TrueNargaHammerII narga
```

> Narga Hammer I is its own entry point at Veteran tier. You must have hunted Nargacuga at least once before it appears at the Smithy.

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
classDef brachy    fill:#1a1a08,stroke:#505020,color:#c8c840
classDef rajang    fill:#180c00,stroke:#604020,color:#e0a040

subgraph NERG["NERGIGANTE"]
  DoomBringerI["Doom Bringer I -- 2d8 | Dragon12 | -30% | Slot1 | KO50"]
  DoomBringerII["Doom Bringer II -- 2d12 | Dragon20 | -30% | Slot2 | KO65"]
  DoomBringerI --> DoomBringerII
end

subgraph RUINER["RUINER NERGIGANTE"]
  RuinerDoomBringerI["Ruiner Doom Bringer I -- 2d10 | Dragon12 | -35% | Slot1 | KO55"]
  RuinerDoomBringerII["Ruiner Doom Bringer II -- 2d12 | Dragon20 | -35% | Slot2 | KO70"]
  RuinerDoomBringerI --> RuinerDoomBringerII
end

subgraph TEO["TEOSTRA"]
  TeostraCrusherI["Teostra Crusher I -- 2d8 | Fire12+Blast | +10% | Slot1 | KO40"]
  TeostraCrusherII["Teostra Crusher II -- 2d10 | Fire20+Blast | +15% | Slot2 | KO45"]
  TeostraCrusherI --> TeostraCrusherII
end

subgraph KD["KUSHALA DAORA"]
  DaorasBaneI["Daoras Bane I -- 2d6 | Ice12 | +20% | Slot1 | KO35"]
  DaorasBaneII["Daoras Bane II -- 2d8 | Ice20 | +30% | Slot2 | KO40"]
  DaorasBaneI --> DaorasBaneII
end

subgraph VH["VAAL HAZAK"]
  VaalHammerI["Vaal Hammer I -- 2d6 | Effluvium40 | -10% | Slot1 | KO35"]
  DeathStenchHammer["Death Stench Hammer -- 2d8 | Effluvium80 | 0% | Slot2 | KO40"]
  VaalHammerI --> DeathStenchHammer
end

subgraph VELK["VELKHANA"]
  VelkhanaHammerI["Velkhana Hammer I -- 2d6 | Ice12 | -5% | Slot1 | KO35"]
  KeltusHammer["Keltus Hammer -- 2d8 | Ice20 | 0% | Slot2 | KO40"]
  VelkhanaHammerI --> KeltusHammer
end

subgraph BRACH["BRACHYDIOS"]
  BrachHammerI["Brach Hammer I -- 2d8 | Blast60 | 0% | Slot2 | KO55"]
  BrachHammerII["Brach Hammer II -- 2d10 | Blast100 | +5% | Slot2 | KO60"]
  BrachHammerI --> BrachHammerII
end

subgraph RAJ["RAJANG"]
  RajangHammerI["Rajang Hammer I -- 2d8 | Thunder12 | 0% | Slot1 | KO50"]
  TrueRajangHammer["True Rajang Hammer -- 2d10 | Thunder20 | +5% | Slot2 | KO55"]
  RajangHammerI --> TrueRajangHammer
end

class DoomBringerI,DoomBringerII dragon
class RuinerDoomBringerI,RuinerDoomBringerII ruiner
class TeostraCrusherI,TeostraCrusherII blast
class DaorasBaneI,DaorasBaneII wind
class VaalHammerI,DeathStenchHammer effluvium
class VelkhanaHammerI,KeltusHammer velk
class BrachHammerI,BrachHammerII brachy
class RajangHammerI,TrueRajangHammer rajang
```

**Nergigante — Deathfang:** When you land a killing blow that triggers a part break on any zone, you may immediately make one additional bludgeoning damage attack at no AP cost. Hammer breaks most commonly occur on the head — a Deathfang follow-up after a KO kill continues the stun pressure. The bonus attack does not trigger Deathfang again.

**Ruiner Nergigante — Ruiner's Retaliation:** When you take damage from the target this turn, your next attack before the start of your next turn deals an additional die of the weapon's base damage. This bonus applies once per round regardless of how many hits you received.

**Teostra — Dust of Destruction:** When Blast status triggers on the target, the detonation also deals the weapon's full Fire element value as bonus Fire damage. This occurs automatically alongside the standard Blast proc and requires no action.

**Kushala Daora — Wind Shroud:** Attacks with this weapon cannot be interrupted by monster wind pressure or roar effects. On a critical hit, the target gains the **Windblown** condition until the start of its next turn — it cannot use movement as a reaction.

**Vaal Hazak — Effluvium Drain:** When your attacks trigger Effluvium status on the target, you immediately recover HP equal to half the weapon's Effluvium element value. This recovery triggers once per status application, not per individual hit.

**Velkhana — Frost Shroud:** Every hit from a Velkhana weapon applies Iceblight buildup to the target in addition to ice element damage. See [[Blights]].

**Brachydios — Slimemold Surge:** When Blast status triggers on the target from this weapon, the detonation deals an additional die of the weapon's base damage as bonus bludgeoning damage and generates +10 KO stacks. Both effects apply alongside the standard Blast proc.

**Rajang — Rajang's Rage:** While the monster is enraged, all hits from a Rajang weapon generate +5 additional KO stacks per hit. Stacks with Slugger skill.

---

## Full Stats Reference

### Ore Tree

| Weapon            | Tier       | Dmg Dice | Element | Affinity | Slots | KO  | Gate ★                   | Key Materials                                         |
| ----------------- | ---------- | -------- | ------- | -------- | ----- | --- | ------------------------ | ----------------------------------------------------- |
| Stone Hammer I    | Apprentice | 1d10     | —       | −15%     | 0     | 20  | —                        | Iron Ore ×3, Bone ×2                                  |
| Stone Hammer II   | Novice     | 1d10     | —       | −15%     | 0     | 20  | —                        | Machalite ×3, Iron Ore ×5                             |
| Stone Hammer III  | Novice     | 1d12     | —       | −15%     | 0     | 25  | —                        | Dragonite ×2, Machalite ×4                            |
| Bone Crusher I    | Veteran    | 1d12     | —       | −10%     | 1     | 30  | —                        | Carbalite ×3, Dragonite ×2                            |
| Bone Crusher II   | Veteran    | 1d12     | —       | −10%     | 1     | 35  | —                        | Dragonite ×4, Machalite ×2                            |
| Bone Crusher III  | Master     | 2d8      | —       | −10%     | 2     | 45  | —                        | Carbalite ×4, Dragonite ×2                            |
| Skull Crusher I   | Master     | 2d8      | —       | −5%      | 2     | 50  | —                        | Carbalite ×4, Fucium ×2                               |
| Skull Crusher II  | Sapphire★  | 2d10     | —       | −5%      | 3     | 60  | ★ Xeno Crystal ×2        | Fucium ×4, Elder Dragon Bone ×3                       |
| Thunderstruck I   | Veteran    | 1d10     | ⚡ 5    | −15%     | 0     | 25  | —                        | Machalite ×2, Tobi Scale ×3, Tobi Hide ×1             |
| Thunderstruck II  | Veteran    | 1d10     | ⚡ 7    | −10%     | 0     | 25  | —                        | Tobi Hide ×3, Tobi Claw ×2                            |
| Thunderstruck III | Master     | 2d6      | ⚡ 10    | −10%     | 1     | 30  | ★ Tobi-Kadachi Plate ×1  | Tobi Membrane ×2, Tobi Claw ×2                        |
| Thunderstruck IV  | Sapphire★  | 2d8      | ⚡ 15    | 0%       | 2     | 35  | ★ Zinogre Gem ×1         | Zinogre Claw ×2, Zinogre Jasper ×1                    |
| Frostbreaker I    | Veteran    | 1d10     | ❄ 5    | −10%     | 0     | 25  | —                        | Machalite ×2, Legiana Scale ×3                        |
| Frostbreaker II   | Veteran    | 1d10     | ❄ 7    | −5%      | 0     | 25  | —                        | Legiana Hide ×2, Legiana Claw ×2                      |
| Frostbreaker III  | Master     | 2d6      | ❄ 10    | −5%      | 1     | 30  | ★ Legiana Plate ×1       | Legiana Claw ×3, Legiana Wing ×2                      |
| Eternal Glacier   | Sapphire★  | 2d8      | ❄ 15    | +5%      | 2     | 35  | ★ Banbaro Gem ×1         | Banbaro Claw ×3, Beotodus Scale ×2                    |
| Jagras Hammer I   | Veteran    | 1d10     | Para 20 | −20%     | 0     | 30  | —                        | Machalite ×2, Gr. Jagras Scale ×4, Gr. Jagras Claw ×2 |
| Jagras Hammer II  | Veteran    | 1d10     | Para 40 | −20%     | 1     | 30  | —                        | Jagras Hide ×3, Jagras Claw ×2                        |
| Jagras Shock I    | Master     | 2d6      | Para 50 | −20%     | 2     | 35  | ★ Jagras Gem ×1          | Jagras Claw ×3, Monster Bone L ×2                     |
| Acid Hammer       | Sapphire★  | 2d8      | Para 70 | −15%     | 2     | 40  | ★ Acidic Glavenus Gem ×1 | A. Glavenus Scale ×3, A. Glavenus Tail ×1             |

> **Thunder cap:** Thunderstruck IV gates behind Zinogre, not Tobi-Kadachi. Hunting Zinogre is required to reach the branch cap regardless of Thunderstruck III progress.

> **Para cap:** Acid Hammer gates behind Acidic Glavenus — a separate hunt from Great Jagras. Hunting A. Glavenus is required for the cap.

---

### Bone Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | KO | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|----|--------|---------------|
| Bone Hammer I | Apprentice | 1d10 | — | −15% | 0 | 20 | — | Bone ×4, Monster Bone S ×2 |
| Bone Hammer II | Novice | 1d10 | — | −15% | 0 | 20 | — | Monster Bone M ×3, Bone ×4 |
| Bone Hammer III | Novice | 1d12 | — | −15% | 0 | 25 | — | Monster Bone L ×2, Quality Bone ×2 |
| Diablos Hammer I | Veteran | 1d12 | — | −30% | 0 | 35 | — | Diablos Scale ×3, Diablos Hide ×3, Monster Bone L ×1 |
| Diablos Shatterer I | Master | 2d8 | — | −30% | 1 | 50 | ★ Diablos Plate ×1 | Diablos Tail ×1, Diablos Horn ×2 |
| True Diablos Shatterer | Sapphire★ | 2d12 | — | −35% | 1 | 70 | ★ Black Diablos Gem ×1 | B. Diablos Plate ×1, B. Diablos Horn ×2 |
| Rath Smash I | Veteran | 1d10 | 🔥 5 | −15% | 0 | 25 | — | Rathalos Scale ×3, Rathalos Wing ×2, Monster Bone M ×2 |
| Rath Smash II | Veteran | 1d10 | 🔥 7 | −10% | 0 | 25 | — | Rathalos Wing ×3, Rathalos Scale ×2 |
| Rath Smash III | Master | 2d6 | 🔥 10 | −10% | 1 | 30 | ★ Rathalos Ruby ×1 | Rath Wing ×3, Monster Bone L ×2 |
| Rath Smash IV | Sapphire★ | 2d8 | 🔥 15 | −5% | 2 | 35 | ★ Rathalos Gem ×1 | Azure Rath Claw ×2, Azure Rath Plate ×1 |
| Bazel Hammer I | Veteran | 1d10 | Blast 20 | −15% | 0 | 30 | — | Bazelgeuse Scale ×3, Bazelgeuse Wing ×2, Monster Bone M ×2 |
| Bazel Hammer II | Veteran | 1d10 | Blast 40 | −10% | 0 | 30 | — | Bazel Scale ×3, Bazel Wing ×2 |
| Bazel Bash I | Master | 2d6 | Blast 50 | −10% | 1 | 40 | ★ Bazelgeuse Plate ×1 | Bazel Wing ×3, Monster Bone L ×2 |
| Bazel Bash II | Sapphire★ | 2d8 | Blast 80 | 0% | 2 | 50 | ★ Bazelgeuse Gem ×1 | Bazel Plate ×1, Bazel Wing ×3 |
| Khezu Hammer I | Veteran | 1d10 | Slp 20 | −10% | 0 | 25 | — | Khezu Scale ×3, Khezu Hide ×2, Monster Bone M ×2 |
| Khezu Smasher I | Master | 2d6 | Slp 40 | −5% | 1 | 30 | ★ Khezu Pale Extract ×1 | Khezu Tail ×1, Khezu Hide ×3 |
| Khezu Web Hammer | Sapphire★ | 2d8 | Slp 70 | 0% | 1 | 35 | ★ Khezu Gem ×1 | Khezu Scale+ ×2, Khezu Tail ×2 |
| Pukei Hammer I | Veteran | 1d10 | Psn 20 | −15% | 0 | 25 | — | Pukei Scale ×3, Pukei Sac ×2, Monster Bone M ×2 |
| Pukei Smasher I | Master | 2d6 | Psn 50 | −10% | 1 | 30 | ★ Pukei Gem ×1 | Pukei Wing ×2, Pukei Quill ×3 |
| Pukei Smasher II | Sapphire★ | 2d8 | Psn 80 | 0% | 1 | 30 | ★ Nightshade Pukei Sac ×1 | N. Pukei Scale ×3, N. Pukei Quill ×2 |

> **Diablos cap:** True Diablos Shatterer has the highest KO value in the roster at 70 and 2d12 damage dice — both peaks shared with Ruiner Doom Bringer II. The −35% affinity is the cost. Black Diablos is a separate hunt from standard Diablos.

> **Fire cap:** Rath Smash IV requires Azure Rathalos materials. The Ruby gates Rath Smash III. The Azure hunt and Rathalos Gem gate Rath Smash IV.

> **Pukei cap:** Pukei Smasher II requires the Nightshade Pukei variant. The Nightshade Pukei Sac is not obtainable from standard Pukei-Pukei.

> **Khezu note:** Khezu Pale Extract is exclusive to Khezu and cannot be purchased or farmed elsewhere.

---

### Nargacuga Tree

| Weapon | Tier | Dmg Dice | Element | Affinity | Slots | KO | Gate ★ | Key Materials |
|--------|------|----------|---------|----------|-------|----|--------|---------------|
| Narga Hammer I | Veteran | 1d10 | — | +20% | 1 | 25 | — | Narga Scale ×3, Narga Pelt ×3 |
| True Narga Hammer I | Master | 2d6 | — | +25% | 2 | 30 | ★ Nargacuga Plate ×1 | Narga Claw ×2, Narga Tail ×1 |
| True Narga Hammer II | Sapphire★ | 2d8 | — | +30% | 2 | 35 | ★ Nargacuga Gem ×1 | Narga Pelt+ ×2, Narga Claw+ ×2 |

---

### Elder Dragon and Apex Trees

| Weapon                 | Tier      | Dmg Dice | Element      | Affinity | Slots | KO  | Gate ★               | Key Materials                                        |
| ---------------------- | --------- | -------- | ------------ | -------- | ----- | --- | -------------------- | ---------------------------------------------------- |
| Doom Bringer I         | Master    | 2d8      | Dragon 12    | −30%     | 1     | 50  | —                    | Nerg Talon ×3, Nerg Spike ×2, Nerg Scale ×3          |
| Doom Bringer II        | Sapphire★ | 2d12     | Dragon 20    | −30%     | 2     | 65  | ★ Nerg Gem ×1        | Nerg Plate ×2, Nerg Talon ×4                         |
| Ruiner Doom Bringer I  | Master    | 2d10     | Dragon 12    | −35%     | 1     | 55  | —                    | Ruiner Talon ×3, Ruiner Spike ×2, Ruiner Scale ×3    |
| Ruiner Doom Bringer II | Sapphire★ | 2d12     | Dragon 20    | −35%     | 2     | 70  | ★ Ruiner Nerg Gem ×1 | Ruiner Plate ×1, Ruiner Spike ×4                     |
| Teostra Crusher I      | Master    | 2d8      | 🔥 12+Blast  | +10%     | 1     | 40  | —                    | Teostra Powder ×2, Teostra Claw ×2, Teostra Scale ×3 |
| Teostra Crusher II     | Sapphire★ | 2d10     | 🔥 20+Blast  | +15%     | 2     | 45  | ★ Teostra Gem ×1     | Teostra Mane ×2, Teostra Claw ×3                     |
| Daoras Bane I          | Master    | 2d6      | ❄ 12         | +20%     | 1     | 35  | —                    | Kushala Scale ×3, Kushala Claw ×2                    |
| Daoras Bane II         | Sapphire★ | 2d8      | ❄ 20         | +30%     | 2     | 40  | ★ Kushala Gem ×1     | Kushala Hide ×3, Kushala Claw ×2                     |
| Vaal Hammer I          | Master    | 2d6      | Effluvium 40 | −10%     | 1     | 35  | —                    | Vaal Fang ×2, Vaal Membrane ×2, Vaal Scale ×3        |
| Death Stench Hammer    | Sapphire★ | 2d8      | Effluvium 80 | 0%       | 2     | 40  | ★ Vaal Gem ×1        | Vaal Fang ×3, Vaal Plate ×1                          |
| Velkhana Hammer I      | Master    | 2d6      | ❄ 12         | −5%      | 1     | 35  | —                    | Velkhana Scale ×3, Velkhana Claw ×2                  |
| Keltus Hammer          | Sapphire★ | 2d8      | ❄ 20         | 0%       | 2     | 40  | ★ Velkhana Gem ×1    | Velkhana Plate ×1, Velkhana Claw ×3                  |
| Brach Hammer I         | Master    | 2d8      | Blast 60     | 0%       | 2     | 55  | —                    | Brachy Scale ×2, Brachy Shell ×2                     |
| Brach Hammer II        | Sapphire★ | 2d10     | Blast 100    | +5%      | 2     | 60  | ★ Brachydios Gem ×1  | Brachy Plate ×1, Brachy Shell ×3                     |
| Rajang Hammer I        | Master    | 2d8      | ⚡ 12         | 0%       | 1     | 50  | —                    | Rajang Pelt ×2, Rajang Claw ×2                       |
| True Rajang Hammer     | Sapphire★ | 2d10     | ⚡ 20         | +5%      | 2     | 55  | ★ Rajang Gem ×1      | Rajang Tail ×1, Rajang Hardfang ×2                   |

---

## Notes

**KO Value is cumulative.** The GM tracks total KO buildup against the monster's threshold. When the threshold is exceeded the monster is stunned for 1 round and buildup resets to zero. The GM may grant bonus KO for confirmed head-zone hits at their discretion.

**Highest KO in the roster** — True Diablos Shatterer and Ruiner Doom Bringer II both reach KO70. Both carry severe affinity penalties at −35%. These are weapons for hunters who commit entirely to stun pressure and compensate for negative affinity through skills.

**Diablos vs. Nargacuga** is the Hammer's core philosophy choice. True Diablos Shatterer delivers 2d12 raw, KO70, and −35% affinity — maximum ceiling, brutal floor. True Narga Hammer II delivers 2d8, KO35, and +30% affinity — consistent crits every swing, lower stun pressure. One hunter breaks the monster's skull. The other finds every gap the monster leaves.

**Brachydios vs. Bazelgeuse** — Both are Blast hammers. Bazelgeuse is the standard tree path available from the Bone tree. Brachydios is the Elder Dragon tier equivalent with higher dice, higher Blast, and positive affinity. Brachydios requires hunting the monster and forging from scratch — it does not branch from the Bazelgeuse line.

**Teostra Crusher** carries Fire and Blast simultaneously. Fire element adds directly to every hit. Blast builds a separate detonation threshold. See [[Status effects]] for Blast trigger rules.

**Velkhana Frost Shroud** applies Iceblight buildup on every hit alongside ice element damage. See [[Blights]] for Iceblight mechanical effects.

**Rajang's Rage** adds +5 KO per hit while the monster is enraged. Combined with Slugger passive skill this becomes +8 KO per hit during enrage windows — capable of chaining stuns if the monster rages frequently.

**Ruiner Nergigante** requires hunting the Ruiner variant specifically. Standard Nergigante materials cannot substitute.

**Rajang** is classified alongside Elder Dragon trees for unlock purposes. Rajang Hammer I requires at least one Rajang hunt before it appears at the Smithy.

**Element is never doubled on a critical hit.** Only the base damage dice multiply on a crit. This applies to every weapon in this tree without exception.

**All Hammer damage is bludgeoning.** Tails and other severable parts require a cutting weapon — bring a teammate if a tail cut is the goal.
