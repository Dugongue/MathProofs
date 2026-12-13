# Two shorter annihilators by quotienting the permutation tori

Use $G,S,T,r,\rho,P,y$ from the [permutation-torus construction](../AbelianClassesKilledByStackLocalization/). In its notation the following two relations hold over the torsor base with $z=\rho(r)$, and over $\mathbf C$ with $z=y$ or $xy$.
$$
 \mathbb L(\mathbb L^{30}-1)(\mathbb L^{24}-1)z=0,
 \qquad
 77760\,\mathbb L(\mathbb L-1)^2z=0.
$$
In particular the second annihilator over the rationals is cubic. These identities leave open whether $\mathbb Lxy=0$.

## Projective blocks

Fix a subgroup $H$ of order 2 or 3 in $G$. For a finite $G$-set $D$ let $E=H\backslash D$. The fixed subtorus of $\mathbf G_m^D$ under $H$ consists of scalars constant on each block of $D\to E$. The quotient by this subtorus is the full-support open in the product of projective spaces with one space of homogeneous coordinates per block. An equivariant isomorphism of the original tori identifies these intrinsic subtori, hence identifies the quotients for $S,T$. This step needs no cancellation of classes in the ring of varieties.

For any surjection of finite $G$-sets $D\to E$, the twisted full-support open has class given by a polynomial with Burnside coefficients whose $K$-mark is
$$
 \frac{\prod_{O\in K\backslash D}(t^{|O|}-1)}
 {\prod_{B\in K\backslash E}(t^{|B|}-1)}.
$$
Here is a verification over a field. For the ambient product, the bundles of homogeneous coordinates descend over each finite étale component of the block set. Choose a basis there. Partition each projective space into its usual affine cells using that basis. Descending the product stratification indexes the strata by orbits of choices of cell dimensions on the blocks, with each stratum a vector bundle over the corresponding finite étale scheme. The $K$-mark thus equals
$$
 \prod_{B\in K\backslash E}
 (1+t^{|B|}+\cdots+t^{(d_B-1)|B|}),
$$
where $d_B$ is the size of each block in $B$. Now stratify instead by coordinate support in the original permutation coordinates. Each subset must meet every block. Subtract the smaller full-support opens by induction from their stabilizers. On marks this sums over $K$-stable support subsets. The claimed ratios obey this recursion, because summing the numerators over nonempty unions of coordinate orbits above $B$ gives $t^{d_B|B|}-1$. This proves the formula, including integrality of its Burnside coefficients. The basis choice for the first stratification need not preserve the coordinate supports of the second.

Since $H\backslash r=0$, the denominator marks agree for $S,T$, and the numerator marks agree at every proper $K$. Primitivity of $r$ then gives $P_p(\mathbb L)\rho(r)=0$ for $p=|H|$, where $P_p$ is $P$ divided by the common top denominator. Explicitly put $q(a,b)=\prod_{i\in a,j\in b}(t^{ij}-1)$ for lists with multiplicity. Then
$$
 P_2=P/q((2,1,1),(9,1,1,1,3,3,3,3)),\qquad
 P_3=P/q((4,1,1,2,2,2),(3,1,1,1)).
$$
Indeed passage to orbits by one line replaces each of the two lists in its Sylow factor by the same list $(p,1,\ldots,1)$ with $p$ ones.

## Integral polynomial certificate

The relative Kapranov logarithmic derivatives satisfy $\Psi_2(\rho(r))=-2\rho(r)$ and $\Psi_3(\rho(r))=-3\rho(r)$. The proper marks vanish by restriction. At the top mark count points in orbits whose lengths divide the index. The two counts in the virtual set are $6-9\cdot2=-12$ and $6-8\cdot3=-18$. Hence both $P_i(t)$, both $-2P_i(t^2)$ and both $-3P_i(t^3)$ give annihilators. Apply these operations before forgetting the torsor base.

