# Proof audit of the square three-tensor search bound

**Scope and conclusion.** This is an internal mathematical review of [the invertible-slice argument](../TensorSearchAndDeterminants/AverageRecovery.md) and [the singular-slice and comparison argument](../TensorSearchAndDeterminants/SingularSlices.md). We found no step requiring withdrawal or weakening of their main square-case claim. This is not external refereeing. No experiments, implementation timings or formal verification enter the review.

The original claim is a deterministic test in $q^{n/2+O(\sqrt n\log(n+1))}\operatorname{poly}(n,\log q)$ bit operations. It may decline on some first inputs. Whenever it accepts, its verdict and determinant representatives are correct for every second input. The separate [exact average-time theorem](ExactAverage.md) pays for processing the exceptional sources. It requires fixed $q$ in the averaging argument.

## 1. Invertible slices

**The random model.** Fix the marked line before sampling. After conditioning on the value of its invertible slice and extending its representative to a basis, the other slices remain independent uniform matrices. Left multiplication by the fixed inverse preserves their distribution. The first basis matrix is now the identity. This justification would be insufficient for a line selected by inspecting the whole tensor. The fixed-list algorithm instead takes a union bound on the original fixed-line events.

**The Fourier estimate.** Put $N=n^2$. Under trace duality, the cross term in the polarization of a quadratic contraction with symmetric coefficient matrix $L$ against a matrix $D$ uses $Y\mapsto DY+YD$. This is because the two product orders are paired using cyclicity. In characteristic two the Gram diagonal is fixed by the traces, so the Gram frequency matrix has zero diagonal. No estimate relies on dividing by two. A nontrivial additive character of a nonzero field-linear functional averages to zero since the functional is onto. This justifies the polar-rank bound even over nonprime fields.

For the combined polar matrix $\Gamma\otimes I+L\otimes T_D$, an invertible minor of $L$ with at least $s-2$ rows gives the first rank bound by block triangularization. A largest eigenspace of $D$ of dimension $n-a$ gives an eigenspace of $T_D$ of dimension at least $(n-a)^2$ by taking outer products of right and left eigenvectors. This supplies the second rank bound by restricting the domain. The trace form need not remain nonsingular on that subspace. For $a<n/2$ the eigenvalue is rational because a distinct conjugate would give two disjoint eigenspaces each larger than half the dimension.

The exceptional terms where both rank bounds vanish must be summed over the linear frequencies **before** taking absolute values. The factor $q^b$ from Fourier orthogonality for $b$ independent linear tests cancels their probability $q^{-b}$. The remaining terms permit a triangle bound since $b=O(n)$, an essential restriction of the estimate. This explains the loss of just one power of $q$ when a matrix contraction is prescribed.

**Using the inverse Gram matrix.** The basis-dependent coefficient of the quadratic expression is legitimate because the argument first sums over numerical Gram matrices. In the independent $I,X,C$ case put $s=n-2$ and $g(s)=\binom s2+\epsilon s$, with $\epsilon=1$ in odd characteristic and zero otherwise. The identity
$$
         3s+g(s)=(n-1)+g(n-1)+n-3-\epsilon
$$
pays for the union over $q^n$ possible coefficient vectors of $X$ up to a constant power of $q$. The changed basis need only be fixed once that coefficient vector is chosen. Conditioning instead on a solution-dependent basis without the union would be unjustified. When $C$ lies in the span of $I,X$ the loss of $s$ linear tests is absorbed by the reduction from $q^N$ to $q^2$ numerical choices.

**Nonzero trace radical.** After fixing a chosen radical element $C$, the remaining independent draws lie in $C^\perp$. The two conditions pairing $C$ with itself and the identity are still imposed when translating within $C^\perp$. The power $f(C)$ used for projection can depend on the entire space because the proof sums over all candidate polynomials. Nongeneration is controlled after averaging over the original uniform $C$. It does not require two uniform matrices to generate with high probability for every fixed first matrix.

## 2. Singular slices

**Edge exposure.** For an independent path, simultaneous basis extension makes each edge impose a coordinate line of zeros. Distinct edges share at most one tensor entry per pair. At a first dependence the parent is fresh and its incoming edge kills a row or column on the opposite side of the next test. All other old edges each remove at most one entry in this slice. Thus at least $n-1-j$ fresh equations remain after $j$ edges. There is no conditioning on a first path selected by the algorithm. One conditions on specified edge zeros, then sums over paths.

**Extension-field counting.** In §5 the two copies of the coefficient row leave one intact copy after any one coordinate deletion. The maps on the extension via the field trace are injective and have disjoint images in pairs for distinct slopes. Pairwise disjointness alone would not give a direct sum of many images. The first-failure argument separately controls directness. In the projective-vector count it is the union over coefficient tuples that is rescaling invariant. Consequently the factor for first failure after $s$ independent choices is bounded using
$$
           (P Q^{-n})^s Q^s\le (1-1/Q)^{-s},
           \qquad P=(Q^n-1)/(Q-1).
$$
The right side stays bounded since $Q\ge4n$ and $s\le n$. This also covers $q=2$. The [shorter two-matrix argument](Rectangular.md) supplies a second route to the invertible combination.

**Descent.** The queue operates on the coefficient matrices of $D^{-1}M_i$ over the original field. If its span $U$ is proper, extending scalars gives $M_i U_K\subseteq D U_K$ for every $i$. The reverse inclusion after summing follows from the definition of $D$. Hence $\sum M_iU$ has the same dimension as $U$ already over the original field. It is therefore enough to count pairs of subspaces over that field. For $s=1$ and $s=n-1$ the missing column or row can destroy the main rank bound on at most one of the cyclic path matrices. The remaining matrices pay at least $n-2$ equations each before diagonal losses.

## 3. From equality of records to all determinants

An invertible-slice word basis starts at the identity. An identification of two such bases intertwining both right multiplications intertwines multiplication by all words and so is an algebra isomorphism. The matrix-unit reconstruction gives an actual conjugator. Its ambiguity is scalar for a fixed matching, because the full matrix algebra has scalar commutant. The independent scalar freedom in choosing a projective representative gives exactly the second scalar. In trilinear coordinates the determinant ambiguity is $(a^n,b^n,(ab)^{-n})$. For singular records the ordered bases themselves supply the comparison.

Transport of each generating pair is required. Keeping just one tied minimum per point could lose determinant information. Keeping all occurrences until grouping by ordinary record and then by determinant labels avoids this problem. Every actual isomorphism carries at least one enumerated source line to a target line by the dimension formula. Its own determinant triple is recovered by that match. Discarding duplicates of a determinant label is adequate only for one witness per triple. This is why the exact listing theorem uses the uncompressed join instead.

## 4. Scope of the advance

A square-root exponent already appears in [Narayanan, Qiao and Tang](https://csrc.nist.gov/csrc/media/Events/2024/fifth-pqc-standardization-conference/documents/papers/finding-isomorphisms-between-trilinear-forms.pdf) and [Couvreur and Levrat](https://opencryptology.org/2025/596). The relevant distinctions are the success proof under a specified distribution, deterministic coverage against an arbitrary target, and what happens on failure. The moment and fallback estimates are necessary for a conclusion about mean running time on all inputs. None supplies a worst-case square-root bound or the $q^{o(n)}$ exponent asked for in [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14).
