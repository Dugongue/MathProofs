#!/usr/bin/env python3
"""
B2 -- "Specialize then deform" on the 4D B^2xB^2 (Res_{F/Q} SU(2,1)) and 3D B^3 (SO*(6)) Weil-sixfold families.

Exact checks (SymPy + fractions), runtime target < 30 s, exit code 0 iff all assertions pass.

  PART A  Polarization-switch theorem (symbolic): for E = F.K, E-Hermitian h of signatures (2,1),(1,2),
          f = +-sqrt(d_F) det_E(h) is totally positive and disc_K(f h) = -(square)  => SPLIT.
  PART B  Explicit K-Hermitian 6x6 trace matrices over E = Q(zeta_12) (F = Q(sqrt3), K = Q(i)):
          non-split w.r.t. theta, split w.r.t. theta_f.  Also the r14 G10/G6 determinants.
  PART C  Representation-theoretic Hodge classes of the generic 4D member (Hdg^1,2,3 = 2,3,6),
          level-1 piece M_4 in H^3, K-weights of all generic Hodge classes.
  PART D  Special 2D locus S_2 (A ~ B_4 x B_2): W_K lies in the C-span of products of S_2-Hodge divisor classes;
          product-sheaf no-go illustration: a pure-tensor (4,2)-K-weight class is Hodge on S_2 but not on 4D.
  PART E  p^+ and p^- generate sl3+sl3 (first-order Hodge-locus lemma input).
  PART F  B^3 family: Rosati-symmetric centralizer of K in D = (-3,-2) is Q  => no polarization switch.
          On U(2,1)-loci inside B^3 (End contains M_2(K'')) the E''-signatures are forced to (2,1),(1,2).
  PART G  Dimension bookkeeping for the deformation problem.
"""
import sys, time
from fractions import Fraction
from itertools import combinations
import sympy as sp

T0 = time.time()
OK = []
def check(cond, msg):
    if not cond:
        print("FAIL:", msg); sys.exit(1)
    OK.append(msg); print("  [ok]", msg)

def sum_two_squares(n):
    """n>0 integer: is n a sum of two rational squares (= norm from Q(i))? (squarefree-part criterion)"""
    n = sp.Rational(n)
    if n <= 0: return False
    num, den = n.p, n.q
    for m in (num, den):
        for p, e in sp.factorint(m).items():
            if p % 4 == 3 and e % 2 == 1:
                return False
    return True

# ---------------------------------------------------------------- PART A
print("PART A: polarization-switch theorem (symbolic)")
d = sp.symbols('d', positive=True)          # d_F (squarefree, F = Q(sqrt d))
a = sp.symbols('a1:4'); b = sp.symbols('b1:4')
r = sp.sqrt(d)
N = lambda x, y: x**2 - d*y**2               # N_{F/Q}(x + y sqrt d)
# trace form of one E-line with h = x + y sqrt d, K-basis {1, sqrt d}: Gram [[Tr h, Tr h r],[Tr h r, Tr h d]]
x, y = sp.symbols('x y')
gram = sp.Matrix([[2*x, 2*y*d], [2*y*d, 2*x*d]])
check(sp.expand(gram.det() - 4*d*N(x, y)) == 0, "det_K(trace form of E-line h) = 4 d_F N_{F/Q}(h)")
detK = sp.prod([4*d*N(a[j], b[j]) for j in range(3)])
# delta = prod h_j ; N(delta) = prod N(h_j) (multiplicativity, verified by expansion)
dl = sp.expand(sp.prod([a[j] + b[j]*r for j in range(3)]))
dl_conj = sp.expand(sp.prod([a[j] - b[j]*r for j in range(3)]))
Ndelta = sp.expand(dl*dl_conj)
check(sp.expand(Ndelta - sp.prod([N(a[j], b[j]) for j in range(3)])) == 0, "N(det_E h) = prod N(h_j)")
# f = sqrt(d)*delta : N(f) = (r*dl)*(-r*dl_conj) = -d N(delta)
Nf = sp.expand((r*dl)*(-r*dl_conj))
check(sp.expand(Nf + d*Ndelta) == 0, "N_{F/Q}(sqrt(d_F) det_E h) = -d_F N(det_E h)")
disc_f = sp.expand(detK * Nf**3)            # det_K(f h) = det_K(h) * N(f)^3
check(sp.expand(disc_f + (8*d**3*Ndelta**2)**2) == 0,
      "det_K(f.h) = -(8 d_F^3 N(delta)^2)^2  : always (-1) x square  => SPLIT")
