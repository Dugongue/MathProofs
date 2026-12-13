# Positive existential arithmetic on rings of arithmetic curves

Throughout, rings are commutative, unital and finitely generated over $\mathbb Z$. We name a finite tuple of ring generators, equivalently allowing parameters. A relation is computably enumerable if the tuples of polynomial expressions representing its members are computably enumerable. Equality of expressions in such a ring is decidable by ideal membership for a fixed finite presentation. The definition is independent of the generators, since each generating tuple can be written in terms of the other.

Say that $A$ has **DPRM** if every computably enumerable relation on every finite power of $A$ is positive existential, meaning a finite disjunction of existential systems of polynomial equations. This convention matters for products. Every positive existential relation is computably enumerable.

Let $N$ be the nilradical of $A$ and $\operatorname{Spec}^{\circ} A$ the spectrum with all maximal ideals removed. The following two conditions are the ones in the first-order bi-interpretability theorem of [Aschenbrenner, Khélif, Naziazeno and Scanlon](https://arxiv.org/abs/1610.04768).

* $\operatorname{Spec}^{\circ} A$ is connected.
* $dN=0$ for some positive integer $d$.

**Theorem A.** Suppose $A$ is infinite and every minimal component $A/P$ is either finite or a characteristic-zero domain of transcendence degree at most one over $\mathbb Q$. Then the following are equivalent.

1. $A$ has DPRM.
2. $A$ is positive existentially bi-interpretable with integer arithmetic in the sense of [Pasten, Theorem 1.2](https://arxiv.org/abs/2012.14054), using the semiring of natural numbers.
3. $A$ is first-order bi-interpretable with the natural numbers.
4. The two conditions above hold.

The class includes all finite type torsion-free rings over $\mathbb Z$ of Krull dimension at most two. It also allows nilpotents supported in positive characteristic. For connected $A$ in the affirmative case, each computably enumerable relation is given by **one finite system** of polynomial equations.

**Theorem B (transfer).** For any infinite finite type ring $A$ whose minimal components have DPRM, the same equivalences hold. In particular the conjecture that the two conditions characterize DPRM for all infinite finite type rings is equivalent to the conjecture that every infinite finite type domain has DPRM.

The point of the argument is sufficiency for positive existential definitions. Neither the first-order theorem nor positive existential bi-interpretability for an individual domain, on its own, gives a method to combine different computations across intersections. We give such a method and lift it across torsion nilpotents.

## 1. First-order input and the graph

Write $G$ for the graph of minimal primes $P$ with $A/P$ infinite, joining $P,Q$ whenever $A/(P+Q)$ is infinite. The graph is connected if and only if $\operatorname{Spec}^{\circ} A$ is connected. Indeed, the nonempty sets $V(P)\cap\operatorname{Spec}^{\circ} A$ are irreducible closed subsets of the latter space and form a finite cover. Two intersect if and only if their common quotient has a nonmaximal prime. A zero-dimensional finite type ring over $\mathbb Z$ is finite by the Artinian property and finiteness of its residue fields.

The equivalence of 3 and 4 is the theorem of Aschenbrenner–Khélif–Naziazeno–Scanlon cited above. Assertion 2 implies 3 by forgetting the restriction on formulas. For 1 implies 2 use Pasten's theorem cited above. The finite language includes the generators, the structure is uniquely listable by finite generation, and inequality is computably enumerable so it is positive existential under 1. Thus it remains to prove 4 implies 1.

## 2. The reduced case

Suppose $A$ is reduced and each minimal component has DPRM. The map $A\to\prod_P A/P$ is injective. Finite minimal components are isolated factors. Indeed a minimal prime with finite quotient is maximal and comaximal with every other minimal prime. Thus they split off by the Chinese remainder theorem. For an arbitrary computably enumerable relation we can make a finite disjunction over the possible values on all these finite factors. Equality with each prescribed value is expressed modulo the finitely generated prime ideal. We therefore treat the infinite components below for a fixed choice of the finite entries.

There exists $t\in A$ whose image has pairwise distinct nonnegative powers at every edge of $G$. For each infinite edge quotient choose a prime quotient that is still infinite, using the Artinian argument above. In the positive-characteristic prime quotients require the image of $t$ to be transcendental over the prime field. For each characteristic $p$, the prohibited preimages in $A/pA$ of the algebraic constants are finitely many vector subspaces of infinite codimension. Indeed a finite type domain over a finite field that is infinite is infinite dimensional, and the algebraic constants of its fraction field form a finite field. A finite union of these subspaces cannot fill $A/pA$: choose a finite-dimensional subspace meeting each in codimension at least $s$ by summing finitely many suitable subspaces, and count with $p^s$ larger than the number of prohibited subspaces. Combine by the Chinese remainder theorem for the different primes. In each characteristic-zero prime quotient, the roots of unity of the fraction field form a finite set since its algebraic constants form a number field. An integer translation of $t$ avoids these roots and zero in all those quotients and preserves the transcendence conditions.

Let $S\subseteq A^r$ be computably enumerable. For the fixed finite entries choose an effective enumeration of matching tuples of $S$ with a unique natural number index for each output event. An enumeration may be partial, and repetitions are harmless. For each infinite minimal component $B_P=A/P$ take the computably enumerable relation on $B_P^{r+1}$ consisting of
$$
\left(\bar x_{1,P},\ldots,\bar x_{r,P},\bar t_P^n\right)
$$
for the tuple $\mathbf x$ output at event $n$. The relations are positive existential by hypothesis. They can be tested over $A$: lift coefficients and witnesses and replace each equation by membership of its left side in $P$, using a finite set of generators of $P$.

Use **one** element $z\in A$ as the last coordinate for all these tests. A true tuple has the witness $z=t^n$. Conversely passing the test on $P$ selects some index $n_P$. Across an edge the two images of $z$ agree, and distinct powers remain distinct in the chosen quotient. Hence $n_P=n_Q$. All indices agree by connectivity, also trivially for a graph with just one vertex. The finite entries were fixed in advance, so injectivity identifies the input with the single enumerated tuple. This proves DPRM for the reduced case.

## 3. Lifting across nilpotents by bounded power sums

Suppose $dN=0$. We prove that DPRM for $A/N$ implies DPRM for $A$. The case $d=1$ is immediate. Factor $d=\prod_{p\mid d}p^{a_p}$ and put $c_p=d/p^{a_p}$. Choose $h$ with $N^h=0$. For each $p$ choose $q_p=p^{e_p}\ge h$ so large that
$$
p^{a_p}\mid \binom{q_p}{i}\quad(1\le i<h).
$$
This follows from $i\binom{q_p}{i}=q_p\binom{q_p-1}{i-1}$. Then both maps
$$
x\mapsto dx,\qquad x\mapsto c_p x^{q_p}
$$
are unchanged when $x$ is altered by an element of $N$. This follows from the binomial formula since the coefficients of the terms of positive degree below $h$ annihilate $N$.

Fix ring generators $b_1,\ldots,b_s$. In $A/pA$ every element is a sum of terms $b^\alpha y_\alpha^{q_p}$ with $0\le\alpha_i<q_p$. Group polynomial monomials by their exponents modulo $q_p$ and use Frobenius additivity. Since $c_p$ is a unit modulo $p$, we may include that factor as well. Successively subtract such a sum and divide the difference by $p$, in the sense of choosing a preimage under multiplication by $p$, for $a_p$ steps. This shows that every element is represented modulo $p^{a_p}A$ by
$$
c_p\sum_{j=0}^{a_p-1}p^j\sum_{0\le\alpha_i<q_p} b^\alpha y_{p,j,\alpha}^{q_p}.
$$
This expression vanishes modulo every other prime-power ideal dividing $dA$. Summing over $p$ and adding $dy_0$ represents every element of $A$ exactly. We have constructed a fixed polynomial $L$ surjecting onto $A$ whose value depends only on its inputs modulo $N$.

For any computably enumerable $S\subseteq A^r$, pull it back by applying $L$ to $r$ independent blocks. This gives a computably enumerable relation on $(A/N)^{r\cdot\operatorname{arity}(L)}$. One can enumerate tuples of lifts whose image lies in $S$ and project them modulo $N$. By DPRM downstairs this relation has a positive existential definition there. Lift it to $A$ using ideal membership for $N$, and equate the outputs of $L$ to the proposed inputs in $A$ itself. Surjectivity and independence of lifts prove exactness. This proves 4 implies 1 in Theorem B.

If $A$ is connected, any finite disjunction of systems can be replaced by one system. For two systems introduce an idempotent $e$, multiply the first system by $e$ and the second by $1-e$, and iterate. Every idempotent is zero or one.

Finally every infinite finite type domain has connected punctured spectrum, since its generic point belongs to it, and its nilradical is zero. Hence a characterization for all infinite rings yields DPRM for all such domains. Conversely this domain result would verify the sole component hypothesis of Theorem B, since finite rings have DPRM with parameters.

## 4. The arithmetic domain input

Let $B$ be a finite type domain of characteristic zero and transcendence degree at most one over $\mathbb Q$. We need the ordinary integers Diophantine in $B$. An independent proof appears in the appendix. The strategy of forcing a variable into the field of constants is motivated by [Jaswal and Ryan, §2.4](https://hexagonmath.org/pdf/2612.01489v1). Since denominators here come from a finite type ring, the argument only requires the older number-ring theorem of Koymans and Pagano.

In transcendence degree zero, each element of $B$ has rational coordinates in a fixed basis of its number field $F=\operatorname{Frac} B$ chosen from $B$. A computably enumerable tuple relation in $B$ becomes a computably enumerable relation on numerators and a common nonzero denominator by enumerating expressions and comparing coordinates in $F$. Apply the Davis–Putnam–Robinson–Matiyasevich theorem over $\mathbb Z$, restricting variables to the integers of $B$, and recover each input by multiplying by the denominator and equating to its linear combination of basis vectors.

In transcendence degree one, let $C$ be the normalization of $B\otimes\mathbb Q$ in $F$. The normalization is finite over this affine curve ring. It is the ring of functions regular away from a nonempty finite set of places on the smooth projective curve over its number field of constants. We use [R. Miller and A. Shlapentokh, Theorem 7.1](https://arxiv.org/abs/1706.03302), which gives every computably enumerable subset of $C$ a Diophantine definition.

Here is the passage from unary subsets to arbitrary tuple relations, to make explicit the scope of this input. For arity $r$ take a constant field extension of degree $r$, with primitive element $\alpha$, and the corresponding compositum $F'$ with $F$. Its degree over $F$ is $r$ by relative algebraic closedness and characteristic zero. Such constant extensions exist by Eisenstein. Let $C'$ be the normalization of $C$ in $F'$. Again it is a ring of functions regular off a finite nonempty set. The map
$$
(x_1,\ldots,x_r)\longmapsto\sum_{i=1}^r x_i\alpha^{i-1}
$$
is injective on $B^r$, lands in $C'$, and sends any computably enumerable relation to a computably enumerable subset of $C'$. Indeed the expressions in fixed generators can be evaluated in the standard computable presentation of this one-variable function field. Apply the cited theorem there.

To express this definition over $B$, choose finitely many module generators of $C'$ over $B\otimes\mathbb Q$. Quantified elements of $C'$ are sums of those generators with coefficients $b/m$, where $b\in B$ and $m$ is a nonzero ordinary integer, existentially available by the appendix and the integer Diophantine theorem. Evaluate every equation using the basis of $F'/F$ above, expand the fixed coefficients in fractions of $B$, and clear the nonzero denominators. Vanishing of all $r$ coordinates is a system over $B$ equivalent to the equation in $C'$. This proves DPRM in the domain case, so Theorem A follows from Theorem B.

## 5. Examples

For $A=\mathbb Z[t]\times_{\mathbb F_p[t]}\mathbb Z[t]$, the two components meet in an infinite ring and $A$ is reduced. Every computably enumerable relation with any finite number of inputs is given by one existential system. Replacing the quotient by $\mathbb F_p$ via reduction and evaluation at zero disconnects the punctured spectrum, so DPRM fails.

For $A=\mathbb Z[t,y]/(py,y^2)$ the nilradical is infinite but killed by $p$. Theorem A applies. Replacing the ideal by $(y^2)$ alone makes the nilradical have unbounded additive order and DPRM fails. These contrasts use the ordinary first-order obstructions. The new sufficiency argument works with polynomial equations alone.

## Appendix. Defining the integers in the domain case

**Lemma.** If $B$ is a finite type domain of characteristic zero, there is an integer polynomial $P(x,\mathbf y)$ defining $\mathbb Z$ in $B$ with witnesses in $\mathbb Z$ at every integer input.

The arithmetic input is [Koymans and Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768).

**Step 1. A supply of algebraic constants.** Write $F=\operatorname{Frac}B$ and let $K$ be the algebraic closure of $\mathbb Q$ in $F$. This is a number field, since the degrees of its finite subextensions are bounded by $[F : \mathbb Q(\mathbf t)]$ for a transcendence basis $\mathbf t$. Choose a normal projective model $X/K$ of $F$ and an open subset where all generators of $B$ are regular. Write $D_1,\ldots,D_r$ for the prime divisors in its complement. For dimension zero there are none.

Choose a positive prime $d$ such that $d$ is a nonsquare in $K$ and in every residue field $\kappa(D_i)$. This is possible by avoiding ramification in their finitely many number fields of algebraic constants. In $F(\sqrt d)$ the valuations at the $D_i$ have unique extensions, since the reduced quadratic is irreducible and separable. Consider
$$
a^2-db^2=1,\qquad a,b\in B .
$$
On the normal projective model obtained by extending constants to $K(\sqrt d)$, the unit $a+b\sqrt d$ and its inverse $a-b\sqrt d$ are regular away from the inverse image of the boundary. At every prime divisor over a $D_i$ the conjugate elements have equal valuation, hence valuation zero since their product is one. No divisor maps into a subset of codimension two under the finite extension of constants. A rational function regular in codimension one on a normal projective variety is constant. Thus $a,b\in K$.

There are solutions in ordinary integers with $b\ne0$ divisible by any prescribed positive integer $m$. Take a positive power of a nontrivial infinite-order solution of the ordinary Pell equation which becomes the identity in the finite unit group modulo $m$.

**Step 2. A test containing the integers.** Choose distinct primes $p,q$ unramified in $K$ with $p\equiv1\bmod8$ and $q\equiv1\bmod 8p$. Then
$$
\Gamma(s)=(s^2-p)(s^2-q)(s^2-pq)
$$
has no root in $F$ since the quadratic subfields would ramify in $K$. It has a root modulo every positive integer. At odd primes away from $pq$ one of the three units is a square modulo the prime. At $p$ use $q$, and at $q$ use $p$ by quadratic reciprocity. Lift by Hensel's lemma. At $2$ use $p\equiv1\bmod8$. Combine by the Chinese remainder theorem.

Define $C(x)$ by allowing $x=0,\ldots,r$ or requiring
$$
a^2-db^2=1,\qquad b z=\Gamma(s),\qquad
b=w\prod_{i=0}^r(x-i)
$$
in $B$. Every integer passes with integer witnesses by Step 1 and the property of $\Gamma$. Conversely $b$ is a nonzero constant, so $x-i$ has no zeros away from the boundary, for each $i$. A nonconstant rational function on $X$ has a zero divisor of nonempty support, since otherwise its inverse is everywhere regular. The $r+1$ functions $x-i$ would therefore need $r+1$ pairwise distinct boundary divisors, which is impossible. We have proved
$$
\mathbb Z\subseteq C(B)\subseteq B\cap K .
$$

**Step 3. Integrality at finitely many places.** There is a finite set $S$ of finite places of $K$ such that $B\cap K\subseteq\mathcal O_{K,S}$. Indeed, take a closed point of the nonempty affine $K$-variety defined by the finitely generated $K$-subalgebra $K[B]\subset F$. Specialization maps $B$ into a number field extension and fixes $B\cap K$. The images of the finitely many generators have denominators at only finitely many places.

For clarity we give the local integrality argument. Enlarge $S$ to an even nonempty set of finite places. Choose a quaternion algebra over $K$ ramified precisely at $S$ by the quaternion classification over number fields. The set $T$ of reduced traces of elements of reduced norm one is existential over $K$. It consists of elements integral at $S$ and contains every $t$ for which $t^2-4$ is nonsquare in every completion at $S$. For the first assertion a negative valuation of $t$ would split $Z^2-tZ+1$ with distinct roots by the Newton polygon, impossible in the local division algebra. For the second, the quadratic field given by that polynomial embeds in the quaternion algebra by the Albert–Brauer–Hasse–Noether embedding criterion.

By weak approximation choose $b_0\in K$ with $b_0^2-4$ nonsquare at every place of $S$. Locally such a trace is obtained from any norm-one element other than $\pm1$ in a quadratic extension, for instance $u/\bar u$ for a suitable $u$. Choose $c\in K^\times$ with positive valuations sufficiently large on $S$ that $b_0+c\mathcal O_v$ stays in this open nonsquare condition at each $v\in S$. For $N$ larger than all those valuations,
$$
z\text{ integral at }S\quad\Longleftrightarrow\quad b_0+cz^N\in T .
$$
Indeed a pole of $z$ at any of these places gives a pole of the trace candidate there.

**Step 4. Restricting the number-ring definition.** Apply Koymans–Pagano Theorem 1.2 to $\mathcal O_K$. Take the resulting system over $K$ and add the integrality test of Step 3 on the input and on each original witness. Do not test the auxiliaries of those local tests. For an integer input the original witnesses are algebraic integers and the auxiliaries can be taken in $K$.

Fix an integral basis of $\mathcal O_K$. Expand each original witness in this basis, and each local-test auxiliary in the same rational basis of $K$. Retain $x$ as a single scalar. Expand all polynomial coefficients in the basis, clear rational denominators and set every coordinate to zero. Require $C(x)$ and impose $C$ on all coordinates of the original witnesses. For the auxiliary coordinates use $A_j/\Gamma(s)$ where all $A_j,s$ must satisfy $C$, clearing powers of $\Gamma(s)$ in the equations. At integer inputs the auxiliary coordinates can be taken rational, so one common multiple of their denominators of the form $\Gamma(s)$ supplies integer witnesses throughout.

Conversely all these coordinates now lie in $K$, and the original witness coordinates and the input lie in $\mathcal O_{K,S}$. The coordinate equations imply the original equations by taking their linear combination against the basis. This implication does not require linear independence over $K$. The local tests therefore make the input and original witnesses integral everywhere, which forces the input to lie in $\mathbb Z$.

Finite disjunctions over a domain are expressed by taking pairwise products of the equations in the two branches, with independent witnesses. The unused witnesses may be zero. Combine simultaneous equations by iterating $u^2-pv^2=0$ since $p$ is nonsquare in $F$. This proves the lemma.
