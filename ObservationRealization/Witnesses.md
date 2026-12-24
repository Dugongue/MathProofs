# Visible equations, hidden witnesses and natural choice

Keep the equational setting of [Theorem 5](Laws.md) and assume the input algebra $`A`$ is finitely presented in its finitary variety. A predicate on tests $`A\to B`$ is **finitely witnessed** here if every passing test into a directed colimit of algebras comes from a passing test at some stage. This is an intrinsic preservation condition, involving no selected equations. Use set-sized signatures and ordinary set-indexed products.

**Theorem 15.** The following equivalences hold.

| Form of the predicate | Exact closure conditions |
|---|---|
| A system of equations on the input alone, possibly infinite | Postcomposition, products including the empty product, and reflection along injections |
| One finite system of equations with existential witnesses | Postcomposition, products including the empty product, and finite witnessing |
| A finite disjunction of finite systems with existential witnesses, allowing false | Postcomposition, closure under ultraproducts of passing tests, and finite witnessing |
| A finite system of equations on the input alone | The conditions in the second row together with reflection along injections |

The product of tests uses their common input by the diagonal map. An existential presentation means that there is one homomorphism $`a:A\to B_0`$ with $`B_0`$ finitely presented, and a test passes exactly when it factors as $`A\to B_0\to B`$. Indeed one introduces the generators of $`B_0`$ as witnesses, imposes its relations and equates each input generator to the expression for its image. Conversely finitely many such equations adjoin finitely many generators and relations to $`A`$.

### One existential presentation

Necessity follows by transporting witnesses, choosing them componentwise in products and descending finitely many generators and relations to a common stage. The empty product is the trivial algebra, in which all equations hold.

For sufficiency recall directly that every algebra is a directed colimit of finitely presented ones. Present it on all its elements with all valid equations, then use finitely many generators and finitely many of the relations on those generators, ordered by inclusion. Thus finite witnessing and postcomposition say that the passing tests are exactly those factoring through some passing $`a_i:A\to B_i`$ with $`B_i`$ finitely presented. There is a set of such tests up to isomorphism, by the finite presentations. Take their product, which passes. By finite witnessing the resulting test into the product itself factors through one passing $`a:A\to B_0`$ with $`B_0`$ finitely presented. Project to each $`B_i`$. Now every passing test factors through $`a`$, and every such factorization passes. This proves the second row. It is enough to require products up to the cardinality of the set of finite test presentations.

### A finite disjunction

For necessity, in an ultraproduct of passing tests some fixed disjunct holds on a set in the ultrafilter. Choose witnesses there and arbitrary values elsewhere. The finitely many equations hold in the ultraproduct. Directed descent again uses only the selected finite disjunct.

Conversely take the same set of passing finite tests. If no finite subcollection covers the predicate by factorization, for each finite subset $`J`$ choose a passing test avoiding every presentation in $`J`$. It can be chosen finitely presented by descent. Use an ultrafilter on the finite subsets containing every cone $`\{J:i\in J\}`$, which exists by the finite intersection property. The ultraproduct test passes, hence factors through some finite test $`a_i`$. Each equality in the finite presentation of this factorization holds on an ultrafilter-large set of coordinates, by the definition of the ultraproduct. Representatives of the finitely many witnesses thus give a factorization on one coordinate with $`i\in J`$, a contradiction. The empty predicate uses no disjuncts. This argument uses the ultrafilter lemma.

### When the hidden variables can be eliminated

The first row is Theorem 5. Under its hypotheses let $`\theta`$ be the defining congruence. The quotient $`A/\theta`$ is the directed colimit of the quotients by finitely generated subcongruences. Its canonical test passes. Finite witnessing gives a passing test into an earlier quotient agreeing with the canonical test after passage to the colimit. On the finite generating set of $`A`$ this equality holds already at a further finite stage. Postcomposition now implies that the canonical map to this finite stage passes. Its kernel contains $`\theta`$, hence equals it. This proves the last row, including in varieties without any Noetherian assumption.

