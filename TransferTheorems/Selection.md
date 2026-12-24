# Positive selection by separation of growth scales

Work over $`\mathbb N`$ including zero. A specification is built by conjunction and disjunction from arbitrary Presburger conditions and upper tests
```math
 u\le F(v_1,\ldots,v_s)
```
on total nonnegative Presburger functions of the displayed variables. Each function $`F`$ is computable. Require the following effective rule after fixing any subset of its arguments to constants. Either give a Presburger description of the resulting upper test, or, with at least one argument left, give thresholds $`T(k)`$ such that
```math
 \min v_i\ge T(k)\quad\Longrightarrow\quad F(v)\ge k\max v_i
```
in the remaining arguments for every positive $`k`$. Constants use the first case. We call the second case expanding. Products satisfy the rule by inspecting the fixed factors, and so do exponentials $`2^v`$, arbitrary fixed positive heights of iterated base-two exponentiation, and $`\binom{v+w}{v}`$. For the last example with both arguments at least two, use $`\binom{v+w}{2}`$ as a lower bound. With one fixed argument the expression is a univariate polynomial, affine or eventually superlinear. No monotonicity of the general functions is required.

Upper tests with any polynomial of nonnegative integer coefficients are also allowed. For these introduce auxiliary variables at multiplication gates subject to upper product bounds, use exact addition and constants, and require the final upper bound. The largest evaluation is the true value by induction. Choosing all added variables will be permitted and they may subsequently be forgotten.

**Theorem 8.** Existential satisfiability is decidable. On a semilinear domain minus any existential projection of a specification, totality of a specification is decidable and implies effective simultaneous choice of all its witnesses by total ambient Presburger functions. A projection means that some coordinates are hidden by existential quantification. The same result applies if only designated outputs must be chosen. Two disjoint existential projections have an effectively obtainable Presburger separator.