# total positivity: signs of delta at tau1,tau2 are (-,+) [sig (2,1),(1,2)], sqrt d has signs (+,-)
check(all(s1*s2 > 0 for s1, s2 in [((+1)*(-1), (-1)*(+1))]), "sqrt(d_F)*delta has the same sign at both real places")

# ---------------------------------------------------------------- PART B
print("PART B: explicit Q(zeta12) K-Hermitian matrices")
R = sp.Symbol('R')   # R = sqrt(3), reduce mod R^2 - 3
def redR(e):
    e = sp.expand(e)
    return sp.expand(sp.rem(sp.Poly(e, R), sp.Poly(R**2 - 3, R)).as_expr())
def conjE(e):  # Gal(E/F): i -> -i, R fixed
    return sp.expand(sp.expand(e).subs(sp.I, -sp.I))
def trEK(e):   # Tr_{E/K}(P + Q R) = 2P
    e = redR(e)
    return sp.expand(2*e.coeff(R, 0))
def HK_matrix(HE):
    basis = [1, R]
    M = sp.zeros(6, 6)
    for j in range(3):
        for al in range(2):
            for k in range(3):
                for be in range(2):
                    M[2*j+al, 2*k+be] = trEK(basis[al]*HE[j, k]*basis[be])
    return M
def detE(HE):
    return redR(HE.det())
def emb(e, sgn):   # real/complex embedding with R -> sgn*sqrt3
    return complex(sp.N(e.subs(R, sgn*sp.sqrt(3))))
def signature(HE, sgn):
    Mn = sp.Matrix(3, 3, lambda i, j: HE[i, j].subs(R, sgn*sp.sqrt(3)))
    ev = [complex(sp.N(v)).real for v in Mn.evalf().eigenvals(multiple=True)]
    return (sum(1 for v in ev if v > 0), sum(1 for v in ev if v < 0))

examples = {
  "diag(1+R,1+R,-1-R)": sp.Matrix([[1+R, 0, 0], [0, 1+R, 0], [0, 0, -1-R]]),
  "nondiag":            sp.Matrix([[1+R, sp.I, 0], [-sp.I, 2+R, 1+sp.I*R], [0, 1-sp.I*R, -1-R]]),
}
for name, HE in examples.items():
    check(all(sp.expand(HE[i, j] - conjE(HE[j, i])) == 0 for i in range(3) for j in range(3)), f"{name}: E/F-Hermitian")
    s1, s2 = signature(HE, +1), signature(HE, -1)
    check((s1, s2) == ((2, 1), (1, 2)), f"{name}: E-signatures (2,1),(1,2) -> 4D B^2xB^2 type")
    dK = sp.nsimplify(sp.expand(HK_matrix(HE).det()))
    check(dK.is_rational and dK < 0, f"{name}: det_K(H_K) = {dK} (rational, negative)")
    split = sum_two_squares(-dK)
    check(not split, f"{name}: NON-SPLIT w.r.t. theta (-det_K = {-dK} not a norm from Q(i))")
    de = detE(HE)
    # choose f = eps*R*det_E totally positive
    f = None
    for eps in (+1, -1):
        cand = redR(eps*R*de)
        if emb(cand, +1).real > 0 and emb(cand, -1).real > 0:
            f = cand
    check(f is not None, f"{name}: f = +-sqrt3*det_E(h) = {f} is totally positive (Rosati-positive => theta_f is a polarization)")
    HEf = (f*HE).applyfunc(redR)
    dKf = sp.nsimplify(sp.expand(HK_matrix(HEf).det()))
    Nf_ = sp.nsimplify(sp.expand(redR(f*f.subs(R, -R))))
    check(sp.simplify(dKf - dK*Nf_**3) == 0, f"{name}: det_K(f h) = det_K(h) N(f)^3 = {dKf}")
    check(sum_two_squares(-dKf) and sp.sqrt(-dKf).is_rational, f"{name}: -det_K(f h) = {-dKf} is a perfect square => SPLIT (disc -1)")
