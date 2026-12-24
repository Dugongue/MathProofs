# An intrinsic realization principle for laws

We first formulate the principle without choosing a geometric language. A context $`c`$ has an algebra $`A_c`$ of expressions. A test in a receiving algebra $`B`$ is a homomorphism $`u:A_c\to B`$. A context change $`c\to d`$ specifies a homomorphism $`\phi:A_c\to A_d`$; tests restrict by composition. Allow an arbitrary small category of contexts and a fixed finitary equational class of algebras, including the trivial algebra. All algebras here have nonempty underlying sets. Give a predicate $`P_c(u)`$ on each test.

**Theorem 5.** The following are necessary and sufficient for the predicates to be given by quotients $`A_c\to A_c/\theta_c`$ forming a diagram with the prescribed context changes. A test must pass exactly when it factors through the quotient.

1. Postcomposition by any homomorphism preserves passing.
2. If a postcomposition by an injective homomorphism passes, the original test passes.
3. Any set-indexed family of passing tests in one context gives a passing test into the product, including the empty product.
4. For $`c\to d`$, every passing test at $`d`$ gives a passing restriction at $`c`$.

The quotients are uniquely determined as quotients of $`A_c`$. Their defining relations are all pairs of expressions agreeing in every passing test. This gives a universal witness to all implications, including failures of implication, with no search over the receiving algebras.

**Proof.** Necessity is immediate from the kernel criterion. In one context intersect the congruences $`\ker u`$ over passing tests to obtain $`\theta`$. There are only set-many distinct such congruences, regardless of the size of the class of receiving algebras. The canonical quotient test for each realized kernel passes by reflecting along the injection of the image quotient into the receiving algebra. Form their product. The induced map out of $`A/\theta`$ is injective, so the quotient test itself passes. All tests killing $`\theta`$ pass by postcomposition. Conversely every passing test kills $`\theta`$. Applying restriction to the canonical quotient at $`d`$ gives $`\phi(\theta_c)\subseteq\theta_d`$ as a relation, which yields the induced maps and their functoriality. This proves sufficiency and uniqueness.

In a context with the ascending chain condition on congruences, the quotient has finitely many defining pairs. Indeed a congruence is the directed union of its finitely generated subcongruences. Without this condition the theorem still holds with all pairs. In the presence of arbitrary base changes each implication is exact: the law at $`d`$ forces a law transported from $`c`$ if and only if the defining pairs from $`c`$ are identified in $`A_d/\theta_d`$. If one fails, that quotient map is a single counterexample.

### How many tests of the axioms are needed?

In condition 3 it suffices to use the empty product and families of size at most the number of pairs in $`A_c`$. For each pair outside the intersection choose just one realized kernel omitting it. If $`A_c`$ is infinite of cardinality $`\kappa`$, at most $`\kappa`$ factors suffice. Finite products alone can fail even for one polynomial variable. Over a field let the test $`k[t]\to B`$ pass when the image of $`t`$ is nilpotent. It satisfies postcomposition, reflection, the empty and all finite product tests. The product of the tests to $`k[t]/(t^m)`$ for unbounded $`m`$ fails. No system of equations in $`t`$ alone represents this functor on all algebras.

For any raw collection of tests, even an incompatible one, there is a least enlargement satisfying all four conditions. In context $`c`$ intersect the kernels of every restriction of a listed test at any $`d`$ along any arrow $`c\to d`$, including identities. Tests killing this intersection form the required enlargement by the proof above and composition of arrows. In particular one may close under changes of context and consequences in one step.

### The finite geometric realization

Let $`k`$ be algebraically closed, allow all commutative unital $`k`$-algebras including zero, and take $`A_c=k[x_1,\ldots,x_b]`$ for every context, with identity expression maps. The predicates are now tests on the **same** input tuple $`x`$ in every context. Congruences are ideals. Take as contexts any finite list of distinct subspaces $`H\subseteq Z`$ with arrows given by inclusion. Assume $`\dim Z\ge3`$.

**Theorem 6.** The following are equivalent.

* The four conditions above hold, and every test passes at the listed spaces of dimension at most two.
* There is one split affine-linear family of matrix systems and one reference, such that on each listed space the predicate on every algebra is precisely strict equivalence to the reference, equivalently full equivalence allowing observed coefficient mixing, equivalently membership in the scheme inverse image of the reduced full orbit closure. Every nonzero matrix is onto, every stack has maximal rank and all corresponding pencils are equivalent to one common pencil, including outside the list.

Here the common pencil requirement includes the reference. Necessity uses the **whole** conclusion. The defining equations give the three algebra conditions. Strict equivalences restrict along inclusion. All pencils, lines and the empty observation satisfy the equations identically, since they agree on all field inputs in the reduced affine input space. We do not assume that unrelated full equivalences of arbitrary unlabelled systems must restrict.

**Proof of sufficiency.** Use Theorem 5 and finite generation of ideals to obtain increasing ideals $`I_H`$, zero for the small spaces. Give every listed $`D`$ of dimension at least three the one-loop test for a generating column of $`I_D`$ described in [the coordinate construction](Coordinates.md). Apply [Theorem 4](Subspaces.md) and substitute the loop families. On every subspace $`H`$, even unlisted, the ideal is
```math
 \sum_{\substack{D\ \mathrm{listed}\\ D\subseteq H,\ \dim D\ge3}} I_D .
```
On a listed space it is exactly $`I_H`$. Over the quotient by the sum, the explicit conjugations of the visible loops and the polynomial hidden trivializations give a strict equivalence to the observed reference. The lifted change in [Theorem 3](Envelope.md) uses no coefficient change. Conversely a full equivalence over any algebra implies vanishing of the reduced orbit equations because they vanish identically on generic invertible changes. This proves all three descriptions. If there are no active labels one may use a free evaluation summand with elementary parameter shears before applying Theorem 3.

### A consequence for infinitely many contexts

For a family indexed by all subspaces the construction proves the same equivalence within the class with **finite generation under restriction**: finitely many labels suffice such that a test at any $`H`$ passes exactly when it passes at every one of those labels contained in $`H`$. The output in the proof has this property with the listed labels. There is no assertion that all algebraic families over an infinite set of observation spaces have finite generation in that sense. [Theorem 22](Incidence.md) removes that hypothesis for arbitrary closed schemes over the Grassmannians. [The coherent quotient criterion](Cokernels.md) treats the separate question of reconstructing all stack cokernels.

Taking coordinate subspaces and adding two constant common directions gives arbitrary increasing ideals indexed by nonempty coalitions with unrestricted empty observation. The theorem also allows intersecting, noncoordinate contexts and nonreduced solution rings. A test such as $`t^r=0`$ retains the exponent, which would disappear if only fields were allowed.
