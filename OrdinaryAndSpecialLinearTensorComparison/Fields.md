# Unrestricted tensor comparison over ordered algebraic fields

Fix an enumeration of a computably enumerable set $A\subseteq\mathbb N$. Write $\operatorname{Pos}(A)$ for true finite formulas built from membership tests in $A$, constants true and false, conjunction and disjunction. Let $\operatorname{And}(A)$ be the version without disjunction. All reductions here are computable many-one reductions with no polynomial bound.

**Theorem.** Uniformly from the enumeration one can construct a computably presented ordered field $K_A$ algebraic over $\mathbb Q$ with effective univariate polynomial factorization and the following properties.

* On **unrestricted formats with arbitrary field entries**, ordinary three-tensor isomorphism and determinant-one three-tensor isomorphism both have exactly the many-one degree of $\operatorname{Pos}(A)$. This also holds for simultaneous GL and simultaneous SL substitution on symmetric cubes. Hardness already holds on symmetric integer arrays with scalar centroid over the algebraic closure.
* The joint pair of answers, ordinary and determinant-one, is computably isomorphic to the pair of truth values $(P,P\wedge Q)$ on positive formula pairs. This remains true on concise alternating integer arrays with scalar pair adjoints. Just testing one such array against **its own negative** under determinant-one substitution has the full degree of $\operatorname{Pos}(A)$.
* In format $2\times2\times2$ ordinary comparison is decidable, while independent determinant-one comparison has exactly the degree of $\operatorname{And}(A)$. In fact all ordinary comparisons of minimum side at most two are decidable.
* For one choice of $A$, no bounded set of target formats for either comparison suffices for an unrestricted computable many-one reduction from either one. There is an infinite strictly increasing sequence of fixed cube sizes for which the degrees increase strictly even when switching the group convention at every step.

The first assertion uses an upper bound for **arbitrary affine transporter torsors**, including disconnected stabilizers. The proof also gives decidable examples and computably enumerable complete examples. It concerns the computability of the two decisions as dimensions grow. It leaves open their polynomial-time comparison over standard finite fields.

The [ordered conic construction](../TensorIsomorphismAndFieldSpectra/Zero.md) separates the two decisions at a fixed format over a field built from function fields. Here the field is a different one, a union of totally real number fields. This permits a matching upper bound in **all** dimensions. There is no assertion that every computably presented ordered algebraic field admits this upper bound.

## Two facts about changing the number field

A torsor for a linear algebraic group $H$ over a field $K$ is a variety on which $H$ acts simply transitively after extending to an algebraic closure. A torsor has a $K$-point exactly when its class in $H^1(K,H)$ is trivial. We need the following facts for connected $H$ in characteristic zero.

1. Over a nonarchimedean local field, a torsor acquires a point over the unramified extension of degree $n$ whenever $n$ is sufficiently divisible, meaning divisible by a fixed positive integer.
2. Over a number field $K$, assume the torsor has a point at **every** completion. There exists a finite Galois extension $E/K$ such that the torsor has an $L$-point whenever $L/K$ is finite, linearly disjoint from $E/K$ and $[E:K]$ divides $[L:K]$.

We give details to account for the possible failure of the Hasse principle. First divide out the unipotent radical. A class trivial in the reductive quotient comes from a torsor of that radical, which is trivial. Indeed in characteristic zero a connected unipotent group is split and one applies additive Hilbert 90 along a filtration by vector groups. This works after every field extension. It therefore suffices to prove both assertions for reductive $H$.