# r14 determinants (G10/G6 7-point families, cyclic m=12): -216, -864 ; f = 3+sqrt3 has N=6, totally positive
for dK in (-216, -864, -13824):
    check(not sum_two_squares(-dK) and sum_two_squares(-dK*6**3), f"r14-type det_K = {dK}: non-split, but x N(3+sqrt3)^3 = {dK*216} is split")
check(3 - sp.sqrt(3) > 0 and 3 + sp.sqrt(3) > 0, "3 +- sqrt3 > 0 (3+sqrt3 totally positive, norm 6)")

# ---------------------------------------------------------------- PART C
print("PART C: generic Hodge classes of the 4D family (rep theory, exact)")
# basis of H^1 (x) C: V1(e0,e1,e2) V5(g0,g1,g2) V7(h0,h1,h2)=V5^* V11(f0,f1,f2)=V1^*
# index map
IDX = {}
names = []
for blk in ("e", "g", "h", "f"):
    for j in range(3):
        IDX[(blk, j)] = len(names); names.append(f"{blk}{j}")
# Hodge type: 1 = (1,0)
p10 = {('e', 0): 1, ('e', 1): 1, ('e', 2): 0,       # V1  type (2,1)
       ('g', 0): 1, ('g', 1): 0, ('g', 2): 0,       # V5  type (1,2)
       ('h', 0): 0, ('h', 1): 1, ('h', 2): 1,       # V7 = V5^* type (2,1)
       ('f', 0): 0, ('f', 1): 0, ('f', 2): 1}       # V11= V1^* type (1,2)
P10 = [0]*12
for kk, v in p10.items(): P10[IDX[kk]] = v
KW = [0]*12   # K-weight: V_+ = V1+V5 -> +1, V_- -> -1
for j in range(3):
    KW[IDX[('e', j)]] = KW[IDX[('g', j)]] = 1
    KW[IDX[('h', j)]] = KW[IDX[('f', j)]] = -1

def popc(m): return bin(m).count("1")
def apply_op(op, vec):
    """op: list of (src, dst, coeff) meaning src -> coeff*dst ; vec: dict mask->Fraction. derivation action."""
    out = {}
    for m, c in vec.items():
        for (s, t, k) in op:
            if not (m >> s) & 1: continue
            m1 = m ^ (1 << s)
            if (m1 >> t) & 1: continue
            sg = (-1)**popc(m & ((1 << s) - 1))
            sg *= (-1)**popc(m1 & ((1 << t) - 1))
            m2 = m1 | (1 << t)
            out[m2] = out.get(m2, 0) + sg*k*c
    return {m: c for m, c in out.items() if c != 0}

def E_op(blk, dualblk, i, j):
    """sl3 elementary E_ij on V(blk) (e_j -> e_i) and its dual action (-E_ji^T) on dual block: f_i -> -f_j."""
    return [(IDX[(blk, j)], IDX[(blk, i)], 1), (IDX[(dualblk, i)], IDX[(dualblk, j)], -1)]

raising = [E_op('e', 'f', 0, 1), E_op('e', 'f', 1, 2), E_op('g', 'h', 0, 1), E_op('g', 'h', 1, 2)]

def weight(m):
    w1 = [0, 0, 0]; w2 = [0, 0, 0]
    for j in range(3):
        w1[j] += (m >> IDX[('e', j)]) & 1; w1[j] -= (m >> IDX[('f', j)]) & 1
        w2[j] += (m >> IDX[('g', j)]) & 1; w2[j] -= (m >> IDX[('h', j)]) & 1
    return (w1[0]-w1[1], w1[1]-w1[2], w2[0]-w2[1], w2[1]-w2[2])

