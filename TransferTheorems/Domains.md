# A domain dichotomy for ambient Presburger selection

Let $`D`$ be fixed inside a semilinear carrier in $`\mathbb N^d`$ of dimension at most two (each linear component has period span of dimension at most two). Specify $`D`$ by any Boolean combination of Presburger conditions and upper polynomial tests $`u\le P(v)`$ on total nonnegative Presburger terms, with nonnegative integer polynomial coefficients. No hidden variables in this domain description are needed or allowed beyond Presburger definitions. Specifications on $`D`$ are **positive** as in [Theorem 8](Selection.md), using upper polynomial tests and arbitrary Presburger predicates. A selector is a total ambient Presburger function correct on $`D`$.

**Theorem 9.** An effective test on the domain gives exactly two cases.

| Decision problem for varying positive specifications | Case I | Case II |
|---|---|---|
| Totality on the domain | decidable | $`\Pi^0_1`$-complete |
| Presburger choice of all witnesses | equivalent to totality, effective | $`\Sigma^0_1`$-complete |
| Presburger choice of designated outputs with remaining witnesses existential | equivalent to totality, effective | $`\Sigma^0_2`$-complete |

Both hardness assertions for choice hold even for specifications promised total. In the last row one designated scalar suffices. All hardness is under computable many-one reductions. The fixed domain
```math
 \mathcal P=\{(B,D')\in\mathbb N^2:D'\le B^2\}
```
is in Case II, with no extra input coordinates. More generally every polynomial ceiling of degree at least two with positive leading coefficient and nonnegative integer coefficients is in Case II. Removing a polynomially bounded band can instead give Case I, for instance $`m>n^2`$.

### A binary decision lemma and the case test

Satisfiability of any Boolean combination as in the domain description on such a carrier is decidable. Graph all term values simultaneously, splitting also by the truth values of the Presburger predicates. Decompose the resulting Presburger graphs on the carrier into linear sets. Projection to the input is injective on each rational period span. Indeed a relation on the projected periods yields, after clearing denominators and separating signs, two graph points over the same input. Functionality gives the full relation. The projected span has dimension at most two, since a higher-dimensional grid cannot lie in a finite union of affine subspaces of dimension at most two. For example the product of linear equations cutting out proper containing hyperplanes would vanish on an entire natural grid without being identically zero.

Split each linear set into finitely many with independent periods. Discard zero periods. A dependence gives equal positive integral combinations on disjoint sides. In a representation minimizing the sum of coefficients on the left, one of those coefficients must be below its corresponding threshold or the left combination could be replaced by the right. Split on that index and its bounded value and recurse with fewer periods. Thus each chart is an injective affine parametrization of the inputs by zero, one or two natural variables, with a Presburger inverse on its image. All term coordinates there are affine with nonnegative coefficients.

In one variable all polynomial signs stabilize effectively. In two variables take the wedge $`n\le m`$, then exchange the variables for the other wedge. Bounded strips in $`n`$ are univariate. For large $`n`$ a nonlinear monomial involving $`m`$ dominates any affine left side uniformly on this wedge. For every remaining nonlinear test the nonlinear part is a univariate polynomial in $`n`$ with positive leading term. After moving the affine terms the test is eventually true or is
```math
 m\le \lfloor P_0(n)/c\rfloor
```
with $`c>0`$ and $`P_0`$ integral of degree at least two and positive leading coefficient. Keep linear tests as such. Choose an integer $`C`$ so large that all linear tests stabilize in the far wedge $`m>Cn`$ for large $`n`$. In the bounded-ratio region $`n\le m\le Cn`$ the nonlinear tests are eventually true and the description is Presburger.

In the far wedge split $`n`$ into residues modulo a common multiple of the denominators. The floors are then rational polynomials integer-valued on that progression. Sort them by eventual sign of differences, include the lower cut $`Cn`$, and discard empty intervals. All cuts are inclusive upper bounds, so the intervening integer bands are open on the left and closed on the right. The final band has no upper bound. On each band the Boolean expression has fixed truth. This proves the lemma, with effective thresholds obtainable by leading-term domination.

