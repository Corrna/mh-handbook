#equip_item

# Health

[[Player|Player's Handbook]] | [[Action points/Damage|Damage]] | [[Misc/Ability scores|Ability Scores]] | [[Smithy/Armour|Armour]]

---

## Quick Reference

| Situation                                                          | Rule                                                                               |
| ------------------------------------------------------------------ | ---------------------------------------------------------------------------------- |
| [[#Maximum HP\|Calculating max HP]]                                | (Hit Die Roll + CON mod) × Tier Number + Health Boost                              |
| [[#Fainting (0 HP)\|Reaching 0 HP]]                                | Faint — return next turn at 50% max HP, or full via ally revival item              |
| [[#Fainting (0 HP)\|Faints allowed per hunt]]                      | 2 (standard), DM may adjust                                                        |
| [[#Defense — Reducing Incoming Damage\|Order of damage reduction]] | Defense Down ×1.5 → Armour Defense % (armour + Defense Boost, cap 60%) → minimum 1 |

---

Every hunter has a maximum HP total and a current HP total. Damage from monster attacks, blights, and ailments reduces current HP. Reaching 0 HP means a faint, not a death — see below.

---

## Maximum HP

Maximum HP is built from a Hit Die determined by your weapon's Governing Ability, plus your Constitution modifier, scaled directly by your tier

Your Hit Die depends on which ability governs your weapon. CON-governed weapons use d12, STR-governed weapons use d10, DEX/INT/CHA-governed weapons use d8, and WIS-governed uses d6. Roll it once at character creation — it's the luck of the draw, same as D&D.

**Formula:** Maximum HP = (Hit Die Roll + CON Modifier) × Tier

Add the **Health Boost** passive skill on top of the result — it is a separate flat bonus (up to +15 at Lv 3), not folded into the base formula. See [[Misc/Passive skills|Passive skills]].

---

## Fainting (0 HP)

A hunter reduced to 0 HP **faints** — they are not killed. A fainted hunter is carried back to camp and is removed from the encounter.

- A fainted hunter returns at the start of their next turn at **50% of maximum HP, rounded down**, unless an ally uses a revival item on them first, which restores the item's full stated amount instead.
- A standard hunt allows each hunter **2 faints** before the hunt ends in failure. The DM may reduce this to 1 for a "no-cart" difficulty variant, or extend it to 3 for a lower-stakes hunt.
- Fainting immediately ends any active combo, buff, or mode (Demon Mode, Kinsect extracts, Spirit Gauge, loaded phials, etc.). You return with a clean slate.

This is the trigger condition for **Fortify** (bonus Affinity and flat damage after being revived) and for set bonuses like **Undying Predator** (Nergigante) and **Vaal's Vitality** (Vaal Hazak) that interact with 0 HP or low HP. See [[Misc/Passive skills|Passive skills]] and [[Smithy/Armour|Armour]].

---

## Defense — Reducing Incoming Damage

Defense is applied on the defender's side, after the attacker's full damage total is calculated per [[Action points/Damage|Damage]]. Apply the following in order:

**1. Defense Down (if active):** Multiply the incoming damage total by ×1.5, rounded up. This happens before any Defense reduction — see [[Misc/Ailments|Ailments]].

**2. Armour Defense (percentage reduction):** Sum the Defense value of every armour piece you're wearing, plus any levels of the **Defense Boost** passive skill (see [[Misc/Passive skills|Passive skills]]) — Defense Boost adds directly to this same pool instead of being a separate flat step. This total is a percentage — reduce the incoming damage by that percentage, rounded down. **Total Defense reduction is capped at 60%,** regardless of how high your summed Defense climbs.

Damage after Defense = Incoming Damage × (1 − Defense%), rounded down

**3. Minimum 1:** A hit that connects always deals at least 1 damage, unless it was fully negated by a Guard, Instablock, or similar mechanic that prevents damage entirely rather than reducing it.

**Worked Example:** A Veteran hunter wearing a full Rathalos Set (21 Defense) with Defense Boost Lv 3 (+2 Defense) is hit for 24 raw damage, no Defense Down active.
Total Defense: 21 + 2 = 23%
23% reduction: 24 × 0.77 = 18.48 → 18
Final damage: **18**

**Worked Example — Defense Down:** Same hunter, same hit, but Defense Down is active.
Defense Down: 24 × 1.5 = 36 (rounded up, already whole)
23% reduction: 36 × 0.77 = 27.72 → 27
Final damage: **27** instead of 18 — Defense Down significantly increases the outcome even against solid armour, which is why it's worth curing immediately rather than playing through.

---

## Recovering HP Outside of Items

- **Recovery Speed** (passive skill) regenerates HP at the start of your turn — see [[Misc/Passive skills|Passive skills]].
- Several monster armour set bonuses grant conditional regeneration (Nergigante's Hunger, Vaal's Vitality, Namielle's Grace) — see [[Smithy/Armour|Armour]].
- Between hunts, at camp, all hunters return to full HP with no item cost. There is no natural in-combat healing outside of the sources above.

---

Cross-links: [[Player|Player's Handbook]] | [[Action points/Damage|Damage]] | [[Misc/Ability scores|Ability Scores]] | [[Smithy/Armour|Armour]] | [[Misc/Ailments|Ailments]] | [[Misc/Passive skills|Passive skills]]
