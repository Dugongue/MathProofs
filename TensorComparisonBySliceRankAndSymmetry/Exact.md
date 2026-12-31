# Exact counts, determinant images and unbounded dimensions

**Theorem.** On the test domain of [odd-characteristic comparison](Odd.md), the following functions are in total $\mathsf{FUP}$.

1. The exact number of comparisons with any simultaneous equations on products of powers of the determinants, including **signed binary exponents** and prescribed nonzero values.
2. The entire rational determinant image, as an empty set or a coset with a monomial parametrization.

Use zero and the empty set, respectively, on failed source tests. The algorithms are deterministic polynomial time at polynomially bounded characteristic. The time bounds use the dense input length, field bit length and lengths of the prescriptions. The domain contains every source of bounded geometric slice rank for the fixed bound used in the test. There is no bound on the number of simple factors of the strict algebra or the number of components of the full stabilizer.

## 1. The ordinary rational count

Use the notation and character conventions of [Odd](Odd.md) and [Signs](Signs.md). We start with the ordinary comparison problem without determinant restrictions. The simultaneous sign lemma computes the number $f$ of fixed geometric components of the comparison transporter. If zero, the answer is zero. Otherwise each such component has a rational point by Lang's theorem. The ordinary number of comparisons is
$$
                            f\,|G^\circ(k)| ,
$$
where $G$ is the ordinary geometric source group. Compute the remaining factor by applying the constructions to self-comparison with the same source subspaces and quotient coordinates.

Write $P$ for the geometric image of $G$ in the exterior group $H=\prod_i\mathrm{GL}(Q_i)$, and $K$ for the strict kernel. Then
$$
                  |G^\circ(k)|=|K^\circ(k)|\,|P^\circ(k)|.             \tag{1}
$$
Indeed $G^\circ$ maps onto $P^\circ$ since its image is closed connected and of finite index. Quotienting by $K^\circ$ gives the factor $|K^\circ(k)|$ by Lang. The resulting connected group $D=G^\circ/K^\circ$ maps onto $P^\circ$ with finite geometric kernel $M$ central by connectedness. Such a map preserves rational point counts. To check this, for $y\in P^\circ(k)$ choose a geometric lift $x\in D$. The class of $F(x)x^{-1}$ in $M/(F-1)M$ is well-defined and gives a surjective homomorphism by centrality and Lang in $D$. Its kernel is the image of $D(k)$. The order of this cokernel equals $|M^F|$, the order of the rational kernel. This proves (1) on geometric points without a separability hypothesis.

### The exterior group

For ordinary self-comparison the projection of the raw isomorphism locus onto $H$ equals $P$ geometrically. This is exactly the inverse-square-root argument of [Odd, Section 3](Odd.md), with no determinant restrictions. The rank construction gives the same kind of affine presentation as in [Counts, Sections 1–4](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). In particular it gives the open subset over $P$ with a single free auxiliary coordinate and a determined inverse, also after imposing any flag stabilizer conditions on the exterior matrices. Work in the block diagonal embedding of $H$ of fixed matrix size. Those sections therefore compute $|P^\circ(k)|$. Trivial exterior groups have order one.

### The strict kernel

Let $J^-=\{x\in J:x^*=-x\}$ in the strict endomorphism algebra. The radical contributes $q^{\dim J^-}$ by the Cayley parametrization. The augmentation component contributes one. Since there are no determinant constraints at this stage, the remaining connected factors over the algebraic closure are general linear, symplectic and special orthogonal. The connected subgroup projects onto this product and the kernel is connected, by [Odd, Section 4](Odd.md). Use Lang once more to multiply rational orders.

For precision, an orbit of exchanged pairs of length $e$ gives a single general linear factor over the field of size $Q=q^e$ if the two blocks have distinct Frobenius orbits. If the two blocks are in the same orbit, Frobenius to the $e$th power exchanges them. The corresponding rational factor is unitary over the quadratic extension of the field of size $Q$. Indeed the involution on the block algebra over its center of degree $2e$ is the nontrivial field automorphism followed by a matrix adjoint. The adjoint matrix is Hermitian up to a scalar by squaring the involution, and a scalar adjustment exists by the norm-one identity for cyclic fields. Every nondegenerate Hermitian form of that dimension over the quadratic extension is equivalent by diagonalization and norm surjectivity. An orbit of fixed blocks of length $e$ gives the symplectic or special orthogonal group over the field of size $Q$. At even orthogonal dimension $2m$ with form matrix $S$, use $\eta=1$ if $(-1)^m\det S$ is square and $\eta=-1$ otherwise.