### Natural choice is exactly a retraction

**Corollary 16.** For an existential presentation $`a:A\to B_0`$ let $`i_1,i_2:B_0\rightrightarrows B_0\amalg_A B_0`$ be the two maps to the pushout. Define the subalgebra $`D=\operatorname{Eq}(i_1,i_2)`$ of $`B_0`$. A choice of a lift $`B_0\to B`$ for every passing test $`A\to B`$, natural under all homomorphisms of receiving algebras, exists exactly when $`D`$ is a retract of $`B_0`$. In that case the passing functor is represented by $`D`$ under $`A`$.

Indeed an element of $`D`$ has equal images under any two maps out of $`B_0`$ agreeing on $`A`$, by the pushout property. If a retraction exists, restrict any lift to $`D`$ and compose with the retraction. The result is independent of the chosen lift and natural. In fact restriction gives a bijection between passing tests and maps $`D\to B`$: existence follows from any lift, and uniqueness by composing two candidate maps with the retraction.

Conversely let $`e`$ be the chosen endomorphism of $`B_0`$ at the passing test $`a`$. Naturality gives $`i_1 e=i_2 e`$, so $`e`$ lands in $`D`$. Since $`e`$ and the identity agree on $`A`$, they agree on $`D`$. This gives the desired retraction. In particular if the predicate also reflects along injections then the quotient test into $`a(A)`$ itself passes and supplies a retraction onto $`a(A)`$. In this case $`D=a(A)`$ and natural witnesses are given by terms in the inputs. Without reflection, localization of a commutative ring at one element illustrates the distinction. Inversion is natural wherever defined, but being a unit need not reflect along a ring inclusion.

There is a simultaneous criterion as well. Let $`a:A\to B_0`$ now be a map of diagrams of algebras. Form $`D`$ by the same pushout and equalizer objectwise, with the induced arrows. Natural choices in every context that commute also with restriction exist exactly when $`D\hookrightarrow B_0`$ has a retraction **as a diagram**. Indeed for an arrow $`c\to d`$, apply naturality at the universal test $`a_c`$ followed by the map $`B_{0,c}\to B_{0,d}`$, and compare with restriction of the universal test $`a_d`$. This gives precisely commutation of the endomorphisms $`e_c,e_d`$ with that arrow. Conversely the lift obtained from a diagram retraction commutes with the arrow by uniqueness of the descended maps on $`D`$. Pointwise retractions alone are not the condition in this assertion.

### One family representing a whole diagram of existential laws

**Corollary 17.** On finitely many probe contexts of commutative $`k`$-algebras let the inputs be finite affine blocks read by literal deletion, and allow independent hidden blocks at the contexts where constraints are imposed. Predicates represented by existential finite equations with monotone restriction are characterized exactly by the second row of Theorem 15 in each context and preservation of passing under the listed deletions.

Use one finite presentation per context with fresh witnesses there. At $`p`$ make all witness blocks of $`q\le p`$ available. The joint equations for this downset admit witnesses precisely when the test at $`p`$ passes, by restriction and finite independent choice. Give each block its own coefficient and use fixed selector directions as in [Lemma 7](Coordinates.md). This realizes the whole diagram by existence of parameter completions making one observed affine system equivalent to one reference. Every stack remains maximal. The witnesses in a smaller context may be forgotten along with the corresponding directions when changing to an observation that does not include it. This assertion is about existence at each context and does not require a natural choice of completions.

For this last geometric conclusion $`k`$ is algebraically closed, as in Lemma 7. Conversely these particular tests are existential equations: one may include the missing coordinates and the invertible changes and their inverses as witnesses. The monotone restriction follows from the literal setup with strict equivalences and compatible witnesses. For arbitrary unlabelled equivalences without such a restriction convention monotonicity is a separate requirement.
