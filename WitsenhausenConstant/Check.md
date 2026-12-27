# Exact interval checker

Save the code block as check.py and run it with Python 3.11 or later with assertions enabled. It requires only the standard library. It prints the two mediants as numerator and denominator, then each degree cap, threshold, enumeration radii and a witness. The final row covers the bilinear relation with pi. The input interval is explained in the [proof](README.md).

```python
from fractions import Fraction as Q
from itertools import product
from math import factorial

if not __debug__:
    raise RuntimeError("Enable assertions")
L = Q("0.166922310095540647682618176")
U = Q("0.166922310095540647682618268095951")
assert U-L == Q(92095951,10**33)
assert round(L,24) == round(U,24) == Q("0.166922310095540647682618")
assert round(L,25) != round(U,25)

def atan(n):
    s = sum(Q((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(32))
    return s, s+Q(1,65*n**65)

a,b = atan(5)
c,d = atan(239)
lo,hi = 16*a-4*d,16*b-4*c
t = Q(1,6)
assert t+1/(1250*lo) < Q(109,653) < Q(653,3912) < L
assert t+1/(1250*hi) > Q("0.1669091")
assert t+1/sum(Q(25,3)**i/factorial(i) for i in range(32)) < Q("0.1669091")
assert Q("0.1669223100955") < L
assert Q(1969,10**11) < L-Q(653,3912)

def gap(l,h,u,v,a,b,c,d):
    assert b>0 and d>0 and b*c-a*d == 1
    assert Q(a,b) < l <= h < Q(a+c,b+d) < u <= v < Q(c,d)
    print(a+c,b+d)

gap(L,L,U,U,565336309005,3386822939854,90369365719,541385784005)
gap((L-t)*lo,(L-t)*hi,(U-t)*lo,(U-t)*hi,
    156500971,194864411286,1673102939,2083234481843)

def inverse(B):
    n = len(B)
    M = [list(map(Q,row))+[Q(i==j) for j in range(n)]
         for i,row in enumerate(B)]
    for i in range(n):
        j = next(j for j in range(i,n) if M[j][i])
        M[i],M[j] = M[j],M[i]
        M[i] = [x/M[i][i] for x in M[i]]
        for j in range(n):
            if i != j:
                M[j] = [x-M[j][i]*y for x,y in zip(M[j],M[i])]
    C = [row[n:] for row in M]
    assert all(x.denominator == 1 for row in C for x in row)
    for i,row in enumerate(B):
        for j,col in enumerate(zip(*C)):
            assert sum(x*y for x,y in zip(row,col)) == (i==j)
    return C

def check(B,H):
    n = len(B)
    assert all(len(row)==n for row in B)
    C = inverse(B)
    r = [int(H*sum(max(abs(c[i]-c[0]*x**i) for x in (L,U))
                   for i in range(1,n))) for c in zip(*C)]
    found = []
    for z in product(*(range(-k,k+1) for k in r)):
        if z <= (0,)*n:
            continue
        p = [sum(i*j for i,j in zip(z,col)) for col in zip(*B)]
        height = max(map(abs,p))
        if height > H:
            continue
        # Enclose the polynomial on the entire interval by Horner evaluation.
        low = high = 0
        for a in reversed(p):
            low,high = a+min(low*L,low*U),a+max(high*L,high*U)
        if low <= 0 <= high:
            assert height == H
            def value(x):
                return sum(a*x**i for i,a in enumerate(p))
            if value(L)*value(U) < 0:
                found.append(p)
    assert found
    print(n-1,H,r,found[0])

check([[7888545, -42462571, -28733191], [41034124, -228833933, -101806317], [1170369, 45577373, -315049752]], 228833933)
check([[116678, -587180, -531849, -826843], [121616, -963826, 1373180, 216529], [-79998, 382943, 826602, -1495472], [-257835, 1505797, 312813, -479909]], 826843)
check([[594, -346, -21482, 10521, 17230], [-11440, 71816, -19514, 8535, -56249], [-10289, 51830, 51522, 34963, 50550], [997, -15201, 71516, -92680, -27329], [1260, 12919, -105131, -113861, 54570]], 67780)
check([[-879, 5916, -3120, -4389, -11, -8936], [1084, -4531, -12491, 2899, 8926, -389], [1165, -7083, 862, -1521, 2054, -9474], [-170, 2951, -11845, 3002, -8065, -1935], [1625, -8735, -5101, -3979, -7492, -3716], [-160, 320, 1600, 13051, 2924, -7453]], 11106)
check([[356, -2013, -598, -832, 319, 2499, -1164], [-130, 339, 2428, 1445, -1495, 1371, 1117], [439, -2453, -1233, 1268, -1250, -719, -843], [257, -1412, -699, -579, 1279, -1312, 1875], [165, -602, -2215, -333, -1677, 899, -2861], [79, -845, 2558, -1723, -1075, -2567, -2011], [56, -518, 1671, -3129, -2260, 1362, 1734]], 1996)

B = [[899820,298747,-394949,555073],
     [-407807,-1333653,436485,-1412723],
     [1981430,1031070,-496275,-1133567],
     [-2046298,1913023,547302,14439]]
H = 1412723
bounds = [(L,U),(lo,hi),(L*lo,U*hi)]
r = [int(H*sum(max(abs(c[i]-c[0]*v) for v in pair)
               for i,pair in enumerate(bounds,1))) for c in zip(*inverse(B))]
found = []
for z in product(*(range(-k,k+1) for k in r)):
    if z <= (0,)*4:
        continue
    p = [sum(i*j for i,j in zip(z,col)) for col in zip(*B)]
    a,b,c,d = p
    def ends(x):
        return [a+b*x+(c+d*x)*v for v in (lo,hi)]
    left,right = ends(L),ends(U)
    if min(left+right) <= 0 <= max(left+right):
        assert max(map(abs,p)) >= H
        if max(map(abs,p)) == H and (max(left)<0<min(right) or max(right)<0<min(left)):
            found.append(p)
assert found
print("pi",H,r,found[0])
```
