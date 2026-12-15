# Finite certificates for rectangular grids

Run the two Python blocks separately with Python 3.11 or later and assertions enabled. Save the final text block as data.txt in the working directory of the second program.

## Strip tables and optimum counts

The two masks are lists of retained levels or retained vertical edges, encoded in binary. The value 10000 exceeds the number of edges in every strip checked.

~~~python
from itertools import combinations

def run(h, start, period, shift, values):
    pairs = list(combinations(range(h+1),2))
    V = [(sum(1<<k for k,(i,j) in enumerate(pairs)
              if all(x>>t&1 for t in range(i,j))), h-x.bit_count())
         for x in range(1<<h)]
    H = [(sum(1<<k for k,(i,j) in enumerate(pairs)
              if (x>>i)&(x>>j)&1), h+1-x.bit_count())
         for x in range(2<<h)]
    D = {0:0}
    steps = []
    for n in range(start+period+1):
        if n == start:
            initial = D.copy()
        if n == start+period:
            assert D == {s:d+shift for s,d in initial.items()}
            break
        F = {}
        for s,d in D.items():
            for v,c in V:
                if not s&v:
                    F[s|v] = min(F.get(s|v,10000),d+c)
        assert min(F.values()) == values[n]
        if h == 4 and n == 11:
            ends = [(s,1) for s,d in D.items() for v,c in V
                    if not s&v and d+c == 30]
            assert ends == [(0,1)]
        T = {}
        for s,d in F.items():
            for x,c in H:
                T[s&x] = min(T.get(s&x,10000),d+c)
        steps.extend([(D,F,V,True),(F,T,H,False)])
        D = T
    if h == 4:
        def backward(lo, hi, B):
            for A,C,masks,vertical in reversed(steps[2*lo:2*hi]):
                R = {}
                for s,d in A.items():
                    for v,c in masks:
                        if vertical and s&v:
                            continue
                        t = (s|v) if vertical else (s&v)
                        if t in B and d+c == C[t]:
                            R[s] = R.get(s,0)+B[t]
                B = R
            return B
        assert backward(10,21,{513:1}) == {513:72}
        assert backward(10,11,dict(ends)) == {513:1}
        assert backward(0,10,{513:1}) == {0:72}

run(1,1,1,1,[0,1])
run(2,2,2,3,[0,2,3,5])
run(3,5,1,2,[0,3,5,7,9,11])
run(4,10,11,30,[0,4,6,9,11,14,17,20,22,25,28,30,33,36,39,41,44,47,50,52,55])

print("Strip identities and counts checked")
~~~

## Template verification

For each pair of horizontal levels, the scan remembers whether a complete vertical side has appeared since the last break in either horizontal side. A second such side would close a rectangle.

~~~python
from itertools import combinations, product
from pathlib import Path

def expand(row, start, p, k):
    if start < 0:
        return row
    assert 1 <= start and start + p < len(row)
    return row[:start] + row[start:start+p] * k + row[start+p:]

def check(B, periodic):
    h, w = len(B), len(B[0])
    cells = set(product(range(h), range(w)))
    cover, H, V = set(), set(), set()
    holes = 0
    arms = dict(N=(-1,1), E=(1,1), S=(1,-1), W=(-1,-1))
    for i,j in cells:
        c = B[i][j]
        if c == '.':
            continue
        if c == 'o':
            tile = {(i,j)}
            holes += 1
            if i == 0: H.add((0,j))
            elif i == h-1: H.add((h,j))
            elif j == 0: V.add((i,0))
            else:
                assert j == w-1
                V.add((i,w))
        else:
            r,s = arms[c]
            tile = {(i,j), (i+r,j), (i,j+s)}
            H.add((max(i,i+r),j))
            V.add((i,max(j,j+s)))
        assert cover.isdisjoint(tile)
        cover.update(tile)
    assert cover == cells
    e = (h*w-1)%3+1
    if e == 1 and (h%2 or w%2):
        e = 4
    assert holes == e and 3*(len(H)+len(V)) == 2*h*w + e
    if periodic:
        for i in range(1,h):
            for j in range(w-min(w,7)+1):
                assert any((i,k) in H for k in range(j,j+min(w,7)))
        for j in range(1,w):
            for i in range(h-min(h,7)+1):
                assert any((k,j) in V for k in range(i,i+min(h,7)))
    for top,bottom in combinations(range(h+1),2):
        left = False
        for j in range(w+1):
            if j and ((top,j-1) in H or (bottom,j-1) in H):
                left = False
            if all((i,j) not in V for i in range(top,bottom)):
                assert not left
                left = True

