# Decidable finite Galois tests and an undecidable extension problem for quadratic families

## 1. A fixed family

Put $F=\mathbb Q(t)$ and $p_i=t^i-2$ for $i\ge1$. For a field $C$ containing $F$ define
$$
                  u\sim_C v\quad\Longleftrightarrow\quad
                  p_u/p_v\in C^{\times 2}
                  \qquad (u,v\ge1).
$$
An equivalence relation is universal among computably enumerable equivalence relations if it is itself computably enumerable and each such relation on the natural numbers reduces to it by one computable function on the individual arguments. The reductions below can be taken injective.

**Theorem 1.** There is a fixed finite list of quadruples $(a_j,b_j,c_j,d_j)$ of **positive integers** with the following properties. Take the quadratic fields
$$
       F_{j,n}=F\left(\sqrt{p_{a_j n+b_j}p_{c_j n+d_j}}\right),
       \qquad n=0,1,2,\ldots,
$$
and let $C$ be their compositum in an algebraic closure.

1. All these fields are jointly linearly disjoint, even after extending the ground field to $\overline{\mathbb Q}(t)$. In particular $C/F$ is Galois with group a product of copies of $\mathbb Z/2$, and $\mathbb Q$ is algebraically closed in $C$.
2. The relation $\sim_C$ is universal among computably enumerable equivalence relations. This remains true with $C$ replaced by $C\overline{\mathbb Q}$.
3. For distinct $u,v$, deciding whether the single extra field $F(\sqrt{p_u p_v})$ preserves joint linear disjointness is complete for complements of computably enumerable sets under many-one reductions. The same holds for geometric disjointness. One may promise that the new field differs from every listed field. The listed fields and this test field all split over $\mathbb Q((t))$.
4. The question whether
$$
                       C(\sqrt{p_u},\sqrt{2p_v})
$$
has constant field $\mathbb Q$ is likewise complete for complements of computably enumerable sets. Each of the two adjunctions separately preserves regularity and doubles the degree. Regularity is already complete for complements of computably enumerable sets for the **single** extension $C(\sqrt{2p_u p_v})$, always quadratic over $C$.

In particular all the indexed extensions come from polynomials $Y^2-(t^{an+b}-2)(t^{cn+d}-2)$ with at most four terms in the radicand, and **every** nonnegative index is used. The generators do not depend on which computably enumerable relation is to be tested. One can equivalently take the splitting fields of one fixed product of these templates, with one index $n$.

**Theorem 2.** There is an unconditional decision procedure for the following language, even with several independent variables $\mathbf t$. Use $F=\mathbb Q(t_1,\ldots,t_r)$, with $r\ge1$. Take any finite list of polynomial templates
$$
       P(n,Y)=\sum_{i=0}^d\sum_{\nu} c_{i,\nu}\,
                     \mathbf t^{\,\ell_{i,\nu}(n)} Y^i ,
       \qquad c_{i,\nu}\in\mathbb Q ,
$$
with finite sums and integral affine vector exponents in integer variables $n$. Omit indices giving the zero polynomial. Allow the following together.

* Presburger arithmetic on the indices, including order.
* Quantification over actual roots of the templates in one algebraic closure, tagged with their indices. Polynomial identities on these roots with coefficients of the displayed type are allowed, including comparisons between different templates.
* For any fixed finite tuple of fibres, the simultaneous arithmetic and geometric Galois permutation groups on their roots, with any specified roots marked. These groups are taken over $F$ and $\overline{\mathbb Q}(\mathbf t)$ respectively. One can also impose the simultaneous local actions described in Section 5.

Every first-order formula in this language with only integer free variables effectively defines a Presburger set. One may also use nested quantifiers asking for infinite sequences of distinct objects satisfying a given relation on every increasing $h$-tuple, for any fixed $h$ in each test. An object can be a tuple of indices and tagged roots. One may impose all permutations to test unordered sets.

