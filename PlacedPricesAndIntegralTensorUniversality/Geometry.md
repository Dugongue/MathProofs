# Reading the arithmetic of intersection tensors from placed prices

Fix a smooth connected complex projective variety $X$ of positive dimension $d$. Place an independent list of arbitrary line bundles in each of $d$ slots. The input prescribes individual values
$$
\deg\big(c_1(L_{1,i_1})\cdots c_1(L_{d,i_d})\big)=a_{i_1,\ldots,i_d}.
$$
Each observation is one top intersection number. No sums of observations, duals, named bundle inputs or ampleness conditions on the unknowns are needed. The variety is fixed, so the statements do not assume an algorithm computing Picard numbers from arbitrary equations.

## Theorem B. The divisor threshold

Write $\rho$ for the Picard number. Then the test is decidable exactly in the following cases.

| Dimension | Decidable cases |
|---|---|
| 1 | All |
| 2 | $\rho\le2$ |
| At least 3 | $\rho=1$ |

Every other case is computably enumerable complete. On Cartesian powers the first hard exponent is 1 when already hard, 3 for the projective line, and 2 in all remaining cases.

**Proof.** Pass to the free Néron–Severi lattice $L$. Every vector lifts, and intersections factor through it. For $d\ge2$ the mode rank in each slot is $\rho$. Indeed freeze $d-2$ entries at an ample class $H$. The resulting form
$$
Q(x,y)=\deg(xyH^{d-2})
$$
is nondegenerate over the rationals by the Hodge index theorem for divisors. Equivalently the Hodge–Riemann relations make it negative definite on the real primitive divisor subspace and positive on the ample line. The tensor is symmetric. If $\rho\ge2$ every pair of sites interacts by the same contraction, so all sites belong to one block. Now apply [Theorem A](Classification.md). A curve has only the surjective degree map.

The pullbacks from different factors are independent by restriction to fibers, so $\rho(X^n)\ge n\rho(X)$. This settles $d\ge2$ and third powers of curves. On the square of a curve of genus $g$ the two fibers and the diagonal have intersection matrix
$$
\begin{pmatrix}0&1&1\\1&0&1\\1&1&2-2g\end{pmatrix}
$$
of determinant $2g$, using the tangent bundle as the diagonal normal bundle. This proves hardness for $g>0$. The square of $\mathbb P^1$ has Picard number two. This proves the threshold.

For example, the top divisor observations on $(\mathbb P^2)^2$ are complete even though the lattice has rank just two. Here there is a direct arithmetic argument independent of the rational Diophantine input to the general binary theorem.

### The balanced quartic

First suppose $d\ge2$ and $\rho(X^2)=2$. Then $\rho(X)=1$ and the pullbacks $e_1,e_2$ of a primitive generator form an integral basis, since restriction to the two fibers gives a retraction and the lattice is free of rank two. Pin $d-2$ slots at each of these two classes by the [frame construction](Foundation.md). The remaining four slots give a nonzero integer $a$ times the sum of monomials using the first coordinate on exactly two of the slots and the second on the other two, where $a$ is the square of the top self-intersection of the primitive generator.

For a register $(x,s)$, testing against $e_1,e_1,e_2$ reads $as$, so pin $s=1$. Testing against $e_1,e_2,e_2$ reads $ax$. Three registers and $e_1$ give $a(x+y+z)$. Thus negation, copying by double negation and addition are available across the slots. The four registers with values $u,1-u,v,0$ give $a(u-u^2+v)$. A zero test yields $v=u^2-u$. Squares and addition implement multiplication by $(x+y)^2-x^2-y^2=2xy$. The factor two cancels in the integer lattice. This gives arithmetic using only the original single-coordinate tests. If $\rho(X^2)>2$ use the mode-rank proof directly.

## The price formula

Here is an independent way to extract the rank in the table from the additive defect of one polynomial, without assuming diagonalizability of the intersection tensor.

