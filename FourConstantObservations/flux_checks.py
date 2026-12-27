"""Finite geometry and winding checks for the two-loop obstruction."""
from itertools import product

steps = ((1,0),(0,1),(-1,0),(0,-1))


def turn(w):
    return sum((b-a+2)%4-2 for a,b in zip(w,w[1:]))


def reverse(w):
    return [(i+2)%4 for i in reversed(w)]


def vertices(start,w):
    x,y=start
    yield start
    for i in w:
        dx,dy=steps[i]
        x+=dx
        y+=dy
        yield x,y


def loops():
    for L in range(5,11):
        for shape,diff in (([1,0,3,2],5),([1,0,3,2,1],6)):
            w=[i for i in shape for _ in range(2*L if diff==6 and i==3 else L)]
            p=list(vertices((0,0),w))
            assert len(set(p))==len(w) and p[-1]==p[0]
            assert turn([0]+reverse(w))-turn([0]+w)==diff
            assert all(sum((x+dx,y+dy) in p for dx,dy in steps)==2 for x,y in p)
    j=0
    sign=1
    for step in [5]*6+[-6]*5:
        j+=step
        sign=-sign
    assert (j,sign)==(0,-1)


def crossings(W,H):
    count=0
    for a in range(H+1):
        for n in range(W,8):
            for w in product(range(4),repeat=n):
                p=list(vertices((0,a),w))
                if len(set(p))<len(p) or p[-1][0]!=W:
                    continue
                if not all(0<=x<=W and 0<=y<=H for x,y in p):
                    continue
                b=p[-1][1]
                R=H+n+10
                v=(W+1,b)
                outer=[1]*(R-b)+[2]*(W+5)+[3]*(R-a)+[0]*4
                cycle=outer+list(w)+[0]
                stem=[0]*3+[3]*4+[2]*9
                c=list(vertices(v,cycle))
                assert c[-1]==v and len(set(c))==len(cycle)
                assert turn(stem+cycle)==turn([0]+list(w)+[0])
                assert (stem+reverse(cycle))[-n-2:]==[3]*(n+2)
                if b==H:
                    # Only the prescribed contacts from the exterior into the box.
                    contacts={(x,y,x+dx,y+dy) for x,y in c[:len(outer)]
                              for dx,dy in steps if (x+dx,y+dy) in p}
                    assert contacts=={(-1,a,0,a),(W+1,b,W,b)}
                count+=1
    return count


if __name__=="__main__":
    loops()
    print("Crossing closures checked:",sum(crossings(W,H) for W,H in product(range(1,4), repeat=2)))