**Consequences.** No formula in this language with integer free variables expresses the extension test in Theorem 1. Even testing all subfamilies up to a fixed size, with that size allowed to depend computably on the proposed new field, cannot suffice in general. Otherwise one could quantify over indices of those finitely many slots and decide the extension problem. The positive theorem deals with one coherent choice of each quantified root across every subsequent test. It uses no arithmetic conjecture.

For background see [universal computably enumerable equivalence relations](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/universal-computably-enumerable-equivalence-relations/3394A32088356C1AA6163547A5FB3EEF), [Fuchs, Mantova and Zannier on fewnomials](https://arxiv.org/abs/1412.4548), [Amoroso and Sombra on sparse factorization](https://arxiv.org/abs/1710.11479) and [Bergsträßer, Ganardi, Lin and Zetzsche on Ramsey quantifiers](https://arxiv.org/abs/2311.04031). We prove the needed computability construction and the lifting of finite tests to actual algebraic roots below.

## 2. A forest given by affine progressions

We construct a directed graph on the positive integers with a finite list of edge templates
$$
                     an+b\longrightarrow cn+d,\qquad n\ge0 .
$$
The sources of different edges are all distinct, there are no directed cycles, and undirected connectivity is universal.

First take an effective enumeration of programs enumerating pairs of natural numbers. On codes of pairs $(e,x)$ impose the equivalence relation generated by joining $(e,x)$ to $(e,y)$ whenever program $e$ enumerates $(x,y)$. Write $R$ for this relation, using a primitive recursive bijective pairing with primitive recursive inverses. This is universal by using an index that enumerates the required relation itself. Let $R_s$ be the equivalence closure of the finitely many edges obtained by running programs of index at most $s$ for $s$ steps, with all other vertices singletons. Then $R_s$ increases to $R$. The function
$$
                      g(x,s)=\min [x]_{R_s}
$$
is primitive recursive. Indeed bounded simulation produces a finite list with primitive recursive length and entries, and finite graph closure on the endpoints together with $x$ uses bounded loops.

Use a deterministic program with natural-number counters. At a distinguished instruction, called the checkpoint, it keeps $x,s$. One trip back to the checkpoint clears all temporary counters, computes $g(x,s)$, replaces $x$ by the result, increases $s$ by one and clears temporary counters again. Other than the return to the checkpoint, this is a bounded-loop program. We explain the implementation carefully since acyclicity is needed on **all** configurations.

The elementary instructions are increment and jump, jump, and test for zero with decrement on the nonzero branch. Bounded loops suffice for primitive recursive functions by [Meyer and Ritchie, Theorem 1](https://people.csail.mit.edu/meyer/meyer-ritchie.pdf#page=2), or directly by implementing primitive recursion by an iteration counter, an accumulator and fresh registers for the step function. Zero, successor and projections use clearing, increment and copying, and composition uses successive blocks with fresh work registers. Copying without changing the source is done by clearing the target and a spare, moving units from the source to both, then restoring the source from the spare. Use distinct registers for these roles. Every clearing, transfer and restoration loop strictly decreases its tested register. Compile each bounded loop by copying its count to a private fresh register, testing and decrementing that register before each iteration, and never touching it in the body. The count is a snapshot, so changing the original register in the body causes no problem.

Every block exits in finite time even when entered in its interior with arbitrary counter contents. This follows first for clearing and copying by the strict decreases, then for concatenation and nested loops by induction. In a loop an initial partial body exits to the test, and subsequent iterations decrease the private count until zero. There are no other backward branches within the block. At the checkpoint arbitrary work data are erased, so the next checkpoint really has stage $s+1$. Every trajectory reaches a checkpoint and thereafter its checkpoint stages strictly increase. No configuration can be on a directed cycle.

Starting at a checkpoint with $(x,0)$ and zero work counters, the value at stage $s+1$ is $\min[x]_{R_s}$ by nesting of the equivalences. Consequently two such starts meet in forward time precisely when their inputs are $R$-equivalent. A meeting inside a block implies a meeting at the next checkpoint. For a deterministic forward map, having intersecting forward orbits is an equivalence relation. For transitivity, two meetings on the middle orbit can be followed to the later of the two. This equivalence is exactly undirected connectivity, since it contains each edge and meetings give paths.

Encode a counter vector by
$$
                    k=\prod_{i=1}^h (p_i')^{c_i},
$$
where the $p_i'$ are distinct rational primes. More generally every $k\ge1$ is used with counter values $\operatorname{ord}_{p_i'} k$, and its remaining prime-to-these-primes factor is carried unchanged. Number the instructions $j=1,\ldots,J$ and encode the whole state by $Ak+j$ for $A>J$. Increment multiplies $k$ by $p_i'$ and unconditional jump leaves $k$ unchanged. In either case set $k=n+1$. For the decrement branch set $k=p_i'(n+1)$ and replace it by $n+1$. For the zero branch use $k=p_i'n+l$ for each $1\le l<p_i'$ and leave it unchanged. The next instruction replaces $j$ by its target. These are exactly finitely many affine templates with positive slopes and intercepts. They have disjoint sources and no target outside the state encodings. Unused integers are isolated. The extra prime factor cannot introduce cycles because projection to the counters and instruction respects every step.

There are no loops or opposite edges. An undirected cycle would require one outgoing edge at every vertex of the cycle since each vertex has at most one and their total on the cycle is its length. This would be a directed cycle. Thus the graph is a forest. The encoded starts give the asserted computable injective reductions, and no edge joins two starts since a complete checkpoint trip has more than one instruction.

## 3. From paths to independent fields

For every $i$, $p_i$ is irreducible over $\mathbb Q$ by Eisenstein at two. Even over $\overline{\mathbb Q}$ the $p_i$ are squarefree with disjoint zero sets, since a complex root has absolute value $2^{1/i}$. Valuation at one such zero for each $i$ gives independent square classes over either rational function field.

Recall the elementary multiquadratic fact. If $a_1,\ldots,a_s$ have independent square classes in a field of characteristic zero, adjoining their square roots gives degree $2^s$, with the independent sign changes as Galois group. The kernel on ground-field square classes is precisely their span. Inductively, in the extension from the first $s-1$ elements any square root of a nonzero ground-field element is a simultaneous eigenvector for the sign changes. The monomials in the square roots with exponents zero or one form an eigenbasis with distinct characters. Thus the square root is a scalar times one such monomial, proving the kernel statement and the degree increase. The sign changes extend independently by the defining equations. Infinite lists use the union of the finite statements.

Write $e_i$ for the class of $p_i$ in the vector space over $\mathbb F_2$. Each edge contributes $e_i+e_j$. Every nonempty finite subset of edges has a leaf, and the coordinate at that leaf is nonzero in the sum. Hence the classes are independent, proving disjointness. Equality of the finite degrees before and after extending constants proves regularity of every finite subcompositum and hence of their union.

The edge span contains $e_u+e_v$ exactly when $u,v$ are connected. Sum along a path for one implication. Conversely each generator has even coordinate sum in each connected component. This proves universality by Section 2, also after adjoining algebraic constants. The relation is computably enumerable by finite path search. The reduction of any computably enumerable set uses the equivalence relation joining precisely the pairs $2i,2i+1$ for its members $i$, with no other identifications. Apply the encoding to these two distinct starts. The extra field is distinct from every listed one by independence of the vertex classes and absence of edges between starts. It preserves independence precisely for nonmembers.

Finally, each vertex class alone is outside the geometric edge span by parity. When the vertices are disconnected the two classes are independent modulo that span even geometrically, so the two adjunctions preserve regularity. When connected, a square root of $p_u p_v$ already lies in $C$, so the new compositum contains $\sqrt{2}$. For the single extension use the same geometric parity argument in the disconnected case. In the connected case it equals $C(\sqrt 2)$, genuinely quadratic by regularity of $C$. Finally $p_i p_j$ has constant term four, so both square roots are in $\mathbb Q[[t]]$ by Hensel lifting. This proves Theorem 1.

## 4. Labelling roots uniformly

Write $\mathbf t^\alpha=\prod_i t_i^{\alpha_i}$. Start with $\overline{\mathbb Q}\subset\mathbb C$ and take the iterated Puiseux field, at each step adjoining Laurent series in $t_i^{1/m}$ for all positive $m$ to the preceding field, taking their union. It is algebraically closed by the Newton–Puiseux theorem in characteristic zero. Its real part, formed by the same construction over the real algebraic numbers and ordered by leading sign at each step, is real closed. Indeed adjoining $\mathrm i=\sqrt{-1}$ gives the entire field. Fix as algebraic closure of $F$ its relative algebraic closure here. Exponents of leading monomials are ordered lexicographically starting from the **last** coordinate.

Label the distinct roots of each nonzero specialization by sorting first their real parts and then their imaginary parts. A fixed number of complex quantities is treated as pairs in the real closed field. A test on labelled roots by polynomial identities, inequalities on real or imaginary parts, or existence of further such roots can be evaluated by real closed field quantifier elimination. To specify a labelled list assert strict ordering, vanishing and exhaustion of the roots. There are finitely many possible lengths including zero. Insert extra variables for the finitely many input monomials, performing elimination **before** substituting their variable exponents.

The remaining tests concern signs of fixed sums of monomials with real algebraic coefficients and affine exponents. Group equal exponents, add coefficients and use the first nonzero term. All order and equality comparisons of exponents are Presburger. Rational affine exponents of fixed denominators work too. Thus the tests give effective Presburger descriptions on the indices and finitely many labels. A fixed algebraic element over $F$ may be specified by its polynomial and a label. The ordering is a device for selecting actual roots. The geometric and arithmetic tests themselves need no privileged labelling.

## 5. One local field for the entire infinite compositum

There is an additional uniform statement. Given the templates, one can compute a finite Galois extension $L/\mathbb Q$ and an integer $e\ge1$ such that **all** their specialized roots are in
$$
             L((t_1^{1/e}))\cdots((t_r^{1/e})).
$$
Consequently even the full infinite compositum has constant field contained in $L$. The exact constant-field test in Theorem 1 shows the importance of distinguishing this bound from determination of the constants.

Take $e$ to be the factorial of an upper degree bound in $Y$, with minimum one. In the iterated Puiseux field independently multiply each $t_i^{1/m}$ by a compatible system of primitive $m$-th roots of unity, fixing the other variables and the constants. This defines automorphisms coefficientwise by induction. Their $e$-th powers fix each specialized root, since each automorphism permutes at most the degree bound many roots of its polynomial. Comparing coefficients recursively forces every exponent in a root to belong to $(1/e)\mathbb Z^r$.

To bound constants, for each possible specialized degree at least two form the resultant in $Y$ of $P(n,Y)$ and $P(n,Y+Z)$, using that degree. This is a nonzero polynomial in $Z$ and vanishes on every difference of two roots of that polynomial. Its expansion has fixed rational coefficients and variable integral affine monomial exponents. For any nonzero difference with leading term $c\mathbf t^\alpha$, the terms of least exponent after substitution give
$$
                       \sum_{j\in I} b_j c^{k_j}=0 .
$$
Here one first combines equal monomials of the same $Z$-degree and drops zeros. The displayed polynomial is nonzero because distinct monomials of the same $Z$-degree then have different exponents even after substitution. Its coefficients are sums from fixed finite lists. This gives an effective finite set of possible $c$ by listing all nonzero such polynomials. Moreover at least two different powers must occur, so $\alpha$ is one of finitely many rational affine expressions in the indices obtained by equating exponents.

Let $L$ be a finite Galois extension containing these possible coefficients and the $e$-th roots of unity. Every automorphism of $\overline{\mathbb Q}/L$ acts coefficientwise and permutes the roots. If such an automorphism $\sigma$ moved $y$, the nonzero difference $\sigma y-y$ would have leading coefficient fixed by $\sigma$. Adding its successive images over a full orbit would give a nonzero leading term, contradicting telescoping. Thus every coefficient of every root lies in $L$. This includes linear templates, whose unique roots are automatically fixed. The bound on constants follows immediately since the algebraic constants in the iterated field are the constant series algebraic over $\mathbb Q$.

The local actions allowed in Theorem 2 are those of
$$
              \mu_e^r\rtimes\operatorname{Gal}(L/\mathbb Q)
$$
acting on this field by chosen multipliers of the fractional powers and by constant automorphisms. They fix $\mathbb Q((t_1))\cdots((t_r))$. In one variable the multiplier action is the usual local inertia action after restriction to the splitting fields. To compute the action, first determine all labelled leading differences. Test candidate exponents and coefficients from the finite lists, enlarged by all needed roots of unity for leading coefficients. A proposed leading term $c\mathbf t^\alpha$ is correct if the quotient by $\mathbf t^\alpha$ is closer to $c$ than a fixed small positive rational radius, chosen below half the separation of the finite nonzero candidates from one another and from zero. Squared distances are computed with the real and imaginary parts. A smaller actual exponent yields infinite magnitude and a larger one yields infinitesimal magnitude, so this is exactly a test of Section 4.

An action with multipliers $\zeta_i$ and coefficient automorphism $\sigma$ transforms a leading term into
$$
           \sigma(c)\prod_i\zeta_i^{e\alpha_i}\,\mathbf t^\alpha .
$$
All multiplier powers require only congruences. The permutation on each root set is uniquely determined by the resulting table of leading differences. Indeed a permutation preserving that table could not move a root, by summing the consecutive differences on its cycle as above. Testing finitely many permutations gives the claimed Presburger descriptions.

## 6. Global Galois tests

We require a rationality test for a **specified** labelled algebraic value which satisfies a monic equation with polynomial coefficients in $\mathbb Q[\mathbf t]$ having bounded numbers of terms and fixed rational coefficients before combining monomials. Their nonnegative exponents are integral affine on each of finitely many Presburger cases. The specified value is given by a polynomial expression in labelled roots and input monomials.

If this value belongs to $F$ it belongs to $\mathbb Q[\mathbf t]$ by integral closedness. The number of its terms is effectively bounded by [Fuchs, Mantova and Zannier, Theorems 1.1–1.2 and the effectivity discussion on p. 8](https://arxiv.org/pdf/1412.4548). Indeed specialize $t_i=x^{N_i}$ with positive integers separating the finitely many terms of the candidate polynomial. Such integers exist by avoidance of finitely many hyperplanes. Their values need not be known. The univariate equation is still monic and the number of coefficient terms cannot increase, giving the asserted multivariate bound.

Introduce up to this bound many distinct nonnegative exponent vectors and unknown nonzero coefficients for a candidate polynomial, including the empty candidate for zero. Substitute into its monic equation. Partition the resulting terms according to equality of their exponents. Each pattern imposes linear equalities and disequalities on indices and exponents, and fixed polynomial equations on the coefficients by summing in each block. Discard integer patterns with no solution, including the previously imposed case conditions. For each remaining pattern the coefficient system has **finitely many** solutions over $\overline{\mathbb Q}$. Fix any one permitted assignment of all integer variables. Every solution gives a root of one fixed monic polynomial in the function field, and distinct coefficient vectors give distinct roots by distinctness of the support. Hence zero-dimensional algebra gives the complete list, from which we retain only rational coefficients.

To test the specified value, require equality with one of these polynomial candidates for some allowed exponent vectors. Section 4 gives Presburger descriptions of the equalities and integer projection eliminates these vectors. This avoids mistaking existence of some rational root for rationality of the chosen one.

Now fix a tuple of labelled root sets and concatenate the lists into $y_1,\ldots,y_m$. Work on a case of fixed specialized degrees and fixed numbers of distinct roots. For a subgroup $H$ of the product of the symmetric groups on the lists form the polynomial with auxiliary indeterminates
$$
                 \prod_{\sigma\in H}
                    \left(W-\sum_{i=1}^m U_i y_{\sigma(i)}\right).
$$
Its coefficients are in $F$ precisely when the arithmetic image in the given labels is contained in $H$. Indeed all the linear factors are distinct by distinctness inside each list. Acting by a permutation $\tau$ changes the indexing set to $\tau H$, and unique factorization gives the assertion. Coincidences of roots in different lists do not affect this argument.

Here is how to apply the rationality test. For each original template multiply its roots by its nonzero leading coefficient $a$. For degree $d$ the rescaled roots satisfy the monic polynomial $a^{d-1}P(n,Y/a)$. Scale further by a monomial of sufficiently large exponents so that every coefficient is polynomial in $\mathbf t$. This is possible piecewise by taking coordinatewise maxima of the finitely many required shifts. Scaling preserves the labelled permutation action, keeping the original labels. Use the scaled lists in the auxiliary polynomial.

Each coefficient $v$ of that auxiliary polynomial is an integral polynomial expression in the scaled roots. To find a monic equation for it, take the product of $Z-v$ over all assignments to its slots of a scaled root of the appropriate polynomial, counting roots with multiplicity and allowing repeated choices. The coefficients are symmetric in the full root multiset of each polynomial separately, taking separate formal copies for repeated lists. Express them by elementary symmetric functions. This gives exactly a monic equation of the required sparse form, with a fixed finite expansion independent of the integer indices. The case of empty lists needs no roots. Subgroup containment tests now compute the exact arithmetic image.

To read the geometric image include also the conjugates of a primitive generator of $L$ from Section 5, using a constant template. Take the subgroup of the augmented arithmetic image fixing them pointwise and project back to the required lists. Indeed the intersection of a finite splitting compositum $B$ with $\overline{\mathbb Q}(\mathbf t)$ is its constant extension $(B\cap\overline{\mathbb Q})(\mathbf t)$ by Galois correspondence for constant extensions. This lies in $L(\mathbf t)$ by Section 5. Hence fixing $L$ gives precisely the geometric image after projection. The use of the same labels throughout also gives the relative positions of the groups and local permutations.

## 7. Logical closure

Replace a root variable by its indices and one of the finitely many labels, restricting to its allowed domain. Sections 4–6 give effective Presburger formulas for all atomic tests. Ordinary quantifiers now use Presburger elimination. No absolute Galois automorphism is being chosen separately at different occurrences of the same root.

We give the Ramsey elimination for completeness. For an infinite sequence pass to a subsequence with fixed labels and a single residue vector modulo a common multiple $m$ of the congruence moduli in a quantifier-free description of the predicate. Include membership of the objects in their domains. All remaining atoms are comparisons of expressions
$$
                     \sum_{i=1}^h a_i x_i-c(z)
$$
with zero, with integral rows $a_i$ and fixed parameters $z$. Pass again to a subsequence on which every row function of a single member is constant, tends to positive infinity or tends to negative infinity. This is possible for a finite list of integer sequences. On suitably spaced increasing tuples the sign of each expression with a moving row is decided by its last moving slot. Indeed at each new choice all moving values can be made large enough in magnitude to dominate the earlier terms, bounded terms and parameter constants in every such comparison.

Enumerate these three possibilities for the rows, the labels and the residues. Ask for a vector $u$ in the chosen residue and a nonzero vector $v$ divisible by $m$ such that constant rows vanish on $v$ and moving rows have their prescribed signs there. Evaluate comparisons with no moving rows on the constant tuple $u$, the others by the last moving slot, and congruences by the residue. This is a Presburger test. Necessity follows by subtracting the first vector of the subsequence from a sufficiently late one to get $v$, using distinctness and the fixed labels. Conversely the vectors
$$
                         u+M^j v,\qquad j\ge1,
$$
with the chosen labels work for every sufficiently large positive integer $M$. The last nonzero power dominates in each moving comparison since the indices are distinct and increasing. One may take $M$ larger than two plus twice the sum of the absolute coefficients including the constant in each expression. All vectors are distinct. Induction eliminates arbitrary nesting and proves Theorem 2.

Thus a single effective description suffices for all fixed-arity tests of algebraic choices, including quantification over infinite sequences. The forest construction uses quantification over paths of unbounded finite length, which detects precisely the extra dependence in the infinite compositum.

