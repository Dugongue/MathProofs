"""Finite checks for the disjunctive transfer theorem, using only Python's standard library."""
from itertools import product, combinations_with_replacement
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def lift(m, word):
    return sum(1 << i for i, j in enumerate(word) if (1 << j) & m)


def witness_model():
    # Success masks of input slots that can accompany a failing ternary output.
    left, right = (0,1,2,0,1,2), (1,2,0,2,0,1)
    bad, good = [], []
    for table in range(1,128,2):
        failures = tuple(i for i in range(8) if table & (1 << i))
        pair = all(m.bit_count() < 2 for m in failures)
        veto = any(all(not ((1 << j) & m) for m in failures) for j in range(3))
        (good if pair and veto else bad).append(failures)
    six = {t: sorted({lift(m, w) for m in t for w in (left, right)},
                     key=int.bit_count, reverse=True) for t in bad}
    triples = 0
    for a,b,c in combinations_with_replacement(bad,3):
        assert (any((x | y | z) == 7 for x,y,z in product(a,b,c)) or
                any((x | y | z) == 63 for x,y,z in product(six[a],six[b],six[c])))
        triples += 1
    unions = 0
    for t in good:
        for x,y in [(1,0),(0,1),(1,1)]:
            possible = []
            for i in range(3):
                mask = sum((x if i==j else y) << j for j in range(3))
                possible.append([0,1] if mask in t else [1])
            for a,b,c in product(*possible):
                assert a + 2*b + 4*c not in t
                unions += 1
    maj = (0,1,2,4)
    assert maj in bad and all(x | y != 7 for x,y in product(maj,repeat=2))
    assert all(x | y != 63 for x,y in product(six[maj],repeat=2))
    print(triples, "exceptional triples and", unions, "union-term patterns passed.")


def learn(ctrl, obs, long, short):
    def feasible(active):
        return not any((o & active) == o for o in obs)
    subsets = [s for s in range(1,short+1) if not (s & ~short) and s.bit_count() <= 2]
    last = None
    for stage in range(1, long.bit_count()+3):
        if not ctrl:
            return False, stage
        forced = long
        for solution in ctrl:
            forced &= ~solution
        assert any((x & long) == (long ^ forced) for x in ctrl)
        if not feasible(forced):
            return False, stage
        if last is not None:
            assert forced & last == last
            if forced == last:
                return True, stage
        last = forced
        failures = [s for s in subsets if not feasible(forced | s)]
        minimal = [s for s in failures if not any(t != s and (t & s) == t for t in failures)]
        updated = {a for a in ctrl if all(a & z for z in minimal)}
        if updated == ctrl:
            return True, stage
        ctrl = updated
    raise AssertionError("Excessive stage count")


def learning_model():
    rng = Random(196)
    cases = steps = 0
    for long, short in [(12,3),(56,7)]:
        domain = range(1+long+short)
        candidates = [j for j in domain if (j & short).bit_count() <= 2]
        for _ in range(850):
            ctrl = {x for x in domain if rng.randrange(len(domain)//3)==0}
            # Closure under union on long coordinates and majority on short ones.
            while True:
                new = {((x | y | z) & long) | (((x & y) | (x & z) | (y & z)) & short)
                       for x,y,z in combinations_with_replacement(ctrl,3)}
                if new == ctrl:
                    break
                ctrl = new
            obs = {j for j in candidates if rng.randrange(10)==0}
            expected = any(all(o & x for o in obs) for x in ctrl)
            answer,n = learn(ctrl, obs, long, short)
            assert answer == expected
            cases += 1
            steps = max(steps,n)
    print(cases, "learning instances compared with direct feasibility. Max stages", steps)


if __name__=="__main__":
    witness_model()
    learning_model()
