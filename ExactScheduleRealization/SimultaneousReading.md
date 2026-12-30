# Exact schedules for every semilinear monoid in every finite dimension

## Main result

Write $\mathbb N=\{0,1,\ldots\}$. A linear set is a translate of a finitely generated additive submonoid of $\mathbb N^d$. A semilinear set is a finite union of linear sets.

**Theorem 1.** For every semilinear additive submonoid $S$ of $\mathbb N^d$, $d\ge1$, and every integer $C\ge2$, there are finite connected graphs $G_1,\ldots,G_d$ and an integer $K\ge2$ with the following properties. For $a\in\mathbb N^d$ put $n=\sum a_i$ and $X=\boxtimes_i G_i^{\boxtimes a_i}$. Then
$$
\Theta(X)=K^n,\qquad (1-C^{-n})K^n\le\alpha(X)\le K^n,\qquad
\alpha(X)=K^n\ \Longleftrightarrow\ a\in S .
$$
Here the empty product is one vertex. The construction is effective from a semilinear presentation, assuming the promised monoid property.

This answers the semilinear realization question in [Ganz, §18](https://hexagonmath.org/pdf/2612.06949v1#page=54) in every arity. For [Shah's two-channel question](https://hexagonmath.org/pdf/2612.11774v1#page=17) we also obtain nonsemilinear monoids by taking projections with hidden counts, as described below.

## One basis for all the labels

Use the [finite permutation transfer](ShahExactTiles31.md), §1. Its proof works verbatim with $d$ colors: membership of the central label in a color specifies a graph, the code is on a prescribed list of colors, and none of the comparisons requires there to be two colors. We need a strengthening.

**Simultaneous reading lemma.** In the converse of that transfer there is a common unit vector fixed by all the forward unitaries whose squared mass in **each label**, multiplied by $n$, is an integer. These integers count the labels in one actual array of $n$ sites, respecting the given site colors. Furthermore the array respects the allowed successor rules under matched permutations. We do not claim that this array satisfies every conditional loop.

Here is the one modification to the transfer. In the real test, detect a central blank versus D change only if the two patches agree. D denotes the reserved group element of the original marker tests. Retain all other detections. In particular this change does not introduce a new possible detection. Recall that a detection prevents the real test from passing.

The ordinary permutation witness still gives the full code, since for its words the patches agree site by site independently of tag and edge choices. The four finite-field tests are unchanged. The converse proof comparing marker bases remains valid because every nonorthogonal pair of distinct words at fixed outgoing symbols still requires at least one of the old detections. Formally the modified confusability relation contains the old one, so any full code is also a full code for the old intermediate graphs. Use the same fixed outgoing symbols and the same record matches in that proof.

At these symbols also consider the array with all central tag slots blank. Its real Gram vectors form an orthonormal basis of the same space $H_0$: all displayed tags are blank by record matching and overlap, so there is no detection. Fullness forces the dimension bound to be met as for the other arrays, since at every symbol setting this array has that same bound. Compare its basis to the basis with one B-slot marker D at site $i$. The only possible detection is the central blank versus D change at $i$. Indeed displaced group-versus-group changes require two nonblanks, and there is no C marker. Hence every nonorthogonal cross pair has identical patches at $i$. Taking mixed matrix entries proves that **the patch projections at site $i$ are diagonal in the all-blank basis**, with precisely the entries read there. These are the very projections used by the transfer, by independence of the single-marker value.

Pick any word of that all-blank basis, with unit vector $h$. Put $\xi=(h,\ldots,h)/\sqrt n$ in $H_0^{\oplus n}$. The block permutation unitaries fix it because both their row sums and column sums are the identity. The label projections at every site read the central label of this same word, giving the assertion. This simultaneous reading is important: independent choices of a basis word for each site would not suffice.

## Requiring a start for an arbitrarily long list

Suppose the labels are divided into red, blue and neutral. We implement
$$
\#\mathrm{blue}>0\quad\Longrightarrow\quad \#\mathrm{red}>0 .
$$
All counts on the converse side refer to the common fixed vector above. Extra flags refine the labels.

Allow some blue sites to be exceptional and pair them bijectively with an equal number of marked red sites. This is done by an extra permutation exchanging the two classes and preserving their complement. Its unitary forces equality of their masses on every common fixed vector. Red sites, marked or not, and nonexceptional blue sites form the active class. Introduce two permutations $U,V$ preserving this class and its complement. On the active class require
$$ VU=U^2 V $$
by a conditional loop in travel order $U,V,U^{-1},U^{-1},V^{-1}$. Give active sites a parity label, and require $U$ to change parity whenever its source is blue. There is no parity constraint on $V$.

If red mass is zero, exceptional mass is zero. On the active subspace $U$ is unitarily similar to $U^2$. Thus squaring permutes its finite spectrum. In particular $-1$ cannot be an eigenvalue, as its forward orbit never returns to $-1$. Write $\zeta$ for the active component of the common fixed vector and $J$ for the sign operator of parity there. The vector $\zeta$ is fixed by $U$ and supported on blue labels. The allowed transitions therefore give
$$ UJ\zeta=-JU\zeta=-J\zeta .$$
So $\zeta=0$. This proves the implication for the chosen word, even if red projections on the rest of the space are nonzero.

Conversely any ordinary finite list satisfying the implication admits the rules. If there are no active colors the constraints are vacuous. Otherwise there is red. If the total of red and blue is even and blue occurs, pair one exceptional blue with one marked red. If there is only red one may take $U=V=1$. In the remaining cases the active size is odd. Put its sites on a cyclic list, use successor for $U$ and doubling of the index for $V$. Doubling is bijective and satisfies the conditional relation. Arrange one red as the final site and alternate parity from the first to the last, leaving the wrap free. Extend by identities on the complement. Separate implications can be imposed simultaneously using separate flags and generators.

## Assembly and hidden counts

Write $S=\bigcup_j(b_j+\sum_k\mathbb N p_{jk})$ omitting zero periods. Make separate blocks for each nonzero base and each period, with serial positions colored to have the specified count vector. Distinguish repeated occurrences of a color by their serial position. Each site's label specifies a block and serial position. An extra permutation advances cyclically through the positions of the indicated block type. Thus the masses of all positions of each type are equal by unitarity and invariance. By simultaneous reading their counts are the same **integer**. Each block type therefore occurs with an integral multiplicity. In an ordinary realization any such collection of blocks can be cycled separately.

For each $j$ with $b_j\ne0$, require a start using as red all positions of its base and as blue all positions of its periods, all else neutral. Thus a positive multiplicity of any period requires positive base multiplicity. For $b_j=0$ there is no constraint. The resulting total belongs to $S$: for each index with a base present attach all the used periods to one copy of that base and use its other copies separately. For a zero base the whole sum of periods belongs to that linear set. Additivity and zero membership finish the converse. Conversely a point of any linear set has just such a decomposition. The ordinary construction supplies all permutations on those very sites. Dummy labels that cannot occur ensure every color is available as in the transfer. This proves Theorem 1.

The same proof enforces membership of the **hidden label counts** in any prescribed semilinear monoid. Start with a finite set of hidden types mapping to visible colors. Use hidden types in place of colors in the block argument, and then assign the visible graph by the corresponding visible color. The converse integral counts exist jointly for all refinements of labels, and summing over refinements recovers the original hidden types. Conversely every admissible hidden count vector can be put on any list of sites of those types, since the extra permutations can be transported by a type-preserving bijection.

## Projected intersections with irrational sectors

**Theorem 2.** On the hidden types impose any semilinear submonoid constraint and finitely many tests of the following form. For disjoint sets of types $A,B$, let $a,b$ be their respective total counts. Require either $a+b=0$ or
$$ s\le a/(a+b)\le t $$
for rational or real quadratic irrational endpoints in $[0,1]$. Either endpoint can be excluded. Sum the hidden counts over the fibers of any map to visible colors. The resulting monoid is an exact schedule monoid with all the conclusions of Theorem 1.

Indeed on sites of types in $A\cup B$ impose the permutation system of [Exact quadratic sectors](ShahExactTiles31.md), treating membership in $A$ or $B$ as the two colors. Give each test its own generators and labels and preserve the selected class and its complement. On the complement extend the permutations by identity for ordinary witnesses and leave their actions unrestricted within that complement for the converse. The selected component of the simultaneous vector is fixed by the test generators. The proof of the sector inequality there holds for **every** common fixed vector, including this restriction. Its masses are $a/n,b/n$ by the common reading. All tests therefore hold for the same integer counts.

For strict rational endpoints, the condition away from zero is a strict homogeneous rational inequality. Its allowed counts including zero form a semilinear monoid: for an integral form $f$, the positive part is the projection of nonnegative solutions of $f(x)-u=1$. By Dickson's lemma these are the finite union of the translates by minimal solutions of the homogeneous nonnegative solution monoid, itself generated by its minimal nonzero solutions. Intersections of semilinear sets are semilinear by applying the same argument to equality of two linear parametrizations. Irrational endpoints can never be hit at positive length. This also handles a deleted singleton endpoint. Conversely any allowed counts have ordinary realizations of every test on the intended subset. Refine the labels by all test data and retain all the separate permutations to obtain a single realization. This proves the theorem.

For example consider triples of hidden counts $u,v,w$ with $u\le\sqrt2\,v$ and $v\le\sqrt3\,w$. Merge the last two colors. The exact visible schedules are precisely
$$
(a,b)\text{ with }\quad b\ge \lceil a/\sqrt2\rceil+
\left\lceil \lceil a/\sqrt2\rceil/\sqrt3\right\rceil .
$$
Indeed the smallest feasible $v$ is $\lceil a/\sqrt2\rceil$, and all remaining budget may go to $w$. The limiting lower slope is $1/\sqrt2+1/\sqrt6$, of degree four over the rationals: the independent sign changes of $\sqrt2,\sqrt3$ give four distinct conjugates. This example has exact rounding constraints as well as a nonquadratic limiting slope. No multiplication of the requested counts is used.

The construction classifies neither arbitrary projected constraints nor all two-channel monoids. In particular these sufficient conditions do not imply that every decidable monoid occurs.

## Corollary 3. Quadratic half-spaces with arbitrary integer forms

In every finite dimension one can intersect an arbitrary semilinear monoid with any finite list of homogeneous weak or strict linear inequalities, each inequality having coefficients in its own real quadratic field. For strict inequalities include the origin separately. All counts are still exact.

Clear denominators in one inequality to write it as $A+\sqrt m\,B\ge0$ or $>0$, with $A,B$ integral linear forms and $m$ a positive nonsquare integer. Decompose each form as a difference of its positive and negative contributions. Provide one unit position for each such contribution per letter, as many as its absolute coefficient. For every letter type use a common number $L$ of positions, chosen large enough for all tests together, padding with unused positions. The semilinear constraint on expanded counts asks that the counts at all $L$ positions of each type equal its original multiplicity, with that vector of multiplicities in the prescribed monoid. This is a linear image of the original semilinear monoid.

To be precise about cancellation, first split the original schedules into finitely many sign cases. Rather than require a global choice of sign case in a monoid constraint, use **separate sublists** indexed by those cases. Within each sublist also require equal counts across the L positions of each letter type, summing over marks, so it represents a genuine schedule. In each sublist impose the corresponding weak sign conditions on $A,B$ for all tests. For each form, mark just $|A|$ or $|B|$ of its unit positions, taken on the side of its prescribed sign. These requirements are homogeneous linear equalities and inequalities in the refined counts. When both signs are positive the weak test is automatic. With both negative, require both totals zero. With opposite signs use a quadratic sector on the two marked counts, comparing $|A|$ and $\sqrt m\,|B|$ in the required direction. In this description positive and negative sign cases permit zero. For a strict test in a nonempty sublist also require $|A|+|B|>0$, since equality between the two terms is impossible except at zero. Each sublist admits the empty vector. All sign, cancellation and nonvanishing requirements are semilinear monoid conditions by the argument for Theorem 2.

The sublists need not each obey the original semilinear constraint, which is imposed on their **total**. Each contributes to every inequality with the required sign, so summing gives the correct inequalities. In the reverse direction one sublist suffices, chosen using the actual signs. Apply Theorem 2, forgetting sublist and mark data but retaining letter type and position. Finally replace each original graph by the product of its $L$ position graphs. This evaluates the expanded test at exactly the repeated counts, with common capacity $K^L$. Strong products of connected graphs are connected. The approximation bound at length $Ln$ implies the requested one at length $n$.

The same position device permits a finite supply of extra hidden counts bounded by a fixed multiple of total length, with semilinear constraints on those counts. Use further position types, choosing between a unit contribution and a blank at each occurrence. In particular, for every $k\ge1$ there is a two-channel schedule monoid whose limiting lower cost per use has degree $2^k$ over $\mathbb Q$. Choose distinct primes $p_1,\ldots,p_k$. Given counts $(a,b)$ use auxiliary counts $t_j$ with
$$
 a\le\sqrt{p_j}\,t_j,\qquad \sum_j t_j\le b .
$$
One can implement these comparisons directly by splitting the $b$ positions among the $k$ types and a blank and comparing the same $a$ sites to each type separately. Thus the exact threshold is $b\ge\sum_j\lceil a/\sqrt{p_j}\rceil$. The limiting slope is the sum of the reciprocal radicals. Distinct primes are independent modulo rational squares by valuations. The corresponding multiquadratic extension has all independent sign changes: inductively, in a field already having the sign changes, an element with nonzero rational square is a simultaneous sign eigenvector, hence a rational multiple of a single square-root monomial by the monomial basis. The next prime has no such square root, so adjoining it doubles the degree and extends the sign changes. The sums under all signs are distinct by that same basis, proving the degree assertion.

