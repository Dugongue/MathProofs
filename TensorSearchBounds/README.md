# Search bounds for tensor isomorphism with prescribed determinants

**The current search has no universal polynomial bound.** We prove lower bounds for three explicit methods, then give algorithms that avoid those searches on large families. A universal polynomial-time reduction from special-linear tensor isomorphism to ordinary TI is still open. The distinction matters for [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135). These are informal proofs with executable tests on finite instances.

For a fixed finite field we seek the possible values of $(\det f,\det g,\det h)$ on the same comparison $hA(x,y)=B(fx,gy)$. The all-one value decides special-linear isomorphism. A nonempty comparison set is a translate of a group, so the nonempty determinant fibers have equal sizes.

## What fails and what replaces it

| Search | Obstruction | Alternative |
|---|---|---|
| Independent sums and unions representing comparisons with inverses | Even covering a constant fraction of the inverse pairs for the perfect pairing requires $q^{\Omega(n^2)}$ gates. | [Products](Products.md) allows independent products between sums. Every transporter has a polynomial-size product description. The uniform algorithm uses a separate width measuring how many different constraints survive at a gate. |
| Splitting comparison sets by small lists of pins | Some concise tensors require at least $q^{\min(n,m)-1}$ cells in the first strict split by bounded-degree word pins. | [Partitions](Partitions.md) computes the strongest subspace test in a specified linear model and handles unequal cell sizes. The depth of strict coset refinement is always polynomial. Small branching and a way to finish each residual group are still required. |
| Enumerating genuine images, rank factorizations or coset subdivisions until a map is known | For the commutator on traceless matrices of size $n$, each approach needs $q^{\Omega(n)}$ choices, even with the mode chosen freely. | [Brackets](Brackets.md) recovers the hidden Lie product by linear equations, reconstructs matrix multiplication, and computes all counts and witnesses in deterministic polynomial time for odd characteristic not dividing $n$, with $n\ge3$. |
| Trying every first slice image after structural preprocessing | A family of two-variable local algebras still forces $q^d-1$ initial trials in dimension $d$. | [Assembly](Assembly.md) removes arbitrary direct sums, matrix factors and certain truncated polynomial algebras before the search. Section 7 specifies the surviving counterexample. |

[Hidden extension fields](Extensions.md) gives a different way to finish a large residual action. If the label group contains a hidden $\mathrm{SL}_m(\mathbb F_{q^d})$ with $m\ge d+5$ and $q>2$, ordinary TI queries suffice to recognize this condition and recover all joint determinants, witnesses and multiplicities in polynomial time. No upper inclusion is required. The proof may pass to a subfield. It uses elementary additions and the other two mode dimensions to handle large prime divisors of the field order minus one.

## A test that distinguishes the two decisions

Over the field of five elements take the commutator on traceless three-by-three matrices and reflect just the first input. There are $11\,904\,000$ ordinary comparisons and no special-linear comparison. The full determinant table has two entries, each of size $5\,952\,000$. The [executable extension](Source.md) includes this example, an automatic counting algorithm and a dedicated bracket solver. It uses NumPy over small prime fields. The circuit and oracle results are mathematical algorithms only.

## The unresolved step

A polynomial description of the set of comparisons always exists by taking generators and multiplying sets of short words. Constructing it from the two tensors is the missing uniform step for that strategy. Other options include bounding the width of a suitable product schedule or detecting additional algebraic structures before a large split. None of the lower bounds rules out these alternatives or gives a separation of the complexity classes.

