# What A and B mean across domains

Fix a finite nonempty domain for each port, with assignments represented by polynomially many bits. The running example uses Boolean ports. A relation on visible ports is a set of assignments. Forget a block of ports by the map $\pi:X\times Y\to X$. Three operations are available on sets:
$$
 E R=\{x : \exists y,\ (x,y)\in R\},\qquad
 P S=S\times Y,\qquad
 U R=\{x : \forall y,\ (x,y)\in R\}.
$$
Their intrinsic identities are the two adjunctions
$$
 ER\subseteq S\iff R\subseteq PS,\qquad
 PS\subseteq R\iff S\subseteq UR.
$$
Both follow by expanding membership. They uniquely characterize the output sets since equality is mutual inclusion. Thus a proposed operation can be identified by its behavior under containment, independently of its name or the representation of its states.

E preserves unions, U preserves intersections, and complement conjugates one to the other. In particular E applied to a union of singletons must give the union of their visible images, and U is recovered dually by testing complements of singletons. Neither identity by itself asserts that the image can be represented economically.

## A precise two-instruction architecture

There are two sorts of intermediate expressions, relations and tests. Both denote sets of the remaining free coordinates. A raw polynomial-time predicate is a relation. A closed expression of either sort is readable. Permit only these constructors, binding disjoint lists of fresh coordinates at each step.

* **A, projection with reuse.** From either sort obtain a relation by existentially projecting a block. A projected test can now serve as a relation again.
* **B, totality with a witness.** From a relation $R(x,y,z)$ obtain the test that its projection onto $(x,y)$ covers every $y$ at $x$. In symbols $B R=U_y E_z R$. Its result can be read at ground type but is not a legal input to B itself.

A dummy ignored bit may always be bound. The syntax is a chain over one raw predicate. There are no callbacks to an outside solver and no free negation of intermediate results. A checking operation inside the raw predicate is distinct from applying that operation to an entire already folded object.

**Theorem.** Assume raw predicates can implement polynomial-size Boolean circuits, or implement their acceptance and rejection checks with polynomial-size existential certificates at the innermost block. Assume raw evaluation and type checking are polynomial time. For the certificate variant allow an ignored final E for a raw verifier when the language permits it, as in the constructions below.

| Instructions | Exact classification | Reason |
|---|---|---|
| Neither | P | Ground evaluation |
| A | NP-complete | All projections merge |
| B | $\Pi_2^P$-complete | Exactly one coverage test is possible |
| A and B | PSPACE-complete | A returns tests to relation type, enabling repeated coverage |

**Proof.** Upper bounds follow by expanding the definitions, using depth-first evaluation at unrestricted depth. For A compile a witness relation. For B compile a polynomial-time check with universal request bits followed by existential witnesses. Gate witnesses join the last existential block. For unrestricted truth use a prenex quantified formula ending existentially, appending an existential gate check if necessary. From inside out implement an existential block by A and a universal block by B with a dummy witness, inserting an A on a dummy bit whenever a test must return to relation type. This costs linear overhead in the block count besides the raw verifier. All reductions preserve both truth values.

More precisely, allowing at most $k\ge1$ occurrences of B with unrestricted A gives $\Sigma_{2k+1}^P$-completeness. The longest pattern is E U E ... U E with $k$ universal blocks. Empty gaps are filled by ignored bits. Requiring outermost B and at most $k$ occurrences gives $\Pi_{2k}^P$-completeness. Both lower bounds follow by grouping each U E pair into B and using A to pass results back, assigning real existential bits to A or to the neighboring B. These fixed-depth claims apply to the stated chain grammar.

**Why a return route matters.** If tests can freely be regarded as relations, B alone can be nested to arbitrary depth. Dummy request bits simulate a leading existential block. Its classification then changes from two-block completeness to PSPACE-completeness. If freely reusable E and U are the primitives instead, with unrestricted circuit leaves, their separate grades are NP and coNP. Thus A and B are not two unique objects logically forced by a statement of PSPACE-completeness. Their reusable content is the polarity of elimination and the types through which answers may return. The [two-branch theorem](Folds.md) even obtains both polarities from one NAND rule.

## Reading the same operations in different problems

| Representation | E | U | Coverage B |
|---|---|---|---|
| Database of satisfying tuples | Projection | Division by the full domain | Division after projection |
| Boolean support tensor | OR over a mode | AND over a mode | Every request slice has a supported entry |
| Weighted cut at a fixed threshold | Maximum over a side assignment | Minimum over a side assignment | Every partial cut has a good completion |
| Compact box, continuous payoff | Maximum over a coordinate block | Minimum over a coordinate block | Worst request has some adequate response |

For numeric payoffs thresholding at $t$ commutes with max as E and min as U provided extrema are attained. On compact boxes continuity gives attainment and continuity of the remaining value function by uniform continuity. The [geometric theorem](Geometry.md) gives an actual restriction under which Boolean compilation and upper bounds both hold. For that restriction each block may be rounded independently and ignored coordinates may be adjoined. On an explicitly listed database, by contrast, projection and coverage can be checked by counting distinct supported requests, without expanding missing assignments. The hard database interpretation uses a succinct predicate and a succinct expression for each intermediate result.

## An order-sensitive substitution test

For two relations on the same visible and hidden ports, inclusion suffices for replacement preserving acceptance in every positive E, U and intersection context by monotonicity. If one can intersect with any singleton and then existentially close all ports, the converse holds by testing a tuple in the difference. Without those observations the converse can fail. For example, if only a final projection is observable, two distinct witness sets with the same nonempty fibers everywhere are indistinguishable. This explains why a complete simulation invariant must specify its permitted tests.
