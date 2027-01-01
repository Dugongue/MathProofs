# A normal retraction and unique extensions of factor representations

We use the pair $A\subsetneq B$ constructed in [Matthew Kennedy, The Stone-Weierstrass problem for non-separable C*-algebras](https://hexagonmath.org/pdf/2612.06411v1). All claims about this pair are conditional on the preprint. We use its notation, writing $C\subset D$ for the root pair.

**Theorem.** The inclusion $A^{**}\subset B^{**}$ admits a normal unital star-homomorphic retraction. Every representation of $A$ therefore extends on the same Hilbert space with unchanged generated von Neumann algebra, simultaneously preserving all intertwiners. Every factor representation has exactly one extension that is a factor representation. Restriction gives a bijection of factorial states. The same conclusions hold after arbitrary spatial tensoring and for arbitrary unital tensor powers of the inclusion.

Here a factorial state has factorial GNS representation. Uniqueness is within this class. The [companion result](Fibre.md) gives a factorial state having a large space of other extensions.

## The residual corners

Work in the universal representation of $B$, setting $M=A^{**}$ and $N=B^{**}$. We identify biduals with their normal images here, which are faithful by extension of states. At word $w$ use the subrepresentation $\rho_w$ on $V_w$ and its residual space $V_{w,*}$ from Kennedy (4.4). Write $e_w$ for projection onto the residual space. At the empty word write $e=e_\varnothing$. Recall that $e$ in $C^{**}$ removes all isotypic parts corresponding to the $\alpha_x$ of Section 2, and commutes with $D$ by Proposition 2.5.

We will use the following consequences of (4.4)–(4.8).

1. Each $e_w$ belongs to $M$. On its range,
$$
 e_w M e_w=(\rho_w(C)|_{V_{w,*}})'',\qquad
 e_w N e_w=(\rho_w(D)|_{V_{w,*}})''.
$$
Indeed elements of $M'$ or $N'$ act by restriction at successive words by (4.7) and reduce the residual space. Every element of the residual commutant lifts. For $D$ this is (4.8), and for $C$ the identical argument puts the prescribed operator on that residual block alone and applies the Cesàro expectation of Corollary 4.3. Taking commutants gives the formulas.
2. The central supports of the $e_w$ in $N$ are pairwise orthogonal. In the preceding lifting argument one can prescribe identity on one residual block and zero on every other block simultaneously. Equation (4.5) leaves all these blocks unchanged under iteration. The resulting self-adjoint operator in $N'$ acts as one on the first range and zero on the others. Thus the spaces generated from these ranges by $N$ are orthogonal, and $e_w N e_v=0$ for distinct words.
3. If $T\in M'$ commutes on every residual block with $\rho_w(D)$, then $T\in N'$. To recall the estimate, take the fixed family $T_w$ in Proposition 4.2 and $\Delta=\sup_w\|[\rho_w(p),T_w]\|$. On each nonresidual summand the commutator for $d\in D$ is
$$
 \pi_x^+(d-\theta(d))\otimes[P_{w,x},T_{w,x}].
$$
The first factor has norm one for $p$ and at most $\kappa=\sqrt{3}/2$ for $q$. The residual terms vanish by hypothesis. Thus the commutators for $q$ have norm at most $\kappa\Delta$. By (5.2) the second factor is a direct sum of the child commutator for $q$ and a restriction of the parent commutator for $p$ tensored with $q^+_\circ-q^-_\circ$, of norm at most $\kappa$ in that last tensor factor. Hence $\Delta\le\kappa\Delta$. Since $C,p$ generate $D$, (4.6) gives the assertion.

## Keeping the part at infinity at every word

Let $z\in D^{**}$ be the central projection given by the sum of the point projections of the discrete orbit $Y=\mathbb Z[1/2]$. On $1-z$ the representation factors through the retraction $\theta:D\to C$ at infinity. In fact $(1-z)D^{**}$ identifies with $C^{**}$ by the normal extension of $\theta$, with inverse $c\mapsto(1-z)c$. Denote by $z_w$ the image of $z$ on the residual block at $w$, extended by zero. This belongs to $e_w N e_w$ and is central there.

**Claim.** Compression to $e_w-z_w$ is faithful on $e_w M e_w$.

The point is to justify the claim also at nonempty words, where the representation has been restricted. By injectivity of the iterated embedding $j_w:B\to B$, its composition with the universal representation is faithful on $B^{**}$ in the normal extension. By repeated application of (4.2) it is the direct sum of $\rho_w$ and subrepresentations of amplifications of the two concrete representations $f\mapsto f^\pm$ of Section 3. Indeed each discarded term is of the form $f[Q]$, and further restriction by any $j_x$ again splits such representations into copies of the same two by the defining formula for $j_x$.

On either concrete representation the root residual space is exactly the regular space called $G$ in Lemma 3.1. This follows from (3.2) and Lemma 2.3. There the point projections of $Y$ sum to one, by the explicit regular actions in Section 2. Thus the projection $e(1-z)$ vanishes on every discarded summand. It follows that $\rho_w$ is faithful on the whole summand $e(1-z)D^{**}$, since the full composition was faithful there. If a compressed $C^{**}$ element vanishes on $e_w-z_w$, its product with $e(1-z)$ is therefore zero. Applying $\theta^{**}$ shows its product with $e$ is zero. The corner formula in part 1 proves the claim.

## Removing a central summand

Let $b$ be the join of the central supports in $N$ of all $z_w$, and put $a=1-b$. Then $be_w=z_w$. Indeed different words have orthogonal central supports by part 2, and inside a corner a central projection is the cut of its central support by that corner. The latter follows also from $z_w N(e_w-z_w)=0$.

The map $m\mapsto am$ of $M$ into $aN$ is onto. For an operator commuting with $aM$ on the range of $a$, extend it by zero. It belongs to $M'$. On every residual block it is supported on $e_w-z_w$, where the $D$ action agrees with its retraction to $C$. It therefore commutes there with $D$, and part 3 applies. Equality of the commutants and normality give surjectivity.

For injectivity, let $h$ be the central projection of $M$ generating the kernel. Then $h\le b$. The claim implies $he_w=0$ for every word, as these compressions vanish on $e_w-z_w$. Part 3 applied to $h$ gives $h\in N'$. Thus $h$ is central in $N$ and orthogonal to every $z_w$, hence to $b$. So $h=0$. Composing $x\mapsto ax$ on $N$ with the inverse normal isomorphism $aN\to M$ gives the desired retraction.

## Factor representations

A factor representation of $B$ annihilates every $z_w$. Indeed in its nonzero residual corner the image of $D$ generates a factor by part 1 and normal passage to a summand. If $p$ survives, its corner is type I. By Section 2 of Kennedy it is generated by the Toeplitz matrix algebra $M_3(\mathcal T)$ and a central stabilizer unitary, scalar in the factor corner. A factor representation of the Toeplitz matrix algebra either represents the compact ideal nondegenerately or factors through $M_3(C(\mathbb T))$, both type I. A factor with a nonzero type I corner is type I, so the residual representation of $D$ would be a multiple of an irreducible nonzero on $p$. Its restriction to $C$ then contains a forbidden $\alpha_x$. This contradiction proves the assertion since $z$ is the join of translates of $p$.

Consequently every factor representation kills $b$ by normality. It must therefore agree with the extension given by the retraction. The extension of any representation is obtained by composing its normal extension with the retraction and restricting to $B$. It has unchanged bicommutant and respects intertwiners by normality. In particular a cyclic vector remains cyclic in either direction for the factor correspondence. This proves the factorial-state assertion.

For tensor products, extend each coordinate representation by the same prescription. The extended ranges still commute since each stays inside its former bicommutant. Nuclearity of Kennedy's $B$ gives continuity on the spatial product with any unchanged unital factor. Finite subproducts suffice for arbitrary tensor powers. The common prescription preserves intertwiners and the total bicommutant. Applying it in the universal representation of the smaller product and extending normally gives a bidual retraction. In a factor representation every coordinate generates a factor since its center commutes with the whole product. Coordinate uniqueness proves the tensor assertion.