**Case II** occurs if in some chart, direction and residue the eventual far wedge has a nonempty accepted part with a finite highest band and no accepted final tail. Otherwise take **Case I**. For this test use only the domain data. Overlapping charts are harmless as the description on each is the actual membership test. The proof below shows the outcome is intrinsic.

**Companion semilinearity criterion.** In this same domain language, semilinearity of the domain is decidable. It holds exactly when, on every eventual far wedge and residue, all the nonempty bands have the same truth value as the final tail. Sufficiency follows by the chart decomposition, which then gives a Presburger formula. For necessity suppose some band differs from the tail. Its upper cut grows superlinearly, so the point at that cut lies arbitrarily far beyond every linear bound as the first coordinate grows. If membership were Presburger, pull it back to the chart. Quantifier elimination shows that for a fixed sufficiently large first coordinate, above a fixed linear bound on the second coordinate membership depends only on the latter's residue modulo one fixed modulus. Raising the second coordinate by a multiple of that modulus into the final tail gives a contradiction. This criterion includes domains in Case I that fail semilinearity. It concerns the displayed Boolean description, leaving arbitrary existential projections outside its scope.

### Why Case I admits choice

Use the separated-sequence criterion proved in Theorem 8, with $`H`$ also large enough to dominate all polynomial bounds used in the domain description. Pass to a chart, wedge and residue. Bounded strips and the eventual bounded-ratio portion are semilinear. On an accepted far wedge with a final tail and $`m/n`$ bounded along a subsequence, restrict to a fixed larger bounded-ratio portion, again eventually semilinear. Otherwise pass to $`m/n\to\infty`$ with $`n`$ divergent. Separated representatives of the chart parameters preserve this by the individual Presburger comparisons $`m>jn`$ for each fixed $`j`$. They therefore have $`m`$ beyond every fixed power of $`n`$, placing them in the accepted final tail. The affine chart sends these representatives to separated inputs with matching Presburger truths, since every input form pulls back to a rational affine form of the parameters. The criterion proves uniform inner coverage under totality. Coverage of a Presburger inner projection on $`D`$ is decidable by the binary decision lemma. Individual counterexamples are testable by Theorem 8. This proves the first column.

### A polynomial top in Case II