Here are the classical order factors for use in (1), with the unitary index denoting dimension over the quadratic extension. See [Cameron, Notes on Classical Groups](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf).
$$
\begin{aligned}
 |\mathrm{GL}_n(Q)| &= Q^{n(n-1)/2}\prod_{i=1}^n (Q^i-1),\\
 |\mathrm U_n(Q)| &= Q^{n(n-1)/2}\prod_{i=1}^n (Q^i-(-1)^i),\\
 |\mathrm{Sp}_{2m}(Q)|=|\mathrm{SO}_{2m+1}(Q)|
                  &= Q^{m^2}\prod_{i=1}^m(Q^{2i}-1),\\
 |\mathrm{SO}_{2m}^{\eta}(Q)|
                  &= Q^{m(m-1)}(Q^m-\eta)\prod_{i=1}^{m-1}(Q^{2i}-1).
\end{aligned}
$$
Use order one for zero spaces. Each orbit supplies a single factor because a Frobenius-fixed tuple is specified by one entry fixed by the return map. The data are precisely the center degrees and involution types recovered in [Odd, Section 5](Odd.md). This completes the ordinary count.

## 2. A polynomial exponent despite exponentially many components

Return to the determinant image of the ordinary comparison transporter. The scalar torus argument of [Images, Sections 2–3](../DeterminantsAndCountsForTensorIsomorphism/Images.md) applies on the three original argument spaces, since independent scalars with product one preserve the form and the selected subspaces. For zero dimensions or a zero form use the full general linear groups directly on a comparable pair. Otherwise write $a,b,c$ for those dimensions. The primitive character with exponent vector
$$
                (bc,ac,ab)/\gcd(bc,ac,ab)
$$
has either finite geometric image on comparisons or all of $\mathbb G_m$ if comparisons exist. Assume we have already found the ordinary rational count positive.

In the finite case obtain the polynomial-size candidate list of character values as in that reference. To distinguish the cases and obtain the polynomial in one variable, impose the three determinant prescriptions with their **values variable** in $Y_{W_0}$ of [Odd, Section 5](Odd.md). Use the three individual determinant rows even if the ultimate prescriptions differ. This fixed-variable presentation covers the geometric determinant image. The ranks of $B$ and $W_0$ are bounded by three. The univariate ideal test therefore works. Taking representatives modulo the scalar parametrization and testing each triple by [Odd, Theorem 1](Odd.md) gives the rational cosets.

In the dense case let $G_{\rm SL}$ be the kernel of all three determinants in the ordinary source stabilizer. We need a polynomial-magnitude exponent for $\pi_0(G_{\rm SL})$. Its **order** could be exponential. On special-linear self-comparison compute just the number
$$
                        L=|\pi_0(Y_{W_0})|
$$
of geometric components before adjoining any extra signs. It is positive and polynomially bounded by the fixed-coordinate presentation and Bézout. By [Odd, Section 6](Odd.md), this is the index in $\pi_0(G_{\rm SL})$ of the image of the elementary abelian sign subgroup $N$ of [Signs](Signs.md). Write this image as $N'$. Normality in the whole component group is unnecessary.

Every element order divides $2L$. Indeed the group order has exactly the odd part of $L$. A Sylow two-subgroup containing $N'$ has index $L_2$ over $N'$, the two-part of $L$. For a two-element in this Sylow subgroup, the orbit of the coset of $N'$ under its cyclic subgroup has size a power of two at most $L_2$, and its stabilizer is cyclic of order at most two. Every two-element is conjugate into that Sylow subgroup. Thus the two-part of every element order divides $2L_2$, proving the assertion.

It follows that the rational determinant subgroup contains
$$
                          ((k^\times)^3)^{2L}.
$$
Indeed choose a geometric lift $x\in G^\circ$ of a rational determinant triple by density and closedness of the group image. The component of $F(x)x^{-1}$ in $G_{\rm SL}$ is unchanged by conjugation by $G^\circ$. Expanding $F(x^{2L})x^{-2L}$ therefore puts it in $G_{\rm SL}^\circ$, and Lang gives a rational lift of the powered triple. Thus the polynomially many coset tests of [Images, Section 3](../DeterminantsAndCountsForTensorIsomorphism/Images.md) work with $2L$ in place of the full number of geometric components.

## 3. Restoring arbitrary characters

In either case we have a union of polynomially many full cosets of a known monomial subgroup. Their union is a coset by composition. Retain one successful representative and adjoin ratios of the others to the subgroup by [Images, Section 4](../DeterminantsAndCountsForTensorIsomorphism/Images.md). Their orders modulo the starting subgroup are bounded by the number of successful cosets. Thus only primary parts at polynomially small primes require digit extraction, with uniquely verified complete factorizations. This gives the asserted monomial parametrization.

Finally apply the constant-fiber ratio of [Counts, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). The ordinary count is multiplied by the fraction of parameter choices meeting the desired equations, computed by integer normal forms. All determinant triples in the coset have equal comparison fiber sizes and equal parameter fiber sizes. Binary exponents are used only in this final step. This proves the theorem.