We give the argument including the growth-scale step. We use [Ginsburg and Spanier on semilinear sets](https://www.csa.iisc.ac.in/~deepakd/atc-common/ginsburg-spanier-PJM-1966.pdf), effective Presburger quantifier elimination with congruences, and the resulting equivalence of Presburger and semilinear descriptions. A linear set has the form $`u+M\mathbb N^p`$ with nonnegative data.

### Outer and inner approximations

At cutoff $`K`$, for an upper test impose all implications obtained by partially fixing arguments to values at most $`K`$ for which the rule returns a Presburger description. The antecedent says the fixed arguments have those values and the consequent is that description. Their conjunction is an outer approximation. For the inner one take the disjunction over the same partial fixings including the empty fixing, requiring their equalities and either the exact Presburger test or, in the expanding case, for some $`1\le k\le K`$,
```math
 \min v_i\ge T(k),\qquad u\le k\max v_i .
```
Use the approximations in place of the upper tests, keeping the positive Boolean operations. The outer approximations decrease and the inner ones increase. Both are Presburger. Every individual true tuple eventually passes the inner approximation by fixing everything.

If outer witnesses exist at arbitrarily large cutoffs, pass to a sequence with one fixed disjunct in disjunctive normal form. Graph all term values by Presburger constraints. Pass to a subsequence making each argument constant or tending to infinity. Freeze the constants. The tests with Presburger residuals hold eventually by the outer implications. Keep them and discard the expanding residuals. In the resulting semilinear system some linear component contains a subsequence. The ray from its base along the sum of its periods makes every required divergent argument grow linearly. All left sides are at most linear. Hence the discarded tests hold far along the ray. This proves satisfiability. Searching for a point and for an empty outer approximation decides the question. For two disjoint projections use the conjunction with shared inputs and separate witnesses. An empty outer conjunction gives disjoint Presburger outer projections, either of which separates in the appropriate direction.

### Separated representatives of input sequences

Fix a computable nondecreasing integer function $`H(t)\ge t^2+2`$ exceeding all values of the finitely many upper functions on the box of side $`t`$ (coordinates at most $`t`$). Write $`H^p`$ for iteration. After subsequence extraction, each rational affine form on an input sequence is eventually constant or tends to a signed infinity, residues of the integer coordinates stabilize separately for every modulus, and all ratios of divergent magnitudes have limits in the extended nonnegative reals. Countably many extractions here and below use a diagonal subsequence. These data in particular determine the eventual truth of each Presburger formula.

There exists another integral input sequence with the same eventual Presburger truths, in which two divergent form magnitudes are either comparable by fixed positive factors, or the larger eventually exceeds every fixed iterate of $`H`$ on the smaller. Call such a sequence separated.

Here are details. Order the divergent rational affine forms by magnitude modulo bounded ratios in both directions. Distinct classes give linearly independent representatives together with the constant one, since the largest term dominates every smaller one. There are thus finitely many classes. Forms up to each class are rational subspaces. Choose a basis adapted to this flag, starting with the bounded subspace, which includes one. For each divergent class divide its new basis values by the magnitude of a representative in that class and take their limits. No nonzero rational combination of this block of limits is zero, since cancellation would put the combination in the preceding subspace. Therefore replacing each block by its limit vector times a prescribed new scale preserves all eventual leading signs.

Keep bounded basis values exact. At step $`j`$ choose the first scale $`(j!+j)^2`$ and each next scale $`H^j`$ of the preceding one. These prescriptions specify a real point since the affine basis includes one. Its difference from the original point lies in the real common kernel of the bounded linear parts for all sufficiently large $`j`$. Round this difference in a fixed integral basis spanning that rational kernel over the reals, rounding coefficients to multiples of $`j!`$. The error is $`O(j!)`$, negligible even on the smallest divergent scale. Adding the rounded displacement to the original point preserves bounded values and eventual residues, gives nonnegative coordinates eventually by the coordinate signs, and preserves all affine signs. The gaps remain larger than every fixed iterate, since an extra iteration absorbs any fixed multiplicative factor. This proves the assertion by Presburger elimination.

### Lifting witnesses on separated inputs

Suppose a separated input sequence has witnesses throughout. We show that on a subsequence a single inner cutoff suffices. Freeze a disjunct, graph terms, freeze constant arguments, retain exact residuals and discard expanding ones as above. Take a linear component containing a subsequence of these full tuples. Choose representations in it. Absorb constant parameters into the base after further extraction so all remaining parameters tend to infinity. Write the full tuple as $`u+Mt`$ and the input part as $`v=u_0+At`$. With no remaining parameters the assertion is immediate.

Group parameters by mutual eventual domination by some fixed iterate of $`H`$, after stabilizing orders and every such comparison by subsequences. This is an equivalence relation by monotonicity and composition. Between successive groups the larger minimum exceeds every fixed iterate on the smaller maximum. In a group let $`m,h`$ be the minimum and maximum. We have $`h\le H^p(m)`$ for some fixed $`p`$. We will replace the parameters over the **same inputs** so every group has all its parameters mutually comparable by constant factors.

For one group let $`Q`$ be a rational linear map with kernel precisely the span of the columns of $`A`$ in strictly larger groups. Put
```math
 B=Q A_{\rm group},\quad b=Q(v-u_0)=Bt_{\rm group}+o(m),
 \quad T=\max(m,\|b\|_\infty).
```
Pass to limits $`b/T\to w`$ for all groups. The vector $`w`$ is in the closed polyhedral cone of the columns of $`B`$. In fact it is in the relative interior. Otherwise some rational supporting functional $`\ell`$ is nonnegative on the columns, positive on at least one, and zero at $`w`$. Then $`\ell b\ge c m`$ for some $`c>0`$ eventually but $`\ell b=o(T)`$. Consequently $`T`$ is eventually the absolute value of a fixed rational input form after taking a subsequence. Since $`T=O(h)`$, a fixed iterate of $`H`$ on $`\ell b`$ bounds $`T`$. This contradicts separation of those two divergent input forms.

Choose a strictly positive vector $`\alpha`$ with $`B\alpha=w`$. Indeed subtract a small positive multiple of the sum of the columns within the cone and then add back the coefficients. This works also for a zero cone. In increasing group order let $`r`$ be the input residual after subtracting already chosen groups from $`v-u_0`$. Inductively it lies in the span of this and larger groups. Earlier choices have size $`O(h_{\rm earlier})=o(m)`$, so $`Qr/T\to w`$. For a fixed linear right inverse $`D`$ of $`B`$ on its image take
```math
 t'_{\rm group}=T\big(\alpha+D(Qr/T-w)\big).
```
The new residual belongs to the span of strictly larger groups. All these coordinates are between fixed positive multiples of $`T`$, hence of size $`O(h)`$ and at least a fixed multiple of $`m`$. The final residual is zero. Round the difference $`t'-t`$ in an integral spanning basis of $`\ker A`$ to bounded error, preserving the exact input. All coordinates remain positive eventually. This yields the desired integral parameters.

Every unbounded term coordinate in the component grows according to its largest contributing parameter group, by nonnegativity of $`M`$. In any discarded upper test with unbounded left side some remaining argument originally had a group at least as large as the left side's group. Otherwise $`H`$ on the largest argument would be smaller than the left side, contradicting the true witness. After balancing, the left side is therefore at most a fixed multiple of the largest remaining argument. The same holds for bounded left sides. All remaining arguments diverge, so a fixed inner cutoff succeeds eventually. This completes the lifting argument.

### Uniformization

More generally the preceding argument works on any domain where each sequence has a subsequence admitting separated representatives in the domain with the same eventual Presburger truths. For a semilinear set with existential holes, take the separated representatives above. They remain in the semilinear carrier. If infinitely many enter the holes, lifting for the holes gives a fixed inner projection there on a subsequence. That Presburger condition transfers back to the original sequence, a contradiction.

If the specification is total but no inner cutoff covers the domain, choose inputs failing the corresponding inner projection at successively larger cutoffs. Replace a subsequence by separated representatives in the domain. Lifting gives a fixed inner projection on a subsequence. It transfers back, contradicting monotonicity. Conversely a covering inner projection supplies witnesses by choosing the lexicographically first tuple wherever it exists and zero elsewhere, a total Presburger prescription.

To decide coverage of a particular inner projection, require its complement within the semilinear carrier to be covered by the holes. For totality of the original relation one may directly take the disjunction of the relation and the hole specification with padded witnesses on the whole carrier. Enumerate cutoffs for this disjunction, testing Presburger coverage, in parallel with individual counterexamples, decidable by existential satisfiability. This decides totality and gives the promised selector on the domain by discarding the hole coordinates. The same argument with a Presburger restriction decides the individual coverage question. No effective extraction of infinite subsequences is required.
