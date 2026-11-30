# Cyclotomic tensor orientations, twisted orders, and lattice contact spectra

## 8. Every affine Galois cocycle occurs in a tensor orientation problem

**Theorem.** Let $h\ge4$ be a power of two, let $R=\mathbb Z[\zeta_h]$, and identify the powers of $\zeta_h$ with $\mathbb Z/h$. Let the Galois group act by $\sigma_u(\zeta_h)=\zeta_h^u$. Given any subgroup $J$ of this Galois group and any crossed homomorphism $c:J\to\mathbb Z/h$ with
$$
  c(uv)=c(u)+u\,c(v),
$$
there is an integral $\alpha\ne0$ such that the rank-one trilinear tensor $\alpha xyz$ has the following orientation structure. Its full linear metric orbit has $h$ determinant-one classes, and its full semilinear orbit has oriented classes indexed exactly by orbits of $t\mapsto ut+c(u)$ for $u\in J$ on $\mathbb Z/h$. In particular all possible stabilizing Galois subgroups and all their affine actions are realized.

The coefficient module has norm $\operatorname{Tr}(x\bar x)/[K:\mathbb Q]$. Its power basis is orthonormal. Each rank-one $R$-linear metric automorphism is multiplication by a root of unity, because its image of $1$ has norm one. It therefore has one determinant phase in $\mu_h$. Choose the action convention in which applying the phases to the three arguments multiplies the tensor coefficient by their product. Each determinant-one linear subgroup is trivial in this example, so the $h$ representatives in the linear orbit are $\zeta_h^t\alpha$. In the oriented semilinear group all phase determinants are one and a common Galois operator acts on the coefficient by $\sigma_u$. Every full semilinear orbit point is equivalent under the oriented semilinear group to a linear representative, by applying the inverse Galois component. It follows that the equivalence on the linear representatives is exactly the affine action stated in the theorem, with
$$
 J=\{u:\sigma_u(\alpha)/\alpha\in\mu_h\},
 \qquad \sigma_u(\alpha)=\zeta_h^{c(u)}\alpha .
$$
Cocycle addition follows by composition. The orbit count is
$$
 \frac1{|J|}\sum_{\substack{u\in J\\ \gcd(h,u-1)\mid c(u)}}\gcd(h,u-1),
$$
since a fixed point solves $(u-1)t=-c(u)$.

For existence use the operator
$$
 E(x)=\sum_{v\in J}\zeta_h^{-c(v)}\sigma_v(x).
$$
Distinct automorphisms of a field are linearly independent as field-valued functions. One proof chooses a nontrivial relation with the fewest terms, evaluates it on $xy$, then subtracts its evaluation at $x$ multiplied by one automorphism evaluated at $y$. Choosing $y$ that separates two automorphisms yields a shorter relation. Thus $E$ has a nonzero value $y$. Relabeling the sum with the cocycle law gives $\sigma_u(y)=\zeta_h^{c(u)}y$ for $u\in J$. Multiply $y$ by $\beta\in K^J$. For $w\notin J$ and any $l\in\mathbb Z/h$, the equality $\sigma_w(y\beta)=\zeta_h^l y\beta$ is a proper rational linear condition on $\beta$. Otherwise setting $\beta=1$ and then varying $\beta$ would show that $w$ fixes $K^J$, a contradiction. A finite union of proper linear subspaces over $\mathbb Q$ does not cover the fixed field. Choose a nonzero $\beta$ outside them and clear rational denominators. This gives the required integral coefficient. For the example $\alpha=1+\zeta_h$, the only compatible automorphisms are identity and conjugation by the absolute values of the conjugates. Conjugation acts as $t\mapsto-t-1$ and has no fixed classes.

A higher-rank count is independent of that realization argument. On three standard orthogonal $R$-modules of positive ranks $r_1,r_2,r_3$, give the dense trilinear tensor pairwise distinct positive integer coefficients. Unit axes force each metric group to be $\mu_h\wr S_{r_i}$. Distinct magnitudes force a stabilizing permutation to be the identity in every mode. Comparing coefficients then forces one common phase per mode, with their product one. The determinant phase image in $(\mathbb Z/h)^3$ has generators $(r_1,0,-r_3)$ and $(0,r_2,-r_3)$. The Smith invariants of the corresponding integer rank-two matrix are $s_1=\gcd(r_1,r_2,r_3)$ and $s_2=\gcd(r_1r_2,r_1r_3,r_2r_3)/s_1$. Hence a full linear orbit splits into exactly
$$
 h\,\gcd(h,s_1)\,\gcd(h,s_2)
$$
determinant-one orbits. This is the maximum for these ranks, since every tensor has the displayed common-phase stabilizer. For these rational coefficients the Galois refinement is the orbit count of multiplication by $u$ on the three invariant cyclic factors, so it follows from the same fixed-point formula with zero translation on each factor. These determinants are over $R$. For conductor at least eight the corresponding rational determinants of all these linear and semilinear metric maps are positive, which leaves this splitting invisible over $\mathbb Z$. [Bare cyclotomic module determinants](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensQuantumLatticeTransfers/Cyclotomic.md) · [Integral tensor signs](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/GrochowRestrictedLatticeTransfers/README.md)