The product inequalities in [McAllester, Givan, Witty and Kozen](https://doi.org/10.1109/LICS.1996.561313) and the bounded multiplication construction of [Cantone](https://arxiv.org/abs/2612.34346v2) provide background for this step. Here the input domain itself supplies the exact bound needed to check products on its upper edge.

Restrict by a Presburger condition to the witnessing chart, direction, residue and sufficiently large $`n`$. Reparametrize the progression by $`n=aB+b`$ with $`B\ge0`$. The largest accepted value of $`m`$ is $`h(B)`$, an integral polynomial of degree at least two. Indeed one may refine the progression by a multiple of the denominator so every nonconstant coefficient is integral, and the constant is integral by the floor. By shifting the starting point far enough all coefficients are nonnegative and the quadratic coefficient is at least one, by the eventual positivity of the derivatives. Every top point occurs in $`D`$ and all points of $`D`$ in the restriction have $`m\le h(B)`$. The inputs on the top have coordinates polynomial in $`B`$. Use total Presburger extensions of the chart coordinates by zero off the chart.

In each reduction allow arbitrary outputs off this restriction or when $`m+1\le h(B)`$. On the top, for $`a',b'\le B`$, the equality $`c=a'b'`$ is imposed by
```math
 c\le a'b',\qquad
 m\le (h(B)-B^2)+(B-a')B+a'(B-b')+c .
```
Here $`h(B)-B^2`$ denotes the polynomial with its quadratic coefficient reduced by one. Differences in arguments are clipped at zero, which is Presburger. The right side on the top equals $`h(B)-a'b'+c`$. Thus all tests are positive. In particular the bound $`y^2\le B`$ for $`y\le B`$ uses just
```math
 m\le (h(B)-B^2)+(B-y)(B+y)+B.
```
These are direct upper polynomials. Their large values need no witness coordinates. Presburger term graphs, if named by extra coordinates, are total functions of the displayed data.

Every scalar ambient Presburger function takes its values from finitely many rational affine formulas. Indeed in a linear component of its graph the output row kills the kernel of the input period matrix by the same signed relation argument used above, so factors through that matrix. On the top this gives a finite list of polynomials in $`B`$. Any such function satisfying $`0\le y\le\sqrt B`$ at every top point is bounded there. Each nonconstant polynomial eventually lies outside this range.

### All witnesses visible

Use a fixed natural-number polynomial circuit certificate for membership of an index in a computably enumerable complete set by [DPRM](https://www.scholarpedia.org/article/Matiyasevich_theorem). Use linear tests and multiplication gates, with every proposed wire at most $`B`$. On the top allow either a valid certificate or $`y\le B`$, the displayed square bound and $`B+1\le(y+1)^2`$. This second branch forces $`y=\lfloor\sqrt B\rfloor`$ and supplies totality. If a certificate exists, one fixed tuple works for every large $`B`$, and finitely many small $`B`$ need only a finite lookup. This prescription on the chart need never recognize its nonlinear top, because every output is allowed below it. If no certificate exists the forced values contradict boundedness. This proves $`\Sigma^0_1`$-hardness. For the upper bound enumerate candidate Presburger graphs, check total functionality, and test violation by the binary lemma after substituting the candidate's Presburger output functions.

### Hidden witnesses and totality

Let $`W_e`$ be a standard enumeration of computably enumerable subsets of the naturals. Fix a DPRM certificate circuit for $`N\in W_e`$. Decode $`B`$ as a tuple consisting of $`N`$, a proposed list of wire values and an arbitrary padding integer. Use nested Cantor pairs. For a pair code $`p`$ the unique components $`a',b'`$ satisfy
```math
 s=a'+b',\qquad 2p=s^2+s+2b',\qquad 0\le b'\le s .
```
Uniqueness and existence follow by the consecutive triangular-number intervals. Each component and $`s`$ is at most $`p`$, so all decoding squares can be imposed exactly by the top multiplication test, with product outputs allowed above $`B`$. Every fixed tuple of data has arbitrarily large codes by padding.

Compute each required product of proposed wires exactly by the same test, then compare to the proposed answer by Presburger predicates. Constants such as $`e`$ may be checked against proposed constant wires. Thus validity and invalidity are both expressible positively, with no freedom to falsify a valid decoding. Requiring invalidity on the top gives totality precisely for $`W_e=\varnothing`$, proving $`\Pi^0_1`$-hardness. Its upper bound follows from decidable individual existential tests.

For scalar choice always require on the top $`y\le B`$ and $`y^2\le B`$ as above. Additionally require
```math
 \text{invalid certificate}\quad\lor\quad N^2>B\quad\lor\quad y\ge N .
```
The middle predicate uses an exact hidden square followed by a Presburger comparison. No auxiliary output other than $`y`$ is designated. This specification is total, as the integer square root always works. If $`W_e`$ is finite with maximum $`M`$ (zero for the empty set), choose $`\min(M,\lfloor\sqrt B\rfloor)`$, eventually constant and hence Presburger. If $`W_e`$ is infinite, every member $`N`$ has a valid padded code $`B\ge N^2`$. The selected values must be unbounded, contradicting the polynomial-list bound.

For completeness, finiteness of $`W_e`$ is $`\Sigma^0_2`$-complete. It says there is a bound on all enumerated elements. For a predicate $`\exists i\,\forall j\,R(e,i,j)`$ with decidable $`R`$, at stage $`s`$ enumerate the least $`i\le s`$ passing all tests through $`s`$, or $`s+1`$ if none. The sequence stabilizes at the least true witness if one exists and tends to infinity otherwise. This gives hardness. Finally existence of a total Presburger graph satisfying the hidden specification has a $`\Sigma^0_2`$ definition by quantifying a candidate and testing each input by Theorem 8. This completes the classification.

The reductions use one fixed specification per row with one index parameter once the domain is fixed. The distinction between the two choice problems is exactly which coordinates must themselves be Presburger functions.
