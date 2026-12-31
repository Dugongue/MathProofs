# Finite-field tensor comparison by flags, weight spaces and stabilizer orders

These are informal mathematical proofs. The main results give exact counts on specified families. They do not settle unrestricted finite-field tensor isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$.

## Main result

For ordinary and special-linear comparison, suppose that the geometric stabilizer scheme on each side is smooth, that the weight spaces of a maximal torus in each named space have dimension one, and that the nonzero tensor coefficients in these bases have bounded incidence degree. Then **the exact number of rational comparisons, including zero, is computable in polynomial time with a single successful transcript**. For polynomially bounded characteristic the computation is deterministic. The field, the splitting degrees and the orders of the groups of components need no fixed bounds. No stabilizer data are supplied.

See [Counting by permutations of geometric lines, Sections 7–8](Descent.md). The result also permits prescribed products of determinant powers, using the corresponding homogeneous stabilizers. Section 9 gives a graph reduction for both GL and SL on smooth inputs with weight lines when the degree restriction is removed.

The proof uses two separate calculations. First, recover the permutation of weight lines induced by each connected reflection. Opposite triangular factors then identify the scalar coefficients of an actual lift. Second, put the resulting Frobenius equations alongside the tensor equations. A permutation test on a quotient of the multiplicative groups counts the feasible permutations. A separate kernel calculation restores the multiplicities. Choosing a scalar solution would create unnecessary ambiguity.

For comparison, the earlier [intrinsic line result](../IsomorphismOracleCertificates/Lines.md) treats unbounded splitting degree with a unique maximum certificate. The bounded-incidence arguments here compute the count on one successful path, with no maximum to select. They also allow groups whose connected action moves the individual lines.

## Results and dependencies

| Note | Sufficient hypotheses and conclusion |
| --- | --- |
| [Full stabilizers by normalizers](Fullness.md) | Over bounded fields, a width bound on the augmentation flags of the normal $p$-core and its $p$-overgroups gives two-sided unambiguous comparison, exact orders, generators and transporter counts. An alternative bound uses only certain normal subgroups of the core. The proof handles hidden flags. |
| [Rational comparison on weight spaces](Components.md) | With bounded arity, field size, torus splitting degree and weight multiplicity, ordinary comparison reduces to GI. Under bounded incidence degree, exact counting including determinant restrictions is deterministic polynomial time. Section 2 gives a test producing the required torus. |
| [Intrinsic lines and multiplicative quotients](Selection.md) | A commutative reduced algebra test and bounded support valence give a total unambiguous count with arbitrary fields, unbounded Frobenius degrees and arbitrary numbers of support components. The global determinant calculation requires no bound on the permutation group of those components. |
| [Counting by permutations of geometric lines](Descent.md) | Combines the preceding two methods. Sections 1–5 prove a version using only permutations of the lines. Section 7 removes the diagonal component restriction. Section 8 gives an explicit curve test guaranteed by smoothness. |
| [One changed product measures an entire stabilizer](Calibration.md) | Two associative algebra tables differing in one coefficient have order ratio $2^s/h^k$ for the input order $h$, simultaneously for algebra, GL and SL automorphisms. One endpoint has known order and solvable group. Section 2 proves an unconditional score equivalence. Section 3 states separately the additional dependencies of the one-sided sufficient condition for unrestricted comparison. |

A flag promise in the first note need not be efficiently recognizable. In contrast, the tests in the weight and line notes define languages on all inputs by rejecting failed tests and returning zero there. This default says nothing about the actual comparison when the tests fail. On passing pairs the count is the true count. The two unambiguous decision procedures use the unique completed computation and accept respectively for a positive count and for zero.

The first four notes and Sections 1–2 of the last note are independent of the proposed general unique-maximum theorem. In particular they do not require its selection of frames for the simple factors of a finite stabilizer. In the last note $\Omega(h)$ counts prime factors with multiplicity. The equivalence involving a separated comparison of these scores does not supply a verifier for that comparison.
