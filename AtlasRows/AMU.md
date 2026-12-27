# From one odd level to every sufficiently large odd level for planar pieces

Let $f$ fix the boundary pointwise on a compact connected oriented surface of negative Euler characteristic. Use the $\mathrm{SO}(3)$ WRT representations at odd levels $r\ge3$, with even colors $0,2,\ldots,r-3$. Call a level infinite for $f$ if some nonzero space for a boundary coloring has infinite projective order for $f$.

**Theorem.** Suppose that after taking a positive power and cutting along a preserved multicurve, $f$ is represented by boundary-fixing maps on planar pieces, identities on the remaining pieces, and twists along the cuts. Then precisely one of the following holds.

* No odd level is infinite for $f$.
* There is one fixed exterior coloring for which every sufficiently large odd level has infinite projective order.

In particular one infinite level suffices on the punctured sphere with boundary circles, without restrictions on the number of circles. The assertion applies equally when the witness level is composite. In the first alternative, on a planar surface itself the projective order at every level divides $r$.

**Corollary.** Suppose a positive power of $f$ has the specified decomposition and is noncentral. Suppose further that there are no extra twists along the cuts and each planar factor is a product of commutators of boundary-fixing mapping classes on its piece. Then the second alternative holds. The cuts need not separate the original surface.

