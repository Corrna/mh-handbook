# Kinsects

[[Insect glaive]] | [[Status effects]] | [[Ailments]] | [[Elements]]

---

## What is a Kinsect

A Kinsect is a living companion insect bonded to the Insect Glaive hunter. During combat you direct it to strike different zones of the monster, collecting coloured **extracts** that activate buffs:

- **Red Extract** — attack buff
- **White Extract** — speed and aerial buff
- **Orange Extract** — defence buff
- **Triple Buff** — all three active simultaneously grants all bonuses at once

Full extract mechanics — how to send the Kinsect, zone targeting, buff stacking, and Triple Buff rules — are in the [[Insect glaive]] class file. This document covers **Kinsect stats, families, and upgrade paths**.

You may own multiple Kinsects and switch between them at the Smithy between hunts. Only one Kinsect can be active per hunt.

---

## Kinsect Stats

| Stat | Description |
|------|-------------|
| **Power Die** | Damage die rolled when the Kinsect strikes on its own. Connects automatically when sent — no attack roll required. Separate from weapon damage. |
| **Heal** | HP the hunter recovers each time the Kinsect returns with a successful extract. |
| **Speed** | How quickly the Kinsect completes its run, governing how often it can be re-sent. |
| **Dust** | Effect deposited along the Kinsect's path. Powder-type Kinsects only. |

### Speed Ratings

| Speed      | Behaviour                                                                                                        |
| ---------- | ---------------------------------------------------------------------------------------------------------------- |
| **Slow**   | Returns at the start of your next turn. Can be re-sent on the turn it returns.                                   |
| **Normal** | Returns at the end of your current turn. Can be re-sent next turn.                                               |
| **Fast**   | Returns as part of the same  action. You may redirect it to a second zone for 1 AP immediately after.            |
| **Blitz**  | Returns instantly within the same action — send and collect are simultaneous. Re-sending costs no additional AP. |

### Dust Effects

Powder Kinsects deposit dust as they pass through a zone. Each creature in the path is affected once per pass.

| Dust Type | Effect |
|-----------|--------|
| **Healing** | Allies within 5 ft of the path recover HP equal to the Dust value. |
| **Paralysis** | Targets in the path receive Paralysis buildup equal to the Dust value. |
| **Poison** | Targets in the path receive Poison buildup equal to the Dust value. |
| **Blast** | Targets in the path receive Blast buildup equal to the Dust value. |
| **Sleep** | Targets in the path receive Sleep buildup equal to the Dust value. |

---

## Kinsect Types

**Severing** — deals slashing damage on Kinsect strikes. Can contribute to severable part-break thresholds (tails, wing membranes). Scales toward the highest Power Die in the roster.

**Blunt** — deals bludgeoning damage and generates **+5 KO stacks** per Kinsect hit alongside normal damage. The only way an Insect Glaive hunter contributes to monster stun thresholds. Pairs well with a Hammer hunter in the party.

**Powder** — deals piercing damage. Deposits Dust effects along the flight path each time the Kinsect travels. Trades Power Die size for Heal and Dust values. The party-support option.

---

## Upgrade System

Kinsects are upgraded at the Smithy using **Kinsect Powder** and monster materials. Your class tier gates which upgrades are available — you cannot advance a Kinsect beyond your current tier.

**Kinsect Powder** is gathered from forest and swamp gathering points. Also drops from Altaroth (60%) and Bnahabra (40%). Cannot be purchased.

**Kinsect Powder+** is crafted: Kinsect Powder ×2 + Monster Bone L ×1.

Ladytarge status branch upgrades at Master tier require the corresponding status material instead of standard Kinsect Powder.

Rare gate items are marked **★** in the materials column.

---

## Kinsect Trees

