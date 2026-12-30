# A common degree nine for adelic descent on products of cubics

Let $X=\prod_{i=1}^s X_i$ over $\mathbb Q$, with $X_i$ smooth projective cubic hypersurfaces of dimension at least two. Write $U_N$ for the space of unordered configurations of $N$ distinct geometric points on $X$. Thus this is a **single** symmetric quotient, with the same permutation acting on every factor.

**Theorem.** If $9\mid N$ then $U_N$ has an adelic point surviving étale Brauer–Manin descent. If every surface factor is everywhere locally soluble over $\mathbb Q$, $3\mid N$ suffices. No solubility hypotheses are needed on the higher-dimensional factors. In either case the local ordering algebras may be taken from a single degree-$N$ field $K/\mathbb Q$ with full symmetric group, disjoint in normal closure from any specified finite extension. One can require all projections to have distinct geometric entries at every place. There are infinitely many such choices of $K$ with jointly disjoint normal closures. The improvement for locally soluble surfaces is proved in §5.

More precisely one can ensure
$$
 X(\mathbb A_K)^{\operatorname{Br} X_K}\ne\varnothing.
$$
This is an unconditional assertion about adelic points, independent of any conjecture on sufficiency. We prove it before drawing the conditional rational-point consequence.

## 1. A local splitting lemma

Over a nonarchimedean local field $k$ of characteristic zero, every cubic form in at least four variables has a nonzero zero over the **unramified cubic extension**. In the anisotropic case a binary restriction already defines that extension.

Let $f$ be anisotropic on $V$, and normalize $v(k^\times)=\mathbb Z$. Each restriction to a two-space is an irreducible binary cubic, defining either an unramified or a totally ramified cubic field. If they are all totally ramified, put $w(x)=v(f(x))$ for $x\ne0$ and $w(0)=+\infty$. For independent $x,y$ write
$$
 f(sx+ty)=f(x)\operatorname{Norm}_{L/k}(s+t\alpha)
$$
by factoring the binary form. As $L/k$ is totally ramified with residue degree one, valuation of the norm equals normalized valuation upstairs. Hence $w(x+y)\ge\min(w(x),w(y))$. If $w(x)=w(y)$ then $\alpha$ is a unit and its residue lies in the base residue field, so $w(y-\lambda x)>w(x)$ for a suitable integral $\lambda$. Both conclusions also hold for dependent nonzero vectors by homogeneity.

Thus $V_i=\{x:w(x)\ge i\}$ are lattices and $V_i/V_{i+1}$ has residue dimension at most one. Indeed $w$ is bounded above and below on the compact unit sphere for a coordinate sup norm, and $w(ax)=w(x)+3v(a)$, which gives the lattice inclusions and scalar action. The residue cancellation proves the dimension assertion. But $V_3=\pi V_0$ for a uniformizer $\pi$. The three successive quotients have combined dimension $\dim_k V\ge4$, a contradiction.

## 2. Choosing the same field for all the factors

We record the Brauer bookkeeping. Geometrically the product is simply connected with vanishing Brauer group and free finitely generated Picard group, the direct sum of those of the factors. For surfaces use geometric rationality and the blowup description. For larger dimensions use Lefschetz and Kummer. For the product use vanishing of the Picard varieties, the product formula for fundamental groups and Künneth in degree two with finite coefficients (there are no degree-one terms). In particular the higher-dimensional factors have trivial Picard action on a single hyperplane generator.

Choose a finite Galois field $D$ splitting the Picard action, enlarged to contain the prescribed constants. For any $K$ disjoint from $D$, restriction from $X$ supplies every class of $\operatorname{Br} X_K$ modulo constants, and one can use sums of factor classes. Indeed Hochschild–Serre identifies the quotient by the image of constant classes with $H^1$ of the geometric Picard module, using $H^3(k,\overline k^\times)=0$ over number fields. Inflation-restriction computes this $H^1$ on the same finite Galois group because a trivial action on a free lattice gives no continuous homomorphisms from the kernel. These groups are finite. We only need representatives of generators on surface factors. See also the standard Brauer formalism in Colliot-Thélène and Skorobogatov, *The Brauer–Grothendieck Group*.

