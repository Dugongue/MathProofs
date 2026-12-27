"""Finite checks of collisions, detours and early memory growth."""
from itertools import product
from collections import defaultdict

steps = dict(E=(1,0), W=(-1,0), N=(0,1), S=(0,-1))


def vertices(w):
    x = y = 0
    yield (x,y)
    for a in w:
        u,v = steps[a]
        x,y = x+u,y+v
        yield (x,y)


def lag(w):
    seen = {}
    best = len(w)+1
    for i,x in enumerate(vertices(w)):
        if x in seen:
            best = min(best,i-seen[x])
        seen[x] = i
    return best


def lanes(r):
    words = {}
    for bits in product((0,1),repeat=r):
        lo = ''.join(('EEEE','ENESEE')[i] for i in bits)
        hi = ''.join(('WWSWNW','WWWW')[i] for i in reversed(bits))
        w = 'E'+lo+'EENNWW'+hi+'NN'+'E'*(4*r+4)
        x = [a for a,b in vertices(w)]
        assert min(x[1:])>0 and x[-1]==max(x) and lag(w)>len(w)
        words[bits] = lo,hi
    for i,j in product(words,repeat=2):
        mixed = words[i][0]+'EENNWW'+words[j][1]
        assert len(mixed)<=12*r+6
        assert (lag(mixed)<=len(mixed)) == any(a>b for a,b in zip(i,j))


def memory(R):
    q = 2*(R//2)+2
    a = q//2-1
    loop = 'E'*a+'N'+'W'*a+'S'
    assert lag('E'*R+loop+'E'*R)==q
    states = {''.join(w) for w in product(steps, repeat=R) if lag(w)>R}
    rev = defaultdict(set)
    for w in states:
        for letter in steps:
            v = w[1:]+letter
            if v in states:
                rev[v].add(w)
    reached = {'E'*R}
    frontier = reached.copy()
    for _ in range(R*R+R):
        extra = {v for w in frontier for v in rev[w]} - reached
        reached.update(extra)
        frontier = extra
        if not extra:
            break
    rest = states-reached
    # The subgraph missing a connector must have no directed cycle.
    while rest:
        new = {w for w in rest if rev[w] & rest}
        assert len(new)<len(rest)
        rest = new
    print("Memory",R,"states",len(states),"can reach east",len(reached))


if __name__=="__main__":
    for r in range(1,8):
        lanes(r)
    for R in range(2,9):
        memory(R)
