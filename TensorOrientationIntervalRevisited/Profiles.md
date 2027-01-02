# All predicates of an attainable sign profile

Use the ternary field and write $P_j$ for three-tensor comparison requiring determinant one on the first $j$ slots. Let $R$ ask whether a tensor has an automorphism of negative first determinant. Determinants are bits, with one denoting a minus sign. The profile $D$ of attainable vectors is empty or $x+H$, by composing one comparison with all source automorphisms. In particular the profile is not supplied as data.

Allow a fixed number of independent profiles, each on a fixed number of determinant bits of a bounded-order system with named spaces. The bits may be linear combinations of signs. This includes the first $r\le3$ signs of a raw tensor. Each question here is a fixed Boolean function of these profiles. We use valid, common-format inputs and check syntax separately.

## Realizing tests

Use the [six-cycle theorem](../TensorDeterminantsOnCubes/Cycles.md) with even output side. It realizes any three determinant rows on named systems as the exact output profile since the extra slot scalars have trivial determinant over the ternary field. It works also for identical source and target. For more coordinates retain the named formulation. A marked nonzero vector on a line forces its change of basis, and an unmarked line supplies a free bit. Direct sums with marked inclusions add signs. Thus we can perform the following operations.

* Realize a constant flat $x+H$ by fixed bits and a free bit per basis vector of $H$. Conflicting pins on one line realize the empty profile.
* From a one-bit comparison of profile $E$ realize $\bigcup_{e\in E}(x+ev+H)$ by retaining its comparison and using its bit in the specified rows. Empty input gives empty output.
* Make any fixed flat conditional on ordinary comparison by adjoining the ordinary pair on independent names with zero weights.
* Ask for either value of a linear functional by $P_1$, or whether it is nonzero on an automorphism image by $R$. In the latter case use identical data and no shifts.

Ordinary comparison reduces to $R$. Use the algebra $\mathbb F_3\times\mathbb F_3$ with multiplication and unit. Treat the two input tensors as bilinear maps. Make direct sums of corresponding spaces into modules for the two idempotents and retain the componentwise bilinear map. Negative determinant on the algebra means the idempotents interchange. A lift gives an isomorphism of the original inputs, and any such isomorphism and its inverse lift the interchange. Compile the algebra determinant on the first slot. Ordinary comparison also reduces to $P_1$ by a pinned line.

## Theorem

Under deterministic polynomial-time truth-table reductions the following rules, applied in order, classify every such question. They require a constant number of nonadaptive queries for each fixed question.

| Behavior, holding the other entries fixed | Equivalent representative |
|---|---|
| Changing the translate of a nonempty profile without changing direction can affect the answer | $P_1$ |
| Otherwise changing direction at a nonempty profile can affect it | $R$ |
| Otherwise the answer depends nontrivially on which entries are empty | $P_0$ |
| Constant | No queries |

The representatives have not been proved distinct. For predicates increasing under inclusion of each profile the lower reductions are many-one and the upper reductions can use monotone decision functions.

**Proof of the upper bounds.** Ask for each of the two possible values of every nonzero linear functional. This recovers all the affine equations of a nonempty profile, whose intersection is exactly the profile by linear separation. Empty profiles fail both tests. For a profile with no sign coordinates use ordinary comparison for nonemptiness. In the second case ordinary comparison detects emptiness and the functionals having no reversal form the annihilator of the direction. In the third case only ordinary comparisons are needed.

For monotone predicates the two-bit answers per functional order profiles exactly by inclusion. Indeed, if a point in one profile lies outside a second nonempty one, some functional separates that point from the second. In the direction case use a nonempty bit and the reversal bits masked by nonemptiness. These order nonempty directions by inclusion. A translation-invariant increasing rule respects this order, since one may choose the zero translates. Test whether the answer vector dominates any of the finitely many accepting answer vectors. This is a monotone function even on inconsistent answer patterns.

**Proof of the lower bounds.** Any nonconstant predicate distinguishes an empty entry from some nonempty flat in some fixed context. Indeed any two input tuples can be joined through the all-empty tuple by such steps. The conditional flat construction therefore tests ordinary comparison up to negation in one query, without negation for increasing rules.

In the first case fix distinguishing translates $x+H$ and $x+v+H$. Their union is a flat $U$ because the sign field is binary. Exactly one of the two output values agrees with the value at $U$. Assign that translate to sign zero and the other to sign one. For nonempty one-bit input $E$ the output agrees with the value at $U$ precisely when $0\in E$. Test nonemptiness in parallel by the preceding reduction. For increasing predicates $U$ must be accepted and the empty entry rejected in this context. The single constructed instance then suffices.

