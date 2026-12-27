# Large genera of indecomposable principal polarizations and simply connected Kummer resolutions

A genus here consists of global isomorphism classes isomorphic over every completion of the rationals. A polarized isogeny of multiplier $m$ pulls the target polarization back to $m$ times the source polarization. Isogenies in this note are over $\mathbb Q$ unless specified.

## Results

Let $q=2^r$, $r\ge2$, and $n=4q$. Write $C(q)$ for the number of complete mappings of $U=\mathbb F_2^r$, the permutations $f$ such that $x\mapsto x+f(x)$ also permutes $U$.

**Theorem 1.** There is a genus of principally polarized abelian varieties of dimension $n$ consisting of exactly
$$
C(q)=(e^{-1/2}+o(1))q(q!)^2/q^q=n^{(1/4+o(1))n}
$$
classes $B_f$. Their polarizations are geometrically indecomposable. Geometrically the underlying varieties are powers of one elliptic curve. All members remain distinct on forgetting the polarization and are mutually isogenous. For $n\ge256$ every distinct pair has **least polarized isogeny multiplier 16**, hence least polarized degree $16^n$, even though multiplier one works at each completion.

**Theorem 2.** If $u$ is the Hamming distance between $f$ and $g$, every isogeny $B_f\to B_g$ has degree divisible by $2^{6u}$. For each fixed $0<\delta<1$, one genus thus contains at least $n^{((1-\delta)/4+o(1))n}$ classes mutually separated by minimum unpolarized isogeny degree at least $2^{3\delta n/2}$. Their smooth projective Kummer resolutions are pairwise nonisomorphic over $\mathbb Q$, geometrically simply connected, and mutually isomorphic at all completions. This last conclusion holds for the entire family of $C(q)$ classes.

**Theorem 3.** With the standard product polarization in place of the indecomposable one, a second genus $A_f$ has exactly the same indexing set. For this family the least degree of an unpolarized isogeny $A_f\to A_g$ is exactly
$$
2^{8u+2\nu},
$$
where $\nu$ is the binary nullity of the incidence matrix defined below.

These results use the complete-mapping construction for finite étale algebras and the classical twisting of powers by integral Galois lattices. The proofs are included to distinguish the integral isogeny restrictions from rational representation equivalence.

## The permutation actions

Let $V=U\oplus\langle a,b\rangle$ over $\mathbb F_2$, $G=V^\vee$. Realize $G$ as the Galois group of a totally real multiquadratic field by adjoining square roots of $r+2$ primes, each congruent to one modulo 8 and all preceding primes. Dirichlet gives these primes. Independence follows by valuations. Quadratic reciprocity makes all decomposition groups cyclic, since at a chosen prime the other square roots split, at 2 and infinity all split, and elsewhere the extension is unramified.

In $V$ take the $q$ planes
$$
P_x(f)=\langle x+a,f(x)+b\rangle,\qquad x\in U.
$$
They partition $V\setminus U$ by their nonzero points. Let $X_f$ be the disjoint union of $G/P_x(f)^\perp$. Each orbit has size four. In the permutation representation each plane contributes its four characters, since a character descends to the quotient exactly when it lies in that plane. The trivial character has multiplicity $q$, every character outside $U$ multiplicity one, all others zero.

