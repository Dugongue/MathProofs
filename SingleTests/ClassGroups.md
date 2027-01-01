# The field degrees for simultaneous integral models over a number field

The distinction between an affine coordinate and a projective coordinate is measured here by the ordinary ideal class group and its quotient by squares. The motivating rational example is [D. Ganz, A regular cubic boundary and a counterexample to integral Chabauty–Kim equality, Section 4](https://hexagonmath.org/pdf/2612.11541v1). The result below concerns integral models and uses no Selmer assertion.

Let $K$ be a number field and $f$ a monic separable polynomial in $\mathcal O_K[t]$ of degree $r\ge3$, with roots $\alpha_i$. Mark infinity and a nonempty set $S$ of finite $K$-points outside the roots. For each finite place $v$ normalize $v(K^\times)=\mathbb Z$ and extend it to an algebraic closure of $K_v$. We require
$$
 h_v(x)=v(x-\alpha_i)\quad\text{independent of }i\qquad(x\in S).
$$
Put $H_v=\max_{x\in S} h_v(x)$ and $R_v=\min_{i\ne j}v(\alpha_i-\alpha_j)$. The maximum exists since $r h_v(x)=v(f(x))$ and $h_v(x)\le R_v$. Both profiles vanish almost everywhere, using one fixed $x$ for the lower bound on $H$.

Whenever $H_v<R_v$ assume there is $c_v\in K_v$ with $v(c_v-\alpha_i)\ge R_v$ for every $i$. This is automatic away from residue characteristics dividing $r$ by averaging the roots. No condition is imposed at a place with $H_v=R_v$. At a strict place $H_v$ is integral by subtracting the center from a maximizing point.

**Degree theorem.** Call a coordinate successful if the transformed marked sections are disjoint from the closure of the transformed roots at every finite place. The marks need not be disjoint from one another. There exists an extension of degree $n$ admitting a successful coordinate if and only if there is an integral-coefficient divisor $D=\sum_v D_v[v]$ on the finite places with
$$
 nH_v\le D_v\le nR_v
$$
satisfying the following class condition, in additive notation.

| Allowed coordinate | Condition |
|---|---|
| Affine | $[D]=0$ |
| Projective | $[D]\in 2\operatorname{Cl}(K)$ |

Here negative coefficients are allowed. In either case one may take the extension with normal closure of group $S_n$, disjoint from any prescribed finite extension over $K$. The hypothesis of common values $h_v(x)$ is necessary even without the center assumption.

## Local coordinates and the determinant

Over a finite extension $L$ and a place $w$ above $v$, write $w$ with integer normalization and $e=e(w/v)$. By postcomposing locally with an integral projective transformation we may restore infinity, giving $y=(t-b)/a$. All transformed roots must be integral. For a marked point to miss them its original root distances must satisfy
$$
 w(x-\alpha_i)=w(a)+\min(0,w(y(x))).
$$
Thus $eH_v\le w(a)\le eR_v$, the upper inequality coming from root differences. The local slope $s_w=w(a)$ is intrinsic, since the remaining integral affine freedom has unit slope.

Conversely every integer in this interval works locally. At equality of the two bounds use a maximizing $x$ for $b$. At strict places use the given center. The roots become integral, and the differences from each mark have common valuation $e h_v(x)-s_w\le0$ in transformed coordinates. If negative the mark reduces to infinity, and if zero it is integral and misses every root. One can approximate the finitely many required centers to the indicated precision by **one** $b\in L$ integral outside these places by fractional-ideal approximation. Elsewhere take the local center zero, with $s_w=0$.

Let $I$ be the fractional ideal of $L$ with valuations $s_w$. An affine realization requires and suffices that $I$ be principal. For a projective one it requires and suffices that $[I]$ be twice a class. Indeed represent a local coordinate by the matrix with rows $(1/a,-b/a)$ and $(0,1)$. Its determinant has valuation $-s_w$. Integral postcomposition changes that valuation only by an even number when the scalar representative is also changed. A global matrix therefore forces the stated condition. For sufficiency take the lattice of rows
$$
 I^{-1}(1,-b)+\mathcal O_L(0,1).
$$
Multiplication by a fractional ideal $J$ makes its determinant principal exactly when $2[J]=[I]$. By the Steinitz classification over a Dedekind domain this new rank-two lattice is then free. Any basis as rows gives a global matrix differing locally from the required one by a scalar and integral postcomposition.

Taking the ideal norm gives $D_v=\sum_{w\mid v} f(w/v)s_w$, with $f(w/v)$ the residue degree. This proves necessity.

## Realizing the norm condition

We give the converse explicitly because a norm condition alone need not generally principalize a specified ideal in a given field. Here the field is allowed to vary. For $n=1$ use the lattice argument directly.

Write
$$
 D=\operatorname{div}(u)+2J_0,\qquad u\in K^\times,
$$
where $J_0$ is an integral divisor supported away from the profiles and $D$. This is possible by moving an ideal class away from finitely many primes by approximation. Take $J_0=0$ in the affine case. We construct a degree $n$ element $a$ of norm $u$ by a monic polynomial with constant $(-1)^n u$.

* At places in the profiles or $D$ impose that all roots have valuation $D_v/n$ in base normalization. It suffices that every intermediate coefficient of degree $i$ have valuation strictly above $(n-i)D_v/n$, by the single Newton segment. Thus in the root field all valuations of $a$ at these places lie in the required intervals.
* At each place in $J_0$ with coefficient $j$ prescribe a polynomial arbitrarily close to a split polynomial with distinct nonzero roots of product $u$, one of valuation $-2j$ and all the others units. Choose the units first and adjust the remaining root. Simple-root lifting preserves this local description. At the resulting exceptional degree-one place $w$ set $s_w=0$ instead of $w(a)=-2j$. Use zero also at the other places above it.
* Require integrality of all coefficients outside the indicated places. At every remaining place the constant is a unit, so all roots are units.

It follows that the divisor with coefficients $s_w$ is $\operatorname{div}(a)$ plus twice the sum of the selected places with multiplicities $j$. This gives precisely the required class over $L=K(a)$.

For completeness we impose the promised Galois conditions away from those local specifications and from ramification in the normal closure to be avoided. At a sufficiently large new residue field choose an irreducible polynomial of degree $n$ with the specified constant. The finite field norm fibre has size $(q^n-1)/(q-1)$ and contains elements of degree $n$ for large $q$. For $n\ge3$ the proper subfields together have size $O_n(q^{n/2})$, and for $n=2$ at most two elements of the base field have the prescribed norm. For $n\ge3$ also prescribe a squarefree reduction of type $(n-1,1)$ elsewhere by adjusting the linear root. This ensures transitivity and, for $n\ge3$, double transitivity.

At a further odd prime splitting completely in $K(\sqrt{u})$, of sufficiently large norm, prescribe a double nonzero root and all remaining roots simple. For $n=2$ use a square of a linear factor. For $n=3$ choose the double root $v_0$ with $v_0^3\ne u$ and the other root $u/v_0^2$. For $n\ge4$ take the double root one and remaining factor $t^{n-2}+ct+(-1)^nu$, avoiding the finitely many $c$ giving repeated roots or a root at one. Adjust the linear coefficient modulo the prime squared so that evaluation at a lift of the double root has valuation one. Hensel factorization gives a translated quadratic with linear coefficient in the maximal ideal and constant of valuation one. Its discriminant has valuation one. The other factor is unramified, so inertia supplies a transposition. All coefficient conditions are simultaneous by approximation with integrality elsewhere. Auxiliary primes exist by Chebotarev.

The group is $S_n$, since conjugates of the transposition give every transposition. The intersection of normal closures is unramified at that last prime, so its fixing subgroup contains all these conjugates. This proves disjointness.

## Exact spectra and examples

If all bounds coincide, let $d$ be the least positive integer clearing the denominators and put $C=\sum_v d H_v[v]$. The affine degrees are exactly the multiples of $d\,\operatorname{ord}([C])$. The least projective degree is $d$ times the order of $[C]$ modulo squares, and every multiple occurs.

For example let $I$ be any nonzero integral ideal of order $m$ in the class group. Choose $r$ divisible by $m$ and by two distinct primes. Write $I^r=(u)$ and take $f=t^r-u$, $S=\{0\}$. At each residue characteristic some ratio of two distinct roots is a root of unity of order prime to that characteristic, so $H_v=R_v=v(I)$. The least affine degree is exactly $m$, whereas the least projective degree is one or two. Thus a class of odd order gives no projective obstruction even though its entire order is required affinely.

With slack the answer can instead be expressed as a bounded sum in the class group. For example, for integral $H$ one starts at $n[H]$ and may add between zero and $\lfloor n(R_v-H_v)\rfloor$ copies of each prime class. One must reach zero in the indicated quotient. This gives a purely finite abelian group interpretation for each degree.