Choose a finite set $S$ of rational primes outside which all factors have smooth proper models, the chosen representatives extend and all factors have points over the local base fields. The last condition follows from Lang–Weil and smooth lifting. Outside $S$, evaluations of the representatives at points over all finite local extensions vanish by properness and vanishing of the Brauer group of the ring of integers. In the case where every surface has a rational point, subtract the values there to normalize the representatives.

Choose a totally real degree-$N$ field $K$ with normal closure disjoint from $D$, group $S_N$, and for each $v\in S$ impose
$$
 K\otimes\mathbb Q_v\simeq L_v^{\,N/3},
$$
where $L_v$ is the unramified cubic extension of $\mathbb Q_v$ and the right side is a product of fields. Use the generic monic polynomial of degree $N$ with the ordering cover, adjoining $D$ to its constants. The geometric ordering cover is integral by the independent root parameters. At each finite place choose distinct irreducible polynomials for the same local field using distinct primitive elements. At infinity prescribe distinct real roots. These are open conditions on coefficients by stability of separable local algebras. Hilbert irreducibility with weak approximation gives the required joint group. Repeat after adjoining previous normal closures.

## 3. Cancelling every evaluation

Every factor has a point at every place of $K$ by §1, the choices outside $S$, and odd degree of the equation over the reals. If all surfaces have a rational point, use it at every place for that factor. There are no higher-dimensional classes to cancel. This proves the assertion for $3\mid N$ in that case.

Now let $N=9m$. On each surface fix a global transverse line section $h_i$, a zero-cycle of degree three. For a chosen class $\beta$ on it, write $c_v$ for the local invariant of its evaluation on $h_i$ over $\mathbb Q_v$, with residue-field corestrictions understood. The sum of the $c_v$ is zero by global reciprocity and $c_v=0$ outside $S$ and infinity.

At each $v\in S$, group the $3m$ copies of $L_v$ into triples. In each triple use the three points of one completely split transverse line section over $L_v$. Such a section exists because local points are Zariski dense by smoothness, a general pair spans a transverse secant, and the third point is rational over the same local field. All line sections are rationally equivalent as intersections of hyperplanes. Brauer evaluation on zero-cycles factors through rational equivalence, so the sum for this triple is the invariant of $h_i$ after restriction to $L_v$, namely $3c_v$. This works for all classes simultaneously. The total contribution above $v$ is $3m c_v$. At infinity group the $9m$ real factors into $3m$ triples and use a real split section in each, again giving $3m c_\infty$. The global sum vanishes for every representative. Constants vanish by reciprocity over $K$. Taking products proves the assertion.

## 4. Descent to unordered configurations

Let $Y=\operatorname{Res}_{K/\mathbb Q}X_K$. Over the algebraic closure this is $X^N$ with the natural permutation action on its factors. It has trivial geometric fundamental group and geometric Brauer group by the same argument as for $X$. Its geometric Picard module is induced from that of $X_K$. Pullback by evaluation over $K$ followed by corestriction to $Y$ induces the Shapiro isomorphism on the algebraic Brauer groups modulo constants. Explicitly, after base change the evaluation selects the identity component of the product and corestriction sums its translates. On Picard-valued cocycles this is the inclusion in the identity summand followed by transfer, inverse to restriction and projection in Shapiro's lemma. On local points the resulting invariant is the sum over places above the base place. Thus §3 gives a Brauer-orthogonal adele of $Y$.

Remove all diagonals where two conjugates agree in **any** projection. Their codimensions are at least two. Purity preserves the Brauer group and geometric simple connectivity on this open $Y^\circ$. At the finitely many relevant places perturb the local points to this open, preserving all evaluations by local constancy and finiteness modulo constants. At almost all remaining primes choose integral points of the open by Lang–Weil and smooth lifting, after spreading out its geometrically integral model and the finite list of classes. This gives an actual adele on the open. Every finite étale torsor there is pulled back from the ground field by the fundamental group sequence. A constant twist gives a section, so the adele survives étale Brauer–Manin descent by functoriality. The map $Y^\circ\to U_N$ sending a tuple to its unordered conjugates gives the asserted adele. Its ordering algebras are the prescribed ones by construction.

## 5. When degree three suffices

Let $T$ be the set of rational places at which at least one factor lacks a point. It consists of finitely many finite places. For the degree-three assertion, impose the unramified cubic copies only on $T$, and impose complete splitting at $S\setminus T$. Keep the real and disjointness requirements. Suppose that each surface satisfies at least one of the following conditions.