## 9. Regular lattice representations have a sharp coherence threshold

**Theorem.** Suppose a finite group $G$ of order $n$ acts by integral isometries freely and transitively on the unordered unit axes of a standard lattice. Every sign character admits an orientation-preserving orthogonal self-twist. A multiplicative choice of such twists for all sign characters exists exactly when $n\not\equiv2\bmod4$. In the exceptional case order four is attainable, while an involutive orientation-preserving twist is impossible even over $\mathbb R$.

Choose a unit vector $e$ and index the signed frame by $e_g=\rho(g)e$. The left action in these coordinates is the ordinary regular action. Define $D_\chi e_g=\chi(g)e_g$. It implements the twist, and for nontrivial $\chi$ its determinant is $(-1)^{n/2}$, since half the coordinates have sign minus. When $4$ divides $n$ the $D_\chi$ themselves are a multiplicative oriented choice. For odd $n$ the character group is trivial. If $n\equiv2\bmod4$, an involution exists by Cauchy’s theorem, and the permutation sign of its regular action is minus. The resulting sign character $\chi$ is unique, since an elementary abelian two quotient has order at most two. For an involution $s$ the right-regular permutation $R_s$ has negative determinant and commutes with $\rho$. Hence $D_\chi R_s$ has determinant one, and its square is $-I$ because $\chi(s)=-1$. On the other hand any involutive real twist is conjugate to its negative by $\rho(s)$. Its positive and negative eigenspaces have equal dimension, and its determinant is therefore $(-1)^{n/2}=-1$. This rules out a multiplicative oriented choice.

More generally, for any real representation and any finite subgroup $X$ of sign characters, a multiplicative choice of involutive twists forces its joint sign eigenspaces to have equal dimension. The map $G\to X^*$ by evaluation is onto because a proper image has a nonzero annihilator in $X$. Conjugation by $\rho(g)$ translates the simultaneous weights by that evaluation. Thus $|X|$ divides the dimension and the underlying representation of the twist group is a multiple of its regular representation. This strengthens the elementwise order-divisibility interface in the existing Lean source. [Portfolio frame and transporter antecedent](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/GrochowRestrictedLatticeTransfers/README.md)

## 10. The norm-one group classifies twisted group-ring multiplication tensors

