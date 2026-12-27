# The complete invariant of exact integral tensor catalysis over characteristic-zero domains

For a characteristic-zero domain $R$ put $F=\operatorname{Frac}R$. Choose an embedding of $\overline{\mathbb Q}$ into an algebraic closure of $F$ and set
$$
 T_R=\{\alpha\in\overline{\mathbb Q}:\alpha\text{ is integral over }R\}.
$$
Write $\mathcal C(R)$ for the ordered pairs of finite integer three-tensors admitting exact restriction with a nonzero finite catalyst over $R$. That is, three site maps over $R$ send $X\boxtimes K$ to $Y\boxtimes K$ with $K\ne0$. Dimensions are arbitrary finite positive integers. The catalyst is returned entry by entry. Unequal formats can be padded by zeros.

**Classification theorem.** For any two characteristic-zero domains $R,S$ the following are equivalent.

1. $\mathcal C(R)\subseteq\mathcal C(S)$.
2. The same inclusion holds when testing only pairs of binary tensors.
3. Every polynomial in one variable over $\mathbb Z$ with a root in $T_R$ has a root in $T_S$.
4. Some $\sigma\in\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$ satisfies $\sigma T_R\subseteq T_S$.

Equality of the conversion theories is equivalent to conjugacy of the rings $T_R,T_S$. In particular **one has $\mathcal C(R)=\mathcal C(T_R)$**. No finite generation, normality or Noetherian assumption on the original domains is needed. This concerns tensors with integer entries, with no claim for arbitrary coefficients in either domain.

