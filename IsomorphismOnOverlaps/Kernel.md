# When a prime translation must centralize the kernel

In the [prime-shift setting](../PrimeShiftCertificates/Shift.md) there are $p$ phases of size $m<p$, and the exact phase-preserving group $K$ is given. If a shift exists there is a shift $g$ by one of order $p$. Write $\alpha$ for conjugation by $g$ on $K$.

## Theorem 5

If two distinct phases are isomorphic as $K$-sets, then $\alpha=1$. More generally the same holds if the sum of the complex isotypic components occurring in every phase is faithful.

**Elementary case.** Suppose phases $i$ and $i+d$ admit a $K$-equivariant identification, $d\ne0$. Compose $g^d$ with that identification back to phase $i$. This permutation conjugates the phase image of each $k$ to the image of $\alpha^d(k)$. The induced automorphism has order dividing both $p$ and $m!$, hence is trivial. The phase kernel is preserved by $\alpha^d$, hence by $\alpha$. All phase kernels are identical since $\alpha$ takes each to the next. Their intersection is trivial. Thus $\alpha^d=1$ and $\alpha=1$.

**General case.** Conjugation permutes the common irreducible types. There are at most $m<p$ of them, so it fixes each. A nontrivial common irreducible $\rho$ has degree $d\le m-1<p-1$ since there are constant vectors in a phase. By the cyclotomic splitting-field theorem realize it over $E=\mathbb Q(\zeta_{|K|})$. An intertwiner $T$ with $\rho\circ\alpha$ exists over $E$ since linear equations retain rank under field extension and every nonzero solution is invertible. By Schur's lemma $T^p=cI$. Then $c^d=\det(T)^p$, so Bézout gives $c\in(E^\times)^p$. Rescale to $T^p=I$. As $p\nmid |K|$, the degree of $\zeta_p$ over $E$ is $p-1$. Thus $T$ cannot have a nonidentity eigenvalue and is diagonalizable, hence equals the identity. The trivial type is fixed pointwise too. Faithfulness gives the claim.

Form the rational span of permutation matrices of $K$ by closing a basis under generator multiplication. Split its center as in [the block test](../PrimeShiftCertificates/Blocks.md). Sum the primitive central idempotents nonzero on every phase to get $E_0$. Each rational block groups Galois-conjugate complex types, all occurring together in each rational phase module. The classes of equal vectors $E_0 e_v$ are permuted by $K$. The kernel on these classes is exactly the kernel on the common subspace because the projected vectors span it. Compare the induced group order with $|K|$.

## A polynomial exclusion criterion

Suppose additionally that within each phase each transitive $K$-set type occurs at most a fixed $b$ times. Under either condition of Theorem 5 shift existence is decidable in polynomial time.

Group vertex orbits in each phase by equivariant isomorphism. Between transitive orbits a map is determined by one image. Try all images and propagate along generators, checking consistency and bijectivity. Match each type in phase $i$ to the same type in phase $i+1$. Unequal counts exclude a commuting shift. Otherwise each such group of orbits admits at most $b!m^b$ candidate bijections by matching orbits and choosing equivariant maps. Each list is a coset of its equivariant permutation group.

Take the product of these cosets. Enforce adjacency matrices for every pair of groups of orbits, including internal pairs. At each step the orbit of the tested matrix has polynomial size since only two explicit local groups act on it. Use a transporter and Schreier generators as in [the local verifier](../PrimeShiftCertificates/Verifier.md). A surviving map shifts by one. If none survives, Theorem 5 excludes every order-$p$ shift, which suffices. The method allows arbitrarily many distinct types and nonregular actions. It leaves open many repeated trivial orbits, including rigid inputs.