Put $F(x)=\deg(x^d)$ on $L$ for $d\ge2$ and define $D_F(x,y)=F(x+y)-F(x)-F(y)$. Reduce on $L/pL$ for a prime $p$ not dividing $d!\det Q$. Use the phase $\chi(t)=\exp(2\pi i t/p)$. Form the matrix
$$
M(x,y)=\prod_{j=0}^{d-2}
\chi\big(D_F(x,y+jH)\big)^{(-1)^{d-2-j}\binom{d-2}{j}} .
$$
Thus a row uses $d-1$ translated probes with fixed integer weights. Their combined exponent is the $(d-2)$nd forward difference in $y$ along $H$. The degree $d-1$ part in $y$ of the defect is $d\deg(xy^{d-1})$. Its difference contributes $d!Q(x,y)$ plus a term independent of $y$. All lower terms contribute only row constants or vanish. Consequently $M$ differs by row phases from a nondegenerate finite Fourier matrix. Character orthogonality gives
$$
MM^*=p^\rho I.
$$

Place a copy of each row vector $v_x=M(x,\cdot)$ at each of $m\ge2$ distinct sites, and sum over the **same** $x$ to make $\sum_x v_x^{\otimes m}$. Independent rows give local maps both ways to the $p^\rho$-level diagonal, by a basis change. Thus for normalized mean width $w$ the exact cost is $w\rho\log_2 p$, by the shared-index formula in OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (24 November 2026, Theorem 1.1). In particular the cost divided by $w\log_2 p$ gives $\rho$. This is a constructed tensor of phase observations. The original divisor tensor has singleton cut price $\log_2\rho$, a different measurement. Both recover the same integer that controls the table.

One may sample residues on ample representatives by adding sufficiently large multiples of $pH$. This preserves the modular values. It does not change the unrestricted domain in the decision theorem.

### A second difference detects the first cohomology

For $nd\ge2$ use the same construction on $X^n$ and write $b_n$ for its normalized price, choosing a good prime separately at each $n$. Then
$$
b_n=n\rho(X)+\binom n2\, e,\qquad
e=\dim_{\mathbb Q}\operatorname{End}_{\mathrm{HS}} H^1(X,\mathbb Q).
$$
Here the endomorphisms preserve rational Hodge structures. By Künneth in degree two there are $n$ copies of $H^2(X)$ and one mixed $H^1(X)\otimes H^1(X)$ per pair. By the Lefschetz $(1,1)$ theorem the rational divisor classes are exactly the rational classes of type $(1,1)$. A polarization identifies the mixed classes of this type with Hodge endomorphisms of $H^1$, via duality and a Tate twist. Taking dimensions proves the formula. Hence $b_{n+2}-2b_{n+1}+b_n=e$, positive exactly when $H^1(X,\mathbb Q)\ne0$, by the identity endomorphism.

## The topological version

Let $M$ be a fixed connected closed oriented manifold of real dimension $2d$, $d\ge2$. Use independent integral degree-two classes, or equivalently topological complex line bundles, with the same observations on the fundamental class. The symmetric form factors through the free lattice modulo its radical. If it is nonzero, its rank in one slot determines the same dimension table as above, with that rank in place of $\rho$. Indeed every slot has the same rank. For rank greater than one, the interaction graph is nonempty and invariant under every permutation, hence complete. This proof requires no positivity hypothesis.

On $M^2$ the test is hard exactly when the original top product on $M$ is nonzero. For sufficiency the two pullback spaces survive independently modulo the radical, by testing with $d-1$ complementary classes on one side and a nonzero top product on the other. Thus the doubled tensor has mode rank at least two and order at least four. Conversely, in a nonvanishing Künneth term on the square, the number of mixed $H^1\otimes H^1$ factors must be even for degree reasons. Expand them as simple tensors and group their degree-one classes in pairs on each side. A surviving term then gives a nonzero product of $d$ degree-two classes on each factor over the rationals. Clearing denominators yields integral classes. This proves necessity.

The moves may equally be maps to $\mathbb CP^\infty$ up to homotopy by classification of line bundles. This supplies a topological interpretation of the arithmetic test. The payoff is a list of cup-product numbers, not the general map extension problem.
