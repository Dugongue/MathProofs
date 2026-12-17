from decks import solve, spectrum
from itertools import combinations, permutations


def example(loads):
    pairs = list(combinations(range(5), 2))
    tails = [pair for pair, n in zip(pairs, loads) for _ in range(n)]
    return dict(vertices=5+len(tails), edges=[list(e) for e in pairs] +
                [[5+i,v] for i,row in enumerate(tails) for v in row])


def test():
    assert solve(example([2,2,1]))["answer"]
    assert solve(example([2,1]))["rule"] == "exchange"
    assert not solve(example([2,0,0,0,0,0,0,1]))["answer"]
    assert spectrum([3,2,1]) == 12
    pairs = list(combinations(range(5),2))
    actions = [[pairs.index(tuple(sorted((p[i],p[j])))) for i,j in pairs]
               for p in permutations(range(5))]
    labels = {}
    for x in range(1024):
        if x not in labels:
            for a in actions:
                labels[sum(1<<a[i] for i in range(10) if x>>i&1)] = x
    decks = {}
    for x in range(1024):
        if x.bit_count() < 4:
            continue
        card = tuple(sorted(labels[x^(1<<i)] for i in range(10) if x>>i&1))
        decks.setdefault(card,set()).add(labels[x])
    for x in range(1024):
        if x.bit_count() >= 4:
            ids = [i for i in range(10) if x>>i&1]
            if solve(dict(vertices=5, edges=[list(pairs[i]) for i in ids]))["answer"]:
                assert len(decks[tuple(sorted(labels[x^(1<<i)] for i in ids))]) == 1
    print("Deck checks passed")


if __name__ == "__main__":
    test()
