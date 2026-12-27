# Square classes of quaternionic critical values

This partial result for ProofAtlas 45 uses two December 25, 2026 OpenAI preprints, [The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields](https://github.com/openai/math/blob/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf), Theorem 1.1, and [Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/blob/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/paper.pdf), Theorem 1.1 and Example 6.2. The conclusion is conditional on the cited preprint results. We determine a square class left over after taking the arithmetic square root in the quaternionic case.

## Statement

Let $F/\mathbb Q$ have group $Q_8$ and let $\tau$ be its faithful two-dimensional irreducible representation over a splitting number field $E$, for instance $\mathbb Q(i)$. Let $A/\mathbb Q$ have dimension $g$ and a principal polarization represented by a symmetric line bundle over $\mathbb Q$. At every finite prime whose decomposition group is all of $Q_8$, suppose the prime is odd and $A$ has good reduction. In particular if every decomposition group is cyclic there is no reduction restriction.

For $M=H^1(A)\otimes\tau$ the full embedding vector at the critical integer one satisfies

$$
\frac{L(M,1)}{(2\pi i)^{2g}c^-(M)}\in E\subset E\otimes_{\mathbb Q}\mathbb C .
$$

Use finite Euler factors including the bad ones. This also gives the shifted critical values for Tate twists. The character is rational but has no real model, so a rational projector in the regular representation cannot extract a single copy.

An example working for every such $A$ is OpenAI, *Artin twists*, Example 26.3. In $L=\mathbb Q(\sqrt2,\sqrt{17})$ set $u=6+\sqrt2$, $v=17+4\sqrt{17}$ and $F=L(\sqrt{uv})$. The square-root multipliers for the two sign changes are $\sqrt{34}/u$ and $\sqrt{17}/v$. Each has norm $-1$ under its own involution, so $uv$ cannot be a square. The lifts anticommute since only the second sign change negates the other's multiplier. This gives $Q_8$. At 2 and 17 the other radicand is locally a square. Elsewhere at finite places $L$ is unramified. Preimages of cyclic subgroups of the biquadratic quotient are cyclic.

## Period comparison

Write $\epsilon=1$ or $-1$ according as complex conjugation acts on $\tau$ by $I$ or $-I$, the only possibilities. Fix a rational basis of invariant one-forms on $A$ with exterior product $\omega$. For a rational homology basis of the $\epsilon$-eigenspace write $P_\epsilon$ for the integration determinant. It is real for plus and $i^g$ times real for minus.

Modulo diagonal $E^\times$ the full denominator is represented by the constant vector $P_\epsilon^2$. Indeed the polarization identifies $H^1(A)(1)$ with $H_1(A)$. Its de Rham quotient by $F^0$ is dual to invariant differentials and comparison on cycles is integration. The plus part after tensoring is the $\epsilon$-part of homology tensored with all of $\tau$. The Artin comparison has determinant in diagonal $E^\times$ since its top exterior power is the comparison of the trivial representation in two coefficient bases. The tensor determinant gives $P_\epsilon^2$ times a single coefficient unit to power $g$. This computes $c^+(M(1))$, the stated denominator by [Deligne, §§1–2](https://publications.ias.edu/node/379). All embeddings give the same finite function by equality of characters. We prove $L(M,1)/P_\epsilon^2\in\mathbb Q$.

## Integral doubling

Twist $A^4$ by left multiplication on the quaternion lattice with basis $1,i,j,k$ to obtain $B$. The matrices are signed permutations of determinant one. Its complex lattice representation is $2\tau$ by its traces $4,-4,0$ on $1,-1$ and the remaining elements. The dual has the same character. Therefore $L(B,s)=L(M,s)^2$ including inertia invariants, with continuation to one by the cited results. Positive rank of $B$ gives vanishing. Assume rank zero.

Rigidify the symmetric line bundle at zero so its normalized symmetry under inversion squares to the identity. Permutations and these normalized symmetries give the exterior product a signed permutation action satisfying the group law. Thus the product principal polarization descends with a rational line bundle. The finite Tate–Shafarevich group has square order by the perfect alternating Cassels–Tate pairing, using [Poonen and Stoll, Theorem 5 and Corollary 7](https://arxiv.org/abs/math/9911267). The dual torsion denominator is a square and the regulator is one.

The product of four copies of $\omega$ descends to a rational top form $\eta$ by determinant one. The integral of $|\eta|$ over $B(\mathbb R)$ is a rational square times $P_\epsilon^4$. Indeed the real locus is four copies of the group cut out by $\bar x=\epsilon x$ in $A(\mathbb C)$. Its identity component has period lattice the integral eigensublattice, giving volume $|P_\epsilon|$ up to a rational factor. The component count enters to the fourth power and $|P_\epsilon|^4=P_\epsilon^4$.

It suffices to show $c_p(B)|\eta/\eta_p|_p$ is a rational square for each Néron generator $\eta_p$. For a proper decomposition group the signed lattice is integrally two identical planes after signed reordering. A generator of order four has two signed two-cycles each squaring to $-I$. For the center or trivial group take two scalar planes. Each plane has determinant one so its product form descends. The local variety is a square, and $\eta$ is the product of two identical descended forms up to sign. Both factors are squares even in residue characteristic two and at bad reduction.

## Full decomposition group

Here $p$ is odd. Inertia is cyclic by tameness and has cyclic quotient, hence has order four. After unramified quadratic extension the decomposition group is just inertia. The plane argument applies there. Néron models commute with unramified base change and the normalized discrete valuation is unchanged, so the differential valuation was even already downstairs.

For the component count work over the strict henselian valuation ring. Write $I$ for inertia and $k$ for the algebraically closed residue field. Over the totally ramified degree-four splitting ring the model is the good abelian scheme for $A^4$. Downstairs take the $I$-fixed scheme in its Weil restriction with the twisted action. The restriction exists by projectivity over the finite free extension. The fixed scheme is smooth because the group order is a unit. For a square-zero lifting problem the possible lifts locally form a torsor under the tangent module tensored with the ideal, so averaging an orbit gives an invariant lift. The Néron mapping property follows by extending over the splitting ring on the base change of a smooth test scheme and using uniqueness to obtain equivariance.

On the special fiber, reduction to the residue point of the ramified ring gives the map to $(A_k^4)^I$. Its kernel before taking invariants is filtered by vector groups, by successive powers of the maximal ideal modulo the base uniformizer. At each step invariant points lift by the same averaging on the affine space of lifts, with invariant vector group as kernel. Thus the fixed reduction is surjective with connected kernel. An inertia generator acts on each signed plane by $(x,y)\mapsto(-y,x)$ in suitable coordinates. The fixed scheme at the residue point is two copies of $A_k[2]$, finite étale, hence describes the geometric components.

An element lifting residue Frobenius lies outside $I$, interchanging its two cosets in $Q_8$. The planes correspond to the two orbits on the signed basis modulo sign. On the fixed pairs signs disappear. Writing $T$ for ordinary residue Frobenius on $A_k[2]$, the action on components is $(x,y)\mapsto(Ty,Tx)$. Hence

$$
c_p(B)=|\ker(T^2-1\mid A_k[2])|.
$$

This is a square. The principal polarization gives a nondegenerate alternating form over $\mathbb F_2$ preserved by $T$. For $N=T-1$ and $W=\ker N$ we have $\operatorname{im}N=W^\perp$ by adjointness. The map $N$ sends $\ker N^2$ onto $W\cap W^\perp$ with kernel $W$. Thus its domain has dimension $2\dim W-\dim(W/(W\cap W^\perp))$, even by the nonsingular alternating form on the quotient. In characteristic two $N^2=T^2-1$.

Rank-zero BSD now gives $L(M,1)^2/P_\epsilon^4\in\mathbb Q^{\times 2}$. Both square roots are rational, proving simultaneous coefficient descent.

The argument leaves unrestricted motives open. It uses the special integral doubling and does not settle the local square class for full dyadic decomposition or arbitrary bad reduction at a full decomposition prime. The general phase problem for nonreal characters is also untouched.

## Extension to signed lattices with local double decompositions

The same test applies to a finite-image representation $\rho$ over a number field $E$ of dimension $d$ and determinant one. Assume there is a global integral signed permutation lattice $W$ giving two copies of $\rho$ over $\mathbb C$. Assume that for each decomposition group, including the real one, $W$ is integrally isomorphic to two copies of some integral representation of determinant one. These isomorphisms can depend on the place. Then the same conclusion holds for $H^1(A)\otimes\rho$, replacing the exponent $2g$ by $dg$.

Indeed the character is rational because twice the character is integral. The lattice twist and global polarization argument are unchanged. An integral change of lattice basis has determinant $\pm1$, so on top forms it introduces only a sign. The local plane argument now applies in dimension $d$ at every finite place. For the real place let the half representation have conjugation multiplicities $a_+,a_-$. These are also the multiplicities for $\rho$. Diagonalizing the involution over the rationals gives an isogeny from a product of $a_+$ real copies and $a_-$ copies twisted by inversion to the real half twist, by clearing denominators. Its pullback on product forms has nonzero rational determinant factor. Its real kernel and cokernel are finite by invertibility on tangent spaces and compactness. Thus the half volume equals $|P_+^{a_+}P_-^{a_-}|$ up to a rational multiple. The full volume is its square. Because $a_-$ is even by determinant one, the product inside the absolute value is real. The same product without absolute values represents the critical denominator modulo diagonal coefficient units, using the two rational eigenspaces of the Betti involution on $\rho$ and the determinant of the entire Artin comparison raised to $g$. This proves the assertion.

For instance tensor the faithful quaternionic representation from the locally cyclic example with any signed permutation representation of any finite Galois quotient, using the compositum. The doubled lattice is the tensor of the two signed lattices and the local halves have determinant one by the tensor determinant formula. No disjointness hypothesis is needed.