```mermaid
graph TD

classDef severing fill:#1a0a08,stroke:#502018,color:#e08060
classDef blunt    fill:#0e0a18,stroke:#382050,color:#b070e0
classDef speed    fill:#081418,stroke:#1a4048,color:#60c8d0

subgraph MAULD["MAULDRONE — SEVERING"]
  MauldroneI["Mauldrone I -- 1d4 | 0 | Normal | --"]
  MauldroneII["Mauldrone II -- 1d4 | 5 | Normal | --"]
  MauldroneIII["Mauldrone III -- 1d6 | 5 | Normal | --"]
  MauldroneIV["Mauldrone IV -- 1d8 | 5 | Normal | --"]
  MauldroneEX["Mauldrone EX -- 1d10 | 10 | Normal | --"]
  MauldroneI --> MauldroneII --> MauldroneIII --> MauldroneIV --> MauldroneEX
end

subgraph CULL["CULLDRONE — BLUNT"]
  CulldroneI["Culldrone I -- 1d4 | 0 | Normal | -- | +KO5"]
  CulldroneII["Culldrone II -- 1d4 | 5 | Normal | -- | +KO5"]
  CulldroneIII["Culldrone III -- 1d6 | 5 | Normal | -- | +KO5"]
  CulldroneIV["Culldrone IV -- 1d8 | 5 | Normal | -- | +KO5"]
  TrueCulldrone["True Culldrone -- 1d10 | 10 | Normal | -- | +KO5"]
  CulldroneI --> CulldroneII --> CulldroneIII --> CulldroneIV --> TrueCulldrone
end

subgraph WIND["WINDCHOPPER — SEVERING / SPEED"]
  WindchopperI["Windchopper I -- 1d4 | 0 | Fast | --"]
  WindchopperII["Windchopper II -- 1d4 | 0 | Fast | --"]
  WindchopperIII["Windchopper III -- 1d6 | 0 | Fast | --"]
  WindchopperIV["Windchopper IV -- 1d6 | 5 | Blitz | --"]
  TrueWindchopper["True Windchopper -- 1d8 | 5 | Blitz | --"]
  WindchopperI --> WindchopperII --> WindchopperIII --> WindchopperIV --> TrueWindchopper
end

class MauldroneI,MauldroneII,MauldroneIII,MauldroneIV,MauldroneEX severing
class CulldroneI,CulldroneII,CulldroneIII,CulldroneIV,TrueCulldrone blunt
class WindchopperI,WindchopperII,WindchopperIII,WindchopperIV,TrueWindchopper speed
```

```mermaid
graph TD

classDef powder  fill:#081408,stroke:#1a4020,color:#70c870
classDef pstatus fill:#0a0818,stroke:#302050,color:#b080d0

subgraph FOLI["FOLIACATH — POWDER / HEAL"]
  FoliacathI["Foliacath I -- 1d4 | 5 | Slow | Heal5"]
  FoliacathII["Foliacath II -- 1d4 | 5 | Slow | Heal5"]
  FoliacathIII["Foliacath III -- 1d4 | 10 | Normal | Heal10"]
  FoliacathIV["Foliacath IV -- 1d4 | 15 | Normal | Heal15"]
  TrueFoliacath["True Foliacath -- 1d6 | 20 | Normal | Heal20"]
  FoliacathI --> FoliacathII --> FoliacathIII --> FoliacathIV --> TrueFoliacath
end

subgraph LADY["LADYTARGE — POWDER / STATUS"]
  LadytargeI["Ladytarge I -- 1d4 | 0 | Slow | Status20"]
  LadytargeII["Ladytarge II -- 1d4 | 0 | Slow | Status25"]
  LadytargeIII["Ladytarge III -- 1d4 | 5 | Normal | Status30"]
  LadytargePara["Ladytarge Para -- 1d4 | 5 | Normal | Para35"]
  LadytargeVenom["Ladytarge Venom -- 1d4 | 5 | Normal | Poison35"]
  LadytargeBlast["Ladytarge Blast -- 1d4 | 5 | Normal | Blast35"]
  LadytargeSleep["Ladytarge Sleep -- 1d4 | 5 | Normal | Sleep35"]
  TrueLadytargePara["True Ladytarge Para -- 1d6 | 10 | Normal | Para50"]
  TrueLadytargeVenom["True Ladytarge Venom -- 1d6 | 10 | Normal | Poison50"]
  TrueLadytargeBlast["True Ladytarge Blast -- 1d6 | 10 | Normal | Blast50"]
  TrueLadytargeSleep["True Ladytarge Sleep -- 1d6 | 10 | Normal | Sleep50"]
  LadytargeI --> LadytargeII --> LadytargeIII
  LadytargeIII --> LadytargePara --> TrueLadytargePara
  LadytargeIII --> LadytargeVenom --> TrueLadytargeVenom
  LadytargeIII --> LadytargeBlast --> TrueLadytargeBlast
  LadytargeIII --> LadytargeSleep --> TrueLadytargeSleep
end

class FoliacathI,FoliacathII,FoliacathIII,FoliacathIV,TrueFoliacath powder
class LadytargeI,LadytargeII,LadytargeIII,LadytargePara,LadytargeVenom,LadytargeBlast,LadytargeSleep,TrueLadytargePara,TrueLadytargeVenom,TrueLadytargeBlast,TrueLadytargeSleep pstatus
```

