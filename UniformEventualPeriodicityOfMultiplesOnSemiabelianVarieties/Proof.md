# A common period and starting time for all bounded-degree points

Let $G$ be a semiabelian variety over a number field $k$, written additively, and let $V\subseteq G$ be closed. The torus may be nonsplit, and the extension of the abelian quotient by the torus need not split. Let $F/k$ be any fixed finitely generated field and $d\ge1$.

**Theorem.** There are integers $N,M\ge1$ and finitely many torsion cosets
$$
a_i+B_i\subseteq V_{\bar k},
$$
with $B_i$ connected algebraic subgroups, such that for **every** field extension $E/F$ of degree at most $d$, every $P\in G(E)$ and every $n\ge N$,
$$
[n]P\in V
\quad\Longleftrightarrow\quad
[n]P\in\bigcup_i(a_i+B_i)
\quad\Longleftrightarrow\quad
[n+M]P\in V .
$$
Here the cosets are read over an algebraic closure containing the field of the point. They can be taken stable as a collection under Galois. More precisely, for each residue class of $n$ modulo $M$, membership of $[n]P$ in $V$ for $n\ge N$ is given by membership of **$P$ itself** in a fixed finite union of torsion cosets.

Thus $V$ contains a torsion point if and only if there are unbounded $n$ admitting $[n]P\in V$ with $P$ of bounded degree over $F$, where some finite degree bound is allowed. If $V$ has no torsion coset of positive dimension, then all such late hits come from torsion starting points. In a torus the assertion describes simultaneous high powers on any fixed system of Laurent polynomial equations.

