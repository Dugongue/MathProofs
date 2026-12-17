from itertools import combinations, combinations_with_replacement
from collections import Counter
import covers


def direct(edges):
    n = len(edges)*2//3
    masks = [m for m in combinations(range(len(edges)),n//2)
             if len({v for i in m for v in edges[i]}) == n]
    from math import factorial, prod
    return sum(720//prod(factorial(v) for v in Counter(ms).values())
               for ms in combinations_with_replacement(masks,6)
               if all(sum(i in m for m in ms)==2 for i in range(len(edges))))


def test():
    rings = [[i,(i+1)%5] for i in range(5)] + [[5+i,5+(i+2)%5] for i in range(5)]
    petersen = rings + [[i,5+i] for i in range(5)]
    bridge = [[0,1],[0,1],[1,2],[2,0],[2,3],[3,4],[3,5],[4,5],[4,5]]
    for edges in [[[0,1]]*3, [list(e) for e in combinations(range(4),2)], bridge, petersen]:
        c = covers.cubic({"edges":edges})
        assert c["count"] == direct(edges)
        print(len(edges), c["count"])
    assert c["count"] == 720


if __name__ == "__main__":
    test()