Let $h=2^k$ with $k\ge2$, let $R=\mathbb Z[\zeta_h]$, and take a finite central extension $1\to\mu_h\to E\to G\to1$ with the central roots identified. Choose representatives $u_g$ and form the unital twisted order $A=\bigoplus_g R u_g$ with product $u_g u_{g'}=\alpha(g,g')u_{gg'}$, where $\alpha$ is the extension cocycle. The involution sends each group element of $E$ to its inverse and extends linearly over $\mathbb Z$.

**Theorem.** The multiplication tensor on the intrinsic trace metric determines the extension group $E$ with the distinguished element $-1$, even when the scalar action is forgotten. If the $R$-action is retained, it determines the extension with its entire marked copy of $\mu_h$. All metric tensor isotopies have an explicit description in terms of such group isomorphisms and two norm-one factors. At conductor at least eight every marked linear or commonly Galois-semilinear isotopy has positive rational determinant in all three coherently oriented modes.

On the order of integral rank $n=|G|[K:\mathbb Q]$, use the pairing
$$
  b(x,y)=\operatorname{Tr}_{\mathbb Q}(L_{xy^*})/n.
$$
The power-basis representatives $\zeta_h^j u_g$, with $0\le j<h/2$, are orthonormal. Indeed the difference of two distinct group positions gives a fixed-point-free permutation of the $R$ summands. At identical position the regular trace is $|G|$ times the field trace of the phase ratio. That field trace vanishes for distinct powers in this range and equals $[K:\mathbb Q]$ for ratio one. Its unit vectors are therefore exactly the signed basis vectors, with multiplication exactly the group law of $E$. The central element $-1$ is intrinsic. Conversely the order is $\mathbb Z[E]/([{-1}]+[1])$, with one integral basis vector per sign pair, and the metric is its orthonormal sign-pair metric. Hence an isomorphism of groups preserving that element extends to a metric involutive order isomorphism. Marking the scalar operator imposes exactly the corresponding requirement on the central cyclic subgroup. With common Galois action allowed, the induced automorphism on that subgroup is the specified field automorphism.

For an isotopy $(P,Q,S)$ satisfying $S(xy)=P(x)Q(y)$, put $a=P(1)$, $b=Q(1)$. These are norm-one vectors and therefore elements of the target group. Setting one argument to $1$ shows
$$
  (P,Q,S)=(L_a\phi,R_b\phi,L_aR_b\phi),
  \qquad \phi(x)=a^{-1}S(x)b^{-1}.
$$
Substitution proves $\phi$ multiplicative, and the formula gives the converse. Left and right multiplication by elements of $E$ permute the signed basis and are isometries. Thus every isotopy is obtained uniquely from a suitable group isomorphism and two independently chosen elements of the target norm-one group. For the marked comparison, over a fixed quotient isomorphism and fixed root action, the possible lifts of the normalized group isomorphism $\phi$ form a torsor for $\operatorname{Hom}(G,\mu_h)$. This follows by writing two choices on section representatives, taking their central phase ratio, and comparing products. Existence for these fixed induced maps is exactly equality of the cocycle classes after the indicated pullback and coefficient action.

Finally a marked map permutes the $R$-summands, multiplies each by a root of unity, and can apply the same field automorphism to all summands. Summand permutations have positive determinant because each block dimension is even. Root multiplications have positive field norm, and the normal-basis sign argument in result 6 gives positive determinant for the common automorphism when $k\ge3$. The two multiplication factors have the same positive block structure. This proves the determinant assertion for all three tensor modes. A constructive hidden unit-frame theorem would recover the extension directly from a hidden basis, but the structural classification does not require such a theorem. [Untwisted group-ring recovery](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/GrochowRestrictedLatticeTransfers/README.md) · [Unital isotopy normalization](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/GrochowDedekindTransfers/DeterminantTransporters.md)

## 11. Sparse tensor degenerations realize complete truncated lattice theta series

**Theorem.** Given a full-column-rank integral matrix $A$, an integral target $c$, and a nonnegative integer $T$, there are sparse concise $0/1$ tensors with marked contacts such that the complete list of numbers of distinct realized profiles at each energy up to $T$ is exactly the truncated squared-distance histogram of $A\mathbb Z^d-c$. The description size is polynomial in the binary input length. The claim holds over every field in the written marked presentation and counts distinct profiles.

Use the portfolio contact-lattice theorem on the integer matrix whose output rows are $y$ and
$$
   Hy+(Az-yc)_i,\qquad Hy-(Az-yc)_i
$$
for all target coordinates, with $H=\lfloor\sqrt T\rfloor+1$. In the mark $y$ impose contact order one. Give the paired marks energy
$$
  \tfrac12\sum_i\bigl((b_i^+-H)^2+(b_i^--H)^2\bigr).
$$
The realization and necessity directions in the portfolio identify exactly the positive integral profiles in the column lattice. Therefore the energy is $\|Az-c\|^2$. When it is at most $T$, every contact is positive by the choice of $H$. The profile itself recovers $Az-c$ from the positive-minus-baseline coordinate, so the map from lattice points to profiles is injective. The signed paired columns only enlarge the matrix polynomially in its written bit length. For every profile the original construction supplies an actual diagonal Laurent presentation, with exponents written in binary. Taking cutoff $\|c\|^2$ includes a nearest point. For $c=0$, take the cutoff to be the shortest displayed basis norm squared and delete the zero-energy profile to obtain a shortest nonzero vector. For a coefficient basis of a power-of-two cyclotomic module, the same construction preserves the normalized coefficient norm.

**Corollary.** Counting distinct profiles at a specified energy is #P-complete in this marked family, over every field. The reduction is parsimonious. Use a Boolean three-literal CNF. For each clause impose the linear equation that the number of true literals minus one equals $s_0+2s_1$, with two private binary slack variables. A satisfying clause has a unique binary slack pair and a falsified clause has none. Write the resulting equations as $Bz=b$, with $q$ original-plus-slack coordinates. The distance expression
$$
 \sum_{i=1}^q(2z_i-1)^2+\|Bz-b\|^2
$$
equals $q$ exactly for binary solutions of all the equations. This is a squared lattice-coset distance with full-column-rank coefficient matrix, by including the block $2I_q$. Use cutoff $q$ in the theorem. Every satisfying assignment gives a single profile and every counted profile gives one satisfying assignment. For membership with the lattice presentation supplied, encode the unique integer vector $z$ inducing a profile, bounded in bit length by any nonsingular maximal column minor and the cutoff. The written multiplication tables with their marks also suffice. Guess the contact vector itself in one canonical encoding, with coordinates bounded by $H+\lfloor\sqrt{2T}\rfloor$. For each nonzero source flag product $p_{ij}p_{jk}=p_{ik}$, write an integer equation for the edge weights $w_{ij}+w_{jk}-w_{ik}$. Its right-hand side is zero for retained flags and the guessed order for a marked flag. The necessity and diagonal realization parts of the portfolio theorem identify the feasible profiles exactly with integer-solvable systems of these equations. Integer normal form tests solvability in polynomial bit time, with one accepted guess per distinct profile. This extends the earlier bounded-contact decision result by counting distinct intrinsic contact profiles and by retaining their full lattice energy distribution. [Portfolio contact lattice theorem](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/QuantitativeTensorDegenerationII/ContactLattices.md)
