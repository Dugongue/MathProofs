# Quasinilpotent operators with every nonzero vector cyclic on vector-valued function spaces

**Theorem.** Let $E$ be a nonzero separable real or complex Banach space. There is one operator $T$ on $L^1([0,1];E)$ whose restriction to **every** $X(E)$ is a quasinilpotent contraction with every nonzero vector cyclic. Here $X$ ranges over rearrangement-invariant Banach function spaces on the unit interval with order-continuous norm, and $X(E)$ has norm $\|f\|=\|\|f(\cdot)\|_E\|_X$ on strongly measurable functions. If $E$ is a Banach lattice with order-continuous norm, or $E=C(K)$ with the usual order for compact metrizable $K$, $T$ can be chosen positive throughout.

In particular this holds simultaneously on all $L^p([0,1];E)$, $1\le p<\infty$. The separability condition is sharp since the cyclic span of one vector is separable and the constant functions contain a copy of $E$. Every separable Banach space is thus isometric to a contractively complemented subspace of a space admitting such an operator, by taking constants and integration in $L^1(E)$. If $E$ lacks the approximation property, the ambient space lacks it as well, since composing finite-rank approximations with the inclusion and projection would give them on $E$.

### Scope and method

The space-by-space invariant subspace problem asks whether every bounded operator on a given space has a proper nonzero closed invariant linear subspace. The theorem gives a negative answer throughout this class, including the positive-operator version for the stated lattices. The original general conjecture of Abramovich and Aliprantis was already refuted by [Tradacete, Theorem 1.1](https://hexagonmath.org/pdf/2612.00658v1) on scalar $L^2[0,1]$. We use his positive companion matrix and the idea of prescribing polynomials on two halves. Compare also the scalar $L^p$ construction in [arXiv:2612.12033](https://arxiv.org/abs/2612.12033). No conclusion about positive operators on the atomic lattice $\ell^p$ itself follows here.

The difficulty in passing to arbitrary $E$ is that finite coordinate projections may have unbounded norms. We never apply a sequence of those projections to approximate a vector. Instead we estimate the error of each polynomial substitution in the coordinates where it first occurs, uniformly over all future choices on smaller intervals. Two fixed scalar functions detect a given vector and functional at every sufficiently fine level.

### 1. Finite coordinates

Use successive finite biorthogonal systems $(e_i^n,\phi_i^n)_{i=1}^{r_n}$ in $E\times E^*$ for $n\ge0$. The two spans increase, the vectors have dense union of spans, and the functionals together separate points. Write

$$
 e_i^n=\sum_a U_{ai}e_a^{n+1},\qquad
 \phi_i^n=\sum_a V_{ia}\phi_a^{n+1}.
$$

We can arrange that $U,V$ are entrywise nonnegative, with $VU=I$. In the positive cases all vectors and functionals can also be taken positive.

* For general $E$, take initial segments of a total fundamental biorthogonal system. For completeness, alternate including the next member of a countable dense set of vectors and of a countable separating set of functionals in their respective spans. The latter set exists by taking norming functionals at a dense set of unit vectors. For the current projection $P=\sum e_i\phi_i$, append a nonzero residual $(I-P)x$ with a functional annihilating the old vectors and taking value one there, by Hahn–Banach. For a nonzero residual $\psi(I-P)$ append it with a vector in $\ker P$ on which it takes value one. Skip zero residuals and repeat the system if complete. Start with a nonzero vector. The transition matrices are coordinate inclusions and restrictions.
* For order-continuous $E$, use the classical representation of an order-continuous Banach lattice with weak unit as a function ideal on a probability space, with $1\in E\subset L^1$ continuously. See Lindenstrauss and Tzafriri, *Classical Banach Spaces II*, Theorem 1.b.14. A weak unit is obtained by a summable positive combination of a dense sequence of positive unit vectors. Take successively refining finite measurable partitions with simple functions dense in $E$, omitting null cells. These exist by truncation, uniform step approximation and separability. Use cell indicators and normalized cell integrals. Refinement gives nonnegative matrices. The averages separate points since the increasing partition sigma fields together generate the measure algebra modulo null sets, by density applied to indicators in $L^1$.
* For $C(K)$, take increasing finite nets $D_n$ of mesh tending to zero. Write $R_n$ for restriction to the net, $J_n$ for a positive unital interpolation from $\ell^\infty(D_n)$, and $P_n=J_nR_n$. At mesh less than $\epsilon$, use a partition of unity indexed by the nodes and subordinate to the open $\epsilon$-balls with the other nodes removed. Then $R_nJ_n=I$ and $\|P_n h-h\|_\infty$ is at most the modulus of continuity at $\epsilon$. Choose each successive mesh so small that $\|(P_{n+1}-I)|_{\operatorname{ran} J_n}\|\le2^{-n-1}$, possible by finite dimensionality. Thus $B_n=\lim_{m\to\infty}P_m\cdots P_{n+1}J_n$ exists in norm by telescoping, with $\|B_n-J_n\|\le2^{-n}$. Each later step preserves values on $D_n$. Hence $R_n B_n=I$, and $B_n=B_{n+1}R_{n+1}J_n$. The columns of $B_n$ and evaluations on $D_n$ now have exactly the required positive transitions. The nets separate continuous functions and $B_nR_n h\to h$ in norm.

There is a useful ordering fact. When a strictly lower triangular matrix $t$ on coordinates indexed by interval and fibre index is refined in the fibre, its matrix becomes $b=\mathcal U t\mathcal V$ with blockwise copies of $U,V$. This matrix is strictly lower triangular in some order. Indeed a fine coordinate whose row of $\mathcal U$ and column of $\mathcal V$ are both nonzero can meet only one and the same old index in both. Otherwise $\mathcal V\mathcal U=I$ would have a positive off-diagonal entry. Put zero rows of $\mathcal U$ first, the coordinates meeting both sides next in old index order, and the remaining zero columns of $\mathcal V$ last. This proves the assertion and preserves nonnegativity when $t\ge0$ entrywise.

### 2. An estimate uniform in subsequent choices

At level $n$ take finitely many intervals $\mathcal I_n$ partitioning $[0,1-2^{-n-1})$, initially just one. Each step bisects all old intervals and adds a finite partition of the next gap. For an interval $I$ let $I(s)=\inf I+|I|s$, $0\le s<1$. A matrix $A(s)$ of bounded measurable coefficients on the level coordinates represents the operator

$$
 \bigl(\mathcal R_n(A)f\bigr)(I(s))
 =\sum_{i,J,j} e_i^n A_{Ii,Jj}(s)\phi_j^n(f(J(s))),
$$

zero elsewhere. Biorthogonality gives multiplicativity for pointwise products. The identity matrix need not act as the identity, so we use polynomials with zero constant term when transferring this formula.

There is a finite $C_n\ge1$ independent of $X$ such that

$$
 \|\mathcal R_n(A)\|_{X(E)\to X(E)}
 \le C_n\,\underset{s}{\operatorname{ess\,sup}}\max_{Ii,Jj}|A_{Ii,Jj}(s)|. \tag{1}
$$

Indeed a scalar function copied affinely from $J$ to $I$ has norm at most $\lceil |I|/|J|\rceil$ times its original norm. Split $I$ into that many equal parts. On each part the distribution function of the absolute value is bounded by the original one, so rearrangement invariance and solidity give the estimate by addition. Sum the resulting bounds multiplied by $\|e_i^n\|\|\phi_j^n\|$ over the entries. This proves (1) even for arbitrary measurable choices of the coefficients.

For two old matrices $A_-,A_+$ write $D(A_-,A_+)$ for their refined matrices on the two families of halves, zero on the new intervals. Direct substitution gives

$$
 \mathcal R_{n+1}(D(A_-(s),A_+(s)))=\mathcal R_n(A(s)),
$$

where $A(s/2)=A_-(s)$ and $A((1+s)/2)=A_+(s)$. In particular $D(t,t)$ represents the old constant operator exactly.

### 3. One polynomial substitution

Call a matrix admissible if it is nonnegative, strictly lower triangular in a chosen order and positive on its first subdiagonal. This includes the one-dimensional zero. For size $d$ the first $d$ powers starting with the identity are independent by inspection of successive subdiagonals. Every member of $t^2\mathbb F[t]$ therefore has a unique representative $z^2p(z)$ of degree below $d$, taking zero for the zero matrix. Its coefficients depend continuously on that member. Here $\mathbb F$ denotes the scalar field.

Given admissible $t$ at level $n$, a compact set $K\subset t^2\mathbb F[t]$ and any positive tolerances, we can make an admissible next matrix $S$ arbitrarily close to $x=D(t,t)$ and a continuous map

$$
 G:K\times K\longrightarrow S^2\mathbb F[S]
$$

arbitrarily close uniformly to $D(A_-,A_+)$ in maximum entry norm. The layout of the next level is fixed before choosing tolerances.

To see this, let $b$ be the fibre refinement of $t$ from Section 1 and $m=\max(2,\dim b)$, where $\dim b$ denotes its matrix size. Use the left halves, a spacer interval, the right halves and $m-1$ additional copies of the right family. All extra intervals, including the spacer, partition the fresh gap in equal lengths. The spacer carries all new fibre coordinates. On the right family and its copies use

$$
 B(v_0,\ldots,v_{m-1})=(bv_0+\lambda bv_{m-1},\lambda v_0,\ldots,\lambda v_{m-2})
$$

for $\lambda>0$. Put $H=b\oplus0\oplus B$. With $Z=\operatorname{diag}(b,\ldots,b)$ on these $m$ copies, Cayley–Hamilton over the commutative ring $\mathbb F[b]$ gives

$$
 B^m=Z(B^{m-1}+\lambda^m I).
$$

Indeed the determinant of the polynomial matrix is $z^{m-1}(z-b)-\lambda^m b$. The factors commute, so $B^{m^2}=0$. With $g(z)=\lambda^{-m}\sum_{j=0}^{m^2-1}(-\lambda^{-m}z^{m-1})^j$ we have $g(B)=(B^{m-1}+\lambda^m I)^{-1}$. Hence $h(z)=z^mg(z)$ gives $h(B)=Z$ and $h(H)=0\oplus0\oplus Z=:Y$, independent of $\lambda$.

Use the order from Section 1 for $b$. In the last $m$ blocks order by coordinate first and copy second. Then $H$ is strictly lower triangular. Add $\rho$ times the forward shift in the entire order to obtain $S$. First take $\lambda$ small so $H$ approaches $x$, then $\rho>0$ so small that $S$ approaches $H$ and $h(S)$ approaches $Y$ to the desired accuracy. Hence

$$
 W_+=Sh(S)\ \longrightarrow\ xY=D(0,t^2),\qquad
 W_-=S^2-W_+\ \longrightarrow\ D(t^2,0).
$$

For $A_\pm=t^2p_\pm(t)$ take $G=p_-(S)W_-+p_+(S)W_+$. The limit is the desired pair because refinement is multiplicative. Convergence is uniform by compactness of the polynomial coefficient sets. This proves the substitution assertion.

### 4. Choosing the accuracies

Let $t_n$ be the level matrix, $d_n$ its size and $T_n=\mathcal R_n(t_n)$. Begin with $t_0$ a sufficiently small positive multiple of the forward shift so that $\|T_0\|\le1/4$ in every space. Let $F_n$ be the compact set of matrices in $t_n^2\mathbb F[t_n]$ with entries of modulus at most one. Put $K_0=F_0$ and, after each substitution with $K=K_n$, put

$$
 t_{n+1}=S,\qquad K_{n+1}=F_{n+1}\cup G(K_n\times K_n).
$$

We first specify a positive number $\delta_n$ from the data of each completed level $n\ge1$. Let $R_n\ge1$ bound the sums of absolute coefficients expressing any one earlier vector or functional in its respective level-$n$ family. Set

$$
 a_n=(nR_n)^{-1},\qquad
 M_n=\frac{n^2(1+\sum_i(\|e_i^n\|+\|\phi_i^n\|))}{\min_{I\in\mathcal I_n}|I|}.
$$

Let $L_n,H_n$ be the coordinate sets on the left and right halves of old intervals respectively. Consider vectors $v,u$ with all coordinates bounded in modulus by $M_n$, with $\max_{L_n}|v|\ge a_n$ and $\max_{H_n}|u|\ge a_n$. Throughout the proof the pairing below is bilinear. On this compact set

$$
 \max_{A\in F_n}\operatorname{Re}
 \sum_{I,i}|I|(Av)_{Ii}\,u_{Ii}
$$

has a strictly positive minimum $\delta_n$. Indeed if $v$ first has a nonzero coordinate at position $j$, the vectors $t_n^k v$ for $2\le k\le d_n-j$ span the tail starting at $j+2$, by positivity of the subdiagonal. The spacer puts every right coordinate in that tail. Map to a suitable multiple of a single such coordinate and scale the polynomial matrix down to $F_n$. This gives positivity and compactness gives the minimum.

Set $\delta_0=1$ and $\eta_{n+1}=2^{-n-6}\min(1,\delta_0,\ldots,\delta_n)$. At step $n+1$ require the uniform entrywise error of $G$ to be at most $\eta_{n+1}/C_{n+1}$. Require also $\|T_{n+1}-T_n\|\le b_{n+1}$ simultaneously on every space, using (1) and the exact formula for $D$. Choose $b_0=1/4$ and $0<b_{n+1}\le b_n/2$ so small that

$$
 2d_n b_{n+1}\le 2^{-(n+1)d_n},\qquad
 2b_{n+1}\max_{A\in K_n}\sum_k k|[z^k]q_A|\le\eta_{n+1},
$$

where $q_A$ is the degree-below-$d_n$ representative of $A$. There is no circular choice since all these constraints precede the substitution.

The operators converge in norm to contractions agreeing on common domains, since every $X(E)$ embeds continuously into $L^1(E)$. In the positive cases the limit is positive. As $\|T-T_n\|\le2b_{n+1}$ and $T_n^{d_n}=0$, telescoping gives $\|T^{d_n}\|\le 2^{-(n+1)d_n}$, proving quasinilpotence. It also gives

$$
 \|q_A(T)-\mathcal R_n(A)\|\le\eta_{n+1}\qquad(A\in K_n).
$$

**Consequence.** Suppose $A(s)$ takes values in $F_n$ and is constant on dyadic intervals of length $2^{-k}$. Then some polynomial $q$ satisfies

$$
 \|q(T)-\mathcal R_n(A)\|\le\sum_{j>n}\eta_j\le\delta_n/32. \tag{2}
$$

Indeed replace the two functions $A(s/2), A((1+s)/2)$ by their pointwise image under $G$. Their exact dilation $D$ would preserve the represented operator. By (1) the cost of this replacement is at most $\eta_{n+1}$, regardless of how many values occur. The new function takes values in $K_{n+1}$ and its dyadic depth is one less. Iterate to a constant and use the last polynomial estimate. This is where uncontrolled norms of coordinate projections would otherwise enter the argument.

### 5. Two fixed scalar tests

Fix $X$, a unit vector $f\in X(E)$ and a unit functional $\Lambda\in X(E)^*$. For $e\in E$ write $g_e\in L^1$ for the scalar density determined by

$$
 \Lambda(h e)=\int h\,g_e,\qquad h\in X.
$$

Indeed $B\mapsto\Lambda(1_B e)$ is countably additive by order continuity, absolutely continuous and of variation at most $\|1\|_X\|e\|$ by testing with simple phases. The scalar Radon–Nikodym theorem gives the formula first for simple functions and then for all $h\in X$ by truncation and order continuity, using the same phase bound with $|h|$ in place of $1$. No vector-valued Radon–Nikodym property is needed.

At level $n$ put

$$
 v_{Ii}(s)=\phi_i^n(f(I(s))),\qquad
 u_{Ii}(s)=g_{e_i^n}(I(s)).
$$

The defining formulas give

$$
 \Lambda(\mathcal R_n(A)f)
 =\int_0^1\sum_{I,i}|I|(A(s)v(s))_{Ii}\,u_{Ii}(s)\,ds. \tag{3}
$$

Each coefficient of each matrix entry in this pairing is integrable, by applying the scalar formula to the copied coordinate function with a suitable phase. For all large $n$, outside a set of $s$ of measure tending to zero, both vectors have all entries bounded by $M_n$. In fact the integral of the sum of their absolute coordinates is at most

$$
 \frac{\|f\|_{L^1(E)}\sum_i\|\phi_i^n\|+\|1\|_X\sum_i\|e_i^n\|}
 {\min_{I\in\mathcal I_n}|I|},
$$

so this follows by Markov's inequality.

Choose one earlier functional $\phi$ such that $h=\phi(f)$ is nonzero, and one earlier vector $e$ such that $l=g_e$ is nonzero. These exist by countable separation and density of simple functions with values in the union of the vector spans. We claim that on a set of $s$ of measure tending to one, at least one left half has $|h(I(s))|\ge1/n$, and at least one right half has $|l(J(s))|\ge1/n$.

Indeed for any scalar $h\in L^1$,

$$
 \sum_{P\in\mathcal I_{n-1}} |P|\,|h(P(s/2))|
 \longrightarrow \|h\|_1 \quad\text{in }L^1(ds).
$$

This holds uniformly for continuous functions by vanishing mesh and vanishing uncovered length. The change in the left side in $L^1(ds)$ is at most twice the $L^1$ change in $h$, so density proves the assertion. The right-half formula follows with $(1+s)/2$. Since the total weights are at most one, this proves the claim. Expressing the two fixed tests in the level-$n$ families by linearity now yields the two lower bounds $a_n$ in Section 4.

Fix $n$ large enough that the compact conditions of that section hold on at least half the parameter interval. On this good set, finitely many matrices from $F_n$ suffice to achieve real pairing at least $\delta_n/2$ pointwise, by the open cover given by the strict inequality and compactness of the vector pairs. Select the first successful matrix measurably and use zero elsewhere. By (3) the real pairing is at least $\delta_n/4$. Approximate the resulting finite measurable partition by dyadic partitions, retaining the same values. The pairing changes by arbitrarily little since there are finitely many integrable entry coefficients in (3) and the mismatch sets can have arbitrarily small measure. Take a dyadic choice with real pairing at least $\delta_n/8$. Equation (2) gives a polynomial with

$$
 \operatorname{Re}\Lambda(q(T)f)\ \ge\ \delta_n/8-\delta_n/32>0.
$$

Hahn–Banach now makes the polynomial orbit of each nonzero vector dense. This excludes every proper nonzero closed invariant linear subspace. $\square$