* It is everywhere locally soluble over $\mathbb Q$.
* Its Brauer group modulo constants has no nonzero element killed by three.
* At every $v\in T$ it admits a line section defining the unramified cubic field over $\mathbb Q_v$.

The third condition is automatic for a surface lacking a local point at every place in $T$, by §1. In particular the criterion covers the case when all factors lacking local points have the same set of bad places, as well as the case when only higher-dimensional factors lack local points.

For the third condition, write $N=3m$. Above $T$ use the point of the indicated section in each of the $m$ copies of the unramified cubic field. The invariant at each copy is exactly $c_v$ by corestriction, since this point as a closed point over the base represents $h_i$. At the other places of $S$ and at infinity take $m$ split triples as in §3. All contributions are $m c_v$, giving zero global sum.

For the other two conditions use [Rivera and Viray, Lemma 3.3](https://arxiv.org/abs/2111.03546) **over $K$**. The surface has local points everywhere over $K$. If it is obstructed, a single class $\alpha$ killed by three obstructs. By §2 its class modulo constants is the restriction of a class represented by $\beta$ over $\mathbb Q$, with $3\beta$ constant, since restriction on the quotients is an isomorphism. Under the second condition this already makes $\alpha$ constant, which is impossible. Under the first condition choose an adele over $\mathbb Q$ and denote its invariant sum against $\beta$ by $b$. Reciprocity gives $3b=0$. The base-changed adele has invariant sum $Nb=0$ against $\alpha$, again impossible. This argument under the first condition works for **every** extension of degree divisible by three disjoint from the Picard splitting field. Choose orthogonal adeles factor by factor, then use §§2 and 4.

## 6. The exact test away from three

For $3\nmid N$, the following are equivalent without any assumption of Brauer–Manin sufficiency.

1. Every factor has an adelic point orthogonal to its Brauer group over $\mathbb Q$.
2. $U_N$ has an adelic point surviving étale Brauer–Manin descent.
3. $U_N$ has an adelic point orthogonal to $\operatorname{Br}(U_N)[3]$.

For the first implication choose a totally real degree-$N$ field with the disjointness and full group conditions, using $\mathbb Q$ for $N=1$. Base change the given adeles. Each invariant sum for a restricted class is multiplied by $N$, so §§2 and 4 apply. The second implication is immediate.

For the converse choose a local field factor of degree prime to three in the degree-$N$ algebra at each place. Coray's local theorem gives local points on every factor over the base. The higher-dimensional factors have only constant Brauer classes. For an obstructed surface, [Rivera and Viray, Lemma 3.3 and Proposition 2.3](https://arxiv.org/abs/2111.03546) give a class killed by three with constant local invariants of nonzero sum. At points over finite extensions the values are multiplied by the local degree. Pull back along evaluation on the universal marked point of a configuration and corestrict along its finite étale projection to $U_N$. This gives a class killed by three with invariant sum multiplied by $N$, still nonzero. See [the configuration obstruction](../CubicArithmetic/Configurations.md) for the local references and formula.

Assuming Theorems I and II of the Astra manuscript over $\mathbb Q$, condition 1 is then equivalent to rational solubility of all factors. In this range it is also equivalent to the Hilbert property on every nonempty open of $U_N$, by [JointFields](JointFields.md) with no line-section factors. Under the hypotheses of §5 the adelic criterion for **all** degrees therefore becomes "$3\mid N$ or every factor is rationally soluble". Theorem III then decides it. For degrees divisible by three, the rational-point question still needs separate treatment.

## 7. Scope of the rational consequence

If Brauer–Manin sufficiency for cubic surfaces and the Hasse principle for higher-dimensional smooth cubics hold **over the degree-$N$ fields constructed above**, then the factors have simultaneous points over these fields. By [the twisting and moving argument](JointFields.md), on every nonempty open of $U_N$ the rational configurations with full symmetric group and the disjointness requirement are then nonthin. For any finite list of covers add their component fields to $D$ before choosing $K$. This bound on $N$ is independent of the number of factors.

The [Astra cubic manuscript, Theorems I–II](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf) states the relevant principles over $\mathbb Q$. We do not apply those statements over $K$. The unconditional rational construction in [JointFields](JointFields.md) has a different degree bound.
