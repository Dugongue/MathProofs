"""Check the local equality and double-visit tests in dimensions 2 and 3."""
from fractions import Fraction
from itertools import combinations, permutations
from collections import Counter


def rank(rows):
    basis = {}
    for row in rows:
        work = list(map(Fraction, row))
        for j in range(len(row)):
            if not work[j]:
                continue
            if j not in basis:
                basis[j] = [v/work[j] for v in work]
                break
            work = [v-work[j]*w for v,w in zip(work,basis[j])]
    return len(basis)


def walk(d, start, word):
    x = list(start)
    result = [tuple(x)]
    for i in word:
        x[abs(i)-1] += 1 if i>0 else -1
        result.append(tuple(x))
    return result


def check(d):
    dirs = tuple(i for i in range(-d,d+1) if i)
    ports = list(combinations(dirs,2))
    rows = []

    def compare(word1, word2, side):
        def vector(word):
            path = walk(d, [0]*d,word)
            assert len(set(path)) == len(path)
            assert all(abs(x) in (0,side) for x in path[-1])
            for axis in zip(*path):
                assert max(axis)-min(axis)<=side and 0 in (min(axis),max(axis))
            c = Counter(tuple(sorted((-i,j))) for i,j in zip(word,word[1:]))
            return path[-1], [c[p] for p in ports]
        end1,v = vector(word1)
        end2,w = vector(word2)
        assert (word1[0],word1[-1],len(word1),end1)==(word2[0],word2[-1],len(word2),end2)
        rows.append([a-b for a,b in zip(v,w)])

    for i,j in permutations(dirs,2):
        if abs(i)==abs(j):
            continue
        compare([i,i,j,j],[i,j,i,j],2)
        code = dict(E=i,N=j,W=-i,S=-j)
        compare([code[h] for h in "EENWNEEENN"],[code[h] for h in "ENNESEENNN"],4)
        for k in dirs:
            if abs(k) not in [abs(i),abs(j)]:
                compare([i,j,k,i,j,k],[i,k,j,i,j,k],2)

    assert rank(rows)==len(ports)-d-1
    for a,b in ports:
        for e,c in combinations([x for x in dirs if x not in (a,b)],2):
            assert (abs(a)!=abs(c) and abs(b)!=abs(e)) or (abs(a)!=abs(e) and abs(b)!=abs(c))

    tests = 0
    for a,b,e,c in permutations(dirs,4):
        if abs(b)==abs(e) or abs(a)==abs(c):
            continue
        other = [x for x in range(1,d+1) if x not in (abs(a),abs(c))]
        corner = [3]*d
        corner[abs(a)-1] = 3 if a>0 else -3
        corner[abs(c)-1] = -3 if c>0 else 3
        before = [c]*3+[-x for x in other for _ in range(3)]+[-a]*3
        after = [c]*3+[-x for x in other for _ in range(3)]+[-a]*3
        base = walk(d,corner,before+after)
        assert len(set(base))==len(base) and base[-1]==tuple(-x for x in corner)
        full = walk(d,corner,before+[b,e,-b,-e]+after)
        assert len(set(full))==len(full)-1 and full.count((0,)*d)==2
        assert len({frozenset(pair) for pair in zip(full,full[1:])})==len(full)-1
        tests+=1
    print("dimension",d,"constraints",len(rows),"rank",rank(rows),"detours",tests)


if __name__=="__main__":
    check(2)
    check(3)