We use [Rumely's local-global theorem](https://math.uchicago.edu/~shmuel/lg-readings/Rumley.pdf), the pencil construction of [Barez](https://hexagonmath.org/2612.06915v1) as detailed in [the prime-support proof](Tensor.md), and the arithmetic setting of [Liu and Liu](https://hexagonmath.org/2612.09147v1). The important distinction from bounding a catalyst in advance is that descent can increase its dimensions.

## 1. Removing transcendental coefficients

We first prove a specialization fact. A finite system of integer polynomial equations having a solution in $R$ has a solution in $T_R$. The converse is not required.

For the given solution tuple $a$, let $V$ be its locus over $\overline{\mathbb Q}$, cut out by the prime ideal of all polynomials vanishing at $a$. Choose a number field $E$ defining this geometrically irreducible affine variety. At each finite prime $\mathfrak p$ of $E$ say that the place is bad if $V$ has no integral point over an algebraic closure of the completion, with the extended valuation. Only finitely many places are bad by taking any algebraic point.

At a bad place necessarily $\mathfrak p R[\mathcal O_E]=R[\mathcal O_E]$. Otherwise take a maximal ideal over $\mathfrak p$, localize there and dominate the resulting local domain by a valuation ring of its fraction field. Extend the valuation to the ambient algebraically closed field. It induces the $\mathfrak p$-valuation on $E$ up to normalization, and all coordinates of $a$ are integral for it. By quantifier elimination for algebraically closed valued fields this implies that $V$ has an integral point over $\overline{E_{\mathfrak p}}$: the existential formula with the valuation ring predicate and coefficients in $E$ has the same truth value in the two algebraically closed valued extensions. Higher rank of the first valuation causes no difficulty. This contradicts badness.

Use finiteness of the ideal class group to choose for each bad prime a generator of a positive power of that prime ideal. Its inverse belongs to $R[\mathcal O_E]$ by the preceding paragraph and is therefore integral over $R$. Let $c$ be a product of sufficiently high powers of these generators so that $cV$ has integral points at the bad places too, using the chosen algebraic point. All good places stay good. Rumely's theorem on the geometrically irreducible affine variety $cV$ supplies a point over the ring of all algebraic integers. Divide by $c$. Since $1/c\in T_R$, the result lies in $T_R$ and solves the original system.

Apply this fact to the three site maps of an existing conversion with the given catalyst format. The equation is homogeneous linear in the catalyst entries. Existence of a nonzero kernel over a field is expressed by vanishing of the full column minors. These equations on the site maps hold over $R$ and specialize to $T_R$. Over the fraction field of $T_R$ take a nonzero kernel vector and clear its denominators. Thus $\mathcal C(R)\subseteq\mathcal C(T_R)$.

## 2. Returning from integral extensions without freeness

Suppose site maps with entries integral over $R$ admit a nonzero catalyst over an extension field. Adjoin their finitely many entries to $R$ to get a module-finite algebra $A$ inside the field. Take generators $a_1,\ldots,a_t$ for the module, including 1. For each entry $b$ choose a matrix $M_b$ over $R$ satisfying
$$
 M_b(a_1,\ldots,a_t)^\top=b(a_1,\ldots,a_t)^\top .
$$
This uses only expressions of $ba_i$ in the generators. The matrices need not form a ring representation. Replace each site map entry by its block $M_b$. Over the extension field these maps work with the old catalyst tensored with the third tensor power of the common eigenvector, since the three actions are on separate sites. The resulting homogeneous linear system on this larger catalyst has coefficients in $R$ and nonzero kernel over the extension. Hence it has nonzero kernel over $F$, by minors, and over $R$ by clearing denominators. This proves the opposite inclusion and gives (4) implies (1) since integer tensors are fixed by the Galois action. Clearly (1) implies (2).

## 3. Testing one algebraic number by a binary pair

For a nonconstant integer polynomial $f$ construct the marked pair $A,B$ of [Tensor, §§1 and 3](Tensor.md) for a single variable satisfying $f(Z)=0$. Use the binary arithmetic circuit slices there with unit, ties, repetitions and markers, without the corner trick or the extra $J_2$. If $f$ has a root in $T_R$ then the scalar circuit gives a conversion over $T_R$, hence a catalytic conversion over $R$. We prove the converse for every $R$.

By Section 1 take a witness over $T_R$. All entries lie in a number field $E$. Carry out the first-exit argument of the cited proof over $E$ instead of $\mathbb Q$. It uses only ranks, hyperplane avoidance and characteristic zero at this step. Choose the initial minimum-rank matrix $w$ in the slice space with algebraic-integer entries by scaling. The exit time, the iterated sandwich and the matrices $w,w'$ are now fixed **over this field**. For every finite place where the witness entries are integral we may use the integral extraction there, over the discrete valuation ring $\mathcal O_{E,\mathfrak p}$. Indeed the saturated slice lattice and the lattice generated by the original slices are free, the residue quotients are finite, and all the Smith and recurrence arguments apply verbatim. The anchor orbit remains integral since the saturated lattice is preserved. Thus the normalized circuit matrices there are integral over the local ring.

We detail why this gives a **single** eigenvalue integral at all these places. In the iterated sandwich write $U_0,V_0$ for the rectangular auxiliary matrices on the source and target before Smith reduction. Work first over $E$. The output space of $U_0$ can be reduced intrinsically to $\operatorname{im}U_0$, and its input space to the quotient by $\ker U_0$. Likewise for $V_0$. Choose bases for these four spaces. In the left multiplier restrict source columns to $\operatorname{im}U_0$ and project target rows onto $\operatorname{im}V_0$ along any complement. On the right use the quotient and any section. This gives the compressed sandwich of the cited proof.

In fact on the **core-to-core** left blocks no choice of target projection is needed. To see this, also retain the rows annihilating $\operatorname{im}V_0$ at the core output in the left multiplier, so that the corresponding right-hand sides vanish. After the marker comparison the compressed core right block at index zero, $Q_0$, is invertible, and the compressed marker-to-core block $Q_{21}$ vanishes in the notation of that proof. The bare anchor then forces the extra rows at source core index zero to vanish on $\operatorname{im}U_0$. The tie at index $i$ forces the extra rows at source core index $i$ to vanish there too, since the other term passes through index zero. Thus each left core block intrinsically maps $\operatorname{im}U_0$ into $\operatorname{im}V_0$. The normalized variables $P_0^{-1}P_i$ are consequently intrinsic endomorphisms of $\operatorname{im}U_0$, changing only by simultaneous similarity with the basis. This also follows by retaining all target rows when reading the anchor and ties.

In particular the normalized variable $Z$ has a fixed characteristic polynomial and $f(Z)=0$. Any eigenvalue $\alpha$ is a root of $f$ integral at **every** extension of every place where the witness entries were integral, by the local characteristic polynomials.

For completeness, every prime where a witness entry has a pole becomes a unit ideal in the ring generated by those entries and $\mathcal O_E$. Indeed for such an entry $b$, the fractional ideal $\mathcal O_E+b\mathcal O_E$ contains $\mathfrak p^{-1}$ by the valuation description of fractional ideals. Hence that ring contains the full ring of integers localized away from the finite list of pole places, meaning functions allowed poles only on that list, by products of inverse ideals. This ring lies in $T_R$. The coefficients of the minimal polynomial of $\alpha$ over $E$ are integral outside the same list by the assertion for all extensions of the good valuations. Thus $\alpha$ is integral over $T_R$ and belongs to $T_R$ by transitivity. This proves (2) implies (3), with constant polynomials automatic.

## 4. A single Galois element

For a finite subset of $T_R$ take a common number field $E$. There is one $\beta\in T_R\cap E$ such that all elements of the subset are integral over $\mathbb Z[\beta]$. Indeed take a product of inverses of generators of powers of all prime ideals at which any element has a pole, using the fractional ideal argument just given. Then $\mathcal O_E[\beta]$ contains the subset and is integral over $\mathbb Z[\beta]$. Use 1 for the empty product.

By (3) applied to a cleared minimal polynomial, some conjugate of $\beta$ is in $T_S$. A Galois element giving this conjugate therefore carries the entire finite subset into $T_S$. Each individual membership condition cuts out a closed set in the profinite Galois group, since the element has finite orbit. Compactness gives (4).

Finally if inclusions hold both ways, composing the automorphisms gives $gT_R\subseteq T_R$. Each algebraic element has finite orbit under $g$, so this inclusion is equality. Both original inclusions are therefore equalities up to conjugacy.

## Consequences

* For any characteristic-zero domain whose fraction field contains no algebraic constants beyond $\mathbb Q$, the theory is exactly that of $R\cap\mathbb Q$ **if $R$ is normal**. Indeed for $\alpha\in T_R$ its rational conjugates over $\mathbb Q$ remain conjugates over $F$ by regularity in characteristic zero. The coefficients of its minimal polynomial over $\mathbb Q$ are integral over $R$, hence in $R\cap\mathbb Q$ by normality. The reverse inclusion follows immediately.
* All rings between $\mathbb Z$ and the algebraic integers have the same theory as $\mathbb Z$. In particular the entire family in [the locally isomorphic rings theorem](Branch.md) has identical exact catalytic theory despite realizing arbitrary Diophantine traces. Even if one additionally tests every fixed positive integer denominator, the conclusion persists by replacing $Y$ by $D^3Y$.
* The prime-support theorem of [Tensor](Tensor.md) extends with the same binary pairs to **every characteristic-zero domain**, using the primes invertible in the domain. For necessity, perform the same extraction on its commuting integer variables after Section 1. A common eigenvector gives signed integer witnesses as there. The inverse variable has eigenvalue $1/m$, integral at all good places by the same intrinsic argument. Thus $1/m$ is integral over $R$, and multiplying its degree-$k$ monic equation by $m^{k-1}$ gives $1/m\in R$. Sufficiency is by scalar extension. The equal-power assertions follow by the same telescoping and repeated conversion.

