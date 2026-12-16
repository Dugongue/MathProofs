# Implementation and tests

Use [the Engine modules](../EngineArithmetic/Source.md). Import circle_game for registration. Run test_circle_game.py for the [examples](README.md).

Supply kind circle_game, cosine and target as rational strings or integers, mode fixed or adaptive, budget as a nonnegative integer, and seeds as a positive integer or null. A number specifies equally likely seeds. Null asks whether any finite lottery meets the rational target. The field equal_seed_value uses seeds_used, equal to the target denominator in the null case. The fields supremum and attained refer to unrestricted finite lotteries. The centers function returns the exact centers in turns for a selected zero-based seed.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['circle_game.py', 'test_circle_game.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## circle_game.py

~~~python
"""Exact worst-case success for random fixed or adaptive circle measurements."""
import sys
from fractions import Fraction as F
from math import gcd
import engine


def need(x):
    if not x:
        raise ValueError("invalid circle game")


def turns(c,n):
    """Return floor(n*acos(c)/pi) and whether the product is integral."""
    if c==1 or n==0:
        return 0,True
    if c==-1:
        return n,True
    a,b = c.numerator,c.denominator
    d = b*b-a*a
    def half(x,y):
        return int(y<0 or (y==0 and x<0))
    def mul(left,right):
        i,x,y = left
        j,u,v = right
        s,t = x*u-d*y*v,x*v+y*u
        g = gcd(s,t)
        s,t = s//g,t//g
        h,k = half(s,t),half(x,y)
        wrap = h<k or (h==k and s*y-t*x>0)
        return i+j+int(wrap),s,t
    out = (0,1,0)
    base = (0,a*a-d,2*a)
    while n:
        if n&1:
            out = mul(out,base)
        n >>= 1
        if n:
            base = mul(base,base)
    i,x,y = out
    return i,x>0 and y==0


def least(c,n,k):
    if k==0:
        return 1
    if c==1:
        return None
    def enough(s):
        return turns(c,n*s)[0]>=k
    lo,hi = 0,1
    while not enough(hi):
        lo,hi = hi,2*hi
    while hi-lo>1:
        m = (hi+lo)//2
        if enough(m):
            hi = m
        else:
            lo = m
    return hi


def prices(L):
    if L is None:
        return dict(adaptive=None,fixed=None)
    return dict(adaptive=(L-1).bit_length(),fixed=0 if L==1 else (L+1)//2)


def recognizes(p):
    try:
        need(set(p)=={"kind","cosine","target","seeds","budget","mode"}
             and p["kind"]=="circle_game" and p["mode"] in ("fixed","adaptive"))
        need(all(type(p[k]) in (int,str) for k in ("cosine","target")))
        need(-1<=F(p["cosine"])<=1 and 0<=F(p["target"])<=1)
        need(p["seeds"] is None or type(p["seeds"]) is int and p["seeds"]>0)
        need(type(p["budget"]) is int and p["budget"]>=0)
        return True
    except (KeyError,TypeError,ValueError,ArithmeticError):
        return False


def bounds(p):
    return dict(law="circular interval coverage",seeds=p["seeds"])


def solve(p):
    need(recognizes(p))
    c,t,b = F(p["cosine"]),F(p["target"]),p["budget"]
    n = p["seeds"] or t.denominator
    k = -(-(t*n).numerator//(t*n).denominator)
    required = least(c,n,k)
    cost = prices(required)
    sat = least(c,1,1)
    out = {}
    for mode in ("adaptive","fixed"):
        if c==1:
            sup,finite,hit = "0","0",True
        elif b>=prices(sat)[mode]:
            sup,finite,hit = "1","1",True
        else:
            L = 2**b if mode=="adaptive" else max(1,2*b)
            rational = {F(-1,2):F(2,3),F(0):F(1,2),F(1,2):F(1,3)}
            hit = c in rational
            sup = str(L*rational[c]) if hit else str(L)+"*acos("+str(c)+")/pi"
            finite = str(F(turns(c,n*L)[0],n))
        out[mode] = dict(supremum=sup,attained=hit,equal_seed_value=finite)
    price = cost[p["mode"]]
    return dict(answer=price is not None and b>=price,prices=cost,seeds_used=n,
                required_sectors=required,values=out)


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError,RecursionError):
        return False


def centers(mode,b,n,i):
    """Centers in turns at seed i. Each sector is centered at its reply."""
    L = 2**b if mode=="adaptive" else max(1,2*b)
    return [F(i+j*n,n*L) for j in range(L)]


engine.MODULES["circle_game"] = sys.modules[__name__]
~~~

## test_circle_game.py

~~~python
from fractions import Fraction as F
from math import acos,pi,floor
import engine
import circle_game as c


def run():
    for v,angle in ((-1,1),(F(-1,2),F(2,3)),(0,F(1,2)),(F(1,2),F(1,3)),(1,0)):
        for i in range(240):
            a = F(angle*i)
            assert c.turns(F(v),i)==(int(a),a.denominator==1)
    print("1200 rational boundary checks")
    for a in range(-16,17):
        if not a:
            continue
        for i in range(1,100):
            assert c.turns(F(a,17),i)==(floor(i*acos(a/17)/pi),False)
    print("3168 numerical comparisons")
    p = dict(kind="circle_game",cosine="3/5",target="1/2",mode="adaptive",
             seeds=None,budget=1)
    z = c.solve(p)
    assert z["answer"] and z["values"]["adaptive"]["attained"] is False
    assert z["prices"]==dict(adaptive=1,fixed=1)
    assert engine.verify(p,engine.solve(p))
    assert not c.verify(p,dict(z,answer=False))
    assert not c.solve(dict(p,seeds=1))["answer"]
    p.update(cosine="99/100",target=1)
    assert c.solve(p)["prices"]==dict(adaptive=5,fixed=12)
    print("prices and verification passed")
    checks = 0
    for b in range(4):
        for n in range(1,6):
            for mode in ("adaptive","fixed"):
                rows = [c.centers(mode,b,n,i) for i in range(n)]
                for v in (F(0),F(1,2),F(-1,2),F(1)):
                    radius = {0:F(1,4),F(1,2):F(1,6),F(-1,2):F(1,3),1:F(0)}[v]
                    events = sorted({(x+h)%1 for row in rows for x in row
                                     for h in (radius,-radius)})
                    def success(y):
                        return sum(any((x-y+radius)%1<=2*radius for x in row) for row in rows)
                    pts = events+[(x+y)/2 for x,y in zip(events,events[1:]+[events[0]+1])]
                    value = F(min(map(success,pts)),n)
                    z = c.solve(dict(p,cosine=str(v),budget=b,seeds=n,mode=mode))
                    assert str(value)==z["values"][mode]["equal_seed_value"]
                    checks += 1
    print(checks,"exact arrangement checks")


if __name__=="__main__":
    run()
~~~