In the second case connect two distinguishing directions through zero by chains of one-dimensional steps. Some step $H<H+\langle v\rangle$ distinguishes them. Use the self-profile of a reversal instance, which is $\{0\}$ or $\{0,1\}$. Its image $H+Ev$ realizes exactly these two directions. Read the answer or its negation. For increasing rules no negation is needed. This proves the theorem.

## Counts, coverage and conjunctions

For three signs there are eight points, twenty-eight affine lines, fourteen affine planes, the whole space and the empty set. Each of the seven line directions has four translates, and each of the seven plane directions has two. Thus there are 52 possible profiles. Translation invariance leaves sixteen possible directions and the empty case. Consequently among $2^{52}$ Boolean truth tables the first row accounts for $2^{52}-2^{17}$, the second for $2^{17}-4$, and the last two for two each. Among the 256 tests “some attainable triple belongs to a fixed set”, the empty set gives false, the full set gives ordinary comparison and all 254 others distinguish points. Thus each of those 254 receives $P_1$ by a many-one reduction and reduces back by a constant positive truth table. These statements use unrestricted profiles and need not hold on structural restrictions.

For self-profiles alone any nonconstant rule on a fixed number of profiles is truth-table equivalent to $R$ by the same flag argument. For inclusion of a prescribed $c$-space in an $r$-bit automorphism image, test reversal for the $2^r-2^{r-c}$ functionals nonzero on that space. A missed vector can be separated from the image by one of them. Relative coverage of a nonempty proper flat is translation-sensitive. Full relative coverage only tests nonemptiness and direction.

The zero test on an $r$-bit relative profile needs at most $2^r-1$ one-sign queries combined by AND. A nonempty $x+H$ misses zero exactly when some functional vanishes on $H$ and is one on $x$. An empty profile fails every test. Sums of independent profiles and linear corrections by self-profiles obey the same assertion by making separate copies. This gives three tests for $P_2$ and seven for $P_3$. Checking the three coordinate signs separately would fail on the line $\{(1,0,0),(0,1,0)\}$.

## All subgroup tests at a fixed finite field

Let $G=(\mathbb Z/(q-1))^3$ in exponent coordinates relative to a fixed generator. A subgroup test $T_H$ asks whether the relative profile meets $H\le G$. Inputs are raw tensors over the same fixed field. The following results require no ability to read exponents of unknown comparisons.

**Single comparison.** If $G/H$ embeds into $G/K$, then $T_H\le_m T_K$. Compose the quotient map with the injection. Lift the images of the three standard generators to $G$. They define an endomorphism $A$ because every lift is killed by $q-1$. Now $A^{-1}K=H$. Compile the three rows of $A$ on one cube of side divisible by $q-1$ using the six-cycle theorem. This preserves emptiness and gives precisely $AD$. For a shift of the required coset use fixed marked lines as well.

Thus isomorphic quotients give many-one equivalence. In particular if $q-1=\prod_\ell\ell^{a_\ell}$, at most $\prod_\ell\binom{a_\ell+3}{3}$ subgroup benchmarks suffice, by the three weakly ordered primary exponents between zero and $a_\ell$ at each prime. Each type occurs by a diagonal subgroup. This is an upper bound on the number of actual degrees. Over $\mathbb F_4$ it covers all thirteen planes at $P_1$ and all thirteen lines at $P_2$, including the four lines supported in every coordinate. Over $\mathbb F_3$ it gives exactly the four standard representatives before possible further identifications.

**Conjunctions.** Put $e=\exp(G/H)$. Then $T_H$ is equivalent under constant conjunctions to asking whether the first determinant is an $e$-th power. The latter test reduces by one comparison since $G/H$ contains an element of order $e$. Conversely a nonempty image coset in $G/H$ missing zero is separated from zero by a homomorphism to $\mathbb Z/e$. Indeed quotient by its direction, project to a cyclic factor detecting the resulting point, and embed that factor in $\mathbb Z/e$. Test all homomorphisms for attainable zero, including the trivial one for nonemptiness. Each pulls back to a monomial modulo $e$, realizable in one slot by the same construction. This includes $e=1$. The lists and the field-dependent padding are constant for fixed $q$.