For comparison, the orbit problem in [Goel, Hexagon 2612.00876v2](https://hexagonmath.org/2612.00876v2) concerns decidability of orbit hits, and [Goel, Hexagon 2612.01144v1](https://hexagonmath.org/2612.01144v1) studies height bounds with integrality conditions. Our quantifiers allow both the starting point and its field to vary while keeping the same cutoff and period. The theorem concerns constant group and target over $k$ and integer multiplication. It asserts existence and does not compute $N$.

The height input is [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B and the positivity of (1.2)](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). We take that preprint result as a named input.

## 1. Compactification and height growth

We first prove the theorem over number fields with a bound on the absolute degree of the point. We may enlarge the ground number field a finite number of times. All assertions below apply to every point whose field over the current ground field has bounded degree, and adjoining fixed constants increases absolute degrees at most by a fixed factor.

Split the torus over the ground field. Write $G$ as an extension of $A$ by $\mathbb G_m^s$. As a torsor over $A$ it is the fibre product of the complements of the zero sections of line bundles $L_i\in\operatorname{Pic}^0(A)$, by the standard correspondence between extensions by $\mathbb G_m$ and rigidified algebraically trivial line bundles. Compactify it to $X$ by taking the fibre product of the projective line bundles $\mathbb P(\mathcal O\oplus L_i)$. Write $\pi:X\to A$ and let $D$ be the sum of the zero and infinity sections pulled back to $X$. For $s=0$ take $X=A,D=0$.

Multiplication by $n>0$ extends to $X$. The group map covers $[n]$ on $A$ and is equivariant for $n$th powers on the torus. Hence in local trivializations each fibre coordinate goes to its $n$th power times a unit; this both gives the extension and proves $[n]^*D=nD$. The bundle $\mathcal O(D)$ is relatively ample, so for a sufficiently large symmetric ample bundle $L$ on $A$, the bundle $\mathcal H=\mathcal O(D)\otimes\pi^*L$ is ample. Use absolute logarithmic Weil heights and let $h$ be a height for $\mathcal H$, bounded below by zero after a shift.

There is a constant $C$ such that
$$
h([n]P)\ge n(h(P)-C)-C. \tag{1}
$$
Indeed $h_D([2]P)=2h_D(P)+O(1)$ gives a convergent limit $\lambda(P)=\lim_j 2^{-j}h_D([2^j]P)$ differing from $h_D$ by a bounded function. Applying functoriality for each fixed $n$ inside the limit gives $\lambda([n]P)=n\lambda(P)$ exactly. Similarly use the nonnegative Néron–Tate height $\widehat h_L$ on $A$. Thus
$$
h([n]P)=n(\lambda(P)+\widehat h_L(\pi P))+(n^2-n)\widehat h_L(\pi P)+O(1),
$$
with error independent of $n$, proving (1). No positivity for $\lambda$ itself is required.

## 2. Boundary and field costs

Write $E=k(P)$ and assume $[E:k]\le d$. Enlarge the fixed set of excluded places so that $G$ extends to a group scheme inside a proper model of $X$, with complement the boundary. At every remaining place where $P$ reduces inside the group, $[n]P$ also reduces there, for **all** positive integers $n$. Thus the normalized truncated count of boundary primes for $[n]P$ over $E$ is at most that for $P$, which is $O(1+h(P))$. For the last bound use the ordinary height bound for an effective divisor, or embed by a power of $\mathcal H$ and evaluate a defining form of the boundary nonzero on $P$. The sum of its locally normalized finite orders is bounded by its degree times the projective height plus a constant, by the product formula.

The absolute log root discriminant $\delta_E=\log|\operatorname{disc} E|/[E : \mathbb Q]$ satisfies the same bound. In an affine projective-coordinate chart the coordinates of $P$ together with one fixed generator of $k$ generate $E$. Choose a primitive element as an integer linear combination with bounded coefficients by avoiding the finitely many hyperplanes equating two embeddings, on a grid of side larger than $[E : \mathbb Q]^2$. Its height is $O(1+h(P))$. The primitive minimal polynomial therefore has logarithmic coefficient size $O(1+h(P))$ by Mahler measure. Multiplying the generator by its leading coefficient gives an algebraic integer generating $E$; the root bound and the power-basis discriminant give the asserted estimate.

In applying Theorem B to $[n]P$, one may replace its field of definition over $k$ by $E$ on the right side. Indeed the loss in normalized truncated count on extension is at most the increase in log root discriminant, since the relative different exponent is at least the ramification index minus one. All bounds are uniform in $P,n$ for the fixed degree limit.

## 3. The geometric input

We include the finite-stabilizer argument. If an irreducible positive-dimensional closed subvariety $Y\subset G_{\bar k}$ has finite translation stabilizer, its closure in $X$ is of log general type relative to the boundary.

After embedding in $\mathbb C$, consider the logarithmic Gauss map from the smooth locus of $Y$ to the Grassmannian of translated tangent planes in $\operatorname{Lie}G$. If it is not generically finite, a positive-dimensional irreducible piece of a fibre passes through a general point. Denote the common translated tangent plane by $U$. Tangent spaces of that piece, translated to the identity, lie in $U$. Therefore $U$ contains the Lie algebra of a positive-dimensional connected algebraic subgroup. Indeed take closures in $G$ of successive sums of differences of the piece with itself. These are nested irreducible varieties through the identity and stabilize by dimension, at which point the stable closure is a subgroup by symmetry and stability under addition. The differentials of the sum maps show its translated tangent space lies in $U$ by generic smoothness.

There are only countably many connected algebraic subgroups of a complex semiabelian variety. Each is semiabelian, and its Lie algebra is spanned over $\mathbb C$ by the kernel of its analytic exponential, which lies in the countable period lattice of $G$. To see the spanning assertion, the torus periods span the torus Lie algebra, and the periods surject onto those of the abelian quotient by the exact homotopy sequence and connectedness of the torus. A connected subgroup is determined by its Lie algebra.

Containment of any fixed such Lie algebra in the translated tangent plane is closed on the smooth locus. Uncountability therefore supplies a fixed positive-dimensional subgroup $B$ tangent to $Y$ generically. Then $B+Y$ has dimension $\dim Y$ by the differential of addition in characteristic zero. Its closure is irreducible and contains $Y$, hence equals $Y$, contradicting the stabilizer hypothesis.

Finally invariant differentials on $G$ extend logarithmically to $X$. In a local torus trivialization over $A$, invariance under the torus writes each as a regular base differential plus regular base functions times the $d t_i/t_i$ of fibre coordinates. On a resolution of the closure of $Y$ with reduced inverse image of the boundary a simple normal crossings divisor, these remain logarithmic, by pulling back local equations. Top wedges give sections of the log canonical bundle defining the Gauss map in Plücker coordinates. Its generic finiteness makes this bundle big, proving the input.

## 4. Induction on the target dimension

We prove containment of all late hits in a fixed finite union of torsion cosets inside $V$, for points of bounded absolute degree. Pass to geometric irreducible components and enlarge the number field to define them. Empty targets are clear.

For a point target $Q$, the equality $[n]P=Q$ and (1) bound $h(P)$ independently of $n$. Northcott leaves finitely many $P$. Each nontorsion one can give equality for at most one positive integer. The remaining hits are torsion.

Suppose the target is irreducible and positive-dimensional. If the connected stabilizer $B$ has positive dimension, take the quotient semiabelian variety $G/B$. The target is the full preimage of its image, which is closed by openness of the quotient and saturation. Its dimension decreases. Apply induction to the image and the projected starting point, whose field of definition over the enlarged ground field has degree no larger. The inverse image of each torsion coset is a torsion coset. Indeed the kernel is connected and torsion points lift to torsion points since multiplication is surjective on $B$ over an algebraic closure. Explicitly, subtract from a lift a division point in $B$ of its multiple by the torsion order.

Otherwise Section 3 applies. Use the cited Theorem B on the closure of $V$ with boundary the intersection with $D$ and ample height the restriction of $h$. The theorem gives a proper closed exceptional locus and a fixed positive slope. For hits outside that locus it yields
$$
h([n]P)\le C'(1+h(P))
$$
by Section 2. Indeed reduction to the boundary of the target is measured using its closure inside the ambient proper model, so the ambient boundary estimate applies. Combining with (1) bounds $h(P)$ uniformly for $n>2C'+1$. Thus only finitely many starting points occur outside the exceptional locus by Northcott. For each nontorsion one the multiples are distinct and only finitely many can meet the displayed bound, again by Northcott. The finitely many torsion starting points produce a finite set of torsion points in $V$. Inside the exceptional locus the target dimension drops, so induction completes the proof. Taking the union of finitely many Galois conjugates makes the final list invariant.

## 5. Periodicity for the starting points

For a coset $a_i+B_i$ on the list write $\rho_i:G\to G/B_i$ for the quotient. A hit there implies $[n]\rho_i(P)=\rho_i(a_i)$, hence $\rho_i(P)$ is torsion. Only finitely many torsion points of bounded degree occur in this quotient, by (1) applied to that semiabelian variety at a multiple killing the point and then Northcott. The field bound may be enlarged by the fixed field of definition of the quotient. Take a common multiple $M$ of their orders for all the quotients, or $1$ for an empty list. For $n$ in a given residue class, retain precisely the possible torsion values $z$ satisfying $[n]z=\rho_i(a_i)$. The union of the inverse images $\rho_i^{-1}(z)$ is a fixed finite union of torsion cosets $U_{n\bmod M}$, and for all $n$ beyond the cutoff we have
$$
[n]P\in V\quad\Longleftrightarrow\quad P\in U_{n\bmod M}.
$$
One can take Galois conjugates as well, imposing the same degree bounds on the conjugate lists. Each retained coset maps into $V$ for every integer in the corresponding residue class.

## 6. Passing to arbitrary finitely generated fields over $k$

Choose a transcendence basis $t$ of $F/k$ and put $c=[F:k(t)]$. Use the preceding number-field result with degree bound $cd$ over $k$, or equivalently absolute bound $[k : \mathbb Q]cd$. We claim the very same closed unions $U_j$ work over all $E/F$ of degree at most $d$.

Indeed $E/k(t)$ is finite separable of degree at most $cd$. On a nonempty open in affine $t$-space take a finite étale integral model of this extension of that degree. Its closed points lying above $k$-rational tuples are Zariski dense and each has degree at most $cd$ over $k$. For density use openness of the finite étale map and density of rational tuples in the base. For a point $P\in G(E)$ restrict the model to a dense open on which $P$ is a morphism. For any $n\ge N$, its inverse images of the closed sets $[n]^{-1}V$ and $U_{n\bmod M}$ contain the same bounded-degree test points. In particular if one contains the generic point, the other contains a dense subset and hence the generic point too. This proves the claim. The identical argument with the target cosets proves the intermediate equivalence of the theorem.

Finally, if a torsion point lies in $V$, use that point as the starting point over a finite extension and take integers congruent to one modulo its order. Conversely any unbounded sequence of hits under a common degree bound forces at least one of the torsion cosets in the list to be present. This gives the claimed criterion.
