# Toral rank over a short cohomology range and a sharp asymptotic from canonical curves

Write $\beta(X)$ for the sum of the rational Betti numbers. The [toral rank conjecture](https://www.math.ku.dk/english/calendar/events/rank-conjectures/TRC_script.pdf) asks for $\beta(X)\ge 2^r$ when an $r$-torus acts almost freely on a nonempty finite CW complex $X$. We prove the inequality in a range governed by the Betti numbers of the homotopy quotient. We also determine the sharp leading constant in that range when the number of independent Chern classes grows. The unrestricted conjecture remains open here.

## 1. Results

Take $X$ connected and write $Y=ET^r\times_{T^r}X$. For a disconnected finite complex the connected torus preserves each component and one can apply the results separately. Use the principal bundle
$$
T^r\longrightarrow ET^r\times X\longrightarrow Y .
$$
Let $q$ be the rank over $\mathbb Q$ of its Chern classes, $h_i=\dim H^i(Y;\mathbb Q)$ and
$$
e=h_1+\sum_{i\ge6} h_i .
$$
These numbers are finite for an almost-free action, by the standard Borel finiteness theorem, for instance Theorem 2.5 of [Zoller's notes](https://www.math.ku.dk/english/calendar/events/rank-conjectures/TRC_script.pdf). For a principal torus bundle one can just use the ordinary base as $Y$.

**Theorem 1.** If $e=0$ then $\beta(X)\ge 2^r$. More generally, writing $\|\,\|_1$ for the sum of absolute coefficients,
$$
\frac{\beta(X)}{2^{r-q}}\ \ge\
\left\|(1+x)^q\left(1-h_2x+(h_4-h_3)x^2+h_5x^3\right)\right\|_1
-2^q e .
\tag{1}
$$
In particular, for any fixed $\epsilon>0$ the conjecture holds for all sufficiently large $q$ whenever
$$
e\le \left(2\sqrt{2/\pi}-\epsilon\right)\sqrt q ,
$$
without a restriction on the highest occupied degree.

**Theorem 2.** For $0\le q\le r$ let $m(r,q)$ be the minimum of $\beta(X)$ with those parameters and $e=0$. Uniformly in $r\ge q$ as $q\to\infty$,
$$
m(r,q)=\left(2\sqrt{2/\pi}\sqrt q+O(1)\right)2^r .
\tag{2}
$$
The upper estimate is attained in order and leading constant by free actions over simply connected finite complexes of dimension four.

The proof of (1) permits a nonzero third differential, as illustrated in Section 4. Earlier approaches include [Amann and Zoller's results](https://arxiv.org/abs/1910.04746) under module formality and formal core hypotheses. Our estimate is expressed entirely in the quotient Betti numbers and the Chern rank. The [characteristic-two theorem on differential modules](https://arxiv.org/abs/2607.22844) concerns a different coefficient field. In particular large mod-two Betti numbers alone do not imply large rational Betti numbers.

## 2. Surviving weighted dimensions

First remove the $r-q$ redundant circle directions. The kernel on $H^1(T^r;\mathbb Z)$ of transgression into $H^2(Y;\mathbb Q)$ is saturated of rank $r-q$. Choose an integral basis adapted to it. Let $P\to Y$ be the bundle projecting to the first $q$ independent directions. Then
$$
\beta(X)=2^{r-q}\beta(P).
$$
Indeed the remaining degree-one fiber generators have zero transgression in the original bundle, hence lift to degree-one classes on its total space by the five-term sequence. Their products restrict to an exterior basis on the fiber of the map from the original bundle to $P$. Apply Leray–Hirsch.

The cohomological Serre sequence of $P$ has second page
$$
E_2^{i,j}=H^i(Y;\mathbb Q)\otimes\bigwedge^j\mathbb Q^q,
\qquad d_s:(i,j)\longrightarrow(i+s,j-s+1).
$$
The local system is trivial by translations. The second differential is the derivation given by the Chern classes. On column zero it is injective for $j>0$. Indeed project the degree-two factor back to the independent Chern coordinates and wedge back to get multiplication by $j$. Thus column zero has no further differentials.

Keep columns $0,2,3,4,5$ and assign each unit of dimension the following signed monomial.

| Base degree $i$ | $0$ | $2$ | $3$ | $4$ | $5$ |
|---|---|---|---|---|---|
| Weight at fiber degree $j$ | $x^j$ | $-x^{j+1}$ | $-x^{j+2}$ | $x^{j+2}$ | $x^{j+3}$ |

Every possible differential between kept columns removes opposite monomials. For $d_2$ the column pairs are $(0,2),(2,4),(3,5)$. For $d_3$ only $(2,5)$ remains. A differential across the boundary of the kept set changes the polynomial by at most its rank in coefficient norm. Across all pages the sum of these ranks is at most the initial excluded dimension $2^q e$, since passing to homology subtracts the incoming and outgoing ranks at each position. The initial polynomial is the one in (1), while the final norm is at most $\beta(P)$. This proves (1).

## 3. A central binomial bound

Write $a=h_2\ge q$, $d=h_5$, $b=h_4-h_3$, and denote the polynomial in (1) by $F$. Put $M_j=\binom qj$, zero outside $0\le j\le q$, and $M=M_{\lfloor q/2\rfloor}$. Write
$$
1-ax+bx^2+dx^3
=(1-x)(1-(a-1)x-dx^2)+s x^2 ,
\qquad s=1-a+b+d.
$$
Test the coefficients of $F$ against $-1$ through index $k$ and $+1$ thereafter. Taking the full sum minus twice the initial sum gives
$$
\|F\|_1\ge
2\left((a-1)M_{k-1}+dM_{k-2}-M_k\right)
+s\left(2^q-2\sum_{j\le k-2}M_j\right).
\tag{3}
$$

For $q=2m+1$ take $k=m+2$. For $q=2m$ average the tests $k=m+1,m+2$. Symmetry cancels $s$ exactly. Respectively the resulting bounds are
$$
2((a+d-1)M-M_{m+2}),\qquad
(a+d-1)(M+M_{m+1})-M_{m+1}-M_{m+2}.
\tag{4}
$$
They are at least $(2q-O(1))M$ as $q$ grows. By Stirling's formula $M/2^q=\sqrt{2/(\pi q)}(1+O(1/q))$. This proves the sparse-tail assertion and the lower estimate in (2).

For completeness these bounds suffice already at $q=3$, giving at least ten there. The central coefficient for $q=2m\ge2$ satisfies $M/2^q\ge1/(2\sqrt m)$ by induction, since the ratio on incrementing $m$ is $(2m+1)/(2m+2)\ge\sqrt{m/(m+1)}$. For odd $q$ use the next even case, which has the same normalized central coefficient. For even $q\ge4$ the bound (4) is at least $(q-2)(5/3)M\ge2^q$, using $M_{m+1}/M=m/(m+1)$. For odd $q\ge5$ use $2(q-2)M\ge2^q$.

At $q=2$ the coefficients of degrees zero, two and four alone contribute
$$
1+|1-2a+b|+|b+2d|\ge 2a+2d\ge4.
$$
At $q=1$ use $F(-1)=0$ and the constant coefficient one. At $q=0$ use that constant coefficient. This completes Theorem 1.

## 4. Nonzero third differentials

Over $(S^2)^3$ with degree-two generators $u,v,w$ take the principal circle bundle $Y$ of class $u+v+w$. Multiplication by this class from degree two to degree four is invertible over $\mathbb Q$ by the three-by-three matrix of pair sums. The Gysin sequence gives Betti numbers $1,2,2,1$ in degrees $0,2,5,7$ and zero elsewhere. The pullbacks of $u,v$ are a basis in degree two.

The two-torus bundle on $Y$ with those two classes has total space $(S^3)^3$, since the three classes on the original base form a unimodular change from the product Hopf bundles. The Serre second page over $Y$ has total dimension $24$. The second differential has rank three from base column zero and three from column five, the latter by Poincaré duality on $Y$. Hence the third page has dimension twelve and the limit dimension eight. Only $d_3$ can remain, from column two to column five.

Restrict now to the five-skeleton of a finite CW structure on $Y$. This preserves degree two and injects on degree five, with degree three still zero. Thus the target $E_3^{5,0}$ receives the old target injectively, so naturality preserves the nonzero third differential. The new base has $e=0$. To obtain all $q\ge2$, wedge on $q-2$ two-spheres, pull back the old bundle by collapsing them and adjoin their own degree-two generators as the additional circle classes. The same naturality argument works by projection of bundles.

## 5. The sharp family

Set $g=q+2$ and take $q$ large. We construct a symmetric product over $\mathbb Q$,
$$
\mu:V\times V\longrightarrow W,\qquad \dim V=\dim W=q,
$$
with controlled ranks in the Koszul complex of the algebra $A=\mathbb Q\oplus V\oplus W$ in internal degrees $0,1,2$. Products with $W$ in positive degrees vanish. Write $K_{i,j}(A)$ for Koszul homology at $\bigwedge^i V\otimes A_j$, with differential lowering $i$ by one and increasing $j$ by one.

**Claim.** One can arrange, with $t=\lfloor g/2\rfloor$,
$$
K_{i,1}(A)=0\quad(i\ge t),\qquad
\dim K_{i,2}(A)\le\binom q{i-1}\quad(0\le i\le t-2).
\tag{5}
$$

First work over $\mathbb C$. Take the section ring $R$ of the canonical bundle of a general smooth curve of genus $g$. We use the generic Green theorem of Voisin, see [Aprodu, Farkas, Papadima, Raicu and Weyman, Theorem 1.2](https://arxiv.org/abs/1810.11635). In particular $K_{i,1}(R)=0$ for $i\ge t$ and $K_{i,2}(R)=0$ for $i\le t-2$, the latter also by canonical Koszul duality $K_{i,2}^\vee\cong K_{g-2-i,1}$.

Take two canonical sections without common zeros, possible by basepoint freeness and avoidance of finitely many hyperplanes. These form a regular sequence. Indeed the first is a nonzerodivisor. If the second times a section equals the first times another, division by the first gives a regular section of the preceding power since the two divisors are disjoint. This proves injectivity modulo the first section. The quotient $R'$ has Hilbert function $(1,q,q,1)$ by multiplying the Hilbert series by $(1-x)^2$, using Riemann–Roch. Its Koszul homology on the remaining $q$ variables is that of $R$ on all the variables, respecting the two indices. Take homology first in the two regular directions of the Koszul double complex.

Truncate $R'$ above degree two. This does not change $K_{i,1}$, and $K_{i,2}$ increases in dimension by at most the dimension of the removed outgoing target $\bigwedge^{i-1}V\otimes R'_3$. This proves (5) over $\mathbb C$.

Now the ranks required in (5) are lower bounds on matrices of multiplication in a symmetric tensor. The other nonzero Koszul differential, from internal degree zero, is fixed. Select a witnessing minor for each required rank at the complex example. Their product is a nonzero polynomial over $\mathbb Q$ in the symmetric tensor entries and cannot vanish on all integer points. Hence we may use integral entries.

The total homology in (5), including the degree-zero row, is bounded above by
$$
\left\|(1+x)^q(1-qx+qx^2)\right\|_1+2\cdot 2^q
\ \le\ 2q M+3\cdot2^q .
\tag{6}
$$
Indeed the coefficient of $x^u$ gives the alternating dimension at fixed $u=i+j$, with sign $(-1)^j$. The degree-zero row has homology only at $u=0$. For $u\ge t+1$ the degree-one row has none by (5). For $1\le u\le t$ the excess of total over absolute alternating dimension is bounded by twice the homology dimension in row two, summing to at most $2\cdot 2^q$ by (5). The last inequality is the triangle inequality and the identity $\|(1-x)(1+x)^q\|_1=2M$ by unimodality.

Realize this integral product on a simply connected four-dimensional finite complex $Y$. Start with $q$ two-spheres wedged together and attach $q$ four-cells with the indicated symmetric matrices, one for each output coordinate. Recall the verification from *Symmetric pairings and their morphisms as cup products across Gram ranks*. The wedge is the three-skeleton of $(\mathbb{CP}^\infty)^q$. Relative Hurewicz identifies the relative fourth homotopy group with the relative fourth homology, which is dual to the integral degree-four monomials. The boundary isomorphism to the third homotopy group of the wedge follows from vanishing of the third and fourth homotopy groups of the product. Fill each attaching map in the product. Evaluating the pulled-back monomials on the four-cells gives the desired coefficients, including squares.

Take the principal $q$-torus bundle with integral Chern classes the chosen basis of $H^2(Y;\mathbb Z)$. Its second differential is precisely the Koszul differential just studied, with internal degrees now doubled on the base. Thus (6) bounds the total Betti number from above, whether or not further differentials are used. One can use a four-dimensional finite polyhedron for $Y$ by simplicial approximation of the attaching maps and polyhedral mapping cones. Represent the Chern classes by maps to $\mathbb{CP}^2$ by cellular approximation, and take semialgebraic representatives by triangulating this compact real algebraic target and using simplicial approximation. More explicitly, use rank-one Hermitian orthogonal projectors of trace one to model the target. The pullback of the product Hopf bundle is compact semialgebraic by the projector equations $zz^*=P$, hence has a finite triangulation. Taking a product with the remaining $r-q$ circles gives free actions with the prescribed ranks and multiplies the estimate by $2^{r-q}$. The set of examples for smaller $q$ is also nonempty by using a wedge of $q$ two-spheres as base, or a point for $q=0$. Equations (4) and (6) now give (2). $\square$
