# A free seven among any thirteen points

Let a union-closed family of at most 656 distinct finite sets have nonempty union. If some thirteen points of its union have the property that every seven of them contain a nonempty member, then some point belongs to at least half the members.

This strengthens the fourteen-point free-seven step in Christopher D. Long, [A computer-assisted lower bound of 601 sets for a counterexample to Frankl's conjecture](https://hexagonmath.org/pdf/2612.01184v9), Lemma 9. We adapt his deletion argument from Lemma 11 to thirteen points, retaining only nested pairs and pricing incidences. This local sufficient condition does not raise the unrestricted 601-set bound. The proof uses an integer certificate and has not been formalized in Lean.

## Small restrictions

Suppose strict failure, write m for the family size and call a set free when it contains no nonempty member. A singleton joins each omitting member to a distinct containing member. Joining a pair injects members avoiding both into members containing both, so their degrees sum to at least m. Hence neither size occurs.

We use the local five- and eight-point conclusions of Long's Lemma 9. Every five points contain a free four and every eight a free five. These steps depend only on strict failure, independently of his later size cutoffs. An absent nonempty set has a point unused by all members inside it by closure. Thus an absent nine-set contains a free six.

Every twelve points contain a free six as well. Otherwise all their sets of sizes nine through twelve occur. These 299 sets contribute 2784 incidences there. There are at most 132 triples inside the twelve. Each five-set contains a free four, so at most six triples can occur inside it (they must use the remaining point). Each triple lies in 36 five-sets, giving at most 6 · 792 / 36. If every member extending outside met the twelve in at least four points, the total would be at least 2784 + 4(m − 300) − 132 > 6m, impossible. So some member extending outside meets the twelve in at most three points. Join it to the sets of sizes nine through eleven containing its intersection. This gives at least 84, 36 and 9 further distinct members respectively. Thus the incidence sum is at least 2784 + 9 · 84 + 10 · 36 + 11 · 9 > 6m, impossible.

## Nested pairs

Suppose thirteen points contain no free seven. Their full set occurs since otherwise an unused point extends a free six. Restrict to members inside these points, adjoining the empty set for counting. The least size of a hitting set of the nonempty members is at least seven. Delete a uniformly chosen point, retain members avoiding it, and discard unused points. Hitting number falls by at most one, as we may add the deleted point to a hitting set of the survivors.

Write p for a path of successive support sizes beginning at 13, n for its last entry and t for seven minus the number of deletions. At hitting number at least d, support size is at least

    d         1  2  3  4   5   6   7
    minimum   3  6  7  9  10  11  13

by taking complements of free subsets. The guaranteed free sizes for ranks 0 through 12 are

    0 1 2 2 3 4 4 4 5 5 5 5 6.

After uniform relabelling let P(p,a,b) be the joint probability of the path and membership of two fixed nested sets of sizes a ≤ b. Empty and full sets occur surely given the path. A pair probability is at most either single probability, which is at most the path probability.

For b < n, with C denoting binomial coefficients, the deletion identity is

    C(n-1,b) P(p,a,b) = sum_j C(j,b) P((p,j),a,b).

On the remaining n - 1 positions, the fraction of placements inside the new support is C(j,b)/C(n-1,b). Sum over feasible support sizes j ≥ b. If j = n - 1 the child support is full exactly when that remainder was present. Single probabilities in this child therefore equal parent joint probabilities with the remainder. The code substitutes this identity also for path masses, iterating when necessary. Both signs of the identity are used, stopping at t = 2.

## Extensions

Fix a present proper member A of size a ≥ 3. Let N_i count i-subsets outside A extending it to a member, with r = n - a. Extensions are precisely the projection away from A by closure. Their nonempty part has hitting number at least l = t - a + f_a, where f_a is the free size above. Indeed supplement an exterior hitting set by the complement in A of a free subset. Use only l > 0. In expectation with path and membership indicators included, N_i contributes C(r,i) P(p,a,a+i).

* For 1 ≤ j ≤ l every s = r - l + j exterior positions contain at least 2^j - 1 nonempty extensions. Their hitting number is at least j by deletion. A minimum hitting set has a witness meeting it only at each individual point, and unions realize all nonempty traces. Average over the s positions.
* In every s-set containing A with d = t - n + s > 0 the largest member has size at least the support minimum for d and contains A. If that minimum exceeds a, count at least one such extension and average over the s-sets.
* Put D = N_1. Closure gives N_j ≥ C(D,j) for j ≥ 2. Use affine lower bounds through successive integers u and u + 1 starting at u = j - 1.
* For b = r - l + 1 ≥ 2 we have

      sum_{i=2}^b C(r-i,b-i) N_i ≥ C(D,b) + C(r-D,b).

  Every b-set of singleton extensions is an extension. Every b-set avoiding singleton extensions contains an extension of size at least two. Again use successive-integer lower lines, valid since the binomial sums have nonnegative discrete second differences.

## Integer check

Save the code below as `free13.py` and run `python free13.py` with Python 3.10 or newer. Every row is a linear form at most zero. The checker adds nonnegative integer multiples of 235 of the 3833 rows to 10^12 times the incidence sum inside the original thirteen points. It replaces root mass by one and bounds every remaining variable between zero and one according to its coefficient sign. It returns the lower bound

    4260887799997534 / 10^12 > 4260.

Yet strict failure gives at most 13 floor((m - 1)/2) ≤ 4251 incidences even counting all members. This contradiction proves the result.



```python
from math import comb as C
from collections import Counter
def ranks(n):
    return (0,*range(3,n+1))
def build(N=13):
    minimum=[0,3,6,7,9,10,11,13]
    free=[0,1,2,2,3,4,4,4,5,5,5,5,6]
    rows=[]
    def add(*terms):
        d=Counter()
        for w,k in terms:d[k]+=w
        rows.append(d)
    def visit(path,t):
        n=path[-1]
        def p(a=0,b=0):
            if a==n:a=0
            if b==n or b==a:b=0
            if not b:a,b=0,a
            if len(path)>1 and n+1==path[-2] and a==0:
                if b==0 and len(path)>2 and path[-3]==n+2:return path[:-2],n,n+1
                return path[:-1],b,n
            return path,a,b
        if t>2:
            for b in ranks(n-1):
                for a in ranks(b):
                    if a==b and b:continue
                    eq=[(-C(n-1,b),p(a,b))]
                    for j in range(max(minimum[t-1],b),n):
                        key=(path+(j,),a,b)
                        if j==n-1 and b==j:key=p(a,j)
                        elif j==n-1 and a==0:key=p(b,j)
                        elif j==b:key=(path+(j,),0,a)
                        eq.append((C(j,b),key))
                    add(*eq)
                    add(*[(-w,k) for w,k in eq])
            for j in range(minimum[t-1],n):visit(path+(j,),t-1)
        for a in range(3,n):
            add((1,p(a)),(-1,p()))
            for b in range(a+1,n):
                add((1,p(a,b)),(-1,p(a)))
                add((1,p(a,b)),(-1,p(b)))
            r=n-a
            l=t-a+free[a]
            if l<=0:continue
            def E(i):return p(a,a+i)
            for j in range(1,l+1):
                s=r-l+j
                add((2**j-1,p(a)),*[(-C(s,i),E(i)) for i in range(1,s+1)])
            for s in range(max(a+1,n-t+1),n):
                h=minimum[t-n+s]
                if h>a:add((1,p(a)),*[(-C(s-a,i),E(i)) for i in range(h-a,s-a+1)])
            for j in range(2,r+1):
                for u in range(j-1,r):
                    z=C(u,j-1)
                    add((C(u,j)-u*z,p(a)),(r*z,E(1)),(-C(r,j),E(j)))
            b=r-l+1
            if b>=2:
                def g(u):return C(u,b)+C(r-u,b)
                for u in range(r):
                    z=g(u+1)-g(u)
                    add((g(u)-u*z,p(a)),(r*z,E(1)),*[(-C(r,i)*C(r-i,b-i),E(i)) for i in range(2,b+1)])
        return p
    p=visit((N,),N-6)
    return rows,{p(a):a*C(N,a) for a in range(3,N+1)},p()



weights={1: 4247887800000000, 2: 1438970000000, 4: 5777777777778, 8: 5012936603175, 14: 9526400000000, 22: 15166666666667, 30: 6600533333333, 32: 32884106666667, 41: 10560853333333, 44: 29250000000000, 58: 43333333333333, 64: 40254933333333, 71: 226576999999998, 74: 71500000000000, 81: 112041643999999, 113: 4176387800000000, 114: 1978583750000, 120: 8745774074074, 126: 45338196352146, 134: 41708333333333, 142: 18151466666667, 144: 120575057777777, 153: 323157819663924, 156: 160875000000000, 187: 3699721133333333, 188: 2826548214286, 194: 35009779541446, 200: 113345490880365, 208: 139027777777778, 215: 122534228395062, 216: 60504888888889, 218: 325947844444445, 227: 1615789098319621, 245: 2090971133333333, 246: 4239822321429, 252: 78772003968254, 258: 308720914936068, 260: 31315557705026, 266: 160657466666663, 273: 551404027777778, 274: 737239533333336, 289: 1930313666666670, 290: 7419689062500, 295: 138052021784980, 296: 183801342592593, 312: 967972271219141, 314: 1102808055555557, 316: 367602685185186, 322: 967972271219141, 374: 842559466666670, 376: 6783715714286, 381: 17395769673721, 382: 210058677248677, 389: 842559466666670, 390: 125262230820106, 410: 260936545105820, 417: 86978848368607, 420: 999415518386244, 427: 2127819199999975, 432: 203859339506165, 439: 270173738811726, 540: 876835615740740, 624: 3719740266666695, 760: 441123222222223, 987: 1279956108487659, 1035: 4091887800000000, 1036: 1918626666667, 1038: 8666666666667, 1042: 8177866666667, 1048: 19052800000000, 1056: 36400000000000, 1064: 15841280000000, 1066: 110582160000000, 1075: 31682560000000, 1078: 117000000000000, 1091: 35789520000001, 1092: 260000000000000, 1097: 260000000000000, 1098: 241529600000000, 1105: 1627883399999995, 1127: 3831887800000000, 1128: 2740895238095, 1130: 12380952380952, 1134: 18272634920635, 1140: 115023319047619, 1148: 121333333333333, 1157: 66578200000000, 1158: 372034866666668, 1167: 1329074933333333, 1185: 2661887800000000, 1186: 4111342857143, 1188: 22285714285714, 1194: 41113428571429, 1198: 345069957142857, 1207: 41066350000000, 1214: 287464449999999, 1229: 2702954150000000, 1230: 7194850000000, 1232: 39000000000000, 1239: 23982833333333, 1253: 143897000000000, 1299: 195000000000000, 1314: 328530799999999, 1318: 44571428571429, 1320: 32890742857143, 1329: 328530799999999, 1348: 668571428571428, 1388: 1170000000000000, 1391: 390000000000000, 1417: 230235200000000, 1478: 2302352000000002, 1564: 4696530799999999, 1722: 1415217700000000, 1723: 340775499999999, 1749: 3233887800000000, 1750: 2638111666667, 1752: 13619047619048, 1756: 3008308212963, 1758: 7704375628307, 1762: 41916160000000, 1769: 904495428571, 1770: 100100000000000, 1777: 3165734000000, 1778: 43563520000000, 1780: 405467920000000, 1787: 8441957333333, 1789: 116169386666666, 1792: 643500000000000, 1799: 18994404000000, 1805: 196842360000006, 1823: 2590387800000000, 1824: 2521360040179, 1826: 24514285714286, 1828: 6891875807143, 1830: 5072764550595, 1833: 4202266733631, 1836: 277700280000000, 1845: 107747640000000, 1851: 14245803000000, 1852: 754233480000000, 1867: 2698135440000000, 1868: 4412380070312, 1870: 42900000000000, 1874: 15380375427083, 1877: 14707933567708, 1879: 15380375427083, 1891: 88247601406250, 1902: 92282252562500, 1937: 214500000000000, 1952: 861981120000000, 1954: 4034176064286, 1956: 49028571428571, 1958: 13783751614286, 1960: 5426972571429, 1963: 6723626773810, 1967: 861981120000000, 1987: 80683521285714, 1997: 735428571428572, 1998: 32561835428571, 2008: 141196162250000, 2026: 1287000000000000, 2029: 429000000000000, 2047: 94130774833333, 2128: 80405217750000, 2179: 75977616000000, 2202: 4465581120000000, 2212: 4254650399999997, 2224: 373887800000000, 2225: 3768730952381, 2231: 4522477142857, 2233: 37687309523810, 2237: 104790400000000, 2244: 2261238571429, 2245: 333666666666667, 2252: 10552446666667, 2253: 145211733333333, 2255: 37704333333341, 2262: 42209786666667, 2264: 580846933333332, 2282: 40221133333333, 2286: 55901560000000, 2289: 14069928888889, 2294: 11431817222222, 2315: 838523400000000, 2317: 68590903333333, 2334: 131905583333333, 2368: 336183466666667, 2369: 47802312380952, 2375: 11557441587302, 2378: 10049949206349, 2381: 336183466666667, 2384: 835446857142857, 2388: 9044954285714, 2400: 120599390476191, 2403: 60299695238095, 2423: 211048933333334, 2426: 5848128000000000, 2451: 63314680000000, 2457: 2333149866666666, 2469: 1462032000000000, 2517: 31657340000000, 2527: 6061112200000000, 2529: 5653096428571, 2534: 135674314285714, 2535: 6783715714286, 2537: 84796446428572, 2541: 314371200000000, 2548: 6783715714286, 2549: 47486010000000, 2551: 1454013990000000, 2556: 47486010000000, 2557: 653452799999999, 2572: 113061928571429, 2573: 1922052785714288, 2583: 6375483400000001, 2585: 33918578571429, 2592: 1886301560000000, 2598: 7076347850000000, 2603: 1769086962500000, 2623: 94972020000000, 2629: 4222296650000000, 2630: 4432027600000006, 2636: 3384827160000012, 2643: 474860100000001, 2675: 189944040000000, 2677: 379888080000000, 2697: 11632111920000000, 2791: 2807098341666662, 2943: 1941502658333345, 3058: 37988808000000, 3423: 492105900000015, 3615: 2656825599999994, 3631: 192071389714285, 3692: 248934400000000, 3785: 1495408199999988}
def verify():
    rows,objective,unit=build()
    scale=10**12
    total=Counter({k:scale*v for k,v in objective.items()})
    for i,w in weights.items():
        if not (type(i)==type(w)==int and 0<=i<len(rows) and w>=0):
            raise ValueError("invalid multiplier")
        for k,z in rows[i].items():
            total[k]+=w*z
    bound=total[unit]+sum(min(v,0) for k,v in total.items() if k!=unit)
    if bound<=4260*scale:
        raise ArithmeticError("insufficient bound")
    print(len(rows),len(weights),bound,scale)
if __name__=="__main__":
    verify()
```
