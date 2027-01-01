# Rigidity under catalytic degeneration

Work over an algebraic closure in any characteristic. Write $P\rightsquigarrow Q$ if $Q$ belongs to the Zariski closure of the images of $P$ under products of local linear maps to the target spaces. In equal formats this is local GL orbit closure by density. The catalyst is a fixed nonzero tensor with the same labelled spaces on both sides.

**Theorem 1.** For the [hypergraph tensors](README.md) $X=X(D)$ and $Y=X(E)$ assume $\prod_i d_i(X)=\prod_i d_i(Y)$. If

$$
X\boxtimes C\rightsquigarrow Y\boxtimes C
$$

for any nonzero $C$, then $D=E$. The converse holds by exact isomorphism over the original field. In particular the assertion allows distinct edge sizes and arbitrary mixtures of arities.

**Theorem 2.** More generally let $X,Y$ be nonzero tensors on the same spaces $V_i$. Suppose for each tensor and each site the projection of its local GL stabilizer spans $\operatorname{End}(V_i)$ as a vector space. If the displayed degeneration holds then for some nonzero $D_0$ of the same format as $C$,

$$
X\boxtimes D_0\simeq Y\boxtimes D_0
$$

by local GL over the algebraic closure. Thus existence of a catalyst for degeneration is symmetric on this class. The replacement catalyst can differ from the given one.

**Reduction of Theorem 1.** Local ranks cannot increase in a degeneration, by minors. Cancelling each positive catalyst rank and using the product hypothesis gives equality at each site. The network tensors are concise, so their formats agree.

For each edge incident with a site, arbitrary invertible diagonal matrices on its local edge factor can be offset by inverse diagonal matrices at another incident site. Simultaneous permutations of the labels of that edge also stabilize the tensor. Over the infinite algebraic closure the diagonals span the diagonal algebra, and with permutations they generate all matrix units. The span of a group is already an algebra. Independent edges therefore give the full endomorphism algebra at each site. Apply Theorem 2 and [exact recovery](Recovery.md) with $D_0$. This also excludes any polynomial degeneration over the original field when the parameters differ.

## Proof of Theorem 2

We give the details because a general catalyst may be unstable. Passing directly to a nonzero closed orbit of the catalyst under local special linear maps would then fail.