> **Node key:** Name -- Power Die | Heal | Speed | Dust

---

## Full Stats Reference

### Mauldrone (Severing)

| Kinsect | Tier | Type | Power Die | Heal | Speed | Dust | Gate ★ | Key Materials |
|---------|------|------|-----------|------|-------|------|--------|---------------|
| Mauldrone I | Apprentice | Severing | 1d4 | 0 | Normal | — | — | Kinsect Powder ×3, Monster Bone S ×2 |
| Mauldrone II | Novice | Severing | 1d4 | 5 | Normal | — | — | Kinsect Powder ×4, Bnahabra Scale ×2 |
| Mauldrone III | Veteran | Severing | 1d6 | 5 | Normal | — | — | Kinsect Powder ×5, Bnahabra Scale ×3, Monster Bone M ×2 |
| Mauldrone IV | Master | Severing | 1d8 | 5 | Normal | — | ★ Mauldrone Shard ×1 | Kinsect Powder+ ×3, Altaroth Sac ×2 |
| Mauldrone EX | Sapphire★ | Severing | 1d10 | 10 | Normal | — | ★ Mauldrone Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×3 |

---

### Culldrone (Blunt)

| Kinsect | Tier | Type | Power Die | Heal | Speed | KO Stacks | Gate ★ | Key Materials |
|---------|------|------|-----------|------|-------|-----------|--------|---------------|
| Culldrone I | Apprentice | Blunt | 1d4 | 0 | Normal | +5 | — | Kinsect Powder ×3, Monster Bone S ×2 |
| Culldrone II | Novice | Blunt | 1d4 | 5 | Normal | +5 | — | Kinsect Powder ×4, Bnahabra Scale ×2 |
| Culldrone III | Veteran | Blunt | 1d6 | 5 | Normal | +5 | — | Kinsect Powder ×5, Bnahabra Scale ×3, Monster Bone M ×2 |
| Culldrone IV | Master | Blunt | 1d8 | 5 | Normal | +5 | ★ Culldrone Shard ×1 | Kinsect Powder+ ×3, Altaroth Sac ×2 |
| True Culldrone | Sapphire★ | Blunt | 1d10 | 10 | Normal | +5 | ★ Culldrone Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×3 |

---

### Windchopper (Severing / Speed)

| Kinsect | Tier | Type | Power Die | Heal | Speed | Dust | Gate ★ | Key Materials |
|---------|------|------|-----------|------|-------|------|--------|---------------|
| Windchopper I | Apprentice | Severing | 1d4 | 0 | Fast | — | — | Kinsect Powder ×3, Bnahabra Wing ×2 |
| Windchopper II | Novice | Severing | 1d4 | 0 | Fast | — | — | Kinsect Powder ×4, Bnahabra Wing ×3 |
| Windchopper III | Veteran | Severing | 1d6 | 0 | Fast | — | — | Kinsect Powder ×5, Bnahabra Wing ×3, Monster Bone M ×1 |
| Windchopper IV | Master | Severing | 1d6 | 5 | Blitz | — | ★ Windchopper Wing ×1 | Kinsect Powder+ ×3, Bnahabra Wing ×4 |
| True Windchopper | Sapphire★ | Severing | 1d8 | 5 | Blitz | — | ★ Windchopper Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×2 |

---

### Foliacath (Powder / Healing)

| Kinsect | Tier | Type | Power Die | Heal | Speed | Dust | Gate ★ | Key Materials |
|---------|------|------|-----------|------|-------|------|--------|---------------|
| Foliacath I | Apprentice | Powder | 1d4 | 5 | Slow | Heal 5 | — | Kinsect Powder ×3, Monster Bone S ×2 |
| Foliacath II | Novice | Powder | 1d4 | 5 | Slow | Heal 5 | — | Kinsect Powder ×4, Altaroth Sac ×1 |
| Foliacath III | Veteran | Powder | 1d4 | 10 | Normal | Heal 10 | — | Kinsect Powder ×5, Altaroth Sac ×2, Monster Bone M ×1 |
| Foliacath IV | Master | Powder | 1d4 | 15 | Normal | Heal 15 | ★ Foliacath Carapace ×1 | Kinsect Powder+ ×3, Altaroth Sac ×3 |
| True Foliacath | Sapphire★ | Powder | 1d6 | 20 | Normal | Heal 20 | ★ Foliacath Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×4 |

> Heal triggers when the Kinsect returns with an extract — not on send. A missed Kinsect returns nothing and heals nothing.

---

### Ladytarge (Powder / Status)

