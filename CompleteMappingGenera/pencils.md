# Exact isomorphism genera of Fano varieties and independent motivic classes invisible at every completion

For a smooth projective variety over a number field, its genus here consists of all global isomorphism classes isomorphic to it at every completion. Isomorphisms need preserve no chosen polarization.

**Theorem.** Let $p_1,\ldots,p_k$ be distinct primes congruent to $7$ modulo $8$, put $K_i=\mathbb Q(\sqrt{p_i})$, and let $F_m$ denote the Fermat octic in $\mathbb P^{m-1}$. For $m=3$ or $m\ge5$ put

$$
V_{m,k}=\prod_{i=1}^k\operatorname{Res}_{K_i/\mathbb Q}(F_m\otimes K_i).
$$

Its full genus has cardinality $(1+\lfloor m/2\rfloor)^k$. Representatives are obtained independently in each factor by changing exactly $j_i$ coefficients from $1$ to $16$, where $0\le j_i\le\lfloor m/2\rfloor$.

* For $m\ge9$ these are smooth Fano varieties of dimension $2k(m-2)$ and rational Picard number $k$. In particular every integer $r\ge5$ occurs as the exact genus size of a Picard-number-one Fano variety over $\mathbb Q$ of dimension $4r-6$, by taking $m=2r-1$ and $k=1$. Dimension $14k$ suffices for genus size $5^k$.
* For $m=3$ the $2^k$ canonically polarized varieties of dimension $2k$ are pairwise stably birationally distinct.
* Write $S_i,T_i$ for the two surfaces given by the $i$th restriction of scalars for $m=3$. Then $[S_i]-[T_i]$, as the primes vary, form a countably infinite algebraically independent family over $\mathbb Z$ inside the kernel of
  $K_0(\mathrm{Var}_{\mathbb Q})\to\prod_v K_0(\mathrm{Var}_{\mathbb Q_v})$.
  They remain algebraically independent modulo the affine line class. In fact all the individual $[S_i],[T_i]$ are algebraically independent modulo that class.

The last assertion uses smooth geometrically integral surfaces throughout. The construction combines the eighth-power obstruction behind projective simultaneous conjugacy with permutation descent and the stable birational measure. We supply the arithmetic argument and the count of all forms.

## 1. The eighth-power obstruction

For $K=K_i$ the kernel from $K^*/K^{*8}$ to the product over all completions is exactly $\{1,16\}$. Indeed the roots of $X^8-16$ are $\zeta_8^j\sqrt2$. None lies in $K$, whose intersection with $\mathbb Q(\zeta_8)$ is trivial. At every odd rational prime at least one of $2,-2,-1$ is a square by the quadratic character on residue units and Hensel's lemma. Respective roots are $\sqrt2,\sqrt{-2},1+\sqrt{-1}$. Above $2$ the field contains $\sqrt{-1}$ because $-p_i$ is a square in $\mathbb Q_2$. The real case is immediate.

For the upper bound, a locally trivial class becomes trivial over $E=K(\zeta_8)$ by Chebotarev applied to the splitting extension over $E$. If $b^8$ represents it with $b\in E$, the cocycle $g\mapsto g(b)/b$ on $\operatorname{Gal}(E/K)$ takes values in $\mu_8$, written additively as $\mathbb Z/8$. On each cyclic subgroup it is a coboundary, by Chebotarev in $E/K$ and local solvability at an unramified prime with the given Frobenius. For generators acting by $-1,5$, respectively, the two values thus lie in $2\mathbb Z/8,4\mathbb Z/8$. Subtracting a coboundary kills the first, leaving at most two choices for the second. Equal cohomology classes give equal eighth-power classes since the adjusted ratio of roots is invariant. This proves the assertion.

For comparison this same class is visible in a pair of matrices. On an eight-dimensional space let $U_a$ cycle the standard basis with wrap coefficient $a$, and put $B_a=(U_a,DU_a)$ with $D=\operatorname{diag}(1,\ldots,8)$. The two matrices generate the full matrix algebra since they recover $D$ and the cyclic edges. Projective simultaneous conjugacy of $B_a,B_b$ is equivalent to $a/b$ being an eighth power. Taking eighth powers proves necessity and diagonal rescaling around the cycle proves sufficiency. In a trace of a word of length $n$ all terms vanish unless $8\mid n$, when the dependence is the common factor $a^{n/8}$. Thus the two parameters $1,16$ already give a binary example over each $K_i$.

## 2. Recovering the coordinates

Over an algebraically closed field of characteristic zero every automorphism of $F_m$ is linear. For $m\ge5$ this follows from the Grothendieck–Lefschetz Picard theorem and completeness of the hyperplane series. For $m=3$ we give the argument. Pull a general line section back by an automorphism, obtaining eight distinct points $D$ with $h^0(D)=3$. Adjunction and Riemann–Roch imply that they impose only six conditions on plane quintics, since the canonical series consists of those quintics. They must be collinear. Indeed, if seven lie on a line and the eighth lies off it, the seven impose six conditions on the line and the eighth adds one. Otherwise, for each point $P$ partition the other seven according to their lines through $P$. Each part has size at most five, so two disjoint pairs can be chosen with endpoints in different parts (pair two members of a largest part with outsiders if that part has size at least two). Their two lines and three further lines through the remaining points can all avoid $P$. Their product separates $P$, giving eight conditions. This proves preservation of the hyperplane class also in the plane.

