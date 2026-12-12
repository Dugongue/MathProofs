# Prescribing the exact denominators of one vector

Let $B\colon U\times V\to W$ be any fixed nonzero bilinear map between finite free integral lattices. In Manin's language a row is $\sum a_{ij} B(u_i,v_j)=c$ with integer coefficients and integral target. Mark one right variable $y$. Require every other input to be integral and allow $y$ to be rational. Write $\bar V$ for the quotient by the right radical and define

$$D(y)=\min\{m\ge1:m\bar y\in\bar V\}.$$

The quotient is free, since it embeds in a free group of homomorphisms. Measuring after projection removes invisible coordinates. When the right radical is zero this is the ordinary least common denominator.

**Theorem.** For every computably enumerable relation $S\subseteq\mathbb N^k\times\mathbb N_{>0}$ there is a fixed system with targets affine in $\mathbf n\in\mathbb N^k$ whose set of possible $D(y)$ is exactly $S_{\mathbf n}$. Each attainable $m$ has a realization with $y=g_0/m$ for one fixed integral vector $g_0$ with primitive projection. All the other vectors stay integral. Conversely the relation recorded by any such system is computably enumerable.

In particular a single system can enumerate all computably enumerable sets as denominator sets, by taking $S(e,m)$ to be $m-1\in W_e$. This gives a refinement of [extension after prime inversion](../BilinearArithmeticAndTopology/FiniteCutoffLocalization.md). Merely allowing denominators dividing some power of a prime would lose the distinction between many of these sets.

## 1. The arithmetic construction

