"""Numerical audit of the rank inequalities in Online.md. Run with Python 3."""
from itertools import product


def grow(t, floor, target, x):
    """No contraction by a forced choice. Gain <=1 at the floor."""
    assert target <= floor + 1
    if x <= 2*t - floor:
        return 0
    return 1 + int(x > (floor if target > floor else t))


def contract(x, ranks, capacities, joints):
    """Bounds on raw contractions by sets of known ranks.

    A rank-(2t+1) set includes one forced entry outside the remaining basis.
    Hence when x equals this rank, it cannot contain X.
    """
    choices = [range(max(0, x-r, int(r % 2 == 1 and x == r)), x+1)
               for r in ranks]
    best = sum(capacities)
    for raw in product(*choices):
        if all(raw[i]+raw[j] >= x+r-ranks[i]-ranks[j] for i,j,r in joints):
            best = min(best, sum(min(v,c) for v,c in zip(raw,capacities)))
    return best


def verify(n,t,forced,ranks,capacities,joints,others,bonus=lambda x:0):
    assert sum(capacities)+2*len(others)+forced == n
    for x in range(1,n-forced+1):
        value = (contract(x,ranks,capacities,joints)
                 + sum(grow(t,a,b,x) for a,b in others) + bonus(x))
        assert value >= x, (n,t,x,value)
    print(n,t+1,'checked',n-forced,'subset sizes')


def two(t, floor, union, start, limit):
    """Two tight gain-one pairs cannot both contain X in this interval."""
    assert start > 2*floor-union and limit <= floor and start > t
    return lambda x: int(start <= x <= limit)


def finish(n, t, before, witness):
    # First pair contracted, second requests gain one.
    others = list(zip(before[1:],range(n-1,t,-1)))
    def bonus(x):
        # At the indicated sizes, a pair that would be tight and span X
        # cannot do so together with the first two pairs.
        return int(x in witness)
    verify(n,t,0,[n-2],[2],[],others,bonus)
    assert before[0] == before[1] == n-2
    for x in witness:
        assert (x,x+1) in others and t < x <= n-2
    for x in range(1,t+2):
        assert sum(x>d for d in range(t+1)) >= x


verify(14,2,6,[5,4,5,4,4],[1,2,1,2,2],
       [(0,1,9),(2,3,8),(1,4,6),(3,4,6)],[])
verify(14,3,3,[7,6,6,6,6],[1,2,2,2,2],
       [(0,1,10),(2,3,11),(2,4,8),(3,4,8)],[(6,6)])
verify(14,4,0,[8]*3,[2]*3,[(0,1,14)],[(8,9)]*3+[(6,6)],two(4,8,11,8,8))
verify(14,5,0,[10]*2,[2]*2,[(0,1,14)],[(10,11),(9,10),(9,10),(9,9),(6,7)])
finish(14,6,[12,12,11,10,10,9,7],{10,11,12})

verify(16,2,7,[5,4,4,4,4],[1,2,2,2,2],[(1,2,8),(3,4,8)],[])
verify(16,3,4,[6]*5,[2]*5,[(0,1,8),(2,3,12),(2,4,9),(3,4,9)],[(6,7)])
verify(16,4,2,[8]*4,[2]*4,[(0,1,15),(2,3,10)],[(8,9),(8,9),(7,7)])
verify(16,5,1,[11,10,10],[1,2,2],[(0,1,16),(1,2,13)],
       [(10,11),(10,11),(9,10),(9,10),(7,7)],two(5,10,14,7,10))
verify(16,6,0,[12,12],[2,2],[(0,1,16)],
       [(12,13),(11,12),(11,12),(10,11),(10,10),(7,8)],two(6,11,14,9,11))
finish(16,7,[14,14,13,12,12,11,10,8],{12,13,14})