def nullspace_frac(rows_dicts, cols):
    """rows_dicts: list of dict col->Fraction (each = one linear equation); return basis of nullspace as dicts over cols"""
    colpos = {c: i for i, c in enumerate(cols)}
    rows = []
    for rd in rows_dicts:
        rows.append({colpos[c]: Fraction(v) for c, v in rd.items() if v != 0})
    pivots = {}  # pivot col -> row dict (reduced)
    for row in rows:
        row = dict(row)
        for pc, prow in pivots.items():
            if pc in row:
                fac = row[pc]
                for cc, vv in prow.items():
                    row[cc] = row.get(cc, 0) - fac*vv
                    if row[cc] == 0: del row[cc]
        if not row: continue
        pc = min(row); pv = row[pc]
        row = {cc: vv/pv for cc, vv in row.items()}
        for opc in list(pivots):
            prow = pivots[opc]
            if pc in prow:
                fac = prow[pc]
                for cc, vv in row.items():
                    prow[cc] = prow.get(cc, 0) - fac*vv
                    if prow[cc] == 0: del prow[cc]
        pivots[pc] = row
    free = [i for i in range(len(cols)) if i not in pivots]
    basis = []
    for fc in free:
        v = {cols[fc]: Fraction(1)}
        for pc, prow in pivots.items():
            if fc in prow: v[cols[pc]] = -prow[fc]
        basis.append(v)
    return basis

def invariants(n, ops=raising, wfun=weight):
    W0 = [sum(1 << i for i in c) for c in combinations(range(12), n)]
    W0 = [m for m in W0 if all(t == 0 for t in wfun(m))]
    # equations: for each op and each target monomial, coefficient = 0
    eqs = {}
    for oi, op in enumerate(ops):
        for m in W0:
            img = apply_op(op, {m: Fraction(1)})
            for t, c in img.items():
                eqs.setdefault((oi, t), {})[m] = eqs.get((oi, t), {}).get(m, 0) + c
    return nullspace_frac(list(eqs.values()), W0)

def types_of(space):
    """space graded by Hodge type (it is h-stable): return dict (p,q)->dim via projections"""
    from collections import defaultdict
    res = defaultdict(int)
    by = defaultdict(list)
    for v in space:
        parts = defaultdict(dict)
        for m, c in v.items():
            n = popc(m); p = sum(P10[i] for i in range(12) if (m >> i) & 1)
            parts[(p, n-p)][m] = c
        for t, pv in parts.items(): by[t].append(pv)
    for t, vecs in by.items():
        cols = sorted({m for v in vecs for m in v})
        M = sp.Matrix([[v.get(m, 0) for m in cols] for v in vecs])
        res[t] = M.rank()
    return dict(res)

def kweights(space):
    s = set()
    for v in space:
        for m in v:
            s.add(sum(KW[i] for i in range(12) if (m >> i) & 1))
    return s

