"""Build the plan that removes the flat HP boost from the monsters of every story map (copies 1-133).

Why: the previous owner of this server added a round block of HP to the story monsters (+16.66M at Lv56, +900M
at Lv117, +2 090M at Lv145-162...). The player asked to bring every story map back (2026-12-07).

Input: a TSV dumped in vht-logic (creature, copy, army, army_type, battle_type, level, cur, old) of every creature an
ARMY with a copy_id uses; "old" is the HP in the 2013 data rpcfw/data/btscache/CREATURES.php or "-".
Rules:
- copies 1-59: the 2013 HP wherever the current HP is higher (it matches the values checked by hand: Wapol 5770,
  Hải Miêu 25040...). A lower current HP is left alone.
- copies 60-133 (no 2013 data): a creature with HP >= 100M keeps HP mod 1e6, 1e7 or 1e8, whichever is closest (log)
  to the median of the copy; the median is chained from the copy before, starting at copy 59 (~400k at Lv117).
  Below 100M the HP is the original (bosses ~3.5x the copy median, story fights at a flat 8 499 999 / 9 999 999 /
  99 999 999, which the 2013 data also has).
- army 11326 (copy 113): nine creatures at 2 099 999 999 = 9 999 999 + the 2 090M block of that copy -> 9 999 999.
- 38178/38179/38185/38187/38188: level-1 creatures the previous owner put in place of bosses in copies 24-35, with
  the boosted HP of the boss they replaced; they get the 2013 HP of that boss.
Copies 134-140 (Lv163-165) have no 2013 data and no clear block; they are left alone.

Usage: python plan_story_hp_restore.py hp_dump.tsv hp_plan.tsv   (then apply_creature_hp_plan.php)
"""
import collections
import csv
import math
import statistics
import sys

src, dst = sys.argv[1], sys.argv[2]
info = {}
for r in csv.DictReader(open(src, encoding="utf-8"), delimiter="\t"):
    if not (r["copy"].isdigit() and int(r["copy"]) <= 140):
        continue
    d = info.setdefault(int(r["creature"]), dict(cur=float(r["cur"]), old=None if r["old"] == "-" else float(r["old"]),
                                                 copies=set()))
    d["copies"].add(int(r["copy"]))

plan = {}
for c, d in info.items():
    if d["old"] is not None and d["cur"] > d["old"] and min(d["copies"]) <= 59:
        plan[c] = (d["old"], "2013")

bycopy = collections.defaultdict(list)
for c, d in info.items():
    bycopy[min(d["copies"])].append(c)


def choose(hp, ref):
    cands = [hp % m for m in (1e6, 1e7, 1e8) if hp % m >= 1000]
    return min(cands, key=lambda v: abs(math.log(v / ref))) if cands else None


prev = statistics.median(plan[c][0] if c in plan else info[c]["cur"]
                         for c in bycopy[59] if info[c]["cur"] >= 1e6 or c in plan)
for cp in range(60, 134):
    big = [c for c in sorted(bycopy.get(cp, [])) if info[c]["cur"] >= 1e8]
    if not big:
        continue
    med = statistics.median(v for v in (choose(info[c]["cur"], prev) for c in big) if v)
    for c in big:
        hp = info[c]["cur"]
        v = choose(hp, med)
        if hp % 1e6 == 0 or str(int(hp)).endswith("999999") or v is None or abs(math.log(v / med)) > math.log(4):
            continue  # flat value: handled below or left alone
        plan[c] = (v, "chain")
    prev = med

for c in range(1113261, 1113270):
    assert info[c]["cur"] == 2099999999
    plan[c] = (9999999.0, "flat9999999+2090M")
for c, boss, hp in ((38178, 2023243, 16045), (38179, 2028254, 46840), (38185, 2034254, 80265),
                    (38187, 2034244, 80005), (38188, 2034224, 78625)):
    # hp = HP of that boss in the 2013 CREATURES.php (no army uses the boss any more, so it is not in the dump)
    plan[c] = (float(hp), "tank->%d" % boss)

with open(dst, "w", encoding="utf-8", newline="\n") as f:
    f.write("creature\tcur\tnew\tmethod\tcopy\n")
    for c in sorted(plan):
        f.write("%d\t%.0f\t%.0f\t%s\t%d\n" % (c, info[c]["cur"], plan[c][0], plan[c][1], min(info[c]["copies"])))
print(len(plan), "creature(s):", dict(collections.Counter(v[1].split("->")[0] for v in plan.values())))