Pass to both radical quotients, writing the new map as $\beta$. The quotients split integrally. Let $C$ be the center of the adjoint ring, with elements acting by $P_x,Q_x$ satisfying
$$\beta(P_xu,v)=\beta(u,Q_xv).$$
The right action reverses products in the adjoint ring, hence is multiplicative on its commutative center. This center is a nonzero commutative ring finite free over $\mathbb Z$. We use the integral frame normalization and gate construction of [Ganz, Proposition 2.15 and Lemma 2.23](https://hexagonmath.org/pdf/2612.00484v2), also explained in [the integral bilinear reduction](../BilinearDiophantineUndecidability/PROOF.md). The following details specify where integrality is used.

Write $C_\mathbb Q$ as a product of Artinian local algebras with residue maps $\pi_j$ to number fields $K_j$. On each factor, a fixed existential conjunction over $C$ can impose any chosen computably enumerable relation on the **integer** images of a tuple under $\pi_j$, including that the images are integers. Indeed $\pi_j(C)$ is an order by integrality and rational spanning. Present $\mathcal O_{K_j}$ as a finite $C$-module through this map, with a generating list starting with 1. It has a finite presentation since $C$ is Noetherian. Represent elements by coefficient tuples, equality by existential linear combinations of the relations and products by a fixed multiplication table. The tuple $(x,0,\ldots,0)$ represents $\pi_j(x)$. Use [Koymans–Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768) for the integer predicate and [DPRM](https://www.scholarpedia.org/article/Matiyasevich_theorem) with four squares for nonnegativity. This is a fixed-map construction. It needs no uniform extraction of number-field definitions from an input field.

Pin each parameter as the scalar $n_i1_C$. Introduce one center variable $x$. At the first factor require $S(\mathbf n,\pi_1(x))$. At every other factor require just that $\pi_j(x)$ be a positive ordinary integer. Consequently $x$ is a unit of $C_\mathbb Q$, since its residue in each local factor is nonzero. Whenever $(\mathbf n,m)\in S$, the scalar $x=m1_C$ works.

Choose nonzero $\lambda\in C$ supported in the first factor and killed by its maximal ideal, by taking the last nonzero ideal power there and clearing denominators. Then $x\lambda=m\lambda$ if $\pi_1(x)=m$. The right action is faithful by the zero radicals. Divide a nonzero integral vector in the image of $Q_\lambda$ by its content to get a primitive $g\in\bar V$. Thus $Q_x g=mg$.

Compile all center equations by the integral construction. Use ordinary basis frames $a_i,b_j$ with $\beta(a_i,b_j)=\beta(e_i,f_j)$ and center columns representing $P_xe_i$ in normalized coordinates. Pinning $n_i1_C$ uses comparisons with the opposite frame with targets $n_i\beta(e_h,f_j)$. Introduce the sole rational variable in just the additional rows
$$\beta(P_x e_i,\bar y)=\beta(e_i,g)\qquad\text{for every }i,$$
where the first argument on the left denotes the existing variable column. These are literal one-term rows with constant targets.

The frame and every center variable column are integral. Frame normalization therefore uses unimodular changes on both quotients, preserving the denominator of the distinguished vector even though it is rational. The usual integral converse applies unchanged to the entire center subsystem. In normalized coordinates the added rows say $Q_x\bar y=g$ since the right radical is zero over $\mathbb Q$. Invertibility now forces $\bar y=g/m$, of exact denominator $m$. Without the other residue tests, a kernel on another factor could introduce unwanted denominators.

Conversely choose the standard frames and $x=m1_C$, use the integral witnesses above and lift $g$ through a fixed integral section to $g_0$. Then $y=g_0/m$ works. Clearing denominators and enumerating the integral and rational inputs proves the converse enumerability assertion.

## 2. Computability and one exceptional sphere

For an arbitrary computably enumerable $E\subseteq\mathbb N$, take
$$S_n=\{2,3,4,\ldots\}\ \cup\ \{1:n\in E\}.$$
All systems are soluble after inverting any single prime, with only one vector requiring a denominator. Integral solvability is equivalent to $n\in E$, since an integral projection can be lifted integrally. For the universal family $S_e$, existence of a uniform finite upper bound on all attainable denominators is exactly finiteness of $W_e$. Equality of denominator sets is equality of enumerable sets. Thus even very coarse questions about the set survive the restriction to one rational input.

**Topological version.** Let $Y$ be a fixed simply connected finite complex with finite cutoff $d$ in [Ganz, Section 4](https://hexagonmath.org/pdf/2612.00484v2#page=43), the first degree of a generator with nonzero minimal-model differential. There is a fixed finite simply connected pair $(X,A)$ of dimension and relative cohomological dimension $d+1$ and computable boundary maps $f_{\mathbf n}$ with the following property. Among extensions into $Y_\mathbb Q$ for which the other free axes have integral classes in the torsion-free homotopy lattices, the exact denominators on one distinguished right axis (the unscaled cylinder-end sphere), projected modulo the radical of $B_Y$, form $S_{\mathbf n}$. Every listed denominator $m$ can already be realized over $\mathbb Z[1/m]$, integrally when $m=1$.

Use the nonzero map $B_Y$ of Lemma 4.14 and the fixed-pair realization from the proof of Theorem 4.19. Recall the relevant construction. There is a boundary $d$-sphere $T_q$ for each row, carrying a fixed integral lift of its target by a splitting of the torsion-free quotient. The remaining boundary axes are fixed. The unscaled sphere classes at the cylinder ends give the two input families. Degree cylinders and fat wedges implement the scaled products $\varphi_{ij}$. The top attachments are
$$\alpha_q=\rho\left([T_q]-\sum_{i,j}a_{ij}^{(q)}[\varphi_{ij}]\right),$$
with $\rho$ the torsion exponent in $\pi_d(Y)$. The coefficients are fixed. The dimension and connectivity conclusions follow from the same construction. The rational top-cell formula (Proposition 4.10) shows every rational extension yields a solution of the bilinear system on the torsion-free axes. With the stated integrality restrictions, Section 1 therefore gives the necessary exact denominator.

For sufficiency choose the displayed solution with exceptional column $j_*$ equal to $g_0/m$. Construct $X_m$ by modifying only rows containing this column. In each such row multiply $[T_q]$ and the terms **omitting** $j_*$ by $m$ and leave the terms containing it unchanged. Replace the exceptional class by $g_0$. This gives integral equations, since each affected row now evaluates to $m$ times its former value. Lemma 4.12 and the top-cell argument of Proposition 4.15 give an integral extension on $X_m$.

There is a comparison $X_m\to X$ fixing $A$, of degree $m$ on the exceptional axis and its cylinder end, identity on other axes, and the corresponding product map on fat wedges. Degree maps can be chosen compatibly by suspension of circle power maps. By naturality of the product attaching class (Lemma 4.8(d)), affected product classes scale by $m$. The modified attachments therefore map to $m\alpha_q$ in affected rows and $\alpha_q$ elsewhere. Extend over the disks by the indicated degrees using collar homotopies. Cellularly all these degree factors are units over $\mathbb Z[1/m]$. This is a homology equivalence there, hence invertible after simply connected localization. Compose the integral extension with this localized inverse and use the homotopy extension property on the boundary. The exceptional class is divided by $m$ and all other free classes are unchanged. This proves the assertion without asserting that an arbitrary prescribed rational extension class lifts.

## 3. One fixed valuation pattern for actual local points

There is a second family for every nonzero $B$ with a fixed tuple of **positive integers in $\{1,2\}$** whose coordinatewise valuations at each prime are those of an actual integral local solution for every parameter. The equations have fixed coefficient arrays and affine right sides. Integral solvability can still be any computably enumerable condition on $n$. In particular the same tuple satisfies every prime shadow of every integer polynomial in the specialized defining ideal. This assertion is about valuation data. The tuple need not solve the equations itself.

Here is a construction independent of the single-axis restriction. In the center use a fixed predicate $P(T,w)=0$ consisting of finitely many polynomial equations recognizing the desired enumerable set on even inputs $T=2n1_C$ via the first residue field. More precisely the recognized set is $\{2n:n\in E\}$. Pin $T$ separately. Introduce $X$ and multiply every predicate equation by
$$D=(2X-1)(3X-1).$$
This does not change integral solvability. Neither reciprocal is an algebraic integer, so both factors have nonzero image in every residue field of $C_\mathbb Q$. Their product is invertible there and multiplication by it is injective on $C$.

Compile the masked polynomial evaluations into gates, using the standard frames. For each $n$ there are rational witnesses obtained with $w=0$ and $X=1/2$ or $1/3$, evaluating all auxiliary gates in order. They have coordinates polynomial in $2n$ over $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$ respectively, including after the fixed lattice sections. In particular the second witness has constant coordinate parities at 2.

Replace each raw vector by the difference of two fresh vectors and expand by bilinearity. This preserves integral feasibility in both directions. At each odd prime use the first witness. Each coordinate $z\in\mathbb Z_p$ is a difference of two units, since one can choose a unit $u$ avoiding the residue of $z$ and use $u-(u-z)$. At 2 use the second witness. If $z$ is even use $1-(1-z)$, both units. If $z$ is odd use $(z+2)-2$, with valuations 0 and 1. Hence the valuation tuple is realized by one fixed list of ones and twos, independent of $n$ and of the prime.

Every polynomial vanishing on the actual local solution has either tied minimum term valuation or all terms zero there. In particular this holds for every member of the defining ideal after specialization. The construction is stronger than requiring the listed rows to pass the tropical test in [the preceding note](FormsAndValuations.md). It gives no rational compatibility of the different local solutions. It supplies a family with everywhere local solvability, without deciding whether a previously specified, unmodified universal family has that property.

All arguments here are written proofs. The arithmetic steps use number-field Diophantine definability, and the topological application uses the scaled fat-wedge construction cited above.