Use [Borovoi and Kaletha, *Galois cohomology of reductive groups over global fields*](https://arxiv.org/pdf/2303.04120v7), abbreviated BK. Write $M=\pi_1(H)$ for the algebraic fundamental group, a finitely generated abelian group with finite Galois action. Write $M_\Gamma$ for coinvariants under a group $\Gamma$, i.e. the quotient by all $\gamma m-m$.

For the local assertion, BK Theorems 4.2.7 and 5.5.1 and Proposition 4.5.1 identify $H^1$ with the torsion in $M_\Gamma$ for the absolute Galois group $\Gamma$, with restriction given by transfer. Write $I$ for inertia and $\phi$ for a Frobenius lift. Choose $f$ so that $\phi^f$ acts trivially on $M$. The unramified extensions of degrees $f$ and $fh$ both have coinvariants $M_I$. Restriction from degree $f$ to degree $fh$ on this group is multiplication by $h$, since representatives for transfer are the powers $\phi^{fj}$ for $0\le j<h$. Choosing $h$ divisible by the exponent of the finite torsion subgroup proves the first assertion.

For the global assertion take $E/K$ finite Galois with no real places splitting a maximal torus of $H$ and its inverse image torus in the simply connected cover of the derived group. In particular the absolute Galois group of $E$ acts trivially on $M$. Write $G=\operatorname{Gal}(E/K)$. If $D$ is such a splitting field write $V_D$ for its places, $M[V_D]$ for the direct sum of copies of $M$ indexed by these places, and $M[V_D]_0$ for the kernel of the coefficient sum $\varepsilon$. The Galois action is diagonal on coefficients and places.

Here are the precise BK inputs.

* With $\Pi=\operatorname{Gal}(D/K)$, the kernel of localization at all places in $H^1(K,H)$ identifies, preserving the neutral point, with
  $$
  \ker\big((M[V_D]_0)_\Pi\longrightarrow (M[V_D])_\Pi\big).
  $$
  This is BK §§7.1–7.3, in particular Propositions 7.2.1 and 7.3.1. This kernel is killed by $|\Pi|$. Indeed its representatives in the larger module are sums of differences $\gamma u-u$, so the group norm kills them. The norm acts on the smaller coinvariants as multiplication by $|\Pi|$.
* Take a common finite Galois field $D/K$ containing $E$ and $L$, and put $\Delta=\operatorname{Gal}(D/L)$. Restriction at this level on the displayed class is transfer from $\Pi$ to $\Delta$. To express the result over $EL/L$ one projects places of $D$ to their restrictions on $EL$, leaving coefficients unchanged. This follows from BK Lemmas 5.6.1 and 4.3.1. The former gives transfer in absolute coinvariants, and the latter identifies the coinvariants at splitting levels by projection of places. The cosets for transfer are the same in the absolute and finite groups since the subgroup fixing $D$ lies in the subgroup fixing $L$. Projection to $D$ commutes with the sum over these representatives.

For clarity we compute this transfer. A representative of a locally trivial class is
$$
z=\sum_{\gamma\in\Pi}(\gamma-1)u_\gamma,\qquad
u_\gamma\in M[V_D],\qquad
\sum_\gamma(\gamma-1)\varepsilon(u_\gamma)=0.
$$
Since $\Delta$ maps onto $G$ by disjointness, a set $R$ of representatives for $\Delta\backslash\Pi$ can be chosen to act trivially on $E$. For $r\in R$ write $r\gamma=\delta_{r,\gamma}r'$ with $\delta_{r,\gamma}\in\Delta$ and $r'\in R$. For fixed $\gamma$ the $r'$ permute $R$. Hence
$$
\sum_{r\in R}rz
=\sum_{r,\gamma}(\delta_{r,\gamma}-1)r'u_\gamma .
$$
Project to places of $EL$ and identify $\operatorname{Gal}(EL/L)$ with $G$. Each $\delta_{r,\gamma}$ induces $\bar\gamma=\gamma|_E$. The projection of $r'u_\gamma$ has coefficient sum $\varepsilon(u_\gamma)$ because $r'$ acts trivially on $M$. Fix one place $w$ of $EL$. In the expression after projection we can replace each projected $r'u_\gamma$ by $\varepsilon(u_\gamma)[w]$. Indeed the difference has coefficient sum zero, so applying $\bar\gamma-1$ to that difference gives zero in the **smaller** coinvariants. Thus the transferred class is represented by
$$
[L:K]\sum_\gamma(\bar\gamma-1)\big(\varepsilon(u_\gamma)[w]\big).
$$
The sum alone has augmentation zero and vanishes in the larger coinvariants. Its class is killed by $|G|=[E:K]$ as above. This proves the second assertion, without a Galois assumption on $L/K$.

## The field tower

Construct $K_0=\mathbb Q\subset K_1\subset\cdots$ inside the real algebraic numbers. For each pair $(e,j)$ assign its own odd prime $p_{e,j}\equiv3\bmod4$. Use a fixed computable ordering of the pairs of order type $\omega$. At stage $s$ first assign the next prime, strictly increasing, larger than $s$ and all earlier auxiliary primes, and split completely in $K_s$. Such primes exist by the [Chebotarev theorem](https://ngtriant.github.io/notes/chebotarev.pdf) applied to the Galois closure and $\mathbb Q(i)$. The closure is totally real and hence disjoint from $\mathbb Q(i)$. One simply searches, using ordinary number-field arithmetic. A prime $p_{e,j}$ will be called marked for $e$.

Set $d_s=(s+2)!$. Choose a monic polynomial over $K_s$ of degree $d_s$ with the following properties.

* It has distinct real roots under every real embedding.
* At a place above a fresh rational prime $\rho_s$ it is Eisenstein. Take $\rho_s$ unramified in $K_s$, larger than $s$, two and all primes previously chosen, including the new marked prime.
* At every place above two, above each rational prime $\le s$ and above every marked prime assigned so far, impose the following local conditions. For two, and for each $p_{e,j}$ with $e$ seen by step $s$ in the given enumeration, it generates an unramified field extension of degree $d_s$. At the remaining prescribed places it splits into distinct linear factors.

These are compatible open conditions on the coefficients. Use irreducible reduction in the unramified case and approximate a product of distinct linear factors sufficiently closely in the split case, by Hensel's lemma. The latter does not require distinct residues of all roots. Weak approximation in number fields supplies a polynomial and a search in these open conditions is effective. Adjoin a root, choosing for instance the least root for the distinguished real embedding. This gives $K_{s+1}$. Let $K_A$ be the union. This notation fixes the chosen enumeration as well as the set $A$.

For every fixed number field $B$ the steps $K_{s+1}/K_s$ are eventually disjoint from $BK_s/K_s$, with an effective starting point. In fact once $\rho_s$ avoids the rational ramified primes of $B$, the base change $BK_s/K_s$ is unramified at the Eisenstein place. Its valuation-one constant term stays of valuation one there. The defining polynomial is still Eisenstein, proving disjointness. The starting point is effective because $\rho_s>s$.

An element has a unique description by its first containing stage and reduced rational coordinates in the successive power bases. Arithmetic, testing the first stage and real order are computable. To factor a univariate polynomial, take $B$ containing the input stage and a splitting field, obtained by ordinary number-field factorization. Beyond the effective starting point the Galois action on the roots does not shrink further, since the later steps are disjoint as just proved. Factoring at that finite stage therefore suffices, even for factorization over the union.

## Effective local obstructions

We explain how to compute a finite set of rational primes containing all finite local failures for a nonempty geometric torsor $X$ under a connected linear group $H$ over a number field $K$, both given by equations with their action. The finite set may be an overestimate.

Over $K$ the group $H$ is geometrically irreducible and smooth, and $X$ is smooth. We describe a finite certificate for using [Lang's theorem](https://math.stanford.edu/~conrad/249CS13Page/handouts/langunirat.pdf) after reduction.

1. Find a nonempty open $U$ of $H$ isomorphic to an open of a geometrically irreducible hypersurface. Such a description comes from a separating transcendence basis and primitive element of the function field, shrinking the source and target opens. Use a point in dimension zero. One can enumerate the opens, polynomial equations, rational expressions and denominators and check inverse identities on geometric points. Absolute irreducibility of a polynomial of fixed degree is tested by excluding factorizations with bounded factor degrees. Require that $U$ and every translate of $U$ meet, which follows from geometric irreducibility.
2. Record nonemptiness, the group laws and geometric transitivity of the action. Record also a finite cover of $X$ by smooth charts, on each of which a subsystem of equations with an invertible Jacobian minor cuts out $X$. Use generators of the radical ideal. Such charts exist by smoothness and the Jacobian criterion. One may search by checking the equality of zero sets locally and the indicated minors on the charts.
3. These checks are finite first-order assertions over the algebraic closure. The certificates persist outside an effectively found finite set of primes. For instance perform quantifier elimination for algebraically closed fields with the coefficients as parameters, tracking all nonzero constants used for division and all final tests. Equivalently take a finite proof from the axioms of algebraically closed fields with the number-field relations imposed using a primitive element, universally over its conjugates. Only finitely many characteristic exclusions and coefficient denominators occur.

At a remaining place reduce the varieties, using the reduced structures over the finite residue field. The group is geometrically connected since the translates of $U$ cover it, each is irreducible, and all meet $U$. Lang's theorem gives a residue-field point of $X$, and the smooth charts lift it by Hensel's lemma. For any specified rational prime $p$ we can also decide solubility at all places above it together. Write the equations in a rational basis of $K$ and ask for a solution over $\mathbb Q_p$, since $K\otimes_{\mathbb Q}\mathbb Q_p$ is the product of the completions. This uses the classical decidability of the $p$-adic fields by [Ax and Kochen](https://annals.math.princeton.edu/1966/83-3/p03) and Ershov, with the axioms for $\mathbb Q_p$ effective in $p$. The real places are handled by real closed field elimination.

## A finite positive formula for arbitrary transporters

For tensors over $K_A$ first work at a finite stage containing all entries. Take the affine variety of changes of basis carrying one tensor to the other, using inverse variables or determinant-one equations as appropriate. This is either geometrically empty or a torsor under a linear algebraic group, the target stabilizer. This description works also for a single simultaneous change and for affine transporter torsors generally.

Over the algebraic closure its geometric components are disjoint translates of the identity component of the group. All these data are computable over a finite Galois extension of the stage. For example use absolute primary decomposition, or search for a partition into disjoint closed sets each having a dense absolutely irreducible open as above. Density can be checked by computing the ideal of the closure of the open by elimination. The true partition exists since each component is irreducible, and no other such partition is possible. Test the finite Galois action on the pieces by polynomial identities. This also computes the identity component, which is Galois invariant.

Pass to a stage beyond the effective disjointness threshold for the common field of definition of all components. A component not fixed by the Galois action at this stage cannot become fixed later. Since the pieces are disjoint, it contributes no point over the union. A fixed component descends to the stage, for example by uniqueness of the reduced Gröbner basis of its ideal. It is a torsor under the connected identity component of the stabilizer. Apply the local procedure just proved to each such component.

Enlarge the stage again until its index exceeds every rational prime on the resulting finite lists. Local solubility outside those lists persists after extension. At this final stage test each component as follows.

* A real failure eliminates it because the tower is totally real.
* A finite failure at an unmarked odd prime eliminates it because all later extensions split there. No new prime on the list can be marked later, by the increasing lower bound on the marked primes.
* A finite failure at $p_{e,j}$ imposes the test $e\in A$. A failure at two imposes no test.

For a surviving component take the conjunction of its tests. The output is the disjunction over components. The empty conjunction is true and the empty disjunction is false.

Necessity follows from persistence at places where the tower splits. For sufficiency suppose one conjunction is true. At the remaining bad places all future steps, from some point on, are unramified of factorial degree. By the first fact on changing fields, the torsor has points at all places of some later number field. To see the simultaneous assertion, start after all finitely many required activations, with finitely many places over each bad prime. From each such place the later local extension is a single unramified field of arbitrarily divisible degree.

At this new stage $K$ choose $E/K$ as in the second fact for the reductive quotient of the acting group. For every later stage $K'$ the composite $EK'$ still splits the Galois action on $M$ and has no real places. Choose a stage $K'=K_s$ so late that $K_{s+1}/K_s$ is disjoint from $EK_s/K_s$ and $[E:K]$ divides $(s+2)!$. Then $[EK_s:K_s]$ also divides $(s+2)!$. The second fact, now applied over $K_s$, gives a point at $K_{s+1}$. This completes the upper reduction. The proof only uses the existence of $E$ at this last step. Computing the formula requires no search for a cohomological splitting field or bound on the time of any activation.

## Realizing all formulas

For an integer $m>0$ that is a product of distinct marked primes,
$$
m=x^2+y^2\text{ over }K_A
\quad\Longleftrightarrow\quad
e\in A\text{ for every factor }p_{e,j}\mid m .
$$
At an omitted factor the completion stays $\mathbb Q_{p_{e,j}}$ from the time of assignment, so a nonzero sum of two squares has even valuation. Conversely the affine equation is a torsor under the norm-one torus for $\mathbb Q(i)/\mathbb Q$. It has a point at the real place and at all odd primes not dividing $m$. At such a prime the sets of squares and of $m$ minus squares intersect modulo the prime by cardinality, with a nonsingular solution, and Hensel lifting applies. All possible failures then disappear in the tower by the preceding argument. This also proves the corresponding assertion for ratios of such products by clearing a square denominator and removing square factors.

In the [two-cube norm test and symmetric ternary construction](../TensorIsomorphismAndFieldSpectra/Zero.md), take $d=-1$. The proofs of those algebraic tests require only characteristic zero. In particular the symmetric ternary form $S_m$ with entries $113,223$ and their permutations equal to one, entry $333$ equal to $-3m^3$ and the others zero has scalar centroid over every extension. Ordinary comparison of $S_m,S_r$ holds exactly when $m/r$ is a norm. In that case a simultaneous determinant-one map exists. The independent special-linear pair $B_m,B_1$ from that proof tests the same norm within a supplied ordinary orbit of two-cubes.

Put a positive formula in disjunctive normal form. For each clause $j$ let $m_j$ be the product of its marked primes $p_{e,j}$, removing duplicate atoms within a clause. Use the empty product for true. For a nonempty list of clauses compare the two sums
$$
\bigoplus_{|I|\ {\rm even}} S_{\prod_{j\in I}m_j}
\qquad\text{and}\qquad
\bigoplus_{|I|\ {\rm odd}} S_{\prod_{j\in I}m_j}.
$$
If a clause is true, toggling its index matches the summands by isomorphisms. If all are false, two distinct subsets have a differing clause, and its unactivated factor occurs in no other clause. Thus no summand on one side matches any on the other. Ordinary equivalence must match summands since the centroid of the sum is the product of the scalar centroids. Indeed conciseness kills off-diagonal maps by testing one slot in a different summand from the other two. Conjugation must permute the primitive idempotents.

For an empty disjunction use zero versus a nonzero tensor. Apply the [symmetric construction](../TensorIsomorphismAndFieldSpectra/Symmetric.md) to both arrays. This gives the claimed simultaneous hardness for all four actions with integer entries and scalar centroid. The conversion uses no membership answers. Its size can be exponential in the number of clauses.

## Matching both answers

Use the ordinary and determinant-one bits $(G,S)$, with independent substitutions throughout or simultaneous substitutions on cubes throughout. For positive formulas $P,Q$ realize each by an ordinary integer comparison and apply [Theorem 1 on alternating forms](Scalar.md). This gives concise alternating integer arrays with scalar pair adjoints and bits $(P,P\wedge Q)$ in truth values. For simultaneous ordinary equivalence follow the map of multiplier one by $-I$. An identity first comparison gives a form and its negative, so testing those under determinant-one substitutions alone has the full degree of $\operatorname{Pos}(A)$. Conversely the upper reduction gives positive formulas for $G,S$. Taking these as $P,Q$ works since $S$ implies $G$.

There is even a computable bijection preserving both bits, for all tensor pairs and separately for the indicated alternating restriction. Use explicit syntax with malformed inputs assigned two false bits. Validity is decidable, including the linear algebra conditions. Every formula pair supplies infinitely many distinct tensor pairs of the desired color by scaling both nonzero outputs by the same positive integer. Every tensor pair supplies infinitely many formula pairs by appending true conjuncts. Alternate choosing the first unmatched string on each side in length-lexicographic order, matching it to an unused output of the corresponding construction. Every string is eventually matched, so simulation computes both directions.

## Thresholds and bounded formats

For the independent special-linear two-cube, the [quadratic algebra reduction](../TensorIsomorphismAndFieldSpectra/Zero.md) leaves a conjunction of two norm tests $x^2-dy^2=m$ with common $d$ and nonzero $m$, apart from effectively decided cases. If $d=0$ use effective factorization. If $d\ne0$ each test is a torsor under a connected torus, including the split case, so there is just one geometric component per test. The upper reduction thus gives a conjunction. Conversely a finite conjunction is tested by the single product of its marked primes using $B_m,B_1$, with constants handled by fixed yes or no pairs. This proves the $\operatorname{And}(A)$ assertion.

The [ordinary pencil algorithm](../TensorFieldDegrees/CharacteristicZero.md) applies because we have effective univariate factorization in characteristic zero. For a computably enumerable complete $A$, the fixed-format thresholds under the two independent actions are consequently as follows. Ordinary comparison is decidable for minimum side at most two and computably enumerable complete for minimum side at least three. Special-linear comparison is decidable for minimum side one and computably enumerable complete starting at two. Indeed enumeration of matrices gives the upper semidecision, the single-prime tests give hardness, and the padding and matrix arguments of [Extending to every format](../TensorIsomorphismAndFieldSpectra/Zero.md#extending-to-every-format) use only orderedness and the algebraic tests.

There is also a different choice of $A$ for which format growth matters in the computable many-one degree, even far above these thresholds. Write $\operatorname{DNF}_k(A)$ for the language testing at most $k$ disjuncts, each a finite conjunction of positive membership tests, with constants allowed. On any finite set of formats and any of the four actions our upper reduction has this form for some fixed $k$. Indeed the numbers and degrees of the defining equations and the number of variables of the transporter are bounded. The number of geometric components is bounded by the product of the degree bounds, taken at least one per equation. To see this intersect successively with the hypersurfaces. Retain contained components and use the projective Bézout bound on each other component. Thus a single computable bound works for the chosen formats even as field elements vary.

**Lemma.** There exists a computably enumerable $A$ such that for every $k\ge1$ the disjunction of $k+1$ individual membership questions to $A$ does not many-one reduce to $\operatorname{DNF}_k(A)$.

**Proof.** List the requirements for all pairs of a positive $k$ and a partial computable map in priority order. Each requirement starts by choosing $k+1$ fresh, distinct numbers outside all previously used numbers and higher restraints. Wait for its map to halt on that tuple. Use the usual staged dovetailing, giving each of the first $s$ requirements a turn by stage $s$. The only numbers ever put into $A$ are the acting requirement's own fresh numbers.

If the map halts, interpret malformed output as false. Freeze the other atoms in its output at their current values, temporarily treating the fresh numbers as Boolean variables. No formula with $k$ such conjunctions can compute their disjunction. If false at the zero vector, each term can be true at at most one unit vector. So at the zero vector or some unit vector the proposed answer differs. Enumerate the fresh number indicated by that unit vector if used, restrain all negative atoms of the proposed output and all unenumerated fresh numbers of the tuple, and mark the requirement satisfied. Cancel all lower requirements, permanently abandoning their old tuples and removing their restraints. Lower requirements later take fresh tuples. A higher action may cancel the present requirement in the same way.

By induction each requirement is cancelled only finitely often. After its last initialization it either witnesses divergence or acts once, and its chosen discrepancy is permanent because lower requirements respect its restraints. No lower action can enumerate a waiting requirement's numbers since fresh tuples are disjoint even from abandoned ones. This proves the lemma.

Fix that $A$. A disjunction of $k+1$ individual tests uses one fixed cube size in the even and odd construction, independent of the queried indices. Hence some fixed size cannot reduce to the chosen bounded targets. This holds even with the scalar-centroid symmetric restriction on the source. To see strict growth in both directions of the comparison, an earlier fixed format reduces to some $\operatorname{DNF}_k(A)$ and then to a later fixed format by the same construction. To obtain exactly $k+1$ clauses remove all false clauses first, repeat an existing clause to reach the prescribed length, and use a fixed inequivalent pair of that output size if none remain. Give repeated clauses fresh occurrence labels. The size can be taken larger by increasing $k$. No reduction in the opposite direction exists by the lemma. Choosing $k$ to bound all four conventions at the earlier size proves the simultaneous strict hierarchy.

### A gap already at six

For the same choice of $A$ we have the strict many-one inequalities

$$
 \mathrm{TI}(2) <_m \mathrm{TI}_{\mathrm{SL}}(2)
 <_m \mathrm{TI}(6) \le_m \mathrm{TI}_{\mathrm{SL}}(7),
 \qquad
 \mathrm{TI}_{\mathrm{SL}}(2) <_m \mathrm{TI}_{\mathrm{SL}}(6),
$$

where arguments denote cube sides and the three changes of basis are independent. Indeed ordinary comparison at side two is decidable, whereas its determinant-one variant has degree $\operatorname{And}(A)$ and $A$ cannot be decidable by the lemma. For either reduction from side two to side six reduce a conjunction to a norm test on a single ternary form pair and zero-pad. For strictness compare

$$
 S_1\oplus S_{m_1m_2}
 \qquad\text{with}\qquad
 S_{m_1}\oplus S_{m_2}
$$

using the ternary forms $S_m$ of the norm construction, with $m_i$ the distinct marked primes for the two tests. This is exactly the two-clause disjunction by the even and odd argument. A successful matching uses simultaneous determinant-one maps on summands. If swapping the blocks changes the total determinant to $-1$, reflect the first coordinate of one summand simultaneously in all slots. This preserves the form and corrects the sign. Thus the same disjunction is realized by either comparison at side six, even on concise symmetric inputs, and it does not reduce to $\operatorname{And}(A)$ by the case $k=1$ of the lemma. Finally padding an arbitrary ordinary six-cube once absorbs all three determinant corrections.

The strictness is for many-one reductions. Singleton membership tests and finite positive formulas always compute one another with unrestricted Turing reductions. The full comparison problems for each of these fields thus agree in Turing degree as well.
