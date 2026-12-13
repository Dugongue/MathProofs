# One polynomial transforms projective systems into smooth hypersurfaces

**Theorem.** Fix $q,a,r,b\ge1$ and $n>2q$. Let $t$ be the list of all coefficients of $r$ homogeneous forms of degree $a$ in $q+1$ variables, and write $W_t\subset\mathbb P^q$ for their common zero scheme. For every sufficiently large $d$ one can construct a single polynomial
$$
\mathcal H(t,X_0,\ldots,X_n)\in\mathbb Z[t,X_0,\ldots,X_n]
$$
homogeneous of degree $d$ in $X$ with the following properties for **every** integral coefficient vector $t$, including the zero vector.

* The hypersurface $H_t$ defined by $\mathcal H(t,X)=0$ is smooth over $\mathbb Q$ and contains $W_t$ as a closed subscheme in the standard coordinate subspace.
* $H_t(E)=W_t(E)$ for every field $E$ finite of degree at most $b$ over a purely transcendental extension of $\mathbb Q$ of finite transcendence degree. There is no bound on that transcendence degree.

The threshold and polynomial are computable under [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The output degree can be taken large enough for ample canonical bundle. The polynomial is fixed before the input coefficients are given. Consequently the transformation uses a constant number of integer additions and multiplications for fixed parameters, with output bit size linear in the input bit size. It respects polynomial dependence on any number of integral parameters. Rational equations can first be cleared of denominators. Equations of lower degrees can be brought to the common degree by taking all monomial multiples.

We use the geometry of [the point-preserving construction](../SmoothHypersurfacesPreserveAllPointsAndHaveUndecidableSolubility/Proof.md) and the [effective many-term estimate](../EffectiveManyTermRadicalBoundsAndUnequalExponentEquations/Proof.md). The main change is a deterministic divisibility obstruction. The discriminant and every possible cancellation of terms are controlled by the same integer.

## 1. A fixed family

Take the input equations together with all products of a normal coordinate $X_{q+1},\ldots,X_n$ and a monomial of degree $a-1$ in all the variables. Repeat **each** form $5n+2$ times. Write the resulting list as $Q_i$, $1\le i\le m$. Let
$$
B=1+\log(2+\max_j|t_j|).
$$
All coefficient log sizes are bounded by $B$.

Choose integral linear forms $L_i$ with any $n+1$ independent and with this property. For no forest of $2n-1$ edges on the indices is there a projective line on which all used restrictions are nonzero and proportional on each edge. For a fixed line each restriction is a free binary linear form. Root each tree. A nonroot must be a nonzero multiple of its parent, costing one dimension. Since lines vary in dimension $2n-2$, projection gives a proper closed set after taking closure for each forest. There are finitely many forests. Search for the forms by elimination.

Put $D=d-a>0$. Consider the linear system
$$
G=\sum_{i=1}^m c_i Q_i L_i^D .
\tag{1}
$$
For each input the base locus is exactly the support of $W_t$, since away from it some nonzero form occurs at least $5n+2$ times and at most $n$ linear forms vanish. General coefficients give smoothness off this locus by Bertini. At any point on $W_t$, some monomial of degree $a-1$ in the first $q+1$ variables is nonzero. For each normal coordinate at least one corresponding repeated summand has nonzero linear factor there. Thus the derivatives span at least $n-q$ dimensions. Since $n-q>q$, incidence dimension gives smoothness simultaneously on the base locus for general coefficients. Each summand belongs to the defining homogeneous ideal, giving the subscheme inclusion.

## 2. A height bound independent of the weights

First allow each $Q_i$ to be multiplied by an arbitrary nonzero integer $v_i$, and put $B'=B+\sum_i\log |v_i|$. Call the resulting forms $F_i=v_i Q_i$. Set $c_i=v_i R^i$ with $R>1$ integral. Suppose $P\in H_t(E)$ is outside $W_t$, for $[E : \mathbb Q]\le b$. Write $h=h(P)$ for absolute logarithmic projective height. We claim
$$
(D-A)h\le A(B'+\log R)+D A
\tag{2}
$$
for a computable $A\ge1$ independent of $D,R,v_i,t$.

There are more than $4n$ nonzero terms. Partition them into minimal vanishing subsums. In each block the coordinate tuple $z_i=R^i F_i(P)L_i(P)^D$ has truncated radical bounded by
$$
\log R + m((a+1)h+B'+C)
$$
with fixed computable $C$. Indeed use locally primitive coordinates. A contributing finite place either divides $R$ or sees positive order in a nonzero $F_i(P)$ or $L_i(P)$. For a fixed degree-$a$ integral form of coefficient log size at most $B'$, the sum of the normalized finite orders at locally primitive coordinates is at most $ah+B'+\log\binom{n+a}a$ by the product formula. The same estimate applies to the fixed linear forms.

Use $E=\mathbb Q(P)$, replacing the given number field by this subfield. Its log root discriminant is at most a computable constant times $1+h$ by the primitive-element estimate of [§4 of the many-term bound](../EffectiveManyTermRadicalBoundsAndUnequalExponentEquations/Proof.md). By Theorem 1 there, all ratios $z_i/z_j$ within each block have height at most $C_1(h+B'+\log R)$. For a block of size two the ratio is $-1$. All implied constants are independent of the $v_i$.

For a pair within a block we therefore have
$$
D h(L_i(P)/L_j(P))\le h(z_i/z_j)+h(F_j(P)/F_i(P))+m\log R
\le C_2(h+B'+\log R).
$$
Connect each block by a tree and retain a forest of $2n-1$ edges, possible since all blocks have size at least two. With $t_{ij}=L_i(P)/L_j(P)$ on these edges, the rows $L_i-t_{ij}L_j$ have rank $n$. They kill $P$, and a line in their kernel through $P$ would violate the forest property. The signed minors of any $n$ independent rows represent $P$. At each place the determinant estimate and then the product formula give
$$
h\le \sum_{\text{selected edges}} h(t_{ij})+C_3 .
$$
Here $C_3$ is computable from the row coefficients and $n!$. This proves (2).

## 3. Primes of multiplicity one force a contradiction

Write $S_1(R)=\sum_{p\parallel R}\log p$ over rational primes occurring exactly once. Suppose $D>bm$. At a place of $E$ over one of those primes, some **nonzero** term has $F_i(P)$ of positive valuation in locally primitive coordinates. Otherwise all surviving terms have orders
$$
i\,e(v/p)+D\,v(L_i(P))
$$
where $e(v/p)\le b$ is the ramification index. These orders are distinct modulo $D$, so the minimum occurs once, impossible in a zero sum. Summing over all places above the primes gives
$$
S_1(R)/b\le m(ah+B'+C_4).
\tag{3}
$$
Indeed the normalized log residue sizes over a rational prime sum to at least $\log p/b$, and the right side bounds the total finite orders of the nonzero evaluations as before.

Choose $D>bm+A$ so large that $bmaA/(D-A)<1/4$. Then (2) and (3) show
$$
S_1(R)\le \tfrac14\log R+C_D B'
$$
with computable $C_D$. Thus no unwanted point is possible if $S_1(R)\ge\tfrac12\log R$ and $\log R>4C_D B'$.

There is a polynomial way to obtain such integers. Use $R=T^{20}-1$ with $T\ge2$. Applying the three-term case of the effective radical estimate with tolerance $1/20$ to $1+R=T^{20}$ gives
$$
20\log T\le (21/20)(\log T+\log\operatorname{rad}R)+C_5.
$$
Since $S_1(R)\ge 2\log\operatorname{rad}R-\log R$, this implies $S_1(R)\ge\tfrac12\log R$ for all $T$ beyond a computable threshold.

## 4. Choosing the two scales in the correct order

Fix any qualifying $D$. Let $\Delta(t,c)$ be the integral discriminant of (1) in the $X$ variables, computed for example by the resultant of the first derivatives. For each fixed integral $t$ it is a nonzero polynomial in $c$ by §1. Take an integer $J$ larger than every individual degree in $c$ and at least two. Then
$$
\Delta(t,(U^{J^i})_i)
$$
is a nonzero polynomial in $U$ at every such $t$, by uniqueness of base-$J$ digits. Its integer coefficient log sizes are at most $C_6 B$ with computable $C_6$ by direct expansion. Set
$$
Z=2+\sum_j t_j^2,\qquad U=Z^p,\qquad v_i=U^{J^i}.
$$
For a fixed sufficiently large computable $p$, $U$ exceeds the root bound for this polynomial simultaneously for all $t$, since $B\ll\log Z$ and the leading coefficient has absolute value at least one.

Consequently $\Delta(t,(v_i R^i)_i)$ as a polynomial in $R$ is nonzero, by testing at $R=1$. Its coefficient log sizes are at most $C_7 B'$, and now $B'\le C_8\log Z$, with all constants computable. Choose $T=Z^l$ for one sufficiently large fixed integer $l$. Then $R=T^{20}-1$ exceeds the second root bound, satisfies $\log R>4C_D B'$ and meets the threshold of §3. The two scales separate the potentially large exponents needed for discriminant avoidance from the small exponents $1,\ldots,m$ used for the valuation test. Formula (1) with $c_i=v_i R^i$ is the desired single integral polynomial.

Finally let $E$ have degree at most $b$ over $\mathbb Q(s_1,\ldots,s_k)$ with independent variables $s_i$. If there were a point in $H_t(E)$ outside $W_t$, spread it over a nonempty open of an integral finite étale model of the extension over an open of affine $k$-space. Shrink the model so the image stays outside $W_t$. Its image in affine space is open, hence contains a rational tuple. A closed point above it has degree at most $b$ over $\mathbb Q$, contradicting §3. This proves the theorem.

**Consequence.** Every fixed projective family given by equations in integer parameters can be replaced by one polynomial family of smooth hypersurfaces with identical point sets in the stated fields at every integral parameter. For example take the fixed family $W_j$ in [§6 of the point-preserving proof](../SmoothHypersurfacesPreserveAllPointsAndHaveUndecidableSolubility/Proof.md), using its additional Jaswal–Ryan and Poonen inputs. Choose $b$ at least the degree of its prescribed finitely generated field over a rational function field. The computably enumerable complete solubility problem there is then given by **one polynomial in the integer index and the projective variables**, smooth in the projective variables at every integer index. No search for a suitable equation at each index is necessary.
