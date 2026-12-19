# Player's Handbook

*This handbook covers everything you need to play a hunter. Read it once before your first session and return to it when something is unclear. Specific weapon combos, full weapon trees, melody lists, and detailed skill tables live in the linked reference files.*

---

## Table of Contents

1. [[#Quick Reference]]
2. [[#Hunter Progression]]
3. [[#Ability Scores]]
4. [[#Action Point System]]
5. [[#Combat Fundamentals]]
6. [[#Dash]]
7. [[#Reactions — Dodge, Parry, Guard]]
8. [[#Concentration Check]]
9. [[#Damage]]
10. [[#Health and Defense]]
11. [[#Affinity — Crits and Weak Hits]]
12. [[#Tenderize]]
13. [[#Elements]]
14. [[#The 14 Weapon Classes]]
15. [[#Skills — Passive and Active]]
16. [[#Armor and the Smithy]]
17. [[#Mantles and Boosters]]
18. [[#The Slinger]]
19. [[#Items and Consumables]]
20. [[#Status Effects — On Monsters]]
21. [[#Ailments — On Hunters]]
22. [[#Blights]]

---

## Quick Reference

### Combat Decisions at a Glance

| Situation | Rule |
| --------- | ---- |
| [[#Reactions — Dodge, Parry, Guard\|Monster attacks you]] | Declare a reaction (Dodge, Parry, or Guard) before it resolves |
| [[#Dodge\|You want to dodge]] | 1 AP → D20, call 10 numbers. 2 AP → automatic. |
| [[#Concentration Check\|You take damage mid-combo]] | Roll D20 above 10 or lose the combo and all AP spent |
| [[#Items and Consumables\|You want to use an item]] | Sheathe first (0 AP), then use item (costs varies) — or play SnS |
| [[#Dash\|You want to move fast and stay ready to fight]] | Dash: 2 AP (heavy weapons) or 1 AP (light weapons) |
| [[#Action Point System\|You want to reposition without fighting]] | Sheathe (0 AP), move at full speed, draw when ready |

### Damage at a Glance

| Roll Result | Damage |
| ----------- | ------ |
| [[#Damage\|Normal]] | Dice + Proficiency + Ability Mod + Element |
| [[#Affinity — Crits and Weak Hits\|Crit (Affinity hit)]] | (Dice ×2) + Proficiency + Ability Mod + Element |
| [[#Affinity — Crits and Weak Hits\|Weak Hit (neg. Affinity hit)]] | (Dice ×0.75 down) + Proficiency + Ability Mod + Element |
| [[#Tenderize\|With Tenderize]] | Roll dice twice, take higher — then apply crit/weak multiplier |
| [[Weapon class/Gunlance\|Shell damage (Gunlance)]] | Fixed per shell type, no Prof Bonus, no Ability Mod, never crits |
| [[#Status Effects — On Monsters\|Sleep wake-up hit]] | Dice and Proficiency Bonus both doubled, once only |

### Health and Defense at a Glance

| Situation | Rule |
| --------- | ---- |
| [[#Health and Defense\|Max HP]] | (Hit Die Roll + CON mod) × Tier Number, then + Health Boost |
| [[#Health and Defense\|0 HP]] | Faint — return next turn at 50% max HP, or full via ally item |
| [[#Health and Defense\|Faints per hunt]] | 2 standard, DM may adjust |
| [[#Health and Defense\|Damage reduction order]] | Defense Down ×1.5 → Armour Defense% (armour + Defense Boost, cap 60%) → min 1 |
| [[Smithy/Armour\|Heavy armour (6+ Defense/piece)]] | Requires STR 13 (+1 mod) or movement is halved while worn |

### Blight vs. Ailment Summary

| Source | Type | Affects |
| ------ | ---- | ------- |
| Monster elemental attack | [[#Blights\|Blight]] | Hunter |
| Monster physical/chemical attack | [[#Ailments — On Hunters\|Ailment]] | Hunter |
| Hunter weapon / ammo / coating | [[#Status Effects — On Monsters\|Status]] | Monster |

---

## Hunter Progression

Your hunter advances through five tiers. Tier determines which weapons and armor you can craft, which skills are available, and how much raw damage you deal through your Proficiency Bonus.

| Tier | Proficiency Bonus |
| ---- | ----------------- |
| Apprentice | +2 |
| Novice | +3 |
| Veteran | +4 |
| Master | +5 |
| Sapphire Star | +6 |

Proficiency Bonus is flat damage added to every single hit. It never doubles on a critical hit. It is always there.

Every weapon also unlocks additional moves as you advance — see the individual weapon class files for what each tier grants. The [[Smithy]] is where you forge and upgrade your gear using materials gathered from hunts.

At each tier advancement beyond Apprentice, you may increase one ability score by 1 (max 20) — see below.

---

## Ability Scores

**Your six ability scores are rolled at character creation and represent raw personal capability, separate from tier.** See [[Misc/Ability scores]] for the full system. Key facts:

- Six scores: **STR, DEX, CON, INT, WIS, CHA**. Generate by rolling **4d6, drop the lowest die**, six times, and assign the results however you like.
- **Every weapon is governed by whichever ability matches how it plays** — not just STR or DEX. Power weapons run on STR, fast/precise weapons on DEX, the two weapons built to plant and tank run on CON, the technical weapons run on INT, Insect Glaive runs on WIS, and Sword and Shield runs on CHA. Your modifier for that ability adds as flat damage to every hit, the same layer as Proficiency Bonus. See [[#The 14 Weapon Classes]] below or [[Misc/Ability scores]] for the full breakdown.
- Your weapon's governing ability also sets your **Hit Die** for HP (see [[#Health and Defense]]): CON → d12, STR → d10, DEX/INT/CHA → d8, WIS → d6. CON additionally determines HP for every hunter regardless of weapon, and adds to Concentration Check rolls.
- **INT, WIS, and CHA** also govern Smithy costs, perception/healing, and party-support range respectively — full detail in [[Misc/Ability scores]].
- Heavy armour (6+ Defense per piece) requires STR 13 (+1 modifier) to wear without a movement penalty.

---

## Action Point System

**Action Points (AP) are your only currency in combat.** Everything you do — attacks, combos, reactions, skills — costs AP. There is no separate move, standard action, or bonus action. Only AP.

See [[Action point system]] for the full rules. Key facts:

- Each weapon has its own AP pool and per-turn regain rate. Both scale with tier.
- You regain AP at the **start** of each turn.
- You can carry unspent AP between turns up to your pool maximum.
- **Sheathing your weapon costs 0 AP.** Having your weapon drawn halves your movement speed, so sheathe freely to reposition.
- You can spend AP on any combination of attacks, combos, skills, and reactions during your turn. There is no rule against using AP in multiple ways in a single round as long as you have the points.

**AP Pools and Regain by Weapon (Apprentice / Novice / Veteran / Master / Sapphire Star)**

| Weapon | AP Pool | Regain |
| ------ | ------- | ------ |
| Greatsword | 3 / 6 / 8 / 10 / 12 | 1 / 2 / 2 / 3 / 3 |
| Hammer | 3 / 6 / 8 / 10 / 12 | 1 / 2 / 2 / 3 / 3 |
| Hunting Horn | 4 / 7 / 9 / 11 / 13 | 2 / 2 / 3 / 3 / 4 |
| Lance | 4 / 7 / 9 / 11 / 13 | 1 / 2 / 2 / 3 / 3 |
| Gunlance | 4 / 7 / 9 / 11 / 13 | 1 / 2 / 2 / 3 / 3 |
| Longsword | 4 / 7 / 9 / 11 / 13 | 2 / 2 / 3 / 3 / 4 |
| Switch Axe | 4 / 7 / 9 / 11 / 13 | 1 / 2 / 2 / 3 / 3 |
| Charge Blade | 4 / 7 / 9 / 11 / 13 | 1 / 2 / 2 / 3 / 3 |
| Insect Glaive | 4 / 7 / 9 / 11 / 13 | 2 / 2 / 3 / 3 / 4 |
| Sword and Shield | 4 / 7 / 9 / 11 / 13 | 2 / 2 / 3 / 3 / 4 |
| Dual Blades | 4 / 7 / 9 / 11 / 13 | 2 / 3 / 3 / 4 / 4 |
| Bow | 4 / 7 / 9 / 11 / 13 | 2 / 3 / 3 / 4 / 4 |
| Light Bowgun | 4 / 7 / 9 / 11 / 13 | 2 / 3 / 3 / 4 / 4 |
| Heavy Bowgun | 4 / 7 / 9 / 11 / 13 | 1 / 2 / 2 / 3 / 3 |

---

## Combat Fundamentals

**There is no hit check.** You do not roll to hit. Every attack that is not explicitly evaded, guarded, or negated by a special mechanic connects and deals damage. Combat is decided by how much damage you deal and how well you avoid what comes back at you.

**Attack types:**
- **Basic attacks** — Low AP cost, entry-level damage. Used to start combos or deal consistent pressure.
- **Combo attacks** — Follow from basic attacks. Higher AP cost, higher damage, often spanning multiple rounds. Each weapon has a unique set.
- **Skills** — Passive or active. Passive skills run automatically. Active skills cost AP and have cooldowns.

You may pivot out of any combo into a dodge, parry, guard, or reaction at any time unless the combo description states otherwise.

---

## Dash

Dash is a movement action on your own turn — not a reaction, since nothing needs to be targeting you. Having your weapon drawn normally halves your movement (see [[#Action Point System]]); Dash lets you ignore that penalty for the round and move at full speed while staying ready to fight.

**Cost is based on how nimble your weapon is,** using the same split already built into each weapon's AP regain rate (see the table above):

| Group | Weapons | Dash Cost |
| ----- | ------- | --------- |
| Heavy (regain 1/2/2/3/3) | Greatsword, Hammer, Lance, Gunlance, Switch Axe, Charge Blade, Heavy Bowgun | 2 AP |
| Light (regain 2/2/3/3/4 or faster) | Hunting Horn, Longsword, Insect Glaive, Sword and Shield, Dual Blades, Bow, Light Bowgun | 1 AP |

At Apprentice and Novice tier, Dash is always paid separately from any attack that follows it — everyone pays full price for both.

**Flowing Dash (Veteran+, light weapons only):** Light weapons learn to fold their footwork into the swing. When you Dash and then attack in the same round, pay only the **higher** of the two AP costs instead of both added together.

*Example: A Veteran Dual Blades hunter Dashes (1 AP) into a Basic Attack (1 AP) — Flowing Dash means they pay 1 AP total, not 2.*

Heavy weapons never gain Flowing Dash, at any tier — closing the distance with a Greatsword or Gunlance always costs its own breath. See [[Action point system]] for the full rule.

---

## Reactions — Dodge, Parry, Guard

Reactions are taken when a monster attacks you. You declare them before the attack resolves.

### Dodge

**Cost: 1 AP.** Available to every weapon.

Roll a D20. Call any 10 consecutive numbers before rolling (for example 1–10 or 6–15). If your roll lands in your declared range, the dodge succeeds and the attack misses you entirely.

**Guaranteed dodge: 2 AP.** No roll required — the dodge automatically succeeds.

Skills like Evade Window increase your declared range. Evade Extender increases how far you travel during the dodge.

### Parry

**Cost: 1 AP.** Only available on weapons with parry access.

Can only be initiated after a basic attack, not mid-combo. Roll a D20 and call any 4 consecutive numbers. If your roll lands in your declared range, the parry succeeds. Each additional AP spent extends the range by 2 numbers.

### Guard

**Cost: 1 AP** (some weapons vary). Only available on weapons with guard access.

Can be activated from any action. Reduces incoming damage by the weapon's guard percentage. Some attacks are designated **Super Attacks** — these cannot be guarded unless you have the Guard Up skill. The Guard passive skill increases your reduction percentage above the base.

**Base guard reduction by weapon:**
- Lance, Gunlance: 70%
- Charge Blade (loaded shield): 80%
- Charge Blade (unloaded): 50%
- Sword and Shield: 50%
- Heavy Bowgun (Shield mod): 50%
- Greatsword: 30%
- Hunting Horn: 30%

---

## Concentration Check

When you take damage while executing a combo, roll a D20. You must roll **above 10** to maintain the combo. If you fail, the combo is lost and all AP spent on it that round is consumed.

You may spend additional AP before rolling to reduce the threshold by 2 per AP spent.

| AP Spent | Threshold |
| -------- | --------- |
| 0 | Above 10 |
| 1 | Above 8 |
| 2 | Above 6 |
| 3 | Above 4 |
| 4 | Above 2 |
| 5 | Above 0 — guaranteed |

Knowing when to spend AP on concentration and when to let a combo go is as important as knowing when to start one.

---

## Damage

See [[Damage]] for full rules and worked examples. The core formula:

**Normal Hit:** Dice Roll + Proficiency Bonus + Ability Modifier + Elemental Value

**Critical Hit:** (Dice Roll ×2) + Proficiency Bonus + Ability Modifier + Elemental Value

**Weak Hit:** (Dice Roll ×0.75, rounded down) + Proficiency Bonus + Ability Modifier + Elemental Value

Only the dice roll is multiplied or reduced. Proficiency Bonus, Ability Modifier, and Elemental Value are never doubled on a crit and never reduced on a weak hit. Ability Modifier is whichever of the six abilities governs your weapon — see [[#Ability Scores]].

**Base Dice by Weapon**

| Weapon | Base Dice |
| ------ | --------- |
| Greatsword | 1d10 |
| Hammer | 1d10 |
| Switch Axe | 1d10 |
| Hunting Horn | 1d8 |
| Lance | 1d8 |
| Gunlance | 1d8 (melee) |
| Longsword | 1d8 |
| Charge Blade | 1d8 |
| Heavy Bowgun | 1d8 |
| Insect Glaive | 1d6 |
| Sword and Shield | 1d6 |
| Bow | 1d6 per arrow |
| Light Bowgun | 1d6 |
| Dual Blades | 1d4 per hit |

Weapon tree upgrades increase these dice as you progress.

**Multi-hit moves** treat each hit as a completely independent damage instance — its own dice roll, its own Affinity check, its own elemental application. A move that hits 8 times rolls 8 times.

**Gunlance shells** are a special case. Shell damage does not use weapon dice, does not add Proficiency Bonus or Ability Modifier, and can never crit. Damage is determined entirely by the shell type loaded. See [[Smithy/Shells]] for shell damage values.

---

## Health and Defense

See [[Action points/Health|Health]] for the full system and worked examples. Key facts:

- **Maximum HP** = (Hit Die Roll + CON Modifier) × Tier Number, plus the Health Boost skill on top. Roll your Hit Die once at character creation — CON weapons d12, STR weapons d10, DEX/INT/CHA weapons d8, WIS weapon d6. See [[#Ability Scores]].
- **Reaching 0 HP faints you, it does not kill you.** You return at the start of your next turn at 50% max HP, or full HP via an ally's revival item. Standard hunts allow 2 faints per hunter before the hunt fails.
- **Armour Defense is a percentage reduction**, not flat. Sum your total Defense across all worn pieces, plus any Defense Boost skill levels — that total is the percentage of incoming damage reduced, capped at 60%.
- **Order of mitigation:** Defense Down (×1.5) → Armour Defense% (armour + Defense Boost, cap 60%) → minimum 1 damage.

---

## Affinity — Crits and Weak Hits

Every weapon has an **Affinity** value. Before rolling damage on any attack, roll a D100.

**Positive Affinity** — Call a range of that many consecutive numbers before rolling. If your D100 lands in that range, the attack is a **Critical Hit** and the dice roll is doubled.

*Example: 25 Affinity means you call any 25-number window. Rolling within it crits.*

**Negative Affinity** — Call a range equal to the absolute value of your Affinity. If your D100 lands in that range, the attack is a **Weak Hit** and the dice roll is multiplied by 0.75, rounded down.

*Example: −20 Affinity means you call a 20-number window. Rolling within it is a weak hit.*

**Zero Affinity** — No D100 roll. Every hit is normal.

Each hit in a multi-hit move rolls the D100 independently. Affinity is modified by weapon tree upgrades, passive skills, and active skills. There is no cap above 100%; negative Affinity has no floor.

---

## Tenderize

The **Clutch Claw** (unlocked at Sapphire Star) lets you latch onto a monster and tenderize a body part. Attacking a Tenderized part gives you **advantage on the damage roll** — roll the dice twice and take the higher result.

Tenderize lasts **3 rounds or 5 hits** on that part, whichever comes first.

If a Tenderized attack is also a Critical Hit, take advantage first (roll twice, take higher), then apply the ×2 crit multiplier to the higher result. The combination is powerful.

---

## Elements

Elemental weapons add a flat elemental bonus to every hit. This bonus is set by the weapon tree and is applied after the dice roll.

Elements are modified by the monster's relationship to that element:

| Modifier | Effect |
| -------- | ------ |
| Weakness | Elemental bonus multiplied (×2 suggested) |
| Neutral | Applied as normal |
| Resistance | Elemental bonus reduced (×0.5 suggested) |
| Immunity | Elemental bonus is 0 |

The five elements are **Fire, Water, Thunder, Ice**, and **Dragon**. Dragon element is effective almost exclusively against Elder Dragons. Always check the monster's weaknesses before selecting your loadout.

Elemental damage is never doubled on a critical hit. Only dice are doubled.

See [[Elements]] for full descriptions and [[Blights]] for the debuffs monsters inflict with elemental attacks.

---

## The 14 Weapon Classes

Each weapon class has its own file with full move descriptions and AP costs. Below is a summary of each weapon's identity and key mechanics.

---

### [[Weapon class/Greatsword|Greatsword]]

**Base dice:** 1d10 | **Affinity:** −20% | **Damage type:** Slashing | **Governs:** STR (d10 Hit Die)

The hardest-hitting weapon in the roster. Has a charge system (Lv1/2/3) that builds over rounds and releases for massively escalating damage — up to 4d10 on a True Charged Slash. Low affinity means weak hits are a real risk. No parry; guard available at 30% reduction. The loop is slow and deliberate. Every decision should point toward the next charged release.

---

### [[Weapon class/Hammer|Hammer]]

**Base dice:** 1d10 | **Affinity:** −15% | **Damage type:** Bludgeoning | **Governs:** STR (d10 Hit Die)

The primary KO weapon. Every hit deals bludgeoning damage and contributes to stun buildup on the monster's head. Has the same charge system as the Greatsword. No guard, no parry. Power Charge (Novice) adds +2 damage per hit and provides Flinch Free while active. The Big Bang Combo (Master) is the highest-commitment finisher. If you want the monster stunned, you play Hammer.

---

### [[Weapon class/Hunting horn|Hunting horn]]

**Base dice:** 1d8 | **Affinity:** 0% | **Damage type:** Bludgeoning | **Governs:** INT (d8 Hit Die)

The support weapon. Every attack adds notes to a queue; completing a melody's sequence locks it, and a Recital triggers all locked melodies simultaneously with 30-foot party range. Songs buff attack, defense, affinity, health, movement, and more. Encore (1 AP immediately after Recital) enhances all triggered songs. Still contributes stun stacks through bludgeoning hits. The Hunting Horn rewards planning — build your melodies around what the party needs. See [[Misc/Melody index]] for all available songs.

---

### [[Weapon class/Lance|Lance]]

**Base dice:** 1d8 | **Affinity:** 0% | **Damage type:** Piercing | **Governs:** CON (d12 Hit Die)

The defensive specialist. 70% guard reduction — the highest base guard in the roster. Guard Stance allows advancing while shielding. Counter Thrust (Novice) converts a successful guard into an immediate 2d8 counter hit. Power Guard (Veteran) pushes reduction to 85%. Instablock (Master) negates all damage on a precise D20 window. Volume of repeated thrusts rather than big individual hits. If you want to be nearly impossible to damage, play Lance.

---

### [[Weapon class/Gunlance|Gunlance]]

**Base dice:** 1d8 (melee) | **Affinity:** −10% (melee only) | **Damage type:** Piercing (melee), Explosive (shells) | **Governs:** CON (d12 Hit Die)

A melee weapon with a built-in artillery system. The shell type (Normal, Long, or Wide) is fixed to the weapon and defines shelling damage and capacity. Shells ignore monster armor and deal fixed explosive damage with no crit. Key moves include Full Burst (all shells simultaneously), Wyrmstake (lodged detonating stake), and Wyvern Fire (catastrophic full-chamber release). Guard available at 70% reduction. The hybrid nature means you always have two sources of damage. See [[Smithy/Shells]] for shell damage values.

---

### [[Weapon class/Longsword|Longsword]]

**Base dice:** 1d8 | **Affinity:** +15% | **Damage type:** Slashing | **Governs:** DEX (d8 Hit Die)

The flow weapon. Spirit Gauge (Novice) builds through hits and Spirit Blade Combos, advancing through White → Yellow → Red tiers that add passive damage bonuses (+1/+2/+4). The gauge never decays on its own. Foresight Slash (Veteran) is a reaction that evades an attack and immediately entries a Spirit Blade counter. Helm Breaker (Sapphire Star) is a 4d8 aerial plunge available only at Red gauge. No guard. High affinity rewards good play. The combo must never stop.

---

### [[Weapon class/Switch axe|Switch axe]]

**Base dice:** 1d10 | **Affinity:** +10% | **Damage type:** Slashing (Axe/Sword) or per phial type | **Governs:** INT (d8 Hit Die)

Two modes: Axe Mode fills phials; Sword Mode spends them for phial bonuses on every hit. Mode switching is free once per turn. Phial type is fixed to the weapon — see [[Misc/Phials]] for full details. Key move is Element Discharge (Novice/Veteran) and the Amped Element Discharge (Master) which requires a full gauge of 5 phials for a devastating burst. The loop: build in Axe, burst in Sword, repeat.

---

### [[Weapon class/Charge blade|Charge blade]]

**Base dice:** 1d8 | **Affinity:** 0% | **Damage type:** Slashing (Sword), Bludgeoning (Axe with Impact Phial) | **Governs:** INT (d8 Hit Die)

The most mechanically complex weapon. Sword Mode builds phials (max 5) and can guard. Axe Mode releases phial discharges on every hit. Phial Charge loads phials into the shield (1 AP), turning its guard to 80% and unlocking phial discharge on all Axe attacks. SAED (Veteran) — the signature finisher — fires all loaded phials simultaneously in a 6d8+ burst requiring 3+ shield phials. Phial type (Impact or Element) is weapon-specific. Guard Point (Veteran) is a precise mid-combo parry. See [[Weapon class/Charge blade]].

---

### [[Weapon class/Insect glaive|Insect glaive]]

**Base dice:** 1d6 | **Affinity:** +20% | **Damage type:** Slashing | **Governs:** WIS (d6 Hit Die)

The aerial weapon. Vault (Novice) launches you airborne at 1 AP. The Kinsect — your bonded insect — collects coloured **extracts** from monster body parts (1 AP per send): Red (attack buff), White (movement buff), Orange (defense buff). Having all three active at once is the **Triple Buff**, which unlocks the powerful Kinsect Slash finisher. Highest base affinity in the melee roster. The Kinsect is described in [[Smithy/Kinsects]] — it has its own damage die and connects automatically when sent (no attack roll required).

---

### [[Weapon class/Sword and shield|Sword and shield]]

**Base dice:** 1d6 | **Affinity:** +10% | **Damage type:** Slashing (sword), Bludgeoning (shield) | **Governs:** CHA (d8 Hit Die)

The most accessible weapon and the only one that can **use consumable items mid-combat without sheathing** (1 AP). Shield guard at 50% reduction. High hit rate makes it the fastest ailment and status buildup weapon in the melee roster. Perfect Rush (Veteran) — a 3-round, 3-hit combo — rewards accurate D20 rolls with escalating hit bonuses. Shield Bash Mastery (Sapphire Star) applies 1 stun stack on every single hit. A party support weapon that never stops contributing.

---

### [[Weapon class/Dual blades|Dual blades]]

**Base dice:** 1d4 per hit | **Affinity:** +25% | **Damage type:** Slashing | **Governs:** DEX (d8 Hit Die)

Highest base affinity in the entire roster. Every move delivers multiple hits and every hit rolls its own D100. The combination of volume, high affinity, and elemental damage per hit makes Dual Blades the premier elemental and ailment weapon.

**Demon Mode** (1 AP to activate, 1 AP per turn upkeep): +2 damage per hit, unlocks Demon Mode-only combos. Expires into **Archdemon Mode** for 2 rounds, which unlocks its own combo set. **Blade Dance** (Veteran) is the signature move — 8 independent hits over 2 rounds, each rolling Affinity separately. Fastest status applicator in the roster.

---

### [[Weapon class/Bow|Bow]]

**Base dice:** 1d6 per arrow | **Affinity:** +15% | **Damage type:** Piercing | **Governs:** DEX (d8 Hit Die)

A charge system (Lv0–Lv3) where spending more AP fires more arrows — up to 4 on a Rapid-type shot at Lv3. Each arrow is a separate damage instance with its own D100. Shot type (Rapid/Spread/Pierce) varies by weapon. **Coatings** enhance arrows with damage, status, or elemental bonuses — switching costs 0 AP. Dragon Piercer (Veteran) is a multi-hit pierce through the entire monster body. Pure ranged — no guard. See [[Shop and items for pickup/Coating for bow]] for all coating options.

---

### [[Weapon class/Light bowgun|Light bowgun]]

**Base dice:** 1d6 | **Affinity:** +15% | **Damage type:** Piercing | **Governs:** DEX (d8 Hit Die)

The mobile bowgun. **Rapid Fire** (Apprentice, 2 AP) fires multiple rounds using only 1 ammo — Normal ammo fires 3 shots from 1 round. **Wyvernblast** (Novice) plants a sticky mine on the monster's body that detonates when that part is hit. The Light Bowgun rewards positioning and constant movement. See [[Shop and items for pickup/Bowgun Ammo]] for all ammo types.

---

### [[Weapon class/Heavy bowgun|Heavy bowgun]]

**Base dice:** 1d8 | **Affinity:** −15% | **Damage type:** Piercing | **Governs:** STR (d10 Hit Die)

Highest single-shot damage in the ranged roster. Cannot fire while moving. No Rapid Fire — every shot is deliberate. Modification System (Novice) lets you choose between Shield mod (enables blocking) or Power Barrel mod (+2 damage on Normal/Spread). Exclusive HBG ammo: **Cluster Ammo** (AoE explosive burst) and **Wyvern Ammo** (4d8 + Proficiency Bonus, 3 shots per hunt). **Wyvernheart** and **Wyvernsnipe** are independent charge weapons within the HBG class. See [[Shop and items for pickup/Bowgun Ammo]].

---

## Skills — Passive and Active

See [[Misc/Passive skills]] and [[Misc/Active skills]] for all skills.

### Passive Skills

Always-on abilities granted by armor and charms. Stack the same skill across multiple pieces to reach higher levels (cap varies by skill). Higher tier armor pieces contribute more levels per piece.

Skills cover every aspect of play: flat damage (Attack Boost, Resentment, Heroics), Affinity (Critical Eye, Agitator, Latent Power), defense (Health Boost, Defense Boost, Divine Blessing), evasion (Evade Window, Evade Extender), guard (Guard, Guard Up), status building (Slugger, Poison Attack, Para Attack), and utility (Wide-Range, Speed Eating, Earplugs).

Key skills to understand early:
- **Attack Boost** (Lv7) — up to +4 flat damage and +5 Affinity per level
- **Critical Eye** (Lv7) — up to +20 Affinity
- **Health Boost** (Lv3) — up to +15 maximum HP
- **Evade Window** (Lv5) — adds up to +6 numbers to your dodge range
- **Stamina Surge** (Lv3) — up to +2 AP regain per round

### Active Skills

Powerful abilities with an AP cost and a cooldown, declared during your turn. You may have **2 active skills equipped at any time**. Equipping or swapping active skills is done outside of combat.

Universal active skills (available to any weapon):
- **Hunter's Focus** — 1 AP, 3-round cooldown: +20 Affinity on next attack
- **Ironwall Stance** — 2 AP, 3-round cooldown: 50% damage reduction until next turn, cannot be moved
- **Feral Rush** — 4 AP, 5-round cooldown: triple dice on crit, take 1d6 self-damage
- **Skyward Launch** — 3 AP, 4-round cooldown: gain aerial position, +1d6 bonus on next attack
- **Wyvern Riding** — 2 AP, 5-round cooldown: latch on, redirect monster 20ft next turn, Stun on arrival

Each weapon also has its own active skill — a signature technique locked to that weapon type. See [[Misc/Active skills]] for the full list.

### Monster Armor Set Bonuses

Wearing 2, 4, or all 5 pieces of armor from a single monster unlocks set bonuses — passive effects tied to that monster's nature. These are always active at no AP cost. The DM defines each set's bonuses when designing armor for a monster; see [[Misc/Active skills]] for templates.

---

## Armor and the Smithy

Armor is crafted at the [[Smithy/Armour|Smithy]] using materials gathered from hunts. Each armor piece carries skill contributions. Higher tier armor contributes more levels per piece toward a single skill.

**Tier gates:** Every monster-specific weapon and armor branch requires hunting that monster first. Rare materials (marked ★ in the Smithy) are required to advance through a branch — common materials can get you to the branch entry, but the rare drop is mandatory to progress.

Weapon trees start at Apprentice and extend to Sapphire Star. Upgrading a weapon through its tree changes its Damage Dice, Element/Status value, Affinity, and Deco Slots. Elder Dragon trees open at Master tier and require that elder dragon to have been hunted.

**Decoration slots** on weapons and armor accept Decoration Gems, which contribute skill levels. They allow fine-tuning a build without committing full armor pieces.

---

## Mantles and Boosters

See [[Smithy/Mantles]] for the full list.

Mantles are wearable tools that activate on equipping and last a set number of rounds before entering cooldown. **Equipping and removing a mantle costs 0 AP.**

Hunters start with **1 mantle slot**, gaining a second at Veteran tier and a third at Sapphire Star. All equipped mantles may be active simultaneously.

**Key mantles:**

| Mantle | Duration | Cooldown | Effect |
| ------ | -------- | -------- | ------ |
| Vitality | Until 20 HP shield depleted / 5 rounds | 8 rounds | 20 HP temporary shield |
| Temporal | 3 rounds / 2 auto-evades | 12 rounds | Auto-evade 2 attacks, no roll required |
| Rocksteady | 4 rounds | 10 rounds | Unstoppable + −3 incoming damage |
| Immunity | 4 rounds | 8 rounds | Remove and block all ailments and blights |
| Ghillie | Until you attack / 5 rounds | 6 rounds | Invisible to all monsters |
| Assassin's Hood | Until first attack / 3 rounds | 8 rounds | First attack deals double damage |
| Evasion | 4 rounds | 8 rounds | +4 dodge range, +20 Affinity on near-perfect evade |
| Challenger | Until struck / 5 rounds | 8 rounds | Monster targets only you |

**Boosters** use a mantle slot but are deployed at your feet (0 AP). They create a cloud of effect within 10 feet that persists for several rounds — Health Booster (+3 HP/round), Cleanser Booster (removes ailments/blights), Affinity Booster (+15 Affinity).

Upgraded versions of most mantles (the + variants) have extended duration, reduced cooldown, or enhanced effects. They require rare materials from the Smithy.

---

## The Slinger

See [[Smithy/Slinger]] for upgrade tiers and full rules.

Every hunter carries a wrist-mounted slinger. **Firing the slinger costs 0 AP** — it is a secondary tool that does not consume your weapon action and never triggers a Concentration Check, even mid-combo.

The slinger holds a **maximum of 5 rounds** of a single ammo type. Loading it costs 0 AP. Effective range is 30 feet by default; firing beyond this halves the effect or damage.

**Flinch Shot:** When used as part of a Clutch Claw action, the entire clip is expended simultaneously, sending the monster crashing into walls.

The slinger can be upgraded at the Smithy to increase capacity (up to 10 rounds) and effective range (up to 50 feet).

**Selected slinger ammo:**

| Ammo | Damage | Special |
| ---- | ------ | ------- |
| Stones | 1d4 | None — universal pickup |
| Torch Pods | 1d4 fire | Applies Fireblight |
| Thunder Pods | 1d4 thunder | Applies Thunderblight; +2 vs Waterblighted targets |
| Ice Crystal | 1d6 ice | −10ft movement on target until next turn |
| Dragon Pods | 1d6 dragon | Applies Dragonblight; +3 vs Elder Dragons |
| Piercing Pods | 1d8 piercing | Ignores 2 points of damage reduction |
| Brightmoss | None | Blinds target — random targeting until next turn |
| Bomb Pods | 2d6 explosive | 5ft splash for 1d4, no crit |

See [[Shop and items for pickup/Slinger ammo]] for the full list.

---

## Items and Consumables

Items are purchased at the shop or gathered in the field. The following are the most important to carry on any hunt.

**Healing:**
- **Potion** — Restores a moderate amount of HP. Most common recovery item.
- **Mega Potion** — Restores more HP than a standard Potion.
- **Max Potion** — Restores HP to maximum.
- **Ancient Potion** — Restores HP to maximum and temporarily increases maximum HP.

**Ailment cures:**
- **Antidote** — Removes Poison immediately. Costs 0 AP, usable at any point on your turn.
- **Nulberry** — Removes any active Blight immediately. Costs 0 AP.
- **Adamant Seed** — Removes Defense Down immediately.

**Utility:**
- **Whetstone** — Maintains weapon sharpness. Available between combats.
- **Traps** — Pitfall Trap and Shock Trap immobilize a monster. See [[Shop and items for pickup/Traps]].
- **Barrel Bombs** — Placed explosives triggered by proximity or attack. Use after Sleep for maximum effect. See [[Shop and items for pickup/Barrel bombs]].

The **Sword and Shield** is the only weapon that can use consumable items without sheathing (costs 1 AP). All other weapons must sheathe first.

The **Recovery Up** passive skill increases HP restored by items. **Speed Eating** reduces AP cost of consumables.

---

## Status Effects — On Monsters

Status effects are applied to monsters through accumulated hit stacks. They are not immediate — each source builds stacks per hit until a threshold is reached, at which point the effect triggers and stacks reset.

You do not know the monster's threshold until experience reveals it.

See [[Misc/Status effects]] for full stack sources and DM thresholds.

| Status | Effect When Triggered | Duration |
| ------ | --------------------- | -------- |
| **Stun** | Monster loses its entire turn | 1 turn |
| **Poison** | 1d6 damage at the start of each monster turn | 3 rounds |
| **Paralysis** | Monster cannot move, attack, or react | 2 rounds |
| **Sleep** | Monster unconscious; first hit wakes it for ×2 damage | Until hit or 3 rounds |
| **Exhaust** | Monster loses 2 AP next turn | 1 turn |
| **Blast** | Instant 3d6 explosive damage; resets and rebuilds | Instant |

**Stack sources per hit:**
- Weapons with innate status: 1 stack per hit
- Status ammo (Bowgun): 2 stacks per shot
- Phial discharges (SA/CB): 2 stacks per hit
- Bow coatings: 2 stacks per shot

Status Attack skills (Slugger, Poison Attack, Para Attack, Sleep Attack, Blast Attack) increase stacks per hit. The Apothecary Mantle adds +2 stacks to any status your weapon carries.

---

## Ailments — On Hunters

Ailments are inflicted on hunters by monster attacks. They are distinct from Blights (which are elemental in origin).

See [[Misc/Ailments]] for full rules.

| Ailment | Effect | Duration | Cure |
| ------- | ------ | -------- | ---- |
| **Poison** | 1d4 damage at the start of your turns | 3 rounds | Antidote |
| **Paralysis** | Cannot act, move, or react | Until your next turn starts | Automatic |
| **Sleep** | Unconscious; any hit wakes you | Until struck or 2 rounds | Being hit / ally wakes you |
| **Stun** | Lose 2 AP at the start of next turn | 1 turn | Automatic |
| **Bleeding** | 1d4 damage if you spend 3+ AP in a turn | 3 rounds | Astera Jerky or rest 1 turn at 0 AP |
| **Defense Down** | +50% to all incoming damage | 2 rounds | Adamant Seed or wait |

Resistance skills (Poison Resistance, Para Resistance, etc.) increase the threshold stacks required to trigger the ailment on you, reduce duration, or at Lv3 grant complete immunity.

---

## Blights

Blights are elemental debuffs inflicted by monster attacks or environmental hazards. Only one blight can be active at a time — a new one replaces the old one immediately.

See [[Misc/Blights]] for full rules.

**Cures for all blights:**
- **Nulberry** — instant, 0 AP, any point on your turn
- **Dive Roll** — dive into nearby water, 0 AP
- **Natural expiry** — all blights last 3 rounds if not removed

| Blight | Effect |
| ------ | ------ |
| **Fireblight** | 1d4 fire damage per turn; escalates to 1d6 if you end a turn without moving. Roll on ground (1 AP) to cure. |
| **Waterblight** | AP regain halved (round down, minimum 1) |
| **Thunderblight** | Stun triggers automatically; Stun AP loss increases to 3. Any damage triggers a Concentration Check or lose 1 AP. |
| **Iceblight** | All AP costs +1 for 3 rounds |
| **Dragonblight** | Weapon elemental damage reduced to 0 |

---

*Full details for every weapon, skill, item, and monster interaction are in the linked reference files. When in doubt, check the source.*

[[Action point system]] | [[Damage]] | [[Action points/Health|Health]] | [[Misc/Ability scores|Ability Scores]] | [[Elements]] | [[Misc/Blights|Blights]] | [[Misc/Ailments|Ailments]] | [[Misc/Status effects|Status effects]] | [[Misc/Passive skills|Passive skills]] | [[Misc/Active skills|Active skills]] | [[Smithy/Mantles|Mantles]] | [[Smithy/Slinger|Slinger]] | [[Smithy/Kinsects|Kinsects]] | [[Misc/Melody index|Melody Index]]