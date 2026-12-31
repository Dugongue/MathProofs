# One velocity derivative realizes every closed system of tests on moving subspaces

Let $Z=\mathbb R^n$, and let $X_j$ be a closed subscheme of the Grassmannian $\operatorname{Gr}(j,Z)$ for $0\le j\le n$. The input is a subspace $H$ which can vary, even over rings with nilpotents. Assume that $X_0$ is the whole point and that passing descends along flags. Precisely, on the flag scheme of $i$-planes in $j$-planes, with projections $\pi_i,\pi_j$, require

$$
\pi_j^{-1}X_j\subseteq \pi_i^{-1}X_i\quad (i\le j)
\tag{1}
$$

as closed subschemes.

**Theorem.** These conditions suffice to realize every $X_j$ simultaneously by vanishing of a **single homogeneous derivative** of one velocity reading. Work with regular unforced incompressible Navier–Stokes on $\mathbb R^3$ at viscosity one. Fix the place $z$ and time $\tau>0$ in advance. Put $V=\mathbb R^2\oplus Z^n$. There exist a linear injection $L$ of $V$ into the smooth compactly supported solenoidal fields and an integer $D\ge1$ such that for

$$
P(v)=\left.\frac{1}{D!}\frac{d^D}{ds^D}(S_\tau(sLv))_1(z)\right|_{s=0},
$$

the equation defining $X_j$ is exactly

$$
P|_{\mathbb R^2\oplus H^n}=0 .
\tag{2}
$$

Here vanishing means that every coefficient of the restricted form vanishes. The restriction to $\mathbb R^2\oplus 0$ is zero and all lower derivatives can be made zero. The dimension of the space of initial directions is $n^2+2$, independent of the degrees and the number of equations. Only $D$ and the fields need adapt to the equations.

Conversely, (2) with the zero-plane normalization always gives a closed system satisfying (1), by functoriality of restriction. Thus the result classifies the systems, including their scheme structures. It uses no blowup hypothesis. The question is inspired by the flag criterion for matrix equivalence on moving subspaces. Here one can also prescribe the tests on lines and planes.

## Proof

Choose a finite list of homogeneous equations $g_\ell$ in Plücker coordinates cutting out each $X_i$ for $i>0$ inside its Grassmannian. Use positive degrees, allowing all coordinate linear forms to define the empty scheme. Such lists exist by the projective embedding and finite generation of homogeneous ideals. Pool the lists, recording $i=i_\ell$ and $d_\ell=\deg g_\ell$. For $v=(a,b,v_1,\ldots,v_n)$ set

$$
F_\ell(v)=g_\ell(v_1\wedge\cdots\wedge v_{i_\ell}).
$$

Take distinct nonnegative integers $q_\ell$ and $D\ge1$ at least every $q_\ell+i_\ell d_\ell$. Form the single polynomial

$$
P(v)=\sum_\ell a^{q_\ell} b^{D-q_\ell-i_\ell d_\ell} F_\ell(v).
$$

The exponents of $a$ separate all the equations, including after any change of coefficient ring. The polynomial is homogeneous of degree $D$. By [Theorem 2B](Fluid.md) with a single observation and amplitude space $V$, it is precisely the desired Taylor term and we may prescribe zero in every lower degree.

It remains to check the scheme structure. Test on a commutative real algebra $R$ with a rank-$j$ locally direct summand $H\subset Z_R$. Work locally where $H$ is free. If (2) holds, substitute a basis of $H$ in the first $j$ slots of the equations with $i_\ell=j$. These are exactly the defining equations on the Plücker point of $H$, so $H$ belongs to $X_j$. The case $j=0$ follows from the normalization.

Conversely suppose $H$ belongs to $X_j$. For $i_\ell>j$ the wedge is zero. For $i=i_\ell\le j$ take a generic $j$ by $i$ matrix of independent variables as coordinates of the first $i$ vectors in the basis of $H$. After inverting its top $i$ by $i$ minor the columns span a direct summand, so (1) gives $F_\ell=0$ there. Localization at this minor is injective over **every** $R$. Indeed the determinant has unit leading coefficient in a monomial order, and multiplication by it cannot kill a nonzero polynomial. Thus every coefficient already vanishes before localization. This proves (2) over $R$ and completes the proof.

## Consequences

* On any one prescribed Grassmannian every closed subscheme occurs. Take all smaller dimensions full and all larger ones empty. In particular every real projective scheme with a chosen projective embedding can be obtained on lines.
* Every affine real scheme of finite type occurs on a standard affine chart of the line test. Homogenize its defining equations in one extra coordinate and restrict back to the chart where that coordinate is one. For example the measurement can distinguish the equations $u^m=0$ for all $m$ even though they have the same underlying zero set. These are equations on directions of variation of the initial state.
* The same construction works for algebraic families over affine parameter space if one allows an extra block of amplitudes and a parameter-dependent subspace of initial directions. Explicitly, for equations $g_\ell(c,p)$ with affine variables $c$ and Plücker variables $p$, homogenize in $c$ separately using coordinates $(c_0,c')$. Add one extra block of scalar amplitudes $w$ and substitute $w=\lambda(1,c)$ on the tested subspace, with $\lambda$ free. Use $g_\ell^{\rm hom}(w,v_1\wedge\cdots\wedge v_i)$ in the sum, subtracting its extra degree from the exponent of $b$ and increasing $D$ as necessary. The factors $\lambda^{\deg_c g_\ell}$ preserve coefficient vanishing. The same argument over all real algebras gives the family with one fixed launch map and one fixed observation.
