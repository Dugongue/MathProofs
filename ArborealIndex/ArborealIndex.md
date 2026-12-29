# Simple prime divisors and the quadratic arboreal index

Let $\phi$ be a quadratic rational map over a number field $K$, let $t\in\mathbf P^1(K)$ and suppose every $\phi^{-n}(t)$ has size $2^n$. Use the regular binary tree with levels tagged even if points repeat. Let $G$ be the image of the absolute Galois group on this tree. The pair is **eventually stable** if the number of Galois orbits at level $n$ remains bounded.

Consider [Jones's Conjecture 3.11](https://arxiv.org/abs/1402.6018) in the form of [ProofAtlas 261](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), with $t=0$ in the chosen coordinates. Assume none of the following occurs.

1. Both critical points $c_1,c_2$ have finite forward orbit.
2. $\phi^l(c_1)=\phi^l(c_2)$ for some $l\ge2$.
3. $t$ is periodic.
4. A nonidentity Möbius transformation over $K$ commutes with $\phi$ and fixes $t$.

We give a reduction for **all quadratic rational maps** under these assumptions. The polynomial comparison is [Juul, Krieger, Looper, Manes, Thompson and Walton, Theorem 3](https://arxiv.org/abs/1804.06053).

**Theorem.** Assume the two height estimates in Section 1. Then $G$ has finite index if and only if the pair is eventually stable. The one-dimensional estimate alone suffices if one critical orbit is finite, the two orbits meet, or $\phi$ has a nonidentity geometric Möbius automorphism.

The proof also gives an asymptotic for primes producing single transpositions in any fixed branch, without assuming eventual stability. The orbit classification in Section 2 is unconditional. The height estimates and eventual stability are separate inputs. In particular we leave open the required eventual stability assertion in the generality of problem 261.

## 1. Exact height inputs

Write $h$ for the absolute logarithmic height. Over a fixed number field $L$, a finite prime $\mathfrak p$ has weight $\log N\mathfrak p/[L : \mathbf Q]$. Write $N(P,S)$ for the total weight of distinct primes where $P$ reduces to a member of a finite set $S\subset\mathbf P^1(L)$. In a two-coordinate test count the **union** of primes, writing $N(P,S;Q,T)$. Omitting any fixed finite list of primes changes the counts by $O(1)$. The inputs are the following, for fixed $L$ and fixed marked sets of size $r\ge3$.

* **Line.** Outside a finite set,
$$
N(P,S)\ge (r-3)h(P)-O(1).
\tag{1}
$$
* **Surface.** Outside a proper closed subset of $\mathbf P^1\times\mathbf P^1$,
$$
N(P,S;Q,T)\ge (r-3)(h(P)+h(Q))-O(1).
\tag{2}
$$

Only sets of distinct inverse images under a fixed iterate will be used. We explain precisely the relation to the [GLn release](https://math.mit.edu/~drew/gln/).

For (1) the fixed-field case of [Uniform](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Foundations/Statement.lean) as asserted in [AbcNumberFields.uniform](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Main.lean) suffices. This is number field abc for the three points $0,1,\infty$. Take a map $f$ of degree $l$ taking the marked points and all its critical points into these three values. To construct one, start with the marked set and infinity. For a nonrational finite marked value of maximal algebraic degree $m$, apply its rational minimal polynomial and replace the set by its image together with the new critical values. The count of degree-$m$ values decreases and the new critical values have degree less than $m$. Continuing reaches a rational set. Normalize its finite extremes to $0,1$. If there is an interior value $u/(u+v)$ with positive integers $u,v$, apply $X^u(1-X)^v$ scaled to send that value to $1$. This identifies the endpoints and all new critical values are already marked. Repeat to reach at most three values, then change coordinates. The accumulated map has the required property.

By Riemann–Hurwitz the full inverse set has $l+2$ points. Work in a fixed extension splitting it. Absolute heights and the normalized counts at the original rational targets are unchanged on extension, up to finitely many primes for the latter. A single fixed target $\alpha\ne P$ contributes at most $h(P)+h(\alpha)+O(1)$ even with multiplicities by the product formula applied to the determinant of two homogeneous columns. Apply abc to $f(P)$, use $h(f(P))=l h(P)+O(1)$, and subtract the $l+2-r$ other targets. Taking the abc exponent $1+\epsilon$ so that $l/(1+\epsilon)\ge l-1$ gives (1).

For (2) the relevant stronger input is [VojtaWeak and Pair.HeightIneq](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Statement.lean). We use that proposition as an **assumption**. Its definition in the repository and the separate assertion of abc do not establish it.

Here is the specialization. Use affine coordinates $X,Y$ with all marked values finite, take function field $L(X,Y)$, derivation basis $\partial_X,\partial_Y$, and Segre coordinates $1,X,Y,XY$ each multiplied by each member of a rational basis of $L$ starting with $1$. In every chart the ratios contain $L$ and give the usual affine chart over $L$. A single integer homogeneous equation of degree $r$ in these coordinates cuts out the union of the marked fibers. Indeed the product of the two marked binary forms has bidegree $(r,r)$, and one can absorb each coefficient into one factor by the chosen rational basis and clear denominators. Away from finitely many primes the truncated count in the definition is exactly the union count.

Choose $\alpha_0\in S,\beta_0\in T$. Take the list of log Jacobians of
$$
\left(\frac{X-\alpha}{X-\alpha_0},\frac{Y-\beta}{Y-\beta_0}\right),
\qquad \alpha\in S\setminus\{\alpha_0\},\quad
\beta\in T\setminus\{\beta_0\}.
$$
These are allowed with $m=1,k=0$ since both functions and their inverses are regular away from the marked divisor. On each chart multiplying by a sufficiently high power of its equation clears their poles. After clearing the common denominator in $X$ the first derivative factors are nonzero multiples of $\prod_{\delta\in S\setminus\{\alpha_0,\alpha\}}(X-\delta)$. They form a basis of polynomials of degree at most $r-2$ by evaluation at the $r-1$ points other than $\alpha_0$. The same holds in $Y$. Thus the list has projective height $(r-2)(h(P)+h(Q))+O(1)$ by the Veronese and Segre formulas. The original coordinates have height $h(P)+h(Q)+O(1)$. Apply the indicated inequality with $\epsilon=1$ and $L$ fixed. The finitely generated ring in its dense-open condition admits evaluation off the denominators of its generators. This gives (2).

## 2. The two wandering critical orbits

Write $P_i=\phi^i(c_1)$ and $Q_i=\phi^i(c_2)$.

**Lemma.** Suppose both critical orbits are infinite and disjoint. If there is no nonidentity geometric Möbius automorphism of $\phi$, then for every fixed shift $j\ge0$, $(P_n,Q_{n-j})$ eventually avoids every proper closed subset of $\mathbf P^1\times\mathbf P^1$. If there is such an automorphism, it is unique, defined over $K$, is an involution and interchanges the critical points.

**Proof.** Work geometrically. Put the critical points at $0,\infty$ so that $\phi=L(z^2)$ for a Möbius map $L$. Indeed a degree-two cover has a deck involution with these fixed points, hence $z\mapsto-z$. The two critical values $u,v$ are finite nonzero and distinct by the disjoint wandering assumption. Also $u\ne-v$ by exclusion of condition 2. The Möbius group preserving the critical pair and the critical value pair separately consists of the identity and $M:z\mapsto uv/z$. This follows by testing $z\mapsto az$ and $z\mapsto a/z$. Every automorphism belongs to that group. Uniqueness implies descent to $K$ by Galois invariance in the original coordinates.

Now suppose no such nonidentity automorphism exists. It suffices to treat $j=0$, since the image of a curve by $(1,\phi^j)$, with $1$ denoting the identity map, is still a curve. A curve containing infinitely many $(P_n,Q_n)$ dominates both factors. By the orbit consequence in [Genus growth in independent inverse images of a curve](../InverseImageGenus/InverseGenus.md) it is periodic. We show that all periodic irreducible curves dominant over both factors are graphs of iterates in one direction or the other.

First, $\phi^m$ has geometric monodromy equal to the automorphism group of the height-$m$ tree. Induct on $m$. The value $P_m$ is new and among points above it exactly $c_1$ ramifies, of local degree two. Indeed any ramification would come from a critical point at some intermediate step and yield a postcritical value of index at most $m$. All such values are distinct. Thus inertia gives a single transposition of siblings, trivial up to level $m-1$. Conjugation by the group projecting onto the preceding monodromy gives every sibling transposition, proving the induction.

Consequently the only intermediate fields of the cover are those obtained at the intermediate levels. In fact an invariant partition of the leaves has blocks given by common prefixes. For the block of a leaf take a second leaf in it at greatest tree distance. The stabilizer of the first leaf fills the entire opposite half of their common ancestor's subtree with members of the block. Using the stabilizer of the second fills the other half. No leaf farther away occurs. This proves the assertion by the correspondence between blocks and subgroups containing a point stabilizer. In particular every factorization $\phi^m=U\circ V$ has $V=\mu\circ\phi^i$ for a Möbius transformation $\mu$ and $U=\phi^{m-i}\circ\mu^{-1}$.

Take a multiple $k\ge3$ of the curve's period. The induced endomorphism $D$ on the normalization has degree $2^k$. The genus is at most one. In genus one $D$ is unramified. For a projection $f$ choose a point lying over $c_1$. Then $\phi^k f=fD$ and the local degree formula force ramification of $f$ at every positive $D$-iterate of that point. They are distinct because $c_1$ wanders, a contradiction. Thus the normalization is a line. Here and below juxtaposition of maps denotes composition.

Write $F=\phi^k$. We show that any projection satisfying $F f=fD$ is a left factor of some iterate of $\phi$ up to a change of parameter. If $f,D$ together generate the rational function field, the parametrization $(f(z),D(z))$ identifies the line birationally with the full pullback $F(X)=f(Y)$. Its degree over $X$ is already $\deg f$, the whole generic degree. At a point $z$ the local equation is, up to local coordinate changes, $u^a=v^b$ with $a=e_F(f(z))$ and $b=e_f(D(z))$. Normalizing gives
$$
e_f(z)=b/\gcd(a,b).
$$
Indeed each branch has $u$ of order $b/\gcd(a,b)$. Thus a ramification point of $f$ maps to a ramification point under $D$. Its branch value is preperiodic for $F$. All inverse images of such a value under all iterates of $F$ are unramified for those iterates, since all critical points of $F$ wander. The same pullback equation for one step, using the full pullback, shows that **every** inverse image of a branch value is another branch value. This contradicts finiteness unless there are no branch values. Then $\deg f=1$.

Otherwise write $f=f_1 W$, $D=D_1 W$ by Lüroth's theorem applied to their generated field, with $\deg W>1$. Then $F f_1=f_1(WD_1)=fD_1$. Repeat with $(f_1,WD_1)$. The projection degree strictly decreases until the preceding case applies. Chaining the identities gives $F^r f_r=fD_1\cdots D_r$ with $\deg f_r=1$. This proves the factor claim, including an initially linear projection.

After a common change of parameter the two projections now have the form $f=\phi^u,\ g=\phi^v\sigma$ with $\sigma$ Möbius and nonnegative integers $u,v$. Since $\phi^uD=\phi^{u+k}$ and $\phi^v\sigma D\sigma^{-1}=\phi^{v+k}$, the factorization result gives $D=\delta F$ and $\sigma D\sigma^{-1}=\delta'F$ for Möbius maps $\delta,\delta'$. Hence
$$
\phi^k\sigma=\tau\phi^k
$$
for a Möbius $\tau$. The intermediate fields of the two sides coincide. Equivalently, factoring $\phi^k=\tau^{-1}\phi^{k-i}(\phi^i\sigma)$ gives $\phi^i\sigma=\sigma_i\phi^i$ for every $i\le k$, with $\sigma_0=\sigma$. Thus $\phi\sigma_i=\sigma_{i+1}\phi$ for $i<k$.

Both $\sigma_1$ and $\sigma_2$ preserve each of the critical and critical value pairs, since they are interior terms in the chain. If $\sigma_1=M$, then $\sigma_2$ interchanges the critical values, so also equals $M$. This would make $M$ commute with $\phi$. Hence $\sigma_1$ is the identity. The image of the original curve by $(\phi,\phi)$ has parametrization $(\phi^{u+1},\phi^{v+1})$. This is a graph of an iterate and is fixed by the product map. Periodicity now forces the original curve to equal that graph, contradicting the disjointness of the two orbits. This proves the lemma.

## 3. Counting simple and simultaneous hits

Work in any fixed extension $L/K$ containing the critical points and all the chosen targets. Use projective congruences. For a prime $\mathfrak p$ the multiplicity of a hit $R\equiv S$ is the valuation of the determinant of local primitive homogeneous columns. Delete the finite set of primes of bad reduction, residue characteristic two and any further fixed finite set.

Write $H_i=\widehat h_\phi(c_i)$ so $h(P_n)=2^n H_1+O(1)$ and similarly for $Q_n$, by the usual degree formula and geometric series. Suppose $H_1>0$ and let $\beta$ be any point of $\phi^{-N}(t)$, including $N=0$. By tree regularity every iterated inverse set of $\beta$ has full cardinality. Assuming (1), the total weight of primes hitting $\beta$ simply at $P_l$ is
$$
2^l H_1+o(2^l).
\tag{3}
$$
Indeed fix $k\ge2$ and apply (1) to $P_{l-k}$ and $S=\phi^{-k}(\beta)$ in a fixed splitting extension. Outside a fixed finite set, reduction to any member of $S$ is equivalent to $P_l\equiv\beta$. Normalized counts descend since the final hit is defined over $L$. Hence the distinct-prime weight is at least $(1-3/2^k)2^lH_1-O_k(1)$. The weight with multiplicities is at most $2^lH_1+O(1)$ by the product formula. The weight of nonsimple hits is bounded by the difference between these two counts. Let $l$ tend to infinity and then $k$ tend to infinity. This proves (3).

In the disjoint wandering case without an automorphism, (2) gives for every fixed $j\ge0$,
$$
\operatorname{weight}\{\mathfrak p:P_n\equiv Q_{n-j}\equiv t\}=o(2^n).
\tag{4}
$$
Use the same inverse set $\phi^{-k}(t)$ on both axes and evaluate at $(P_{n-k},Q_{n-j-k})$. The lemma excludes the exceptional closed set eventually. The union count is at least
$$
(1-3/2^k)(2^nH_1+2^{n-j}H_2)-O_{k,j}(1).
$$
Subtract from the sum of the two individual upper bounds. The result follows as in (3).

## 4. Earlier hits and inertia

Choose $c_1$ wandering. If the two wandering orbits meet, choose their order so that $P_n=Q_{n+s}$ eventually with $s>0$, possible by exclusion of condition 2. We show that for every fixed $N$ and every $\beta\in\phi^{-N}(t)$ the weight of primes satisfying the following three conditions is
$$
2^{n-N}H_1+o(2^n).
\tag{5}
$$

* $P_{n-N}$ hits $\beta$ with multiplicity one.
* Neither critical point hits $t$ at any positive level less than $n$.
* $Q_n$ does not hit $t$.

The first condition implies that $P_n$ hits $t$ simply outside a fixed finite set. Indeed $\phi^N$ is unramified at $\beta$, so its local linear term there is a unit at all but finitely many primes.

For one orbit with $P_n\equiv P_m\equiv t$, $1\le m<n$, we also have $\phi^{n-m}(t)\equiv t$. All these equalities of reductions compare globally distinct points, by regularity and nonperiodicity. For each $m$ the weight is therefore $O(\min(2^m,2^{n-m}))$, hence negligible even on summation. If the second orbit is finite its hits use finitely many primes by regularity. If $P_n=Q_{n+s}$ eventually, use the one-orbit estimate on $Q$ at level $n+s$.

If the disjoint wandering orbits are exchanged by $M$ as in the lemma, then $P_n\equiv Q_m\equiv t$ with $m\le n$ implies $\phi^{n-m}(t)\equiv M(t)$. At $m=n$ the target points are distinct by exclusion of condition 4 and descent of $M$. For $m<n$ equality in characteristic zero would imply $\phi^{2(n-m)}(t)=t$. Thus the same estimate works. In the remaining case (4) controls all $m=n-j$ with $0\le j<J$ for fixed $J$. The sum over $1\le m\le n-J$ is $O(2^{n-J}+n)$ by the individual height bounds. Let $J$ tend to infinity. These exclusions applied to (3) give (5).

At any such prime outside a fixed finite set the first $n-1$ levels are unramified and split over the maximal unramified local extension. Indeed the reduction of $\phi^{n-1}$ above $t$ has distinct inverse images by the second condition and the chain rule. Lift them by Hensel's lemma. Exactly one parent $\alpha$ reduces to $\phi(c_1)$, and none reduces to $\phi(c_2)$. The lift $\alpha$ belongs to the branch of $\beta$ because $\phi^{n-1-N}(\alpha)$ reduces to $\beta$ and the level-$N$ points have distinct reductions. The local distance of $\alpha$ from $\phi(c_1)$ has valuation one, since $\phi^{n-1}$ is étale there and $P_n$ hits $t$ simply.

In critical coordinates $\phi=L_0(z^2)$, the two children of this parent thus require the square root of an element of valuation one, taking $c_1=0$. All other parents require square roots of units, already available in the maximal unramified extension. We have excluded primes where the coordinate changes or $L_0$ fail to have good reduction. Inertia supplies a single transposition of the two children, fixing every other vertex through level $n$.

## 5. From transpositions to index

The number of orbits cannot decrease with depth because the parent map is equivariant and surjective. If it is bounded, choose $N$ after which it is constant. Every deeper orbit of parents then lies above a unique level-$N$ orbit and is the entire inverse image of that orbit. Work over a fixed extension containing the level-$N$ points for (5). The resulting inertia elements are also elements of $G$.

For all sufficiently large $n$, (5) supplies at least one transposition over each level-$N$ point. Conjugate under $G$ to reach every parent at level $n-1$. Thus at every sufficiently high step the kernel of the restriction of the image to the preceding level is the full elementary abelian group of sibling exchanges. The finite-level indices stabilize. Since $G$ is closed, it has that finite index in the full tree automorphism group.

Conversely a closed finite-index subgroup is open and therefore contains the pointwise stabilizer of some finite level. It has boundedly many orbits on all levels. This proves the theorem.

The argument distinguishes two issues. The surface estimate is used solely to bound simultaneous prime hits of disjoint wandering critical orbits without a symmetry. Eventual stability is used solely in the last conjugation step. In particular the line estimate already gives the transposition asymptotic without a surface hypothesis in the other three cases.