| Kinsect | Tier | Type | Power Die | Heal | Speed | Dust | Gate ★ | Key Materials |
|---------|------|------|-----------|------|-------|------|--------|---------------|
| Ladytarge I | Apprentice | Powder | 1d4 | 0 | Slow | Status 20 | — | Kinsect Powder ×3, Monster Bone S ×2 |
| Ladytarge II | Novice | Powder | 1d4 | 0 | Slow | Status 25 | — | Kinsect Powder ×4, Bnahabra Scale ×2 |
| Ladytarge III | Veteran | Powder | 1d4 | 5 | Normal | Status 30 | — | Kinsect Powder ×5, Bnahabra Scale ×3, Monster Bone M ×1 |
| Ladytarge Para | Master | Powder | 1d4 | 5 | Normal | Para 35 | — | Kinsect Powder ×3, Paralysis Sac ×2 |
| Ladytarge Venom | Master | Powder | 1d4 | 5 | Normal | Poison 35 | — | Kinsect Powder ×3, Poison Sac ×2 |
| Ladytarge Blast | Master | Powder | 1d4 | 5 | Normal | Blast 35 | — | Kinsect Powder ×3, Blast Sac ×2 |
| Ladytarge Sleep | Master | Powder | 1d4 | 5 | Normal | Sleep 35 | — | Kinsect Powder ×3, Sleep Herb ×4 |
| True Ladytarge Para | Sapphire★ | Powder | 1d6 | 10 | Normal | Para 50 | ★ Ladytarge Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×2 |
| True Ladytarge Venom | Sapphire★ | Powder | 1d6 | 10 | Normal | Poison 50 | ★ Ladytarge Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×2 |
| True Ladytarge Blast | Sapphire★ | Powder | 1d6 | 10 | Normal | Blast 50 | ★ Ladytarge Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×2 |
| True Ladytarge Sleep | Sapphire★ | Powder | 1d6 | 10 | Normal | Sleep 50 | ★ Ladytarge Gem ×1 | Kinsect Powder+ ×5, Altaroth Sac ×2 |

> The dust type chosen at Master tier is permanent. Upgrading to a different status type requires a new Ladytarge III and a separate branch upgrade.

---

## Notes

**Choosing a Kinsect.** Mauldrone maximises your personal damage output. Windchopper gets extracts faster — best for setting up the Triple Buff or with White Kinsect Bonus weapons. Culldrone adds stun pressure to the party at no speed cost. Foliacath and Ladytarge shift the IG hunter into a support role; meaningful in parties where sustain or status pressure matters more than the hunter's own damage.

**Kinsect Bonus vs. Kinsect type.** The weapon's Kinsect Bonus (Red / White / Orange) amplifies the effect of the matching extract buff — it does not change which extracts the Kinsect can collect or affect the Kinsect's own stats. Any Kinsect can collect any extract colour from any zone.

**Culldrone and party KO.** The +5 KO stacks apply after each Kinsect hit connects. Sending the Kinsect once per round is roughly +5 KO per round — slow compared to a Hammer, but free. In a party with a Hammer user, Culldrone's contribution pushes the monster into stun windows faster without the hunter changing their own attack pattern.

**Windchopper and Triple Buff speed.** Blitz speed means the Kinsect collects one extract and returns within the same send action. The hunter can immediately redirect it at no additional AP cost. Collecting all three extracts requires three sends (1 AP each), but Windchopper compresses each collect-and-redirect into one, making Triple Buff setup the fastest in the roster.

**Dust values and status thresholds.** Ladytarge Dust applies once per pass — on send and again on return if the path crosses the same zone. At Fast or Blitz speed, both passes happen within the same send action: one application on the outward trip and one on the return. True Ladytarge Para at Para 50 applies 100 Paralysis buildup per round at Blitz speed if both passes hit the target. Pair with a weapon that also builds the matching status for faster proc.

**Foliacath sustain ceiling.** True Foliacath heals 20 HP per extract collected. At Normal speed, the Kinsect returns at end of turn and can be re-sent next turn — one heal per two rounds. Against monsters with long fights this adds up. At Slow speed (lower tiers) it is one heal every other round at best, so Foliacath is a late-game support tool, not an early reliable one.

**Kinsect Powder+ crafting.** Two Kinsect Powder + one Monster Bone L = one Kinsect Powder+. Kinsect Powder is not sold at the Smithy — gather in the field or farm from Altaroth. Stock up before upgrading at Master and Sapphire★ tiers.

**Cross-links:** [[Insect glaive]] | [[Status effects]] | [[Ailments]] | [[Elements]] | [[Blights]]