The exact certificate below verifies the ideal membership in $\mathbf Z[t]$. Divide the six polynomials by $B=t(t-1)^2$ and call the results $A,Z,W,Y,J,K$, in that order. Two extended Euclidean identities show that the ideal contains $7776\cdot1200394759864320$. The script checks the identities over the integers after clearing denominators. For each prime power in that integer, reduce modulo the monic degree-44 polynomial $A$ and span the multiples of the other five generators by $1,t,\ldots,t^{43}$. Modular row reduction uses normalized pivots dividing all entries of their column and retains their annihilator multiples. The target vectors reduce to zero. By the Chinese remainder theorem the ideal contains $77760$ and $(1+\cdots+t^{29})(1+\cdots+t^{23})$. Restoring $B$ proves the two relations. Generic spreading and additive pushforward give the asserted absolute identities.

**Verification.** The polynomial check uses exact arithmetic in Python with SymPy and assertions enabled. It verifies the ideal memberships. The geometric argument is a written proof without formal verification.

```python
"""Exact polynomial checks for the projective torus identities. Python 3 and SymPy."""
from itertools import product
from math import prod
import sympy as sp

t = sp.Symbol("t")
X = sp.Poly(t, t, domain=sp.ZZ)
def q(a, b):
    return prod(X**(i*j)-1 for i in a for j in b)

p2, m2 = [4,1,1], [2,2,2]
p3, m3 = [9,1,1,1], [3,3,3,3]
P = (q(p2,m3)*q(m2,p3)-q(p2,p3)*q(m2,m3)).exquo_ground(6)
P2 = P.exquo(q([2,1,1],p3+m3))
P3 = P.exquo(q(p2+m2,[3,1,1,1]))
B = X*(X-1)**2
A, Z = (h.exquo(B) for h in (P2,P3))
W, Y = (-2*h.compose(X**2).exquo(B) for h in (P2,P3))
J, K = (-3*h.compose(X**3).exquo(B) for h in (P2,P3))
def bezout(a,b,d):
    f,g,h=sp.gcdex(a.set_domain(sp.QQ),b.set_domain(sp.QQ))
    f,g,h=[(e*d).set_domain(sp.ZZ) for e in [f,g,h]]
    assert a*f+b*g==h
    return h.exquo_ground(d)
first,second=7776,1200394759864320
D=bezout(A,Z,first)
assert bezout(D,W,second)==1
factors=[(2,20),(3,8),(5,1),(23,1),(101,1),(199,1),(587,1)]
assert prod(p**e for p,e in factors)==first*second
d=A.degree()
assert d==44 and A.LC()==1
def coefficients(F):
    return [int(F.nth(j)) for j in range(d)]
generators=[]
for R in (Z,W,Y,J,K):
    R=R.rem(A)
    for i in range(d):
        generators.append(coefficients(R))
        R=(R*X).rem(A)

def echelon(modulus,p):
    rows=[[x%modulus for x in row] for row in generators]
    basis=[]
    # Keep one normalized row with smallest p-valuation in each column.
    for k in range(d):
        i=min(range(len(rows)),key=lambda i:sp.igcd(rows[i][k],modulus))
        pivot=rows[i]
        a=int(sp.igcd(pivot[k],modulus))
        if a==modulus:
            basis.append((modulus,[0]*d))
            continue
        scale=pow(pivot[k]//a,-1,modulus)
        pivot=[x*scale%modulus for x in pivot]
        assert pivot[k]==a and all(x==0 for x in pivot[:k])
        basis.append((a,pivot))
        # Retain the pivot annihilator multiple for later columns.
        for i,r in enumerate(rows):
            u=r[k]//a
            if u:
                rows[i]=[(x-u*y)%modulus for x,y in zip(r,pivot)]
        rows.append([x*(modulus//a)%modulus for x in pivot])
    return basis
bases=[(p**e,echelon(p**e,p)) for p,e in factors]
def holds(R):
    c=coefficients(R.rem(A))
    for modulus,basis in bases:
        v=c[:]
        for i,(a,row) in enumerate(basis):
            if v[i]%a:return False
            w=v[i]//a
            v=[(x-w*y)%modulus for x,y in zip(v,row)]
        assert not any(v)
    return True
assert holds(X*0+77760)
print('integer bound verified',flush=True)
def geometric(n):
    return (X**n-1).exquo(X-1).rem(A)
assert holds(geometric(30)*geometric(24))
print("stack-unit bound verified")
```
