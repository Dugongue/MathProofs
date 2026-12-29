# A nonintegral rational point in every Chabauty–Kim locus

**Theorem 1.** Put
$$
 \mathcal X=\operatorname{Spec}\mathbf Z[s,(1+8s-16s^2)^{-1}],
 \qquad b=0,\qquad p=3 .
$$
For every $n\ge1$,
$$
 \mathcal X(\mathbf Z)=\{0\},
 \qquad
 L_n(\mathcal X)=\{0,\tfrac12\}.
$$
Moreover the two points have distinct local Kummer classes at $3$ already at depth one.

This gives a negative answer to [ProofAtlas 187](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) as stated. We use [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2.1–2.7, Conjecture 3.1 and §3.3, version 4](https://arxiv.org/pdf/1209.0640v4#page=8), with $U_n=U/U^{n+1}$ for the descending central series, crystallinity at $p$ and the actual integral local Kummer images at every other finite place. The example also contradicts the surjectivity assertion (SGK) of §3.3 at every depth. Theorem 2 below gives arbitrarily many extra classes simultaneously for any prescribed finite set of odd primes.

The scope of the model condition matters. The first case of §2.1 permits the complement in $\mathbf P^1_{\mathbf Z}$ of a reduced horizontal divisor with at least three complex points. Reducedness of the divisor allows nonreduced special fibres. In our example the boundary in the coordinate $t=1/s$ has equation
$$
 t(t^2+8t-16)=0 .
$$
This is monic, generically squarefree and has three geometric points in characteristic zero. Its coordinate ring is torsion free over $\mathbf Z$ and reduced by injection into its generic fibre. Its only bad prime is $2$, by the discriminant $128$ of the quadratic and the value $-16$ at zero. The section $b$ is disjoint from it. The example leaves open formulations imposing stronger model conditions as well as the proper-curve case.

## 1. Two integral models and a local comparison

For a polynomial $G\in\mathbf Z[v]$ with $G(0)=1$, write
$$
 \mathcal Y(G)=\operatorname{Spec}\mathbf Z[v,G(v)^{-1}] .
$$
If $G$ is squarefree over $\mathbf Q$ of degree at least two, this has the required form. Indeed the boundary in the reciprocal coordinate $t$ has monic equation $t^{1+\deg G}G(1/t)=0$ with a simple zero at $t=0$. Use $0$ as base point.

Let $q\ge2$ be an integer for which $H(w)=G(w/q)$ has integral coefficients. Compare the models
$$
 \mathcal X_d=\mathcal Y(G(q^d s)),\qquad d=0,1,2,\ldots,
$$
using $s$ as their affine coordinate and $v=q^d s$ as a common generic coordinate. Fix any good odd $p\nmid q$ for $\mathcal X_0$.

**Comparison.** The models have identical Selmer conditions at every depth, and their loci agree in the common $v$ coordinate.

Indeed we may take a common finite set $T$ containing $p$, the primes dividing $q$ and the bad primes of the boundary. The pointed generic curves are isomorphic, so the same Galois groups, equivariant path torsors and localization maps are used. At each prime away from $q$ the pointed models themselves are isomorphic. This includes $p$, with the same crystalline condition and local Kummer map. At any prime $\ell\mid q$, every integral point of each model maps into the auxiliary local model $\mathcal Y(H)$ via
$$
 w=qv=q^{d+1}s .
$$
It has the same reduction as the base point, namely $0$, in this smooth open of the affine line. The change of coordinate is an isomorphism of pointed generic curves over $\mathbf Q_\ell$.

By [Kim and Tamagawa, Theorem 0.1](https://arxiv.org/pdf/math/0611384#page=1), the prime-to-$\ell$ geometric path torsor modulo each step of the derived series has trivial local class for points reducing to the same smooth point as the base point. This gives triviality in every $U_n$. Indeed the image of the geometric fundamental group in $U_n(\mathbf Q_p)$ is compact and pro-$p$. A compact unipotent matrix group preserves a lattice, and reduction of that lattice gives a finite group of unipotents in characteristic $p$, hence a $p$-group, with pro-$p$ congruence kernel. The image also has nilpotence class at most $n$, so has finite derived length. Thus the geometric map factors through one of the prime-to-$\ell$ solvable quotients just considered, and a fixed path there supplies a fixed unipotent path. This reasoning uses ordinary functoriality of the path torsor. Changing a geometric path by $h$ replaces a cocycle $a_g$ by $h^{-1}a_g g(h)$, so the test of triviality is independent of the path. For the corresponding finite-cover calculation compare [the path conjugacy lemmas in GLn](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/SectionConjecture/SchemesToFields/Main.lean).

Consequently every integral local image at $\ell\mid q$ is precisely the singleton trivial class, which is attained by $b$. This proves the comparison. In particular every global integral point of $\mathcal X_0$ gives the same global Selmer class on all the models at each depth. Crystallinity and ramification for that class follow from the ordinary integral point construction on $\mathcal X_0$. No claim of global integrality on $\mathcal X_d$ is needed to obtain the torsor.

## 2. One unit to bound the locus, another to distinguish classes

Suppose $z\in L_n$ on one of these models and $F$ is an integral invertible function with $F(b)=1$. Then
$$
 F(z)\in\mu_{p-1}\subset\mathbf Q_p^\times .
 \tag{1}
$$
In fact the pointed map to $\mathbf G_m$ gives a map on path data to the Kummer theory of $\mathbf Q_p(1)$, already at depth one. It can be seen by following the $p^a$th roots in the covers $u^{p^a}=F$ for each $a$. The path cocycle becomes the ratio of a Galois translate of a chosen root to the root itself. Compare the [root and cocycle formulas for a marked line in GLn](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/AbsoluteGrothendieckConjecture/MarkedLineExtensions/LineClasses/ResidueKummerCocycle.lean).

The resulting global class in $H^1(G_{\mathbf Q,T},\mathbf Q_p(1))$ is determined by its valuations at the finite primes in $T$. Indeed finite Kummer theory over $\mathbf Z[1/T]$ gives the $T$-units modulo $p^a$th powers since the class group is trivial. Passing to the limit and inverting $p$ gives one $\mathbf Q_p$ coordinate per prime. At each prime other than $p$, the local image condition makes the valuation zero since $F$ is an integral unit. At $p$ the class is that of $F(z)$, again a unit. Hence the global class vanishes. The kernel of the local Kummer map to $H^1(G_{\mathbf Q_p},\mathbf Q_p(1))$ on units is the torsion subgroup by the structure of local units. This proves (1).

Conversely suppose $G$ has a real root $\eta>M>0$. The distinct rational points with $v$ coordinates in $[0,M]$ have pairwise distinct local Kummer classes at $p$ at every depth. To see this, pass to a finite extension of $\mathbf Q_p$ containing an image of $\mathbf Q(\eta)$. The function $1-v/\eta$ on the generic open curve is invertible there and takes value $1$ at the base point. For two distinct points the ratio of its values is positive real and different from $1$ in the original embedding. It cannot be a root of unity in any embedding. The local Kummer class of this ratio is thus nonzero by the local field unit structure and the valuation coordinate. Equal local classes before restriction would have given equal Kummer classes afterwards, a contradiction.

## 3. The three-puncture example

Take $q=2$ and
$$
 G(v)=1+4v-4v^2,\qquad H(w)=1+2w-w^2 .
$$
Then $\mathcal X_1$ is exactly the model in Theorem 1. For integral $v$ the value $G(v)$ can be a unit of $\mathbf Z$ only if it is $1$, by reduction modulo $4$. Thus $\mathcal X_0(\mathbf Z)$ has $v=0,1$, whereas $\mathcal X_1(\mathbf Z)$ has just $s=0$. By Section 1 both $v=0,1$ survive on both models for all $n$, in fact for every odd $p$.

At $p=3$, (1) gives $G(v)=\pm1$. The negative choice requires $(2v-1)^2=3$, impossible by valuation. The positive choice gives precisely $v=0,1$. Since $v=2s$, this proves the asserted equality of sets at every depth. The larger real root of $G$ exceeds $1$, so Section 2 separates their classes. The global class supplied by $v=1$ on the first model is locally geometric everywhere on the second model and distinct from that of its sole integral point. This proves the failure of (SGK).

## 4. Arbitrarily large discrepancies at several primes

**Theorem 2.** Fix a nonempty finite set $\mathcal P$ of odd primes. There exist arbitrarily large integers $k$ and $k+1$ models $\mathcal X_d$, $0\le d\le k$, of a common pointed hyperbolic curve, each of the form in the first case of §2.1 of the cited conjecture, with the following properties for every $p\in\mathcal P$.

* All the models have good reduction at $p$ and the same loci in the common generic coordinate at every depth.
* Each locus consists of exactly $k+1$ rational points with pairwise distinct local Kummer classes.
* Exactly $k+1-d$ of these points are integral on $\mathcal X_d$.

In particular the failure can be arbitrarily large even when the locus is finite and constant starting at depth one.

**Proof.** Choose an integer $q\ge2$ which generates $\mathbf F_p^\times$ modulo each $p\in\mathcal P$, by the Chinese remainder theorem. Take any positive common multiple $k$ of the $p(p-1)$ and put
$$
 G(v)=1-q^{k+1}v\prod_{j=0}^{k-1}(v-q^j).
$$
Then $H(w)=G(w/q)$ is integral. Modulo each $p\in\mathcal P$ the polynomial becomes
$$
 1-q^{k+1}v(v^{p-1}-1)^{k/(p-1)} .
$$
As $p\mid k/(p-1)$, the derivative is $-q^{k+1}(v^{p-1}-1)^{k/(p-1)}$, which has no common zero with the polynomial. The leading coefficient is a unit, so the finite zero divisor is étale and disjoint from the boundary section at infinity at $p$. This also establishes generic squarefreeness. These assertions persist after replacing $v$ by $q^d s$.

For integral $v$ the only possible unit value of $G(v)$ is $1$, by reduction modulo $q^{k+1}>2$. The solutions in the common coordinate are
$$
 0,\ 1,\ q,\ \ldots,\ q^{k-1}.
$$
All are integral on $\mathcal X_0$. On $\mathcal X_d$ just $0$ and the powers with exponent at least $d$ are integral. Section 1 puts the full list in every locus.

Finally $G(v)\equiv1\bmod p$ for every $v\in\mathbf Z_p$. By (1) it must equal $1$ on the locus since reduction is injective on $\mu_{p-1}$. This gives exactly the displayed list. Since $G(q^{k-1})=1$ and $G(v)$ tends to $-\infty$ on the positive real ray, Section 2 applies with $M=q^{k-1}$. Thus all the local classes are distinct. In particular the $d$ extra points give at least $d$ distinct global Selmer classes missed by integral points at every depth. $\square$