def verify(lines):
    required = {(h,w) for h in range(5,18)
                for w in range(h,13 if h==6 else 18)}
    count = 0
    for line in lines:
        x,y,z,*rows = line.split()
        a,b,p = map(int,(x,y,z))
        h,w = len(rows),len(rows[0])
        assert all(len(row)==w for row in rows)
        required.remove((h,w))
        assert p == (4 if h==6 and w>=9 else 6)
        assert (a>=0) == (h>=12)
        assert (b>=0) == (w>=(9 if h==6 else 12))
        for i,row in enumerate(rows):
            for j,c in enumerate(row):
                if c == 'o':
                    assert a<0 or not a<=i<a+p
                    assert b<0 or not b<=j<b+p
        for u in range(1,4 if a>=0 else 2):
            for v in range(1,4 if b>=0 else 2):
                B = [expand(row,b,p,v) for row in expand(rows,a,p,u)]
                check(B, b>=0)
                count += 1
    assert not required
    print(count, "boards checked")

if __name__ == "__main__":
    verify(Path("data.txt").read_text().splitlines())
~~~

## Base boards

Each line gives the row start, column start, period and successive board rows. The [proof](README.md) specifies the expansion and deletion rules.

~~~text
-1 -1 6 .S.So o.... ..W.W N...S o.Wo.
-1 -1 6 E.E.E. .....o .N.N.. N....W o.WN.o
-1 -1 6 oE..S.S ...S... N....W. ..W...W N..WN.o
-1 -1 6 oE..SE.o ..E....S N..E.E.. .S.....o o.N.N.N.
-1 -1 6 E.E..SE.o ...E....S .N..E.E.. N.......o o.WN.N.N.
-1 -1 6 oE..S.SE.o ...S.....S N....W..S. ..W...W... N..WN..W.W
-1 -1 6 .SE.E..SE.o o....E....S E..N..E.E.. ..N.......S oN..WN.N.o.
-1 3 6 o.SE..S.SE.o .S...S.....S o...S..W..S. ..W.....W... N..W.WN..W.W
-1 3 6 o.SE.E..SE..S E.....E....S. .E..N..E.E... ...N........W N.N..WN.N.N.o
-1 4 6 oE..S.SE..SoE. ...S.....S...o N....W..S..W.o ..W...W.....W. N..WN..W.WN..W
-1 4 6 o.SE..S.SE..S.S E....S.....S... .E..S..W..S..W. ...S....W.....W N.o..WN..W.WN.o
-1 5 6 o.S.S.SE..S.SE.o E........S.....S ...W.W..S..W..S. .N....W.....W... N..WN..W.WN..W.W
-1 5 6 o.SE..S.SE..S.SE. E....S.....S....o .E..S..W..S..W..S ...S....W.....W.. N.o..WN..W.WN..Wo
-1 -1 6 E..So. .E...W ..E..S N..E.. .S...o o.N.N.
-1 -1 6 E.E..So ....S.. .N....W N..W..S o...W.. .WN..Wo
-1 -1 6 .SE.oo.S o..E..S. E...E... ..N....W .N...N.. N..WN..W
-1 2 4 .oE..SE.o N..E....S E...E.E.. ..N.....S .N...N... N..WN..Wo
-1 3 4 o.E..SE..S .W.E...E.. E...E....o ..N...N.N. .N...N..E. N..WN..W.o
-1 3 4 .oE..SE.E.o N..E......S E...E..N... ..N...N..W. .N...N....W N..WN..WN.o
-1 4 4 E.o.E..SE..S ...W..S...S. .N...S...S.. N..W...W...W o...W...W..S .WN..WN..Wo.
-1 -1 6 E..SE.o .E....S ..E.E.. N....E. E..N..o ..N...o oN..WN.
-1 -1 6 E..SE..S .E...E.. ..E....S N...N... E..N..W. ..N....W oN..WN.o
-1 -1 6 E..oE..So ..N...S.. .N...S..W N..W....S E...W.W.. ..N....W. oN..WN..W
-1 -1 6 oE..SE..So ..E....S.. N..E.E...W E......S.S ..N.N..... .N....W.W. N..WN.oo.W
-1 -1 6 E.E..SE.E.o ...E......S .N...S.N... N..E..N..W. ..W.E.E...W N.......N.. o.WN.N.N..W
-1 3 6 E..S.SE..S.S ..S.....S... .S..W..S..Wo o..S.W...S.S oE....WE.... ....W.....W. N.N..WN.N..W
-1 3 6 E..S.SE..So.S .E......S..S. o...W..S..S.. .SN..W..E...W o...S.W...S.S ..W....N..... N..W.WN..W.Wo
-1 4 6 E.E.E..SE.E..S ......S.....S. .N.N....SN...o N..S.W.S...W.S oE....S..W..S. ....W.....W... N.N..W.WN..W.W
-1 4 6 E.E.E..SE.E..So ......S.....S.. .N.N....SN....W N..S.W.S...W..S oE....S..W..W.. ....W.....W..W. N.N..W.WN.oN..W
-1 5 6 oo.oE..SE.E..S.S E.N..E......S... ..SE..E..N....W. E....S..N..WE..W .E.E...N.E....So ......W....N.... N.N.N..WN.N..W.W
-1 5 6 oE..SE..S.SE..S.S ...S...S.....S... N....E...W.E...W. ..W.W..S..W..S..W N...S.S.N...S.N.. ..W.......W.....W N..W.W.WN..W.WN.o
-1 -1 6 E..SE..S .E....S. ..E..S.. N...S..W .S.S...S o....W.. ..W...W. N..WN..W
-1 -1 6 E..S.So.S ..S...E.. E...W...o .E..SN.N. ...S..S.S N...E.... ..W....W. N.oN.N..W
-1 -1 6 E.E..S.o.S ....S.N... .N...E..W. N..W...S.W E.E.N....S ....S.WE.. .N......E. N..W.WN..o
-1 -1 6 E..SoE..S.S .E.....S... ..E.N....W. N...S.W.S.W .S.S...S..S o....W...S. ..W...WE... N..WN.o.o.W
-1 3 6 E..S.SE..S.S .E.....E.... ....W.S...W. N.N.E...N..W E.E....WE..S ....SN....S. oN.....N.... oo.W.WN..W.W
-1 3 6 E..SE.E..So.S ..S.....S..S. E..E.N...E... ..S.E..W....W E.....S.W.N.. ...WE....W..W .N.....W..N.. N.oN.N..WN..W
-1 2 6 E.E..SE.o.E..S ....S....W..S. .N...E.N...S.. N..W...S.W...W E.E.N.....W..S ....S.W.N..W.. .N.....N....W. N..W.WN..WN..W
-1 4 6 o.oE..S.SE.E..S .W..E........S. E.N....WE.N.... .E..SN....S.W.W ...S.E.N....S.S N......S.WE.... ..W.N........W. N.oN..W.WN.N..W
-1 5 6 E.o.E..S.SE..S.S ...W.E.....E.... .N..S...W.S...W. N.E...N.E...N..W o....W.S...WE..S .W.N.E...N....S. ..W.....W..N.... N..WN.N..WN..W.W
-1 5 6 E..SE.E..SE.E..So .E.....E......S.. ..E..N..E..N....W N...N.E...N..W..S E..N...E.N.E..W.. ..N..N..E....S.Wo .N..N.....N.....S N..Wo.WN.N..W.Wo.
-1 -1 6 E.oE..S.S ..S..S... E..E...W. .E..E...W ..E...N.o N...SN..S E.E....S. .....W... oN.N..W.W
-1 -1 6 E..SE..S.S .E....S... ..E.E...W. N....E...W E..N...N.o ..N.E.N..S .N....S.S. N..N...... o.Wo.W.W.W
-1 -1 6 o.S.SE..S.S E.....E.... ...W.S...W. .N.E...N..W N.....W.S.S ..W.N..S... N..W..S..W. E...W.....W .oN..W.WN.o
-1 3 6 .SE..S.SE..S o...S.....S. E.E...W.E... ...E...W...W oN...N.E.N.o E..SN....S.S .E....WE.... ....W.....W. N.N..WN.N..W
-1 3 6 E..SE..S.So.S ..S..E....E.. E..E....W...S .E..E.N..N... ..E..E..N..W. N..E...N.E..W E....SN....So ..N.....N.... oN..W.WN..W.W
-1 4 6 E.E..SE.E..S.S ....S.....S... oN...E.N....Wo E..W..E..W.S.S .E..W..E..S... ..E..W..E...W. N..E..N..E...W o....N.....N.. .WN.N..WN.N..W
-1 4 6 E..SE.E..So.S.S ..S.....S..S... E..E.N...E...W. .E..E..W..E...W ..E..E..N...N.. N...S..N..SN..W E.E...N.E....So .....W.....W... oN.N..WN.N..W.W
-1 5 6 .S.S.SE..S.SE..S o.......S.....S. ..W.W..S..W..S.. N..S.W...S.W...W o.S...W.S...WE.o E...W.E...W....S .E...W.E...WN... ...N.....N....W. N.N..WN.N..WN..W
-1 5 6 E.E.E..SE.E.E..So ......S.......S.. .N.N....SN.N....W N..S.W.S...S.W..S o.S...S..W....W.. E...W...S.W.W..W. .E...WE....S.W..W ...N.....W....N.. N.N.oN.N..W.WN..W
-1 -1 6 E.E..SE..o ....S...N. .N....SN.. N..WE....W E..S...W.S ..S..N..S. E...W.E... .E...W...W ...N...N.. N.N..WN..W
-1 -1 6 E.E..SE..So ...E....S.. .N...SE...W N...S..E..S ..W...S.E.. N..WE.....S E..S...WE.. .E...N....S ....W..N... N.N..WN..Wo
-1 3 6 E.E.E..SE..S ......S..E.. .N.N....S..S N....W.S.E.. ..WN.E.....S N.E...E.N... o...N...S.W. .W.N...S...W ..W..W...N.. N.oN..W.Wo.W
-1 3 6 E.E.E..SE.E.o ......S.....S .N.N....SN... N....WE....Wo ..WN...E.N..S N.E..N..E.E.. E...N..S....S ..SN.E...N... .S......W..W. o..WN.N..Wo.W
-1 4 6 E..SE..S.SE..S ..S...S.....S. E....S..W.E... ...W..E..W...W .N..W..E..SN.. N.E..N..E....W o...N..S...WE. .W.N.E...N...o ..W.....W..N.. N..WN.N..WN..W
-1 4 6 E.E.E..SE.E..So ......S....E... .N.N...E.N....W N.E..W..E..SN.. E..E..N..E....W .E...N.E....W.S ..E.N...E.N.E.. N..E..N..E....S o....N.....N... .WN.N..WN.N..Wo
-1 5 6 E.E..SE.E..SE..S ...E.....E...E.. .N...S.N...S...S N...S.N...S.N... ..W..E..W..E..W. N..W...S.W...S.W E..SN....SN....S .E....WE....WE.. ....W.....W...E. N.N..WN.N..WN..o
-1 5 6 E..S.SE.E..S.So.S ..S.......S...E.. E...WE.N....W...S .E..S.E..W..SN... ...S....S.W....W. N....W.S...W.W..W ..WE..S..N..S.W.S N...E...N.E....S. ..W....W.....W... N..WoN..WN.N..W.W
-1 -1 6 E.E.E..SE.o ......S..E. .N.N....S.o N.E..W.S..S E..E..S.E.. .E..E.....S ...S...W.S. N....N..S.. ..W.W..S..W N....W....o o.WN..W.WN.
-1 3 6 E..S.SE..S.S .E.....E.... ....W.S...W. N.N.E...N..W E..S...W.SE. .E...N.E...o ..E.N...E..S N...S.W...S. E.E....WE... .....W.....W oN.N..WN.N.o
-1 3 6 o.SE..S.SE..S E....S.....S. ..S.S..W.E... E....E..W...W ...W..E..SN.. .N..N..E....W N..N.E....W.S E.N...E.N.E.. .E..N..E....S ...N.....N... N.N..WN.N..Wo
-1 4 6 E.E.E..SE.E..S ......S.....S. .N.N...E.N.... N..S.W...S.W.W oE..E.N...E..S ...S..S.W...S. N....S...W.S.. ..WE...N.E...W N....SN....S.S o.N.....N..... oN..W.WN..W.Wo
-1 4 6 o..SE.E..SE.E.o .W......S.....S ..W.SN....SN... N.E....WE....W. E....WE....W..W ..SN...E.N..N.. E....W...S.W..W ...W..W.S...W.S .N..W..S..W..S. N....W.....W... o.WN..W.WN..W.W
-1 5 6 E..SE..S.SE.E..S .E...E........S. ..E.....WE.N...o N...N.N...E..W.S E..N.E..W..E..S. ..N...E..W...S.. .N..W...S.W.S..W N.E..W.S...S...S o...S.S..W...W.. .N........W...W. N..W.W.WN..WN..W
-1 5 6 E.E.E..SE.E.E..So ......S.......S.. .N.N....SN.N....W N.E..W.S...S.W..S o..E.E...W....W.. .N....E...W.W..W. N...N...N.E..W..W ..WN.E.N...E..W.S N.E....S.W...S.S. o...N.....N...... .WoN..W.WN..W.W.W
3 3 6 E..S.SE..S.S ..S.....S... E...W.E...W. .E...W.E...W ...N..S..N.. N.N.E...N..W E..S...W.S.S ..S..N..S... E...W.E...W. .E...W.E...W o..N.....N.. ooN..WN.N..W
3 3 6 E.oE.E..SE..S ..S...E...E.. E...N..E....S .E.N..S..N... ..E..S..N..W. N...S..N..S.W E..S..N..S..S ..S..N..S.E.. E...N..S....S ..SN.E...N... o.......W..W. .W.WN.N..Wo.W
3 4 6 E..SE..S.SE..S ..S...S.....S. E....S..W..S.o ...W..E..W...S .N..W..E..W.S. N.E..W..E..S.. E..E..W..E...W ..S.E..W..E..S E....E..W..E.. ...W...S.W...S .N..N.....N... N.oN..W.WN..Wo
3 4 6 E..SE..S.S.o.So .E....S...N.... ...SE...W...W.W N....E...WN...S ..WE...N.E..W.. N....SN....S.W. E.N....SN.....W .E..W.S...W.N.. ...SE...W..N..W N....E...WN...S ..W....N....W.. N..WN.N..WN..Wo
3 5 6 E.E.oE..S.SE..So ...E..E.....E... .N...S...W.S...W N...S..N..S..N.. ..W...N..S..N..W N..W.N..S..N...S E.E.N..S..N..W.. ...E..S..N..S.W. .N...S..N..S...W N...S..W..S..W.o ..W.....W.....W. N..W.WN..W.WN..W
3 5 6 E.E.oE.E..SE.E..S ....S...E.....E.. .N....N..E..N...S N..W.N..S..N...S. E.E.N..S..N..W... ...E..S..N..S.W.W .N...S..N..S.E..S N...S..N..S...E.. ..W...N..S..N...S N..W.N.E...N...S. .S..W.....W..W... o.N..WN.N..Wo.W.W
3 3 6 E.E..SE.E.oo. ....S.....S.W .N...E.N....S N..W..E..W.S. E...W..E..S.. ..N..W..E...W .N.E..W..E..S N...E..W..E.. ..W..E..W...S N..W..E..W.S. oE..N..E.E... ...N........W N.N..WN.N.N.o
3 4 6 E.E..SE.E..S.S ....S.....S... .N...E.N....Wo N..W..E..WE..S E.E.N..E...E.. ...E..S..N...S .N...S..N...S. N...S..W..W... ..W..E..W..W.W N..W..E..WE..S oE..N..E....S. ...N.....N.... N.N..WN.N..W.W
3 4 6 E.E..SE.E..SE.o ...E.....E....S .N..E..N..E.E.. N.E...N.E.....S E..E.N...E.N... .E..E..W..E..W. ...S..S.W...S.W N....S...W.S..S ..W.S..N..S.E.. N..S..N..S....S oE...N.E...N... ....W.....W..W. N.N..WN.N..Wo.W
3 5 6 E.E..SE.E..Soo.S ....S.....S...S. .N....SN....W..o N..WE....WE..W.S E.E....WE..E..S. ...E.N...E..E... .N...S.N...S...W N...S.N...S..N.. ..W...S.W...W..W N..WE....WE..W.S oE....SN....S.S. ...N.....N...... N.N..W.WN..W.W.W
3 5 6 E..SE..S.SE..S.So ..S..E.....E..... E..E....WE....W.W .E..E.N...E.N...S ..E..E..W..E..W.. N...S..S.W...S.W. E..S..S...W.S...W ..S..S..N..S..N.. E..E...N.E...N..W ..S...W.S...W.S.S E...N.E...N.E.... ...W.....W.....W. oN..WN.N..WN.N..W
4 2 6 E.E..SE.E.E..S ....S.......S. .N....SN.N.... N..WE....S.W.W E..S...W..E..S ..S..N..W..E.. E...W.E..W...S .E...W.E..W.S. ...N..S.E..S.. N.N.E....E...W E.E....W..E..S ....SN..N...S. .N.....N..E... N..W.WN..W.o.W
4 4 6 o.SE..S.SE..S.S E....S.....S... ..S.S..W..S..W. E.....S.W...S.W ...W.S...W.S..S .N..S..N..S.E.. N.E...W.E.....S E..E...W.E.N... ..S..N..S.E..W. E...N.E.....S.W .E.N...E.N....S ...S.W...S.WE.. N.....N.......o o.W.WN..W.WN.N.
4 5 6 E..S.SE..S.SE..o .E.....E......N. ....W.S...W.SN.. N.N.E...N.E....W E..S...W.S...W.S ..S..N..S..N..S. E...N.E...N.E... .E.N...E.N.....W ..E..W..E..W.N.. N...S.W...S.W..W E.E....WE....W.S ....SN....SN.E.. .N.....N.......S N..W.WN..W.WN.o.
4 5 6 E.E.E..SE.E..So.S ......S.....S..S. .N.N....SN...E... N.E..W.S...W....W E..E..S..N..W.N.. .E..E...N.E..W..W ..E..E.N...E..W.S N...S.E..W..E..S. E..S....S.W..E... ..S..W.S...W....W o..E..S..N..W.N.. .W...S..W..S.W..W o.N......W....N.. oN..W.WN..W.WN..W
4 4 6 E.E.E..SE.E..So ......S....E... .N.N...E.N....W N.E..W..E..SN.. E..E..W..E....W .E..E..W....W.S ...S.E..W.N..S. N.....E..W.E... ..W.W..E..W...W N.E..W..E..SN.. E..E..N..E....W .E...N..S...W.S ...SN.E...N..S. N........W.E... o.W.WN.N..W.o.W
4 5 6 E..SE.E..SE..S.S ..S.....S..E.... o...SN....S...W. .WE....WE...N..W E....WE....WE..S ..SN...E.N...E.. E....N...S.N...S ...WN...S.N...S. .N..S.W...S.W... N.E....WE....W.W o..E.N...E.N.E.o .N...S.N...S...S N...S.N...S.N... ..W.....W.....W. N..W.WN..W.WN..W
4 5 6 E.E..SE..S.SE.E.o ....S..E........S .N...E....WE.N... N..W...SN....S.W. E.E.N...E.N.....W ...E..W..E..W.N.. .N...S.N...S.W..W N...S.N...S...W.S ..W..E..W...N..S. N..W...S.W.N.E... E..SN....SN.....W ..S...W.S...W.N.. .S..W..S..W..W..W o....W.....W..N.. o.WN..W.WN..WN..W
5 5 6 E..SE.E..SE.E..S .E.....E.....E.. ...S.N..E..N...S N...N..S..N...S. ..WE..S..N..W... N....S..W..S.W.W E.N...E..W..E..S .E..W..E..W..E.. ...S.N..E..N...S N...N..S..N...S. ..WE..S..N..W... N....S..W..S.W.W E.N....S.W...S.S ..S.WE....WE.... E.......W.....W. .o.WN.N..WN.N..W
5 5 6 E..SE.E..SE.E.E.o .E.....E........S ..E..N..E..N.N... N...N.E...N.E..W. E..N...E.N....S.W ..N..W..E..W.S..S .N.E..W..E..S.E.. N...E..W..E.....S ..W..E..W..E.N... N..W..E..W..E..W. E...W..E..W...S.W ..N..N..E..N....S .N..N..S..N..WE.. N..N.E...N.E....S ..W.....W....N... N..WN.N..WN.N..Wo
5 5 6 E.E.E..SE.E.E..So ......S.......S.. .N.N....SN.N....W N.E..W.S...S.W..S E..E.E...W....W.. .E....E...W.W..W. ...SN...N.E..W..W N.....SN...E..W.S ..W.W...SN..E.E.. N.E..W.S...S....S E..E.E...W...N... .E....E...W.W..W. ..E.N...N.E..W..W N..E.E.N...E..W.S E......S.W...S.S. ..N.N.....N...... oN.oo.W.WN..W.W.W
~~~