The Hessian determinant is a nonzero multiple of $\prod x_i^6$. Its support forces the linear automorphisms to be monomial. Comparing coefficients gives the semidirect product

$$
G=(\mu_8^m/\mu_8)\rtimes S_m.
$$

Here the denominator acts diagonally. For a locally trivial form over $K_i$, projection of a descent cocycle to the constant group $S_m$ is trivial by Chebotarev. The remaining diagonal cocycles, modulo diagonal coboundaries, are tuples of eighth-power classes modulo common multiplication, by taking ratios to the last coordinate and applying Kummer theory. They are realized by diagonal equations, as one sees by extracting eighth roots of coefficients. Further equivalence is precisely permutation of the coordinates. These descriptions apply over the completions too, and permutation cannot send a nonzero diagonal class to zero. Section 1 therefore leaves binary strings modulo permutation and simultaneous interchange of the two symbols. This gives exactly $1+\lfloor m/2\rfloor$ classes over $K_i$.

## 3. Recovering the factors over the ground field

Geometrically, automorphisms of $F_m^s$ act by factor permutations and separate automorphisms. For $m\ge5$ the Picard group is freely generated by the separate hyperplane classes, by the product formula for Picard groups since $H^1(\mathcal O)=0$. They span the nef cone, as seen by testing on curves in the factors. Their complete systems recover the projections. For the curve case any nonconstant morphism from the product to the curve restricts nontrivially to some coordinate slice, since slices connect points. Its degree on parallel slices is constant by constancy of degree in a connected family. Riemann–Hurwitz makes each restriction an automorphism. They coincide because the automorphism group is finite and the parameter space connected (evaluate at each point). Thus each output depends on only one input and invertibility gives a permutation.

An arbitrary companion is geometrically isomorphic to this product, by base change from a completion and the existence of a geometric point on a nonempty isomorphism scheme locally of finite type. It therefore gives a Galois set of $2k$ factors. Local isomorphisms give local identifications of these sets. By Chebotarev in a common finite splitting extension its permutation character is

$$
k\mathbf1+\sum_i\chi_i,
$$

where $\chi_i$ is the quadratic character of $K_i$. Every element in the common kernel fixes all factors by the character value. Thus the action factors through an elementary abelian group of rank $k$, since the prime square classes are independent. Each orbit contributes all characters of a quotient, once each. An orbit of size at least four would supply two distinct nontrivial characters and their product, impossible by independence. Hence there is one doubleton for each $i$ and no other orbit.

For clarity, on each orbit choose one factor. Its stabilizer acts by descent on it, giving a $K_i$-form. Transport the factor along coset representatives to recover the entire orbit product as the restriction of scalars of that form. This is ordinary Galois descent, since the action on each transported factor is determined by the stabilizer and the chosen transports. Changing the chosen factor conjugates the $K_i$-form. At every place of $K_i$ the local stabilizer sees a split Fermat form, since every factor of the original product has the same rational equation and the original descent acts only by permutations. This conclusion holds even when a local isomorphism permutes different global orbits. Conversely local triviality at all places of each $K_i$ suffices by base change of restriction of scalars. All representatives in Section 2 have rational coefficients, so conjugation makes no additional identifications. This proves the count. Adjunction gives the Fano and canonical assertions. The invariant geometric Picard lattice in the Fano case has rank $k$, attained by the separate descended anticanonical classes.

## 4. Stable birational separation and the motivic kernel

Arbitrary finite products of $S_i,T_i$, with repetitions, recover their multiplicities from the factor argument. Each Galois orbit recovers its quadratic field and its curve up to conjugacy, even when several orbits have the same field. These products remain distinct under stable birational equivalence. Indeed a dominant rational map from $X\times\mathbb P^a$ to such a product $Y$ factors rationally through $X$. Over an algebraic closure the target is a product of positive genus curves, so restriction to general lines in the projective fibers is constant by properness and Riemann–Hurwitz. The factorization descends by uniqueness. Applying this to a stable birational map and its inverse gives inverse birational maps of the bases. Smooth projective varieties with ample canonical bundle are recovered as Proj of their birationally invariant canonical rings. Thus the bases are isomorphic. The empty product is also distinguished by the same factorization argument.

By Bittner's presentation over characteristic zero, sending a connected smooth projective generator to its stable birational basis element in the free abelian group on such classes is additive on the Grothendieck group. Indeed a blowup is birational to the original and the exceptional projective bundle is stably birational to the center, component by component. This map kills the ideal generated by $\mathbb L$ since $[X]\mathbb L=[X\times\mathbb P^1]-[X]$ on generators. Consequently distinct monomials in the surface classes have linearly independent images. The differences are algebraically independent by the polynomial substitution $X_i-Y_i$ in independent variables, and vanish at every completion by Section 3.

**References.** F. Bittner, [The universal Euler characteristic for varieties of characteristic zero](https://arxiv.org/abs/math/0111062), Theorem 3.1. M. Larsen and V. Lunts, [Motivic measures and stable birational geometry](https://arxiv.org/abs/math/0110255). We used the additive form of the stable birational argument so no algebraic closure assumption on the base field is needed.
