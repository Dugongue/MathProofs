# Isogeny degrees over totally p-adic fields for every algebraic anchor

Fix a prime $p$. Let $R_p$ consist of algebraic numbers all of whose conjugates are in $\mathbb Q_p$. Write $O(a)$ for the geometric isogeny orbit of an elliptic $j$-invariant $a$ and $N(a,z)$ for the least isogeny degree.

**Theorem.** For every non-CM algebraic $a$ there is a computable $C_{a,p}$ such that

$$
N(a,z)\le C_{a,p}[R_p(z):R_p]\qquad(z\in O(a)). \tag{1}
$$

In particular for **every algebraic anchor**, including CM, the points of bounded degree over $R_p$ in its orbit can be listed effectively. This removes the local embedding hypothesis from the [earlier totally p-adic argument](../TotallyPadicFieldsAndAlgebraicIsogenyOrbits/).

**Logical consequence.** Assume [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1 and the construction for powers in §§3 and 8](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). For every fixed finite nonempty set $S$ of rational primes the complex field with the predicate $\bigcap_{p\in S}R_p$, all algebraic constants and **all** orbit predicates $O(a)$ for algebraic $a$ has decidable first-order theory.

The degree estimate is unconditional. The logical application is a written implication. The main issue in (1) is that local conjugation may carry the given curve to a different curve in its isogeny class. We show that scalar action on all prime-to-$p$ rational Tate modules, even after identifying those curves by isogenies, would force a forbidden local $p$-isogeny.

## Local conjugation and commutators

Fix $\overline{\mathbb Q}\hookrightarrow\overline{\mathbb Q}_p$, write $D_p$ for its decomposition group, $I_p$ for inertia, and choose an arithmetic Frobenius lift $\delta$. Let $E$ over $\overline{\mathbb Q}$ have invariant $a$. Use a finite Galois field $F/\mathbb Q$ containing its coefficients and the finite list of further data below. For $g\in G_F$ and $\gamma\in D_p$,

$$
\gamma g\gamma^{-1}g^{-1}\in G_{FR_p},
$$

since $F$ and $R_p$ are Galois and $\gamma$ fixes $R_p$.