This gives the all-odd-level assertion in particular for noncentral elements of the commutator subgroup on planar surfaces. Compare [Detcherry, Theorems 1.1 and 3.3](https://arxiv.org/pdf/2603.29397), which give a prime-level result for the derived subgroup of the Johnson kernel and recall asymptotic faithfulness. On a planar surface every simple closed curve separates. We use asymptotic faithfulness only in the corollary.

## A rigidity calculation for torsion specializations

We first give the needed two-coordinate torsion argument. Suppose a monic polynomial $P(A,Y)$ in $Y$ over $\mathbb Q(A)$ has coefficients regular at $A=1,-1$ and
$$
 P(1,Y)=P(-1,Y)=(Y-1)^d.
$$
If for infinitely many distinct roots of unity $A$ all its roots in $Y$ are roots of unity, then
$$
 P(A,Y)=\prod_{j=1}^d(Y-A^{2m_j}),\qquad m_j\in\mathbb Z.
$$

Here are details. In a minimal vanishing sum of $s$ roots of unity with nonzero rational coefficients, all term ratios have order dividing the product of the primes at most $s$ (Mann's lemma). Indeed normalize by one term and let $N$ be the least common multiple of the resulting orders. For $p^a\parallel N$, group the terms by powers $0,\ldots,p-1$ of a primitive $p^a$-th root over $\mathbb Q(\zeta_{N/p})$. For $a\ge2$ the powers are independent by cyclotomic degrees, forcing a single occupied group by minimality. This contradicts the choice of $N$. For $a=1$ the only relation is proportional to the sum of all powers, so all $p$ groups are occupied, again using minimality and the choice of $N$.

Take any irreducible component over $\mathbb C$ of the zero locus in the two-dimensional torus after clearing denominators and discarding vertical factors. It carries torsion points at infinitely many distinct $A$, since its generic degree in $Y$ is positive and it misses only finitely many fibers. At each such point split the rational polynomial's evaluated terms into minimal vanishing sums. By the lemma two distinct monomials have ratio in a fixed finite set. Some one relation $A^aY^b=\xi$ recurs infinitely, with $b\ne0$ since the values of $A$ vary. The component must lie on that binomial curve, as distinct irreducible plane curves have finite intersection. Factoring the binomial, the component is $Y^v=\eta A^u$ with $v>0$ and $\gcd(u,v)=1$ (a primitive monomial can be completed to torus coordinates). At $A=1$ all its points have $Y=1$, forcing $v=1$ and $\eta=1$. At $A=-1$ we get $u$ even. This proves the formula with multiplicities.

## Fixed labels and two different specializations

We spell out the skein input to handle labels that are already near the cutoff at the witness level. We use the Kauffman bracket model of [Blanchet, Habegger, Masbaum and Vogel, especially §§4–5](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/bhmv.pdf) and the [Temperley–Lieb trace quotient](https://arxiv.org/abs/1707.01196). Take bracket variable $A$ with $A^2$ primitive of order $r$, choosing $A$ primitive of order $2r$. A change of primitive root gives a Galois conjugate and preserves projective order.

For a planar piece choose one boundary as outer. Fix the entire tuple of nonnegative even labels $c$, including the outer label. The ordinary diagram space $W$ for the tuple has as basis crossingless matchings of all the strand ends on a disk. We have bent the outer strands around to use the invariant space. Impose the labels by the tensor idempotent $E$ of the Jones–Wenzl projectors on the individual bundles. Over $\mathbb Q(A)$ this gives the generic space $EW$. A framed pure braid in the inner bundles acts there by cabling. We choose the braid lift, with boundary twists acting by their ribbon scalars.

The following facts distinguish the two uses of specialization.

1. At every allowed label tuple, $E$ specializes before passing to the trace quotient. Its denominators use quantum integers only up to the largest label, hence none vanish. The same holds at $A=\pm1$ by taking the Laurent polynomial form of quantum integers. The rank of $E$ is unchanged, by its constant trace. The braid preserves its image by naturality. Consequently the characteristic polynomial on $EW$ is regular and specializes correctly even at a small allowed level. For example extend the map by identity on $(1-E)W$ and divide its characteristic polynomial by the corresponding power of $Y-1$. At a root the actual state space is a quotient of this specialized image by the radical, so its eigenvalues occur among the specialized roots. For all sufficiently large levels at fixed labels the radical vanishes. Indeed all intermediate labels are bounded by the sum of the exterior labels and eventually every generic fusion path survives.
2. At a unitary choice $A^2=-\exp(\pi i/r)$ the loop value is $2\cos(\pi/r)$ and the trace quotient has positive definite form. In the usual path basis this is positivity of the path weights $\sin((j+1)\pi/r)/\sin(\pi/r)$ for $0\le j\le r-2$. Reflection with complex conjugation takes each crossing to its inverse. Hence the actual braid operator is diagonalizable there, and thus at all conjugate roots. In particular roots of unity as eigenvalues imply finite linear order for this lift.

For clarity, the determinant of the lift on the generic space is a signed monomial. The pure braid group is generated by conjugates of double crossings and framing twists. A double crossing on bundles $a,b$ is diagonal in their fusion channels $j$ with eigenvalue $\theta_j/(\theta_a\theta_b)$, where $\theta_i=(-1)^i A^{i(i+2)}$ up to reversing the twist convention. Thus the determinant assertion follows also for products. At $A=\pm1$ a positive and negative crossing agree, so a pure braid acts trivially, and twists on even labels are trivial. Hence the characteristic polynomial satisfies both specializations in the rigidity calculation.

Suppose at infinitely many levels the action on this fixed tuple has finite projective order, with nonzero generic space. Discard finitely many levels to ensure that specialization is unreduced. The determinant is a root of unity, so a scalar power of the operator must be a root of unity times identity. The rigidity calculation now applies and every generic eigenvalue is an even power of $A$. It follows from points 1 and 2 that at **every** allowed level on this tuple the actual operator raised to $r$ is identity. This includes the small levels where the dimension has dropped. Taking the contrapositive proves the fixed-label transfer from a single infinite witness.

There is also a stronger conclusion for products of commutators. Over the local ring at $A=1$ the image of $E$ has a free basis since it is a summand of a finite free module. Every pure framed braid acts as identity modulo $A-1$. A product of commutators therefore acts as identity modulo $(A-1)^2$. Use precisely the product of the commutator lifts. Under the finite-order hypothesis at infinitely many levels every exponent $2m_j$ above must be zero. Indeed if $L$ denotes the matrix then $(L-I)/(A-1)$ specializes to zero, while its eigenvalues specialize to $2m_j$. The operator consequently acts by identity on every actual state space for this tuple, with the same commutator normalization for all tuples.

## Simultaneous labels across cuts

It is enough to treat the prescribed positive power, since taking a positive power preserves the distinction between finite and infinite projective order. The gluing decomposition is a finite direct sum over assignments of one label to each cut, using the same label on both sides. Each summand is a tensor product of the spaces of the pieces. The action on it is the tensor product of the piece actions times the twist factors. In this statement use one common lift up to a scalar for the whole sum. This follows from functorial gluing, or by representing a supported braid by its ribbon diagram with the complementary strands untouched. Framing anomalies are common projective factors, and boundary twists introduce only roots of unity. In particular for commutator words the common scalar of each generator cancels with its inverse.

If the level is infinite, some nonzero summand has an infinite planar factor. Indeed all finite projective factors have finite linear order for the chosen braid lifts. For small levels this last assertion follows directly by writing the braid as a product of double crossings and twists on the **reduced** fusion space. Its determinant is again a root of unity. Hence if all factors had finite order the direct sum would have finite projective order.

Keep this entire assignment of exterior and cut labels fixed. Every piece has nonzero space at all sufficiently large levels, since a witnessing admissible trivalent labeling remains admissible as the level increases. This includes self-gluings. The infinite planar factor remains infinite at all sufficiently large levels by the fixed-label transfer. A tensor product of invertible operators on nonzero spaces can have a scalar power only if each factor has a scalar power, by uniqueness of simple tensors up to scalar. Thus the same exterior coloring works at all sufficiently large levels. This proves the theorem.

For the corollary suppose no odd level is infinite. For any assignment appearing on any nonzero summand, that assignment persists at all sufficiently large levels. Each of its planar factors must have finite projective order there by the tensor argument. The stronger commutator conclusion shows that each factor acts by identity in the original summand. The normalized actions therefore agree across **all** summands, not just projectively within each. The power is projectively trivial at all prime levels, contradicting asymptotic faithfulness for a noncentral mapping class. This proves the corollary.

## Remaining issue

For the planar case a failure of the infinite-order conclusion requires the generic characteristic polynomial to split into even monomials for every tuple. In particular the multiset of exponents for each tuple is determined by the first derivative of the normalized action at $A=1$. This derivative is additive on the pure framed group. Hence on the finite side of the dichotomy two maps with the same abelianization have identical generic characteristic polynomials for every tuple. This is a restriction on all traces of all powers. It does not identify the mapping class from those polynomials. Excluding this possibility for every planar pseudo-Anosov, and treating general positive-genus pseudo-Anosov pieces, remain unresolved here.