We use standard affine geometric invariant theory over an algebraically closed field. A reductive group acting linearly has a unique closed orbit in each orbit closure. Disjoint closed invariant sets are separated by invariants. For the cocharacter criterion and optimal cocharacters towards a closed invariant subset we use [Bate, Martin, Röhrle and Tange, Definition 4.2 and Theorem 4.5](https://rtange.github.io/research/git.pdf).

Recall why separation works in arbitrary characteristic. Choose a polynomial zero on one closed set and one on the other. Its translates span a finite-dimensional module of functions constant on each set and zero on the first. Evaluation on the second gives a nonzero fixed vector of the dual. By [Haboush's theorem](https://doi.org/10.2307/1970974) a positive-degree homogeneous invariant on the dual is nonzero there. Pull it back by evaluation. This proves separation. A minimal-dimensional orbit in an orbit closure is closed by dimension drop on boundaries, and separation gives uniqueness.

### 1. A unique weighted filtration

Write $C\in\bigotimes_i U_i$, $n_i=\dim U_i$. A descending weighted filtration assigns rational weights to the vectors of an adapted basis, the subspace at level $s$ being the span of weights at least $s$. Equal filtrations mean equality of these subspaces for every $s$. Tensor weights add. Write $\mu_a(C)$ for the least total weight among nonzero coefficients in adapted bases. Equivalently it is the largest filtration level containing $C$, so it is independent of the splittings.

Minimize

$$
\|a\|^2=\sum_i \frac{1}{n_i}\sum_{j=1}^{n_i} a_{ij}^2
\quad\text{subject to}\quad \mu_a(C)\ge1.
$$

Constant weights give feasibility. In fixed bases the constraints are rational linear inequalities, one per support word. There are only finitely many support patterns. In each pattern the point of least norm is rational, since it is the orthogonal projection of zero to the affine hull of its minimal face for a rational positive definite form. Hence the minimum exists. Two flags in a space admit a common adapted basis, obtained by successively choosing complements in the intersections of their steps modulo the sums of smaller intersections. In such bases averaging two feasible weights preserves every inequality, and strict convexity forces any two optima to coincide. The optimum is nonnegative by truncation of negative entries and has minimum occupied weight one by rescaling.

The optimum for $X\boxtimes C$ is exactly the repeated filtration $V_i\otimes F_i$ of this optimum for $C$. Indeed uniqueness forces each step to be invariant under the stabilizer of $X$ acting on the first factors. Invariance under its span implies the asserted form by matrix units. On repeated filtrations both the minimum occupied weight and the normalized squared norm are unchanged, using denominator $(\dim V_i)n_i$ at site $i$. The same reasoning applies to $Y$.

### 2. Passing the degeneration to the graded spaces

Let $U_{is}$ denote the graded piece of $U_i$ at weight $s$ and let $B=\operatorname{gr}_1 C\ne0$ be its weight-one tensor in the product of the graded spaces. We claim

$$
X\boxtimes B\rightsquigarrow Y\boxtimes B
\quad\text{under}\quad
L'=\prod_{i,s}\mathrm{GL}(V_i\otimes U_{is}),
$$

where only nonzero blocks occur and the action is block diagonal at each site.

Take the orbit closure of the pair consisting of $X\boxtimes C$ and its optimal flags under the full local GL group. The flag varieties of the prescribed types are projective. Projection therefore contains the target tensor with some limiting flags. The incidence condition of lying in filtration level at least one is closed, since in local adapted frames it is vanishing of lower-weight coordinates. The limiting flags have the prescribed weights and norm and are feasible. By Step 1 they are the unique optimal flags of the target.

On this incidence space passage to the weight-one quotient is regular. More explicitly, in a flag chart about the target flags choose adapted frames by the standard block elimination on a nonvanishing minor chart, agreeing with the chosen splitting at the target. Retain just coordinates of total weight one. For orbit pairs in the chart the induced isomorphisms on the successive quotients are block invertible, so the result lies in the $L'$-orbit of $X\boxtimes B$. Continuity gives the claim at the limiting pair.

### 3. Choosing a reductive group on the graded pieces

Put $L=\prod_{i,s}\mathrm{GL}(U_{is})$. Choose the primitive integral character $\chi$ that is a product of determinants with exponents proportional by a positive constant to $s/n_i$. Clear denominators and divide by the common divisor. At least one exponent is positive. Let $H=\ker\chi$. Define $H'$ in $L'$ in the same way with weights $s/((\dim V_i)n_i)$. These kernels are connected reductive groups. The determinant maps have products of special linear groups as kernels, and the primitive relation on the determinant torus cuts out a subtorus. Repeating maps by identities carries $H$ into $H'$, and a repeated cocharacter lies in $H'$ precisely when the original lies in $H$.

Zero is outside the closure of $H B$. Otherwise Hilbert–Mumford supplies a cocharacter $b$ of $H$ with $\delta=\mu_b(B)>0$. Split the original filtration and diagonalize $b$ within its graded blocks. The character relation gives $\langle a,b\rangle=0$ for the inner product of Step 1. For sufficiently small positive rational $\epsilon$ the weights

$$
\frac{a+\epsilon b}{1+\epsilon\delta}
$$

are feasible for $C$. The weight-one terms meet the new bound and the finitely many higher-weight terms retain their strict slack. The new squared norm is $(\|a\|^2+\epsilon^2\|b\|^2)/(1+\epsilon\delta)^2$, strictly smaller. This contradiction proves the assertion. Choose $D_0$ on the unique closed orbit in $\overline{H B}$. It is nonzero and lies in the same graded spaces, which we may identify with the original spaces by splittings.

### 4. Closedness after tensoring

We show that $Z=X\boxtimes D_0$ has closed $H'$-orbit. Otherwise the boundary $S=\overline{H'Z}\setminus H'Z$ is closed, invariant and nonempty. The relative Hilbert–Mumford theorem gives a cocharacter taking $Z$ into $S$ in the limit. Choose an optimal such cocharacter $\lambda$ using the sum of squares of its weights in the ambient blocks. This norm is invariant under $L'$.

Every symmetry of $X$ acting on the first factors lies in $L'$, normalizes $H'$, fixes $Z$ and preserves $S$. Hence it conjugates $\lambda$ to another optimal cocharacter by the relative optimality theorem cited above. All optimal cocharacters are conjugate by the unipotent radical of their common parabolic in $H'$. Its elements preserve the descending weight flags in each ambient block, as follows from existence of the conjugation limit defining the parabolic. Thus every symmetry of $X$ preserves each of these flags.

The span hypothesis now makes every step in block $(i,s)$ of the form $V_i\otimes F_{is}$. Split these flags by repeating splittings on $U_{is}$. The resulting cocharacter is $\mathrm{id}\otimes b$ for a cocharacter $b$ of $H$, by the character relation. To check that the limit still lies in $S$, two splittings of the same weighted flags differ by a blockwise filtration-preserving map $u$ inducing the identity on successive quotients. Choose it to conjugate $\lambda$ to the repeated splitting. It has determinant one in each block, and $\lambda(t)u^{-1}\lambda(t)^{-1}$ tends to the identity as $t\to0$ because its off-diagonal terms strictly raise weight. Thus the new limit is $u$ times the old limit and belongs to $S$.

But existence of the repeated limit implies existence of $\lim_{t\to0} b(t)D_0$ by injectivity of tensoring with $X$. This limit belongs to $H D_0$ by closedness. The repeated limit therefore lies in $H'Z$, a contradiction. The same argument applies to $Y$.

### 5. Removing the scalar

Set $P=X\boxtimes B$, $Q=Y\boxtimes B$. Their $H'$-orbit closures contain the closed orbits of $X\boxtimes D_0$ and $Y\boxtimes D_0$, respectively. In particular neither closure contains zero.

On tensors $L'$ acts by scalars times $H'$. Indeed scaling all blocks at a site with some positive weight gives a nonzero power character on that scalar torus, surjective over the algebraic closure. By separation from zero and taking a homogeneous component, choose a positive-degree homogeneous $H'$-invariant $f$ nonzero at $Q$. Then $f(P)\ne0$ by Step 2. On the open set $f(z)\ne0$ the condition

$$
\exists c\ne0,\qquad c^{\deg f}=f(z)/f(P),
\qquad c^{-1}z\in\overline{H'P}
$$

is closed. The root equation defines a finite cover there and the last membership is closed on that cover. The condition holds on $L'P$, so holds at $Q$. Hence the unique closed orbits of the two kernel closures agree up to scalar. This yields the asserted local GL isomorphism, since a scalar is available on one whole site. $\square$