If some $E^\gamma$ is not geometrically isogenous to $E$, apply [Lombardo's product open image theorem](https://arxiv.org/abs/1501.04600) to $E,E^{\gamma^{-1}}$ over $F$. Its explicit index bound $I$ in the equal-determinant group implies that $G_F$ realizes any elementary unipotent with entry in $I!\widehat{\mathbb Z}$ on $E$ and the identity on $E^{\gamma^{-1}}$, by the coset action. Thus the displayed commutators act on $E$ by the inverse unipotents. On primitive lines modulo $N$ they give an orbit of size at least $N/I!$ by taking a basis starting with a primitive lift of the line generator. This proves (1) in that case. Indeed cyclic kernels of the same order give distinct quotient invariants for non-CM $E$, since homomorphisms to a fixed isogenous curve form a rank-one free group. A least isogeny has cyclic kernel.

Suppose henceforth the whole local group preserves the isogeny class. Choose, for each of the finitely many conjugate models in this local orbit, one isogeny $\phi_\gamma:E^\gamma\to E$, taking the identity for $E$ itself. Include their definitions in $F$. All these data are effective by decomposition groups in finite extensions, [Gaudron and Rémond's isogeny bound](https://arxiv.org/abs/1105.1230) and algebraic kernel enumeration.

The operator $T_\gamma=\phi_\gamma\gamma$ is integral on the Tate modules and invertible on the rational Tate modules. Modulo scalars it gives a continuous projective action of $D_p$ at every prime, since two isogenies between the same curves are rational multiples of one another. If $g\in G_F$ has matrix $U$ on $E$, then $\gamma g\gamma^{-1}$ acts by $T_\gamma U T_\gamma^{-1}$ because it fixes $F$ and hence $\phi_\gamma$. We need sufficiently nonscalar operators, first away from $p$ and then at $p$.

## The prime-to-p obstruction

If $E$ has potentially multiplicative reduction, work over a finite local extension giving split multiplicative reduction and defining $E$. A Frobenius lift of this extension fixes $E$ and its Tate curve representation at $\ell\ne p$ has eigenvalues $1,p^f$, where $f$ is the residue degree. Thus the characteristic discriminant is the fixed nonzero integer $(p^f-1)^2$ at every such $\ell$. The local extension can be found by seeking split multiplicative reduction over finite extensions.

Assume potentially good reduction. For $\gamma\in I_p$ or $\gamma=\delta$ the operator $T_\gamma$ on all prime-to-$p$ Tate modules is induced on the geometric special fiber by an endomorphism of degree

$$
D_\gamma=\deg(\phi_\gamma)\quad(\gamma\in I_p),\qquad
D_\delta=p\deg(\phi_\delta).
$$

Indeed take a good model over a finite extension. Over a common extension with its conjugate, the isogeny extends between the good models and reduces to an isogeny of the same degree. Local Galois transport acts on reductions by the identity on residue coordinates for inertia and by the relative $p$-power Frobenius for $\delta$. Compose with the reduced isogeny and use the identification of prime-to-$p$ torsion under good reduction. These are standard facts of [elliptic curve reduction theory](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf).

The integral trace $a_\gamma$ thus satisfies $a_\gamma^2\le4D_\gamma$. Equality forces the endomorphism to be a scalar, since its quadratic equation then has a repeated rational root and the rational endomorphism algebra of an elliptic curve is a division algebra. We prove that strict inequality occurs for at least one of these operators.

Suppose all are scalar. Then all of $D_p$ acts projectively trivially on each prime-to-$p$ rational Tate module after identifying conjugate curves by isogenies. This follows from the projective action and the topological generation of $D_p/I_p$ by Frobenius. Moreover every $\deg\phi_\gamma$ for $\gamma\in I_p$ is a square, while $\deg\phi_\delta$ is $p$ times a square.

### A fixed edge in the isogeny class

We recall the elementary graph description. At each prime $\ell$ take the tree of homothety classes of lattices in the rational $\ell$-adic Tate module of $E$, with adjacent lattices related up to scaling by an inclusion of index $\ell$. The isogeny class of a non-CM curve is identified with the restricted product of these vertex sets, using the original lattices at almost all primes. To see this, pull back the integral Tate lattices of an isogenous curve by a rational isogeny. The choice is immaterial up to homothety by the rank-one homomorphism property. Conversely each local class has a unique representative containing the original lattice with cyclic quotient, by elementary divisors. These quotients correspond to finite cyclic subgroups in the local torsion, and their product gives the required quotient curve. The same description based at any vertex shows that the distance to another vertex in the $\ell$-tree is the $\ell$-valuation of the least isogeny degree. In particular a single edge in one factor is an $\ell$-isogeny.

Conjugation preserving the class acts on the factors by tree automorphisms. Indeed it preserves every prime-specific adjacency and hence the equivalence relation of being connected by edges at the other primes. Each original vertex has finite orbit and almost all are fixed, since the curve has finitely many conjugates. In each tree the convex hull of this finite orbit has a center which is a vertex or an edge, preserved by the group. The action on the two vertex types of a tree is given by distance parity, here $v_\ell(\deg\phi_\gamma)$ modulo two since changing isogeny multiplies the degree by a rational square.

Under our scalar assumption inertia preserves types everywhere. Frobenius interchanges types exactly at $p$. Thus at every $\ell\ne p$ we can choose a fixed vertex, using the original ones almost everywhere. At $p$ the center must be an edge, fixed pointwise by inertia and exchanged by Frobenius. Together these choices give two adjacent $j$-invariants fixed by inertia and the square of Frobenius. They both belong to the unramified quadratic extension $L/\mathbb Q_p$.

### Good supersingular reduction gives a contradiction

Take a curve $E_0/L$ with the first invariant. The edge gives a Galois-stable cyclic subgroup of order $p$, since the second invariant is fixed and the cyclic kernel is unique. The projective action on every prime-to-$p$ Tate module of $E_0$ is trivial over $L$. Indeed transport by an isogeny from $E$ to $E_0$ identifies the projective actions, the choices differing by rational scalars. Here the curves can be chosen with algebraic coefficients using the two algebraic invariants.

Fix one $\ell\ne p$. The inertia scalars on this Tate module are signs because the determinant is cyclotomic and unramified. Their quadratic character extends to the local Galois group over $L$. It is conjugation invariant, and a Frobenius lift splits the procyclic unramified quotient, so one may assign that lift sign one. Twist by the character. The cyclic subgroup remains stable, and the twist has good reduction by Néron–Ogg–Shafarevich. Its Frobenius is still scalar and has determinant $p^2$, hence trace $\pm2p$. The reduction is supersingular.

Over the unramified field $L$ this is impossible for a stable cyclic subgroup of order $p$. A generator would be defined over an extension of degree at most $p-1$. Every nonzero $p$-torsion point reduces to zero in the supersingular case. Its formal parameter $t$ must satisfy

$$
v_p(t)=1/(p^2-1).
$$

Indeed in $[p](T)$ the linear coefficient is $p$, the coefficients through degree $p^2-1$ are divisible by $p$ except for the already specified linear term, and the coefficient of degree $p^2$ is a unit by formal height two. For positive valuation, cancellation requires $1+v_p(t)=p^2v_p(t)$. This ramification denominator exceeds $p-1$, including at $p=2$. Compare the [unramified supersingular obstruction in Dokchitser and Dokchitser, Lemma 8.3](https://www.ams.org/tran/2015-367-06/S0002-9947-2014-06271-5/S0002-9947-2014-06271-5.pdf#page=18).

This proves the required strict inequality. We need not identify the successful inertia element algorithmically. The product $B$ of the absolute values of all nonzero integers $a^2-4D$ with $|a|\le2\sqrt D$ for the finite possible degrees above is effective and divisible by the successful discriminant. In the multiplicative case use $(p^f-1)^2$ instead.

## The operator at p

Some $\gamma\in D_p\cap G_F$ acts nonscalarly on the $p$-adic Tate module. Here is a direct local justification. Pass to a finite local extension over which the curve has good or split multiplicative reduction. In the multiplicative case the Tate representation has distinct diagonal characters on inertia, the cyclotomic and trivial characters. In the good ordinary case the étale quotient of the $p$-divisible group is unramified and has rank one, while the determinant is cyclotomic. In either case scalar action is impossible.

In the good supersingular case choose compatible primitive points of orders $p^r$ with formal parameters $t_r$. The positive valuations $s_r=v_p(t_r)$ decrease to zero. Indeed $[p](t_{r+1})=t_r$ implies $s_r\ge\min(1+s_{r+1},2s_{r+1})$, excluding a positive limit. Once $s_{r+1}$ is sufficiently small, the term of degree $p^2$ is uniquely minimal in valuation, since the lower coefficients lie in the maximal ideal and the higher coefficients are integral. Thus $s_r=p^2s_{r+1}$ eventually. The denominators of $s_r$ then grow at least as a positive constant times $p^{2r}$. Scalar action would define every order-$p^r$ point over an extension of degree at most $\varphi(p^r)$ of the fixed local field, contradicting the required ramification.

It follows that a search through $E[p^k]$ for a nonscalar element of the local image terminates. This is an effective test in finite division fields using the decomposition group at the fixed place. Take $k$ at the first success. All these local calculations can use compatible choices of places in finite Galois extensions.

## From nonscalar operators to the linear bound

By [Lombardo's open image bound](https://arxiv.org/abs/1403.3813) choose $m$ the factorial of an index bound for the adelic image over $F$. We use two sets of primes, $J_1=\{\ell:\ell\ne p\}$ and $J_2=\{p\}$. On $J_1$ use the successful operator above and $B_1=B$. On $J_2$ use the nonscalar local element and $B_2=p^k$. In any integral adelic basis, writing each operator as $\begin{pmatrix}a&b\\ c&d\end{pmatrix}$, we have on its respective set

$$
\min(v_\ell(c),v_\ell(b),v_\ell(d-a))\le v_\ell(B_i).
$$

For $J_1$ this follows from the nonzero discriminant $(a-d)^2+4bc$ and for $J_2$ from nonscalarity modulo $p^k$.

In a basis $v,w$ starting with a primitive lift of a kernel generator, replace $v$ by $v+t w$, choosing $t$ independently at each prime from $0,m,-m$. The new lower left entry is $c+(d-a)t-bt^2$. The three values recover $c,2m(d-a),2m^2b$ up to signs by integral combinations. Hence we can arrange that the lower left entry $c_i$ of the operator on $J_i$ satisfies

$$
v_\ell(c_i)\le v_\ell(2m^2B_i).
$$

This change of line is realized by $G_F$ and preserves the size of its $G_{FR_p}$-orbit by normality.

For each $i$ use elementary unipotents $U_t$ fixing $v$ and sending $w$ to $w+mtv$ at the primes of $J_i$, with identity elsewhere. They are realized in $G_F$ by the coset argument. The commutators with the corresponding local operator $T_i$ act on $v$ by

$$
T_i U_t T_i^{-1} U_t^{-1}v
=v-\frac{mtc_i}{\det T_i}T_i v
$$

on $J_i$ and fix the other prime factors. For two integer choices $t,t'$ the determinant of the resulting vectors is up to sign $m(t'-t)c_i^2/\det T_i$. The operator is integral, so the valuation of its determinant is nonnegative. If the output lines agree modulo the $J_i$-part $N_i$ of $N$, then

$$
N_i\mid m(2m^2 B_i)^2(t'-t).
$$

We get at least $N_i/(m(2m^2B_i)^2)$ different lines on this part. The actions have disjoint prime supports and belong to $G_{FR_p}$, so the bounds multiply. This proves (1) with a computable constant.

## Consequences

Use modular polynomials through the bound (1) for non-CM anchors and the [ring class calculation for all CM anchors](../TotallyPadicFieldsAndAlgebraicIsogenyOrbits/) otherwise. Exact relative degrees are computed by the normal closure of a decomposition group in a finite Galois field containing the candidates. Thus every orbit permits effective bounded-relative-degree enumeration over $R_p$, and hence over the smaller intersection field, using the appropriate decomposition groups together for exact filtering.

The logical conclusion follows by the separation argument of the linked paper. Its only anchor restriction was the bounded-relative-degree enumeration step. The assumed optimum bound leaves finitely many modular products with such constants after specializing arithmetic coordinates. This separates all mixed polynomial traces into finite unions of rectangles. Countability eliminates ordinary complex quantifiers by the generic case and finite root searches. The arithmetic domain theory is decidable by [Fehm, Theorem 1.1 with $e=0$](https://arxiv.org/abs/1408.4234), and the orbit side by the modular product calculation.
