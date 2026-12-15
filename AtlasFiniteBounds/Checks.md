# Reproducing the checks

Save each fenced block under the filename shown above it. The Python scripts require Python 3.9 or later and the standard library. Run without optimization. The calculations validate the stated finite tests. The analytic arguments, including the probability and operator comparisons, are written proofs.

## qubit3verify.py

Run python -B qubit3verify.py for the six matrix tests in the depolarizing channel argument. The positive pivot counts should be 16, 64, 64, 63, 63, 63.

~~~python
"""Exact certificate for the low-noise endpoint in Depolarizing.md.

Python 3.9+ standard library. The construction uses Mao and Fang,
arXiv:2612.20522v1, equations (36) through (46). New orbit data below.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import isqrt

x = Q(1364538, 10**7)
r = Q(-52870456, 10**9)
s = Q(89521737, 10**9)
N = 1 + 3*x*x
v = (1, x, x, x)
u = (-3*x, 1, 1, 1)

# Upper triangle orbit order h, S, R. Integer multiples of 10^(-9).
data = """
178493939 -246113864 96506423 27944266 55219793 -20314819 -93805353 81347466 -88695642
-34269166 63395413 127597499 42866345 -98727856 -142217976 43537887 86563632 149933976
110056530 -25868278 40420481 70289156 -20687914 32933379 54658965 52291039 50604823
40624817 -27486439 8382339 -40855059 12710691 2276835 7485676 -958524 -294066
-38745826 18685725 -5278399 7519103 -16507844 12111414 -6452297 13304112 -54731775
-26323582 -1856496 43398316 -21573044 -2726811 10330955 5500944 384808711 73714143
32687203 204462703 29975748 67658431 28127534 27457814 120212216 74217679 -37699333
-174869277 -40207363 477963 46963746 -11522028 29373454 63473560 60121539 118756057
77094377 -38336370 -9122131 43931499 38971458 -13371223 -29303994 -157990220 -62343230
24927951 41388077 28988753 4193213 374630073 -31845228 92513449 6597494 2240033
35373057 36857008 39807998 -41774618 -113575713 -57717149 -8129090 15029533 17534971
3411252 8737812 31281541 1368316 -2358359 4620245 4080982 21734030 -24812903
-32109645 -38489244 -61232074 -76056136 -124889 40146001 -38633000 32332059 480123307
60978346 -67618823 -5882948 121098379 90581792 23673088 125454038 25361757 38586692
-35736121 -151714866 -118695770 40573076 21628560 63470817 -743083 43398330 -33553159
92473390 22525938 36089781 98580912 7192433 37473672 -7866232 71191374 -303791
-14096804 -72059767 -94819929 -19092750 -17674576 -20997913 35714698 6989514 12160530
-42170607 4781893 50522075 -4886050 -13272401 41786741 34927528 -47121723 -26634912
-16629643 3946331 21233372 -116407456 -84265845 -17584949 -22927226 461435321 83681810
56145298 221558438 -36705845 -117584018 -67835702 29343270 23019926 71332110 -107102208
148196223 -8372142 -38980046 -40235806 116440257 -63683869 -70305636 -154137964 -153374032
-301911 120940879 -76996501 37875600 60871647 -64266710 365560318 56505639 3523039
-21377336 145911416 -2723589 -16657844 1714641 6587593 114846697 93760913 86326603
1112770 23382552 54152243 35644561 -8021446 -14057358 35149927 81807577 -10160511
48115590 29548837 48453037 415285828 83788326 16982130 130902683 -155519866 -36103411
33752931 -6342977 38842747 4758940 16948686 56188396 39300145 19890866 136337443
59251655 29453578 119291855 19078907 -31309806 28520961 -98718284 -29640307 26927912
25104923 91791599 94827841 -31226432 77478457 -65618958 40827749 -36394960 31152452
-70032612 -11820013 67769845 1974017 -161353676 65101047 -27877209 30253865 326250578
41629603 -65695988 144163473 16530308 -23748062 61536531 -43547877 79622058 -85328640
-98433280 -112501087 -30625705 6403488 255422044 -68009854 6641217 70208383 -129080973
408558877 74340419 6074412 -7050046 55279210 18043237 -2889601 76883741 14427714
-21651093 101965940 147380540 105467132 5578045 -24842786 49050177 2150794 474033576
123472270 -62416571 75995060 -96076870 -24544770 -29124736 -267711 -94422812 3680190
-52715705 -79159901 93093674 18427236 215224413 91521635 -30721156 -38721911 -39377353
53689196 76979051 -32830936 80519338 33208134 94582394 12636367 -28443039 42971394
84506014 332066264 11881412 -8512455 9538762 173582435 9464544 21581516 -8449891
-23189966 54850412 -52875646 -17357583 -13842895 11339567 21382176 -37860138 42391649
-29844471 -41595430 -6518718 1638022 -40305117 22618524 318452073 -42466492 16646131
-43005654 -9184073 40663140 -18632352 25874912 -1222710 -8287151 29217625 4845940
39477712 -1173382 49638502 -7550799 29253608 357331453 -3491210 20420738 -28572186
69421087 14485768 75620330 27688766 1323553 -41013116 62177111 342596197 -11991101
-46521890 -5930712 53071950 413410591 -8051490 -68525187 -47910575 -52954169 -47535522
-32491555 120755786 -93739228 225031059 -54904984 67421574 -40311754 -26050437 168932798
-142018610 9706526 69567992 -41351954 7738549 228613327 -58596288 -53298014 68117703
-27446234 -7674742 546923379 -56766241 -17831112 -144740484 -77223618 -41578149 -26827463
143358391 -24243772 65368255 -209805216 19494753 19990231 103228679 -20496030 46310143
59399424 -34850785 24225374 -24318250 -33405172 144612576 12323372 27426667 -41296930
-8368773 -10787902 95507585 -139072596 -178949660 2906532 31154805 -60289703 432169111
26985542 35260365 95065492 -20627766 -139939751 113706283 17319133 185124285 -122576464
-46234471 -27322063 57390715 15556056 -45148612 73082082 3084072 104988599 18108149
-18715969 31602419 79090945 -61502309 -38506370 -13238549 -117757811 71799062 33056977
-107596820 40199481 36937411 321082456 -59466158 -27732961 28027370 -17046872 56829737
34752551 6945072 -14077318 -39084305 -64860609 -70206038 115287566 1716331 10097334
8570133 -16404648 53371847 -3978350 -12972682 8921607 -104959493 8162980 10461332
-33218110 -48570634 21520557 38163695 -55479388 158208918 -74022635 -24540612 -9366549
-48095659 -33572613 -62719096 -78480 74581448 -6761826 -39494936 15244070 25780835
19852710 -4727310 -14114222 -3414632 -21388158 -78549706 8680062 -50360402 87596148
-6219182 -23256684 351257762 -20322271 -32573813 -361580607 -20243296 5056284 73217357
-20779189 -22841898 -17988201 -21670213 -13754 -53163922 -73217333 103778090 -3964052
-37542188 -71044254 25018206 -23380163 8297311 -185228158 -79237388 -20754701 -19993627
-106604866 407031461 87538 -20669692 -36983653 -71161469 19225428 70336026 51275293
-40922450 177921221 142864343 -4459822 -67672033 125406572 84145802 -28839298 156962128
106144694 -187836605 -73643968 -27863409 29280218 75258068 52919924 348301019 -55045022
98852404 -85709143 121887404 -16477087 -16766251 45852987 26319981 -38350010 -72508698
6861568 -4982101 329066 83933938 -51840774 69806945 38424641 122197301 -52927378
-78346073 -29024466 90992035 -13884945 -25544665 4327613 75192710 1031059 99935516
-66125266 -29265977 60972071 37016125 -65018564 -48034616 45824265 55246707 104930213
-93430774 95058598 -7492737 571462820 -74464293 37234199 -214286489 9386124 43253312
28264636 -112538043 -17607101 67513145 105401747 -1319376 -61760722 24523994 281718322
89610673 -16397656 55836011 133346095 430752075 -35599793 -9784136 313853 -70521709
23569380 -45375873 148456 -91234723 53420555 174550410 198823572 -56947832 -11968047
94313610 -61654183 -11063033 422047075 -107869208 56196452 -56527951 54056854 4911715
-72340679 3536086 75193478 7364975 90208026 -33176429 12016499 -19718204 189583111
-87462542 -68706676 9076609 76267256 -54235395 -87322973 28365626 8718290 -18039473
-162640649 6692920 77134467 -55308815 136260937 547015271 -16406936 22832294 -32952295
-178285505 -20212361 42404726 -22255149 157898962 52061970 -43562924 -37334030 -57912775
74798423 -53221427 -9839996 -49428858 -84908272 5965082 -71926944 -34245861 -71741219
-13500738 374434163 52692442 -27469572 46615081 -24502379 18166602 109117438 72194186
-9549101 -11765707 98572423 3038327 30223100 -44357008 -6684463 46904680 58782927
358697882 8155879 13354725 16597432 50372512 -17433637 62419704 35503597 -23465106
10286456 19295852 377927339 25029000 81565991 43625624 66421748
"""


def require(value):
    if not value:
        raise ArithmeticError("Invalid certificate")


def root_bound(a):
    scale = 10**14
    z = Q(1 + isqrt(int(a*scale**2)), scale)
    require(z*z >= a)
    return z


def chi(a, b):
    return 1 if not a or not b or a == b else -1


def col(i, a):
    k, j = divmod(i, 4)
    if i == 0:
        return v[a]
    J = int(a == j) - Q(1, 3) if a and j else 0
    if not k:
        return r*u[a]/3 + s*root_bound(N)*J
    w = (v[a]*v[j] + r*u[a]*u[j]/3)/N + s*J
    return root_bound(N*v[j ^ k]/v[j])*w


def matrix(n, f):
    return [[f(i, j) for j in range(n)] for i in range(n)]


def matrices():
    values = iter(Q(int(a), 10**9) for a in data.split())
    perms = [(0,)+p for p in permutations([1, 2, 3])]

    def act(i, p):
        return 16*p[i//16] + 4*p[(i//4) % 4] + p[i % 4]

    def fill(n, use, count):
        out = matrix(n, lambda i, j: 0)
        seen = {}
        for i in range(1, n):
            for j in range(i, n):
                if use(i, j):
                    key = min(tuple(sorted((act(i, p), act(j, p)))) for p in perms)
                    if key not in seen:
                        require(key == (i, j))
                        seen[key] = next(values)
                    out[i][j] = out[j][i] = seen[key]
        require(len(seen) == count)
        return out

    h = fill(16, lambda i, j: i//4 != j//4, 17)
    S = fill(64, lambda a, b: True, 364)
    R = fill(64, lambda a, b: a > 3 or b % 4 != 0, 355)
    require(next(values, None) is None)
    ell = [[col(i, a) for a in range(4)] for i in range(16)]
    for i in range(16):
        h[i][i] = N
        if i >= 4:
            z = sum(v[a]*ell[i][a] for a in range(4))
            h[i][0] = h[0][i] = z*N/(1-x*x)
        if i:
            d = [chi(i//4, a)*v[a] for a in range(4)]
            for j in range(1, 4):
                z = h[i][0]*d[j] - N*ell[i][j]
                z -= sum(d[a]*R[4*i+a][j] for a in range(1, 4))
                R[4*i][j] = R[j][4*i] = z
    for M in (S, R):
        for i in [*range(1, 64), 0]:
            M[i][0] = M[0][i] = -sum(M[i][a]*v[a] for a in range(1, 4))

    def G(M, i, j):
        k, l = i//16, j//16
        a, b = i % 4, j % 4
        sign = chi(k, l)*chi(k, a)*chi(l, a)*chi(k, b)*chi(l, b)
        return sign*M[j-b+a][i-a+b]

    b = [chi(i//16, i % 4)*ell[i//4][i % 4] for i in range(64)]
    A = matrix(64, lambda i, j: h[i//4][j//4] if i % 4 == j % 4 else 0)
    Y = matrix(64, lambda i, j: b[i]*b[j]+S[i][j])
    Z = matrix(64, lambda i, j: Y[i][j]+G(R, i, j))
    H = matrix(64, lambda i, j: G(Z, i, j)+G(Y, i, j))
    plus = matrix(64, lambda i, j: A[i][j]+Z[i][j])
    minus = matrix(64, lambda i, j: A[i][j]-Z[i][j])
    return h, H, plus, S, R, minus


def pivots(M, kernel):
    """Interval Schur complements with outward rounding, including input."""
    n = len(M)
    require(all(M[i][j] == M[j][i] for i in range(n) for j in range(n)))
    if kernel:
        require(all(sum(row[a]*v[a] for a in range(4)) == 0 for row in M))
        M = [row[1:] for row in M[1:]]
        n -= 1
    unit = 1 << 256
    lo = matrix(n, lambda i, j: (M[i][j]*unit)//1)
    hi = matrix(n, lambda i, j: -((-M[i][j]*unit)//1))
    for k in range(n):
        a, b = lo[k][k], hi[k][k]
        require(0 < a <= b)
        for i in range(k+1, n):
            c, d = lo[k][i], hi[k][i]
            for j in range(i, n):
                e, f = lo[k][j], hi[k][j]
                products = (c*e, c*f, d*e, d*f)
                lower, upper = min(products), max(products)
                lo[i][j] += (-upper)//(a if upper >= 0 else b)
                hi[i][j] -= lower//(b if lower >= 0 else a)
    return n


if __name__ == "__main__":
    require(-1 < r < 0 < s < 1 and 0 < x < 1)
    require(x > Q(136453, 10**6))
    checks = [pivots(M, i >= 3) for i, M in enumerate(matrices())]
    require(checks == [16, 64, 64, 63, 63, 63])
    print("Positive pivots", checks)
    print("Total Pauli error", 3*x*x/N)
    print("Replacement probability", 4*x*x/N)
~~~

## match3cert.py

Run python -B match3cert.py to exclude positive stationary values and enclose the limiting trajectory. Expect 13,563 boxes and an upper endpoint of 81673560272334003378 at scale 10 to the power 20.

~~~python
"""Integer certificate for the three-pool example in Arrivals.md. Python 3."""
if not __debug__:
    raise RuntimeError("Run without -O")

S = 10**20
A, B = 908947000, 60920465
L = A+B
C = 10**9-L
F = [(2,454473500),(3,129370790),(4,150784500),(9,99027160),(10,20335820)]
G = [(24,106094200)]
P = 10**9-sum(v for j,v in F+G)
D = sum(j*v for j,v in F)
E = sum(j*v for j,v in G)
assert P > 0

def up(x,y):
    return -(-x//y)

def expminus(lo,hi):
    """Enclose S exp(-t) where S t is in [lo,hi]."""
    assert 0 <= lo <= hi <= 10*S
    n = 1 << 28
    a, b = S-up(hi,n), up(S*S*n,S*n+lo)
    for _ in range(28):
        a,b = a*a//S,up(b*b,S)
    return a,b

def poly(H,x,der=0):
    return sum(up((j if der else 1)*v*x**(j-der),S**(j-der-1)) for j,v in H)

def offline():
    # For x <= 1/16 the first fixed point equation has no positive solution.
    assert 2*F[0][1] == A
    assert 2*sum(j*v*16**(24-j) for j,v in F[1:]+G) < A*16**21
    boxes = [(S//16,S,0,S)]
    checked = 0
    while boxes:
        x,X,y,Y = boxes.pop()
        checked += 1
        h,H = (A*x+B*y)//L,up(A*X+B*Y,L)
        f,g = poly(F,x,1)-len(F),poly(G,h,1)-len(G)
        u,v = poly(F,X,1),poly(G,H,1)
        tx = expminus(f//A+max(0,g)//L,up(u,A)+up(v,L))
        ty = expminus(max(0,g)//L,up(v,L))
        x,X,y,Y = max(x,S-tx[1]),min(X,S-tx[0]),max(y,S-ty[1]),min(Y,S-ty[0])
        if x > X or y > Y:
            continue
        if poly(F,X)+poly(G,H)+up((S-x)*u,S)+up((S-h)*v,S) <= A*x+B*y:
            continue
        if X-x >= Y-y:
            m = (X+x)//2
            assert x < m < X
            boxes.extend([(x,m,y,Y),(m,X,y,Y)])
        else:
            m = (Y+y)//2
            assert y < m < Y
            boxes.extend([(x,X,y,m),(x,X,m,Y)])
        assert checked < 1000000
    print("offline boxes",checked,flush=True)

def online(N):
    assert N*L >= E and N*A*L >= D*L+E*A
    assert 2*S*D < S*A*N
    # Use a one-step lower factor for the exponentials.
    r = S-up(S*D,A*N)
    q = S-up(S*E,L*N)
    assert 0 < r < S and 0 < q < S
    d = e = ee = S
    w = y = z = 0
    for _ in range(N):
        d = d*r//S
        e = e*q//S
        M = B*S+A*d
        U = C*S+M*e//S
        W = up(P*S*S,U)
        w += up(W,N)
        base = S-up(M*(S-y),S*L)
        assert 0 <= base <= S
        term = G[0][1]*(S-base**24//S**23)
        y += up(W*ee+up(term*S*S,M),S*N)
        ee = up(ee*L*N,L*N+E)
        x = max(0,(10**9*z-B*y-C*w)//A)
        h = max(0,(10**9*z-C*w)//L)
        z += up(10**9*S-poly(F,x)-poly(G,h)+len(F+G),10**9*N)
    print("upper endpoints, scale",S,"N",N,"w y z",w,y,z,flush=True)
    assert max(w,y) < 8*S//10 and z < 816736*S//1000000

if __name__ == "__main__":
    offline()
    online(400000)
~~~

## CountCut.lean

This lemma checks just the addition of the high-count error terms in Section 3 of the Coulomb proof given the kernel and tail bounds. Checked with Lean 4.33.0 and Mathlib.

~~~lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

theorem countCut (g gNew loss tail near direct diag eJ : ℝ) (account : g - gNew = loss - tail) (kernel : loss ≤ near + direct + tail / 2 + diag) (a : near ≤ eJ / 16) (b : direct ≤ eJ / 8) (c : diag ≤ tail / 2) : g - gNew ≤ 3 * eJ / 16 := by
  linarith
~~~