Consequently all actions agree up to isomorphism locally, since the character determines a cyclic set by the fixed counts of powers. Conversely a locally identical finite Galois set has the same character in a common finite splitting group by Chebotarev, hence the same kernel by the character value at the identity. Each of its orbits contributes a subspace of $V$ intersecting $U$ trivially. There are $q$ orbits each of size at most four, so all are planes on the character side. Covering the cosets of $a,b,a+b$ exactly once gives a unique complete mapping. The field action is fixed, so no further identifications occur. Complete mappings exist by multiplication by any element of $\mathbb F_q$ other than zero and one. The asymptotic follows from [Eberhard, Manners and Mrazović](https://arxiv.org/abs/2003.01798).

## Two lattice twists and exhaustion of the polarized genera

Take $E$ with equation $y^2=x^3-x+1$. Its nonintegral $j=-6912/23$ excludes complex multiplication. On the coordinate space of $X_f$ with standard dot product use the lattices
$$
L_f=\mathbb Z^{X_f},\qquad
D_f=\{v\in L_f : \ \textstyle\sum v_i\in 2\mathbb Z\},\qquad
N_f=D_f+\mathbb Z\,\tfrac12\mathbf 1 .
$$
Both $L_f$ and $N_f$ are integral unimodular, the latter because $D_f$ has index two in each, $n/4$ is integral and the half-vector pairs integrally with $D_f$.

Twist $E^n$ by the permutation actions in integral bases of $L_f,N_f$, respectively. A lattice Gram matrix gives a principal polarization since it is symmetric positive definite and unimodular. Indeed under the product polarization the Néron–Severi group of a non-CM power is the symmetric integer matrices, and positivity is the Riemann form criterion. The matrices of the action preserve the polarization, so both varieties and polarizations descend. This gives $A_f,B_f$. This is the lattice construction of [Mazur, Rubin and Silverberg](https://arxiv.org/abs/math/0609066). Geometric homomorphisms are exactly integral matrices in these bases because $\operatorname{End}_{\overline{\mathbb Q}}E=\mathbb Z$. Rational ones are the equivariant matrices. The degree of an isogeny is the square of the absolute determinant by Smith normal form. Both lattices have covolume one, so one may equally compute this determinant in the original Euclidean coordinates.

The orthogonal group of $L_f$ is the signed permutation group, by the norm-one vectors. For $N_f$ the minimal vectors are the roots $\pm e_i\pm e_j$ for $i\ne j$, since the half-integral coset has squared length at least $n/4\ge4$. Their nonorthogonality graph is connected and they span. Thus there is no orthogonal direct decomposition into two nonzero integral summands, since a minimal vector must lie in a single summand. A decomposition of the polarized variety would induce such a splitting by its self-adjoint idempotent. This proves geometric indecomposability.

The roots recover the coordinate axes. Among sums of two orthogonal roots, $\pm2e_i$ have $n-1$ unordered representations each, and vectors supported on four coordinates have three each. These exhaust the possibilities. Hence every isometry is signed monomial. Preserving the half-vector coset requires and suffices that the number of sign changes be even.

For either polarization a locally isomorphic companion is geometrically isomorphic (specialize an isomorphism and its inverse from a finitely generated algebra over the algebraic closure). In the untwisted basis every geometric polarized automorphism is rational. Descent therefore classifies the forms by continuous homomorphisms into the indicated finite signed permutation group up to conjugacy. Projecting to permutations gives some $X_f$ by the preceding argument. All permutations lift without signs.

There are no further local companions above $X_f$. For each coordinate, the sign character on its stabilizer is trivial. Indeed in a common finite quotient every element is a Frobenius up to conjugation at some unramified prime. Local conjugacy to a pure permutation forces positive sign at every fixed coordinate. Thus transporting one choice of sign along each orbit eliminates the signs by conjugation in the full signed group. In the even-sign case this conjugator must itself have even sign parity. To see this, take any nonzero element of $U^\perp$ in $G$. It acts as a fixed-point-free involution since every plane projects onto $V/U$. At a prime realizing this element the pure permutation and the given signed lift are conjugate by an even-sign element, by local equivalence and the local identification of the permutation sets. Every signed element centralizing a fixed-point-free permutation of order two has signs constant on its two-cycles and hence even parity. Comparing the conjugators proves the claim. This settles both exact genus counts.

## The isogeny calculation

On each four-element orbit use the orthogonal Fourier basis of four sign vectors of length two, one constant and three nontrivial. Match the nontrivial vectors by character. Index source and target blocks so the $q-u$ common planes come first. Two distinct planes have at most one common nonzero point. In the remaining $u$ target and $u$ source planes let $J$ have entry one if a nonzero point is shared and zero otherwise. All row and column sums are three, because the three nonzero points lie in three different opposite planes. Put $\nu=u-\operatorname{rank}_{\mathbb F_2}J$.

In Fourier bases a rational intertwiner has a $q$ by $q$ matrix $C$ on constant vectors and individual scalars $\lambda_\chi$ for the other characters. Since all basis vectors have equal length its absolute determinant is
$$
|\det C| \prod_\chi |\lambda_\chi|.
$$
In original coordinates the block from source $i$ to target $j$ is
$$
\frac14\left(C_{ji}\mathbf1\mathbf1^t+
\sum_{0\ne\chi\in P_i(f)\cap P_j(g)}\lambda_\chi v_{j,\chi}v_{i,\chi}^t\right),
$$
with $v$ the corresponding sign vectors and $\mathbf1$ of length four.

For either lattice the scalars are integers, since the individual character vectors are primitive on their rational lines. Also $\det C$ is integral. The lattice of invariants in constant coordinates is $\mathbb Z^q$ in the product case and $\mathbb Z^q+\mathbb Z\,\mathbf1/2$ in the other, identical for source and target. Here integrality of the determinant means preservation of these equal-covolume lattices.

For any unmatched incident block take a column in its source and subtract a column from a different source block disjoint from that target plane. Such a block exists since $q\ge4$. The input difference belongs to both lattices, and the output has integral coordinate differences in either lattice. Within our target block two opposite character signs give difference $\pm\lambda_\chi/2$. Thus all $3u$ unmatched scalars are even. This proves the degree divisibility and distinguishes the underlying abelian varieties. Even an isomorphism as varieties would yield a group isomorphism by translation and rigidity.

For the packing assertion greedily choose complete mappings deleting after each choice all permutations within distance less than $\delta q$. At most $(q+1)q^{\delta q}$ are deleted each time, by choosing the moved positions and permuting them. Division into $C(q)$ proves the estimate.

### Polarized minimum

Choose all nontrivial scalars equal to four and $C=4I$ in any block matching. The resulting matrix is integral by the displayed formula, with row and column sums four. It preserves the even-sum condition and sends the half-vector to $2\mathbf1$, so works also for $N_f$. It multiplies squared lengths by 16.

Conversely a polarized isogeny matrix $T$ satisfies $T^tT=mI$. On an unmatched character, $m=\lambda_\chi^2$ with $\lambda_\chi$ even. Only $m=4$ could improve the bound. If $n\ge256$, then $T(e_i-e_j)$ of squared length eight must have integral coordinates since half-integral vectors have squared length at least $n/4$. Thus the entries of each row agree modulo one. Since $2e_i\in N_f$, every entry of $T$ lies in $\tfrac14\mathbb Z$. A nonintegral row would have squared length at least $n/16>4$. Hence $T$ is integral. In an unmatched target row of blocks, the three incident coefficients $C_{ji}$ must each be $2$ modulo four by the block formula. Their squared sum is at least twelve, contradicting $CC^t=4I$. This proves the exact polarized minimum.

### Unpolarized minimum for the product case

For $L_f$ the matrix $C$ is integral. Off the common diagonal blocks and unmatched incidences its entries are divisible by four. On unmatched incidences write $\lambda_\chi=2t_{ji}$. Integrality of the block says precisely $C_{ji}\equiv 2t_{ji}\pmod4$. Form the binary matrix $J'$ by deleting from $J$ the $e$ incidences with even $t_{ji}$. Divide the unmatched columns of $C$ by two. The result is integral and modulo two is block diagonal with unmatched block $J'$. Its determinant is divisible by $2^{\operatorname{nullity}J'}$ by Smith normal form. Since deleting $e$ entries raises rank by at most $e$, the total determinant has 2-adic valuation at least
$$
u+\operatorname{nullity}J'+3u+e\ \ge\ 4u+\nu .
$$

This is attained. Use identity on the common blocks, take all unmatched $\lambda_\chi=2$ and set the unmatched constant matrix equal to $2W$, with $W$ an integral lift of $J$ having absolute determinant $2^\nu$. Such a lift exists by writing $J$ as invertible binary row and column operations on a diagonal matrix with $\nu$ zeros, lifting the operations unimodularly and replacing the zeros by twos. Take all cross terms zero. The block formula now gives integrality and the determinant attains the lower bound. Squaring gives Theorem 3.

## Simply connected projective companions

For each $B_f$ blow up its full two-torsion and take the quotient by the lifted inversion. Denote this smooth projective variety by $Y_f$. Locally at the exceptional divisor inversion fixes the projective directions and negates a normal coordinate, so the quotient is smooth. The construction commutes with base change and gives local isomorphisms everywhere.

Over $\mathbb C$ write $B_f=\mathbb C^n/\Lambda$. Off the image of the exceptional divisor the quotient has universal cover $\mathbb C^n\setminus\tfrac12\Lambda$, simply connected by general position. Its deck group consists of translations by $\Lambda$ and their composites with inversion. Meridians of the exceptional components represent the reflections $z\mapsto\lambda-z$, one conjugacy class per $\lambda\bmod 2\Lambda$, by the normal-coordinate description. These normally generate the group, since products with inversion give translations. Filling in the divisors kills these meridians and adds no generators by general position. Thus $Y_f$ is geometrically simply connected.

The exceptional locus is intrinsic. The top form on the abelian variety is inversion invariant as $n$ is even, and yields a canonical divisor on $Y_f$ equal to $(n-2)/2$ times the sum of the exceptional components. Indeed blowing up adds discrepancy $n-1$ and the double quotient has ramification order one along each component. Every regular top form pulls back on the complement to a form extending across the finite set of missing points of the abelian variety, hence is proportional to this one. The exceptional locus is therefore the support of the unique canonical divisor.

An isomorphism $Y_f\simeq Y_g$ over $\mathbb Q$ must thus identify their open complements. The unramified double cover there by the punctured abelian variety is characterized geometrically by having nontrivial monodromy at every meridian. Indeed the meridians normally generate and the deck quotient has order two. By the comparison theorem for finite étale covers over $\mathbb C$ and invariance under algebraically closed field extension in characteristic zero, the isomorphism therefore lifts over $\overline{\mathbb Q}$ in exactly two ways. Each lift extends to an isomorphism of the abelian varieties by the extension theorem for rational maps to abelian varieties applied in both directions. The lifts differ by target inversion. Subtracting their values at zero gives group isomorphisms differing by sign.

Consequently the two rational permutation representations on the lattice spaces agree up to a quadratic character. Indeed the Galois conjugates of the resulting group isomorphism differ from it by that sign character, and all endomorphisms of the split power are rational. The character has to be trivial since in each representation the unique character of multiplicity $q$ is trivial. The group isomorphism thus descends to $\mathbb Q$, contradicting the degree divisibility for distinct complete mappings. This proves the asserted separation of the smooth projective companions. No exhaustion of the unpolarized or Kummer genera is asserted.

For background on higher-dimensional Kummer constructions see [Kummer varieties and their Brauer groups](https://arxiv.org/abs/1612.05993). The exact genera counted above concern polarized isomorphism over the ground field. They do not concern the existence of rational points or a Brauer–Manin obstruction.