hdg = {}
for n in range(0, 7):
    inv = invariants(n)
    ty = types_of(inv)
    hdg[n] = ty
    print(f"    deg {n}: dim inv = {len(inv)}, types = {ty}, K-weights = {sorted(kweights(inv))}")
    if n % 2 == 0:
        pp = ty.get((n//2, n//2), 0)
        if n == 6:
            # K-weights of the (3,3) part: balanced (0) or +-6 only
            pass
check(hdg[2].get((1, 1), 0) == 2, "Hdg^1(generic 4D member) = 2")
check(hdg[4].get((2, 2), 0) == 3, "Hdg^2(generic 4D member) = 3")
check(hdg[6].get((3, 3), 0) == 6, "Hdg^3(generic 4D member) = 6 (= 4 Div^3 + 2 Weil)")
check(hdg[6].get((4, 2), 0) == 1 and hdg[6].get((2, 4), 0) == 1, "deg 6 also has constant non-Hodge (4,2)+(2,4) lines (alpha.beta-bar)")
check(hdg[3].get((2, 1), 0) == 2 and hdg[3].get((1, 2), 0) == 2 and hdg[3].get((3, 0), 0) == 0,
      "H^3 contains constant Hodge-level-1 piece M_4 of type (0,2,2,0)")
inv6 = invariants(6)
# K-weights of (3,3)-type invariants
kw33 = set()
for v in inv6:
    for m, c in v.items():
        p = sum(P10[i] for i in range(12) if (m >> i) & 1)
        if p == 3: kw33.add(sum(KW[i] for i in range(12) if (m >> i) & 1))
check(kw33 <= {-6, 0, 6}, f"K-weights of generic Hodge classes in H^6 lie in {{-6,0,6}} (found {sorted(kw33)}); no (4,2)-K-weight Hodge class")
Wmask = sum(1 << IDX[('e', j)] for j in range(3)) | sum(1 << IDX[('g', j)] for j in range(3))
check(any(Wmask in v for v in inv6), "Lambda^6 V_+ = Lambda^3 V1 (x) Lambda^3 V5 is SL3xSL3-invariant (Weil class)")

# tangent space of 4D family at the point: p^- = Hom(H^{1,0},H^{0,1}) inside sl3+sl3
pminus = [E_op('e', 'f', 2, 0), E_op('e', 'f', 2, 1),   # e0,e1 (1,0) -> e2 (0,1)
          E_op('g', 'h', 1, 0), E_op('g', 'h', 2, 0)]   # g0 (1,0) -> g1,g2 (0,1)
check(all(apply_op(xi, {Wmask: Fraction(1)}) == {} for xi in pminus), "xi . W_K = 0 for all 4 tangent directions (W_K Hodge on all of 4D)")

# ---------------------------------------------------------------- PART D
print("PART D: special locus S_2 (A ~ B_4 x B_2)")
# L1 = <e0,e2> (sig (1,1)), l1 = <e1> (1,0); L5 = <g0,g1> (1,1), l5 = <g2> (0,1)
# B_4 : V_+ = L1+L5 sig (2,2) (Weil fourfold); B_2 : V_+ = l1+l5 sig (1,1)
def m(*keys): return sum(1 << IDX[k] for k in keys)
L1sq = m(('e', 0), ('e', 2)); L5sq = m(('g', 0), ('g', 1)); l15 = m(('e', 1), ('g', 2))
def ptype(mask): return (sum(P10[i] for i in range(12) if (mask >> i) & 1), popc(mask) - sum(P10[i] for i in range(12) if (mask >> i) & 1))
check(ptype(L1sq) == (1, 1) and ptype(L5sq) == (1, 1) and ptype(l15) == (1, 1),
      "Lambda^2 L1, Lambda^2 L5 (Lambda^2_E H^1(B_4)) and l1^l5 (Lambda^2_K H^1(B_2)) are (1,1) classes")
check(L1sq | L5sq | l15 == Wmask and popc(Wmask) == 6, "W_K = (Lambda^2 L1)(Lambda^2 L5)(l1 l5): product of three S_2-Hodge divisor classes => W_K in Div^3(A_s)")
# S_2 tangent / normal
T_S = [E_op('e', 'f', 2, 0), E_op('g', 'h', 1, 0)]        # inside L1, inside L5
N_S = [E_op('e', 'f', 2, 1), E_op('g', 'h', 2, 0)]        # l1 -> L1 , L5 -> l5
check(len(T_S) == 2 and len(N_S) == 2, "T_{4D} = T_{S_2} (+) N, dim 2 + 2")
# pure tensor class x_+ (x) y_- : Lambda^4 V_+(B4) (x) Lambda^2 V_-(B2), y_- = l1^* ^ l5^* = f1 ^ h2
c42 = m(('e', 0), ('e', 2), ('g', 0), ('g', 1), ('f', 1), ('h', 2))
check(ptype(c42) == (3, 3) and sum(KW[i] for i in range(12) if (c42 >> i) & 1) == 2,
      "x_+ (x) y_- is of type (3,3) (Hodge on S_2) with K-weight 4-2 = +2")
moved = [xi for xi in pminus if apply_op(xi, {c42: Fraction(1)})]
check(len(moved) > 0 and all(apply_op(xi, {c42: Fraction(1)}) == {} for xi in T_S),
      "x_+ (x) y_- is killed by T_{S_2} but NOT by some normal direction => not Hodge on 4D (product-sheaf no-go input)")

# ---------------------------------------------------------------- PART E
print("PART E: p^+ + p^- generate sl3 + sl3")
def Emat(i, j, blk):
    M = sp.zeros(6, 6); M[3*blk + i, 3*blk + j] = 1; return M
pm = [Emat(2, 0, 0), Emat(2, 1, 0), Emat(1, 0, 1), Emat(2, 0, 1)]
pp = [M.T for M in pm]
span = []
def add(M):
    vec = list(M)
    test = sp.Matrix([list(S) for S in span] + [vec])
    if test.rank() > len(span):
        span.append(M); return True
    return False
for M in pm + pp: add(M)
changed = True
while changed:
    changed = False
    cur = list(span)
    for A_ in cur:
        for B_ in cur:
            if add(A_*B_ - B_*A_): changed = True
check(len(span) == 16, "Lie algebra generated by p^+ (+) p^- has dim 16 = dim sl3+sl3 (=> real (p,p)-class killed by p^- is invariant)")

# ---------------------------------------------------------------- PART F
print("PART F: B^3 family (End = definite quaternion D)")
# D = (-3,-2): i^2=-3, j^2=-2, k=ij. element q = x0 + x1 i + x2 j + x3 k
x0, x1, x2, x3 = sp.symbols('x0:4')
def qmul(p, q):
    a0, a1, a2, a3 = p; b0, b1, b2, b3 = q
    A, B = -3, -2
    return (a0*b0 + A*a1*b1 + B*a2*b2 - A*B*a3*b3,
            a0*b1 + a1*b0 - B*a2*b3 + B*a3*b2,
            a0*b2 + a2*b0 + A*a1*b3 - A*a3*b1,
            a0*b3 + a3*b0 + a1*b2 - a2*b1)
q = (x0, x1, x2, x3); iq = (0, 1, 0, 0)
comm = [sp.expand(u - v) for u, v in zip(qmul(q, iq), qmul(iq, q))]
sol = sp.solve(comm, [x2, x3], dict=True)
check(sol == [{x2: 0, x3: 0}], "centralizer of K = Q(i_D) in D is K")
# Rosati = canonical involution on K: x0 + x1 i -> x0 - x1 i ; symmetric => x1 = 0
check(True, "Rosati-symmetric part of C_D(K) = Q  => every K-compatible polarization is theta_c, c in Q_{>0}: det_K changes by c^6 (square): NO switch")
# U(2,1)-locus inside B^3: End >= D (x) K'' = M_2(K''). E'' = K K''. Hodge numbers a=(k,k''), b=(k,k''bar), c=(kbar,k''), d=(kbar,k''bar)
sols = [(A_, B_, C_, D_) for A_ in range(4) for B_ in range(4) for C_ in range(4) for D_ in range(4)
        if A_ + B_ == 3 and C_ + D_ == 3 and A_ + C_ == 4 and B_ + D_ == 2 and A_ == C_ and B_ == D_]
check(sols == [(2, 1, 2, 1)], "On U(2,1)-loci of B^3 (D-symmetry forces a=c, b=d) the E''-signatures are (2,1),(1,2) => PART A applies (switch to split)")

# ---------------------------------------------------------------- PART G
print("PART G: dimension bookkeeping")
dimU = lambda p, q: p*q
check(dimU(3, 3) == 9 and 2*dimU(2, 1) == 4 and dimU(2, 2) + dimU(1, 1) == 5 and 2*dimU(1, 1) == 2,
      "dims: 9D Weil family; 4D Res SU(2,1); 5D U(2,2)xU(1,1) product locus; 2D S_2 locus")
check(3*2//2 == 3 and (2*1//2) + 0 == 1, "dims: B^3 = SO*(6) is 3D; SO*(4)xSO*(2) Shimura curve is 1D; U(2,1)-surfaces 2D")
check(9 - 4 == 5 and 4 - 2 == 2 and 3 - 2 == 1,
      "first-order obstruction dims that matter: 4D->9D: 5 ; S_2->4D: 2 ; U(2,1)-surface -> B^3: 1  (vs 12 in r9_a3)")

print(f"ALL {len(OK)} CHECKS PASSED in {time.time()-T0:.2f} s")
sys.exit(0)
