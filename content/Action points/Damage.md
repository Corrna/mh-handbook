# Damage System

All damage in combat is determined by dice rolls. There is no hit check. Every attack that is not explicitly evaded, guarded or negated by a special mechanic connects and deals damage. The dice roll determines both how much damage is dealt and whether a critical hit occurs.

---

## Quick Reference Examples

**[[#Core Damage Formula|Basic Attack — No Element — Normal Hit]]**

Apprentice Sword and Shield. 1d6 + 2 proficiency. D100: 55 — no crit (Affinity 10, range not hit). Roll: 4. Total: 4 + 2 = 6 damage.

**[[#Elemental Damage|Basic Attack — With Element — Crit]]**

Novice Dual Blades. 1d4 per hit + 3 proficiency + 4 thunder element. Affinity 25. D100: 18 — lands in range, crit! Roll: 3. Total: (3 ×2) + 3 + 4 = 13 damage per hit.

**[[#Negative Affinity|Basic Attack — Negative Affinity — Weak Hit]]**

Apprentice Greatsword. 1d10 + 2 proficiency. Affinity −20. D100: 11 — lands in range, weak hit! Roll: 8. Total: (8 ×0.75 = 6) + 2 = 8 damage instead of 10.

**[[#Multi Hit Moves|Multi Hit — Blade Dance — 8 Hits]]**

Veteran Dual Blades. 1d4 per hit + 4 proficiency + 5 poison element. Affinity 25. Each hit rolls D100 independently. Hit 1: D100 62 — no crit. Roll 3. 3 + 4 + 5 = 12. Hit 2: D100 19 — crit! Roll 3. (3 ×2) + 4 + 5 = 15. Hit 3: D100 41 — no crit. Roll 2. 2 + 4 + 5 = 11. ...and so on for all 8 hits.

**[[#Tenderize and Advantage|Tenderized Part — Greatsword — with Affinity]]**

Master Greatsword. 2d10 + 5 proficiency. Affinity −20 (base) +15 from skills = −5 effective. D100: 3 — lands in weak hit range. Tenderize advantage: roll twice take higher. Roll 1: 14. Roll 2: 17. Take 17. Weak hit: (17 ×0.75 = 12, round down) + 5 = 17 damage. Without weak hit it would have been 17 + 5 = 22. The Greatsword's tradeoff is real.

---

## Core Damage Formula

Every attack follows this formula:

**Normal Hit**

Total Damage = Dice Roll + Proficiency Bonus + Ability Modifier + Elemental/ailment Value

**Critical Hit**

Total Damage = (Dice Roll x2) + Proficiency Bonus + Ability Modifier + Elemental/ailment  Value

Proficiency Bonus, Ability Modifier, and Elemental/ailment Value are never doubled on a critical hit. Only the dice roll is multiplied.

---

## Ability Modifier

Every weapon is governed by one of the six abilities — not just Strength or Dexterity. Power weapons run on STR, fast/precise weapons on DEX, Lance and Gunlance run on CON, the technical weapons (Hunting Horn, Charge Blade, Switch Axe) run on INT, Insect Glaive runs on WIS, and Sword and Shield runs on CHA. See [[Misc/Ability scores|Ability Scores]] for the full weapon list. Add your modifier for that ability as flat damage to every hit from that weapon, the same layer as Proficiency Bonus: never doubled on a crit, never reduced on a weak hit, applied to every individual hit in a multi-hit move.

*A Veteran Greatsword hunter (STR-governed) with a +3 STR modifier adds that +3 to every hit alongside their +4 Proficiency Bonus. Switch to a Lance (CON-governed) and the STR modifier stops applying — only the weapon's governing ability counts.*

---

## Proficiency Bonus

Every hunter adds their Proficiency Bonus as flat damage to every single hit regardless of whether it crits or not. The Proficiency Bonus scales with tier as shown in each weapon's class table.

| Tier | Proficiency Bonus |
| ---- | ----------------- |
| Apprentice | +2 |
| Novice | +3 |
| Veteran | +4 |
| Master | +5 |
| Sapphire Star | +6 |

*Even the weakest hit carries the weight of your experience. Proficiency is always there.*

---

## Weapon Damage Dice

The damage dice a weapon uses is determined by the weapon itself and its position in the weapon tree. Upgrading a weapon through the tree can increase its dice type, reflecting a sharper, heavier or more refined instrument of destruction. Different weapon types use different base dice reflecting their fundamental nature.

**Base Dice by Weapon Type**

| Weapon | Base Dice |
| ------ | --------- |
| Greatsword | 1d10 |
| Hammer | 1d10 |
| Hunting Horn | 1d8 |
| Lance | 1d8 |
| Gunlance | 1d8 |
| Long Sword | 1d8 |
| Switch Axe | 1d10 |
| Charge Blade | 1d8 |
| Insect Glaive | 1d6 |
| Sword and Shield | 1d6 |
| Dual Blades | 1d4 per hit |
| Bow | 1d6 |
| Light Bowgun | 1d6 |
| Heavy Bowgun | 1d8 |

These are base values. Weapon tree upgrades can increase these dice to larger types over time. Refer to individual weapon tree entries for current dice values.

*The weapon tree is where damage is decided. Keep upgrading.*

---

## Critical Hits and Affinity

Every weapon has an **Affinity** value. Affinity is a number that represents the hunter's critical strike tendency with that weapon. It can be positive or negative. Affinity is modified by the weapon tree and by passive skills.

Before rolling damage on any attack, roll a **D100**. Compare the result against your current Affinity.

---

### Positive Affinity

If your Affinity is a positive number, you have a range of that size at the low end of the D100. Call a range of that many consecutive numbers before rolling. If the result lands within your range, the hit is a **Critical Hit**.

**Example:** A hunter with 25 Affinity calls any 25-number range on the D100, such as 1–25 or 38–62. If the roll lands within that range, it crits.

**Critical Hit Effect:** The damage dice result is doubled. Proficiency Bonus and Elemental Value are never doubled. Only the raw dice roll is multiplied.

**Critical Hit Formula:**

Total Damage = (Dice Roll ×2) + Proficiency Bonus + Elemental Value

---

### Negative Affinity

If your Affinity is a negative number, you have a range of that size that produces a **Weak Hit** — a blow that connects but fails to land with full force.

Call a range equal to the absolute value of your Affinity before rolling. If the result lands within that range, the hit is a Weak Hit.

**Weak Hit Effect:** The damage dice result is reduced to **75%** (round down). Proficiency Bonus and Elemental Value are applied normally afterward.

**Weak Hit Formula:**

Total Damage = (Dice Roll ×0.75, rounded down) + Proficiency Bonus + Elemental Value

**Example:** A Greatsword hunter with −20 Affinity calls a 20-number range. If the roll lands in that range the dice result is reduced. A roll of 8 on a 1d10 becomes 6 (8 × 0.75 = 6).

---

### Zero Affinity

If your Affinity is 0 you do not roll the D100. Every hit deals normal damage with no crit or weak hit possible until Affinity is modified by equipment or skills.

---

### Affinity and Multi Hit Moves

Each individual hit in a multi-hit move rolls its own D100 independently. A move that hits 8 times checks Affinity 8 separate times. This makes high-Affinity multi-hit weapons like Dual Blades extremely consistent at converting hits into crits.

*Dual Blades with 25 Affinity hitting 8 times is not 25% of the move critting. It is 25% per hit. The numbers add up fast.*

---

### Modifying Affinity

Affinity is not fixed. It changes throughout a hunt through:

- **Weapon tree upgrades** — Higher tier weapons often have better Affinity values
- **Passive skills** — Skills such as Critical Eye increase Affinity by a flat amount
- **Active skills** — Some skills grant temporary Affinity windows during specific combos or conditions

Affinity is always tracked as a single current value. Bonuses and penalties from all sources are added together. There is no cap on positive Affinity but it cannot exceed 100. Negative Affinity has no floor — highly penalised weapons can sit at −30 or lower before skills are applied.

*Affinity is the core tradeoff of weapon selection. A Greatsword hunter accepts weak hits in exchange for the highest raw damage in the roster. A Dual Blades hunter bets on volume and consistency. Neither is wrong. Both are choices.*

---

## Multi Hit Moves

Some moves deliver multiple hits in a single round such as Dual Blades Blade Dance or Sword and Shield Perfect Rush. Each individual hit in a multi hit move is treated as a completely separate damage instance.

- Each hit rolls its own damage dice independently
- Each hit rolls its own D100 Affinity check independently
- Each hit applies elemental damage independently
- A move that hits 8 times can theoretically crit on all 8 hits

This makes multi hit weapons exceptionally strong for elemental damage, ailment buildup and crit frequency. It is one of the core reasons Dual Blades is the premier elemental and ailment weapon in the roster despite having the smallest base dice.

*Eight rolls. Eight chances. Eight separate Affinity checks. A Dual Blades hunter with 25 Affinity and 8 hits is not hoping for one crit. They expect two.*

---

## Tenderize and Advantage

Attacking a Tenderized body part gives the hunter **advantage** on the damage roll. Roll the damage dice twice and take the higher result. The Affinity roll (D100) is made once per hit as normal — Tenderize raises your damage ceiling, not your crit chance directly.

**Tenderize Example**

Veteran Greatsword hunter with 0 Affinity attacks a Tenderized monster part. Weapon: 1d10 + 4 proficiency, no element.

D100 roll: 55 — no crit (Affinity is 0, no range applies). Roll damage with advantage: Roll 1: 7. Roll 2: 9. Take the higher: 9.

Total Damage: 9 + 4 proficiency = 13 damage. Without Tenderize, expected average would be ~5.5 + 4 = ~9.5.

**Tenderize + Crit Example**

Same hunter but now with 20 Affinity. D100 roll: 14 — lands in the 1–20 range. Critical hit! Roll damage with advantage: Roll 1: 6. Roll 2: 10. Take the higher: 10.

Crit Damage: (10 ×2) + 4 proficiency = 24 damage.

*The Clutch Claw exists for this moment. Tenderize the part. Hit it hard. Hit it twice.*

---

## Elemental Damage

Elemental weapons add a flat elemental bonus to every hit. This bonus is determined by the weapon's elemental value shown in the weapon tree. Elemental damage is applied after the dice roll and is never doubled on a critical hit.

Elemental damage is modified by the monster's relationship to that element. Refer to the Elements document for full details on weaknesses, resistances and immunities.

**Elemental Damage Example**

Novice Long Sword hunter attacks a fire weak monster Weapon: 1d8 + 3 proficiency + 5 fire element Monster fire modifier: Weakness x2

Roll: 6 — not a crit Base Damage: 6 + 3 proficiency = 9 Elemental Damage: 5 x2 weakness = 10 Total Damage: 9 + 10 = 19


*Element does not crit. But it adds up on every single hit. Against a weakness it adds up fast.*

---

## Damage on Combo Moves

Combo moves that span multiple rounds deal damage at specific points in the combo as defined in each weapon's skill description. Some combos deal damage on every round. Some deal damage only on the final round. Some deal escalating damage across rounds. Refer to individual weapon skill descriptions for exact damage timing within each combo.

The base damage formula applies to every damage instance regardless of when it occurs within the combo.

---

## Gunlance Shell Damage

Gunlance shells deal explosive damage that is separate from the standard damage formula. Shell damage does not use the weapon's damage dice and is not modified by Proficiency Bonus or Ability Modifier. Shell damage is determined entirely by the shell type loaded in the weapon as defined in the weapon tree. Shell damage can never crit.

Refer to the Gunlance weapon tree for shell damage values and shell type details.

*The blade follows the rules. The shells follow their own.*

---

## Damage Summary

| Component | Doubled on Crit | Reduced on Weak Hit | Applies Per Hit | Weapon Tree Determined |
| --------- | --------------- | ------------------- | --------------- | ---------------------- |
| Dice Roll | Yes (×2) | Yes (×0.75) | Yes | Yes |
| Proficiency Bonus | No | No | Yes | No |
| Ability Modifier | No | No | Yes | No |
| Elemental Value | No | No | Yes | Yes |
| Shell Damage | Never | Never | Yes | Yes |

Defense reduction happens after this entire formula resolves, on the defender's side — see [[Action points/Health|Health]].
