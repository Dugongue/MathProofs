# Exact quantum separability, sums of even powers and tensor nuclear norm

**Research proof for independent review.** All complexity statements concern exact decisions on binary rational inputs, explicit arrays and deterministic polynomial-time many-one reductions. The number of variables varies. No priority claim or inverse-polynomial distance promise is intended.

## Results

1. **Quantum separability is $\exists\mathbb R$-complete** even on rational bipartite density matrices whose four-index arrays are real, entrywise strictly positive and invariant under every permutation of the four indices. They are invariant under partial transpose and have nonsingular one-party marginals. The result concerns separability over the complex numbers. It also holds over the reals.
2. For every fixed even $D\ge4$, deciding if an integer form is a **sum of $D$-th powers of real linear forms** is $\exists\mathbb R$-complete. The input tensor can have strictly positive entries and a positive semidefinite middle flattening. The same result holds for fully separable states of any fixed number $D/2\ge2$ of parties with full index symmetry. On the constructed family, separability across even one nontrivial bipartition suffices.
3. For every fixed $D\ge4$, deciding **complete positivity of an order-$D$ symmetric tensor**, meaning a sum of powers of entrywise nonnegative vectors, is $\exists\mathbb R$-complete, even for strictly positive input entries. The corresponding truncated moment problems on a box and on unrestricted real space are also complete.
4. The hardness persists for **prescribed numbers of positive and negative powers**, including Euclidean limits, with arbitrarily large equal budgets. It also gives completeness for deciding whether a quantum channel is entanglement breaking, even with a partial-transpose-invariant Choi matrix.
5. For the even-power cone, varying just **two symmetric entries** quadratically in one parameter gives $2^k$ isolated yes values in $O_D(k)$ variables. This forces an exponential sum of degrees in quantifier-free polynomial tests.
6. For each fixed order at least three, membership in the **tensor nuclear norm unit ball** is $\exists\mathbb R$-complete on fully symmetric, entrywise nonnegative rational tensors over either the real or complex numbers. This includes symmetric cubics.

Here $\exists\mathbb R$ denotes the problems polynomial-time many-one reducible to the existential theory of the reals. The sign condition plays an essential role in the power decomposition arguments. An unrestricted signed Waring decomposition with a budget only on the *total* number of terms is a different decision problem. Even powers in a sum of powers here carry nonnegative weights, which can be absorbed into their linear forms.

The reduction starts from [Abrahamsen, Adamaszek and Miltzow, Theorem 7](https://arxiv.org/pdf/1704.06969) on ETR-INV. The relationship between full index symmetry and positive powers in quantum separability is known, see [Chen, Chu, Qian and Shen](https://arxiv.org/abs/1812.04182). We give the short argument needed here. For context on hardness in tensor problems and cones, see [Hillar and Lim](https://arxiv.org/abs/0911.1393). The core of the reduction is to encode an unknown solution by points having a **known second moment** and then to absorb all unspecified higher moments into a fixed sum of powers.

## 1. Homogeneous quadrics with a prescribed covariance

We first construct a list of homogeneous quadrics $q=(q_1,\ldots,q_h)$ on $x\in\mathbb R^m$, including a coordinate $s$. Every quadric is traceless, meaning that its pure square coefficients sum to zero. They have two properties.

* Any common zero with $s\ne0$ gives a solution to the input.
* On yes inputs there is a finitely supported, centrally symmetric probability distribution on common zeros with $s=\pm1$, $\|x\|_\infty\le2$ and $\mathbb E xx^{\mathsf T}=I_m$.

Start from ETR-INV on $[1/2,2]$ and introduce two variables per input variable for the inequalities by $X_i-1/2=a_i^2$ and $2-X_i=b_i^2$. This gives affine quadratic equations with all real solutions in $[-2,2]$ in every coordinate. The same construction works for a quadratic system for which the existence of a solution implies the existence of one in this box.

Number all variables from $1$ to $l$. Add an index $0$. For every index introduce variables $u_{i,+},u_{i,-}$ and $v_{i,+},v_{i,-}$. Impose
$$
 u_{i,+}^2+u_{i,-}^2=2s^2,\qquad
 v_{i,+}^2+v_{i,-}^2=2s^2,\qquad
 u_{0,+}u_{0,-}=v_{0,+}v_{0,-}=0.
$$
The two vanishing products are separate equations. Write
$A_i=(u_{i,+}^2-u_{i,-}^2)/2$ and $B_i=(v_{i,+}^2-v_{i,-}^2)/2$.
For each ordered pair needed below introduce four distinct coordinates $z_{i\epsilon,j\eta}$, $\epsilon,\eta\in\{+1,-1\}$, with
$$
 s z_{i\epsilon,j\eta}=u_{i,\epsilon}v_{j,\eta},
 \qquad H_{ij}=\tfrac14\sum_{\epsilon,\eta}\epsilon\eta\,z_{i\epsilon,j\eta}^2 .
$$
Reuse each ordered pair. At $s=1$, $H_{ij}=A_iB_j$ and $A_0,B_0$ independently belong to $\{1,-1\}$. Impose $H_{i0}=H_{0i}$. In each input equation replace $1,X_i,X_iX_j$ respectively by $H_{00},2H_{i0},4H_{ij}$. The counts of variables and equations are linear in the sparse input length. Every equation is traceless. Normalizing at $s=1$ recovers
$$
 X_i=2A_i/A_0=2B_i/B_0,
$$
since the translated equation is the original times $A_0B_0$.

Given a bounded solution put $a_0=1$ and $a_i=X_i/2$ for $i>0$, using $a_i$ now just for these values. Set $s=1$. Choose two independent uniform signs $g,h'$ and take
$$
 u_{i,\epsilon}^2=1+\epsilon g a_i,\qquad
 v_{j,\eta}^2=1+\eta h' a_j.
$$
Use independent uniform signs on all the square roots and compute $z$ by the product equations. Finally flip the entire vector by a fresh uniform sign. All equations hold. Conditional on $g,h'$, the coordinates before the last flip are multiples of distinct sign characters, including the constant for $s$. Hence different coordinates have zero mixed second moment. The expected squares of the $u,v$ coordinates are one. Those of $z$ are one as well, by **independence of the two signs** $g,h'$. The coordinates have absolute value at most two. The number of points used to prove existence need not be polynomial. Only their prescribed low moments will be used to construct the input.

## 2. A fixed tensor encoding all unknown higher moments

Fix $D\ge4$, $d=\lfloor D/2\rfloor$, $p=d-1$ and use variables
$$
 (T,x,b,y),\qquad T\in\mathbb R^p,\quad b\in\mathbb R,\quad y\in\mathbb R^h,\qquad
 G(T)=\prod_{i=1}^{p}T_i .
$$
An affine evaluation at this tuple means the symmetric tensor $(1,T,x,b,y)^{\otimes D}$, or equivalently the evaluation functional on polynomials of degree at most $D$. The first coordinate is denoted by $c$ in homogeneous notation. Pairing a monomial with the tensor just selects the corresponding entry, using $c$ to fill the remaining positions. No multinomial factors enter the moment notation.

Define a rational functional $L$ by the following rule on monomials.

* Return zero if some $T_i$ is missing.
* Otherwise evaluate in expectation at independent uniform signs $T_i$, independent uniform signs for the $m$ coordinates of $x$, and $b=y=0$.

In particular every entry is zero or one. When every $T_i$ occurs, a nonzero sign average in $T$ requires at least $2p$ degrees. At most three degrees in the other variables remain. Thus **any** centrally symmetric distribution of $x$ with second moment $I_m$, independent of $T$, gives the same rule. We do not assume that $L$ alone is a positive moment functional.

Call a point passive if it satisfies
$$
 G(T)=0,\qquad q(x)=b y .
$$
Here is a finite list $\mathcal P$ of such points. Take the Cartesian product of the following choices and set $y=q(x)/b$.

* $T$ ranges over $\{0,1,\ldots,D\}^p$ with at least one zero, and also over $\{0,1,-1\}^p$ with at least one zero.
* $b$ ranges from $1$ to $2D+1$.
* $x$ ranges over $\{0,1,\ldots,2D\}^m$ with at most $2D$ nonzero coordinates.

Write $P$ for the sum of these evaluations and set
$$
 F=L+C P .
$$
The integer $C>0$ depends only on $m,D$. We give explicit bounds below. The list has polynomial length for fixed $D$.

### Soundness

Suppose $F$ is a sum of nonnegative multiples of real $D$-th powers when $D$ is even. For either parity we can instead suppose a representation by positive measures in the affine coordinates. The following identities hold.
$$
 F\left[(q_j(x)-b y_j)^2 \Big(\sum_i x_i^2\Big)^{d-2}\right]=0,\qquad
 F[G(T)^2 b^2]=0,\qquad F[G(T)^2s^2]=1 .
$$
The first integrand uses no $T$ and vanishes on the grid. The second vanishes there as well, and the third receives its entire contribution from $L$. All three have degree $2d$, so in even degree no homogenizing factor is needed, including for points with $c=0$. At a point making the last integrand positive we have $G s\ne0$. The first two integrands must vanish by nonnegativity, giving $b=0$ and then $q(x)=0$ since $s\ne0$. This proves soundness. For a measure the same reasoning applies almost everywhere, with positive mass where the last integrand is positive.

### Completeness

Use the distribution of Section 1 and independent uniform signs for $T$. Denote its evaluation average at $b=y=0$ by $A$. For $J\subseteq\{1,\ldots,p\}$ let $A_J$ be the same average with $T_i$ set to zero for $i\in J$. Inclusion-exclusion gives
$$
 L=\sum_J(-1)^{|J|}A_J,\qquad A_\varnothing=A .
$$
Indeed exactly the monomials using every $T_i$ survive before sign averaging.

Each individual evaluation contributing to $A_J$ for $J\ne\varnothing$ is a bounded signed linear combination of evaluations in $\mathcal P$. First vary $b$ with $y=0$ at the given $x$. Since $q(x)=0$ this stays on $q(x)=b y$. Recover evaluation at zero by ordinary interpolation from the positive integer nodes for $b$. Next fix a nonzero node $b$ and vary $x$, putting $y=q(x)/b$. The evaluation of a polynomial of degree at most $D$ becomes a polynomial in $x$ of degree at most $2D$. Its value at the original point is recovered from the sparse grid above. The interpolation coefficients are independent of $q$. For sufficiently large $C$ the signed coefficients on each node can therefore be absorbed into $C P$, expressing $F$ as $A$ plus a nonnegative combination of the listed evaluations.

### Interpolation bounds

Put $K=2D$ and $B=((K+2)(K+1))^{K+2}$. In one variable on either grid $0,\ldots,K$ or $1,\ldots,K+1$, every Lagrange basis polynomial has coefficient absolute sum at most $(K+2)^K$, by expanding the numerator and using that its denominator is a nonzero integer. The bound $B$ also covers the sum over the grid of absolute interpolation weights at any $|x|\le2$, by the product formula. The smaller grid $0,\ldots,D$ is covered too.

For the sparse grid decompose a polynomial $f$ of degree at most $K$ by the exact support of its monomials. The piece with support $S$ is
$$
 \sum_{U\subseteq S}(-1)^{|S|-|U|} f(x_U),
$$
where $x_U$ zeros the coordinates outside $U$. Only $|S|\le K$ occurs. Tensor-product interpolation on each $U$ proves that either a specified coefficient or a value on $[-2,2]^m$ can be extracted with absolute weight sum at most
$$
 H=(m+1)^K 2^K B^K .
$$
Here subsets of size at most $K$ can be encoded by ordered lists padded to length $K$. Thus $C\ge 2^p B H$ suffices for completeness. This bound need not depend on the coefficients of the equations, a fact used for the parameter families below.

## 3. Positive semidefinite middle flattenings on all inputs

We give details because a reduction into the cone of quantum states needs positivity even on no instances. For $D=2d$ we need $F[r^2]\ge0$ for every polynomial $r$ of degree at most $d$. This is equivalent to positive semidefiniteness of the matrix with the first $d$ indices as rows and the other $d$ as columns. Nonsymmetric test arrays contribute only through their symmetrizations.

Write
$$
 r=G a+v
$$
by putting all monomials containing every $T_i$ into the first term. Then $a$ is affine linear and every monomial of $v$ misses some $T_i$. Let $u$ be the Euclidean norm of the coefficient vector of $a(T,x,0,0)$, including its constant, and let $w=\sqrt{P[r^2]}$. We have $L[G^2 a^2]=u^2$ by the independent sign average.

Expand $v(T,x,0,0)=\sum_e T^e f_e(x)$. For each $e$ let $c_e,\ell_e,\tau_e$ be the constant term, linear coefficient vector and sum of pure quadratic coefficients of $f_e$. We claim
$$
 |c_e|,\ \|\ell_e\|,\ |\tau_e|\le Jw,\qquad
 J=(m+1)(K+1)^d B^{p+1}H .
$$
For a nonzero piece choose $i$ with $e_i=0$. Restrict to $T_i=0$ and consider the polynomial
$$
 b^d r(T,x,b,q(x)/b).
$$
Its degrees in $T$, in $x$ and in $b$ separately are at most $d,2d,2d$. Its coefficient of $T^e b^d$, through degree two in $x$, equals the corresponding part of $f_e$ plus a linear combination of the $q_j$. Indeed any surviving additional term must contain equal positive numbers of $b$ and $y$ factors before substitution. A single pair contributes a quadric, and two or more pairs have degree at least four in $x$. Tracelessness therefore leaves all three specified data unchanged.

The factor $(K+1)^d$ bounds the multiplier $b^d$ on the grid. Each value of $r$ there has absolute value at most $w$. The interpolation estimates in Section 2, applied to $T$ on that hyperplane, $b$ and $x$, give the claim with this choice of $J$.

Let $M=(d+1)^p$. Each polynomial has at most $M$ different exponents in $T$. In a product of two such pieces the only contributions to $L$ have every total $T$ exponent even and positive. At most two degrees in $x$ remain. The sign expectation for those pieces is
$$
 c_e c'_f+\ell_e\cdot\ell'_f+\tau_e c'_f+c_e\tau'_f .
$$
For a piece of $G a$ the three relevant norms are bounded by $u$. Thus
$$
 |L[v^2]|\le4M^2J^2 w^2,\qquad
 |L[G a v]|\le4M^2 J u w .
$$
The elementary bound $8M^2Juw\le u^2/2+32 M^4J^2w^2$ shows that with
$$
 C=2^p BH+1+(4M^2+32 M^4)J^2
$$
we have $F[r^2]\ge u^2/2+w^2$. Use this integer also for odd $D$, for which this matrix assertion is unnecessary. Its bit length is polynomial. For fixed $D$ it even has polynomial magnitude in $m$.

### Linear support

If desired discard redundant $q_j$ by selecting a linearly independent sublist before making the construction. For even $D$ the resulting tensor has full one-factor support. In fact if a homogeneous linear functional $\lambda$ kills the first factor then apply the preceding estimate to $r=c^{d-1}\lambda$, dehomogenized at $c=1$. We get $w=u=0$. Vanishing of $\lambda$ on the passive grid with $T=0$ implies that its coefficients at $c,x,b,y$ vanish. To see this multiply by $b$, substitute $y=q(x)/b$ and interpolate. The coefficients of $b^2$ and $b$ give the $b,c,x$ assertions, and the constant coefficient gives the $y$ assertion by independence. If $p\ge2$ the grid also includes each coordinate vector in $T$ and yields zero coefficients there. For $p=1$ the coefficient of $T_1$ vanishes by $u=0$.

## 4. Consequences for symmetric tensors and measures

The variables, quadrics and lists have polynomial description length. At fixed order the dense array has polynomial size. All entries are rational with polynomial bit length, and positive scaling clears denominators for cone questions. For ETR-INV the coefficients of the quadrics have bounded denominators and magnitudes. The grid uses bounded denominators depending only on $D$, so the integer outputs can be taken of polynomial entry magnitude.

**Strict positivity and nonnegative factors.** Denote all coordinates after $c$ by $v$. Use an invertible rational linear change of the vectors
$$
 (c,v)\longmapsto (c,R c\mathbf1+v).
$$
Choose an integer $R>2$ strictly larger than the absolute values on the passive grid. The yes representation uses only strictly positive vectors after this change. All input tensor entries after the change are strictly positive, since the grid already contributes strictly positive entries and $L$ had nonnegative entries. For even $D$ apply the inverse change to any proposed sum of real powers. For either parity apply it to a proposed sum of nonnegative powers. In the odd case each original vector obtained this way has $c\ge0$. In the soundness argument use the degree-$2d$ polynomials there times one factor $c$. All terms are nonnegative, and a point witnessing the last positive moment has $c>0$. Thus the same extraction works. Congruence preserves the positive semidefinite middle flattening in even degree.

**Moment problems.** Before the change of coordinates, $F[1]>0$. Divide by this quantity for a probability moment problem. The yes measure lies in a rational box known in advance from the grid and the bound on the active points. An affine change and expansion of monomials puts the box inside $[0,1]^n$ where $n$ is the number of affine coordinates. A representing probability measure anywhere in real space still implies a solution. This proves hardness both with and without the box constraint.

**Membership.** In a finite-dimensional vector space, a sum in a finitely generated list of rays can be shortened to at most the ambient dimension by a linear dependence and elimination of a coefficient. Hence polynomially many terms suffice for these fixed-order cones. Real polynomial equations and inequalities for the vectors, weights and entries give the upper bound. For general probability measures with the stated finite moments, the expectation of the vector of monomials belongs to the actual convex hull of its range. Indeed it belongs to its closed convex hull by separation. At a relative boundary point a supporting affine functional must be constant almost surely, reducing the dimension. At a relative interior point a small enclosing simplex can be approximated by vertices in the convex hull while retaining containment. Induction and the same finite elimination now give the upper bound for both moment problems.

The cone of sums of real even powers is closed. The linear functional pairing against $(\sum X_i^2)^{D/2}$ bounds the total weight when all vectors have unit norm. Compactness with the finite length bound proves the assertion. The nonnegative-vector cone is closed in every degree by the same argument using $(\sum X_i)^D$. Thus allowing limits at the ambient dimension bound gives the same answers.


## 5. Exact separability

For $D=2d$ use the entrywise positive version of Section 4. Divide the middle flattening by its positive trace. This gives a rational density matrix on $d$ parties, positive semidefinite by Section 3. All permutations of its $2d$ indices fix it, including every partial transpose. Its range lies in the symmetric subspace. Full one-factor support as above gives nonsingular one-party marginals, since a marginal kernel vector of a positive semidefinite matrix annihilates that factor.

A positive decomposition into real powers gives full separability directly. Conversely suppose there is a complex separable decomposition across any one fixed nontrivial cut. Refine to pure product projectors. Every generating vector belongs to the symmetric subspace by positivity, since each projector must annihilate the kernel of the sum. A nonzero symmetric vector factoring across a cut is $z^{\otimes d}$ up to scalar. Indeed the normalized pure state has independent single-site marginals on a pair of opposite sites, each equal to the same $\rho$. The swap expectation is one by symmetry and also $\operatorname{tr}(\rho^2)$ by independence. Thus every marginal is pure and the vector factors completely.

Transpose one site. The resulting sum is the same matrix, and its individual vectors have one factor $\bar z$ and the remaining factors $z$. They too must be symmetric, forcing $\bar z$ proportional to $z$. Normalizing at a nonzero coordinate gives a real vector. We have obtained a positive sum of real powers. The argument also permits mixtures across different cuts because each individual vector already factors across some cut.

Membership for arbitrary separability instances of fixed party count follows by bounding the number of projectors by the real dimension of Hermitian matrices and using real and imaginary coordinates. In particular the result is for exact separability, with no statement about distance to separable states.

**Channels.** In the bipartite case write $\rho$ for the state and $\rho_A$ for its first marginal. Add a new orthogonal output flag $f$ and form
$$
 J=\rho+(I-\rho_A)\otimes |f\rangle\langle f|.
$$
Then $J$ is positive semidefinite, invariant under partial transpose and has input marginal $I$. It is the unnormalized Choi matrix of a trace-preserving channel. It is separable exactly when $\rho$ is, by projection onto the original output in one direction and addition of a product term in the other. The separable Choi criterion for entanglement-breaking channels is [Horodecki, Shor and Ruskai, Theorem 4](https://arxiv.org/abs/quant-ph/0302031). Equivalently, applying the channel to half a maximally entangled state tests necessity, and a separable Choi decomposition gives a measurement followed by state preparation. This proves the channel assertion with rational Choi matrix as input.

## 6. A prescribed number of negative terms, including limits

Take even $D$ and write $f(X)$ for the form of the constructed tensor. Let $N$ be the dimension of its space of forms. For any $P_+\ge N$ and $P_-\ge0$ put
$$
 h(X,Y)=f(X)-\sum_{j=1}^{P_-}Y_j^D .
$$
Then the following are equivalent.

* $f$ is a sum of real $D$-th powers.
* $h$ is a sum of at most $P_+$ real powers minus at most $P_-$ real powers.
* $h$ is a coefficientwise limit of forms with those budgets.

The first implication follows from finite elimination and the next is immediate. For the reverse, write an approximant as $h_i=\sum a_{i,k}^D-\sum b_{i,j}^D$ with linear forms, padding by zero. It is strictly negative on the $Y$-unit sphere at $X=0$ for large $i$. Thus the $P_-$ negative linear forms restrict to an invertible system in $Y$. Their common zero space is a graph $Y=M_i X$. On it $h_i$ is a sum of positive powers.

The linear maps $M_i$ remain bounded. Otherwise take unit $X_i$ with $\|M_iX_i\|\to\infty$. Normalize $(X_i,M_iX_i)$ to norm one and pass to a limit. This gives a unit point on the $Y$-axis with $h\ge0$, impossible. Thus along a subsequence $M_i\to M$, so $h(X,MX)$ belongs to the closed positive power cone. Adding the omitted $Y$ powers at $Y=MX$ recovers $f$. For zero negative budget the closedness assertion alone suffices.

The choice $P_+=P_-=N$ is polynomial in the input size. Arbitrary binary budgets can be capped by the ambient dimension separately for each sign by elimination. For exact decisions the coefficient equations are existential. For the limit version the distance between the graph of the coefficient residual map and the plane of zero residual is zero exactly in the limit case. These sets have polynomial-size quantifier-free descriptions in the factor variables and residual coordinates. Apply the distance-zero theorem of Schaefer and Štefankovič, recorded in [Schaefer, Cardinal and Miltzow, A40](https://arxiv.org/pdf/2407.18006).

## 7. Two varying entries give exponentially many isolated yes parameters

For each fixed $D$ there is an integer-coefficient **quadratic** curve of symmetric tensors, in $O_D(k)$ coordinates per mode, meeting the positive power cone in exactly $2^k$ parameter values. For the even-power problem only **two distinct symmetric entries** need vary. Here entries related by permutations count as one. The same construction after the positive change of coordinates works for the nonnegative-vector cone in either parity, with variation supported in a subspace of bounded dimension. For even $D$ the middle flattening can be kept positive semidefinite throughout $[-1,1]$.

Use the equations
$$
 X_{j+1}=2X_j^2-1\quad(1\le j\le k),\qquad X_{k+1}=0 .
$$
We want to impose $X_1=\lambda$. All solutions have coordinates in $[-1,1]$, by backward induction. The parameter values are precisely
$$
 \lambda=\cos\!\left(\frac{(2j+1)\pi}{2^{k+1}}\right),\qquad 0\le j<2^k .
$$
They are distinct and completeness of the list follows from the double-angle formula.

### Keeping every quadric fixed

Apply Section 1 without the parameter equation. Include the pair $(0,0)$. Make a fixed orthogonal rational change of the four $z_{0\epsilon,0\eta}$ coordinates, using the four sign characters $1,\epsilon,\eta,\epsilon\eta$ divided by two as rows. Call the first and last new coordinates $R,S$. At $s=1$ exactly one of the four old coordinates can be nonzero, and its absolute value is two, so
$$
 R S=H_{00}=A_0 B_0 .
$$
Include one additional coordinate $w$ and impose the single fixed equation
$$
 2H_{10}=w S.
$$
Use this full enlarged list in the passive grid, with $w$ among the $x$ coordinates. There are only $O(k)$ variables and quadrics since the recurrence uses linearly many ordered pairs.

In the definition of $L$, sample the old $x$ coordinates in the **new basis** as independent signs and append $w=\lambda R$. This specifies a functional $L_\lambda$ that can be computed directly. All the necessary moments have remaining degree at most three. The only changes from $\lambda=0$ are
$$
 L_\lambda[G^2 w R]=\lambda,\qquad L_\lambda[G^2 w^2]=\lambda^2 .
$$
In odd degree an extra $c$ fills the last position. Thus $F_\lambda=L_\lambda+C P$ varies in just two symmetric entries. A fixed common denominator clears all coefficients.

On any proposed positive representation use
$$
 F_\lambda[G^2(w-\lambda R)^2]=0 .
$$
The witness extracted in Section 2 has $G s\ne0$, hence $w=\lambda R$. The extra quadric gives $2H_{10}=\lambda H_{00}$ after normalizing at $s=1$, so $X_1=\lambda$. Conversely any solution for this parameter gives the signed distribution of Section 1 in the orthogonally changed coordinates, extended by $w=\lambda R$. Its second moment is exactly the prescribed one. It remains centrally symmetric and bounded by two, since the transformed block has entries of absolute value one. All quadrics hold. Section 2 applies unchanged. In particular the coefficient $C$ does not depend on $\lambda$.

### Positivity along the curve

For $|\lambda|\le1$, repeat Section 3 substituting $w=\lambda R$ into the polynomials tested against $L_\lambda$. Here $w$ denotes the added coordinate, distinct from the scalar norm $\sqrt{P[r^2]}$ in that section. Every enlarged quadric has trace zero **after** this substitution in the old coordinates. This follows from orthogonality for the original list, and from $R,S$ being different orthogonal coordinates for the new equation. For coefficient extraction, first interpolate on the full passive grid with $w$ free. Then substitute $w=\lambda R$ in the extracted constant, linear and quadratic parts before computing the trace. Each resulting coefficient is a sum of at most three old coefficients with multipliers of magnitude at most one. The trace contribution of the extra multiples of the quadrics still vanishes. Thus replacing $J$ by $3J$ in the uniform choice of $C$ suffices. The independent sign estimate for $G a$ uses the coefficient norm **after** substitution. The resulting positive semidefinite matrix always has positive trace, as witnessed by $F_\lambda[G^2s^2]=1$.

The positive-coordinate change in Section 4 uses one fixed integer for the whole interval. It maps the varying part into the symmetric tensor power of a fixed subspace of dimension at most $p+3$, independent of $k$. The state normalization then gives rational functions with a common positive denominator of degree at most two on this interval. The negative block in Section 6 can likewise be kept fixed, with polynomially more variables.

### Degree cost

Suppose a quantifier-free Boolean combination of polynomial sign tests of degrees $e_1,\ldots,e_s$ recognizes the relevant set. Restrict to the curve, clearing the positive denominator if present, and discard identically zero polynomials. Every isolated yes parameter is a root of at least one remaining polynomial, since otherwise all signs are locally constant. Thus
$$
 2\sum_{i=1}^s e_i\ \ge\ 2^k .
$$
Only correctness on $[-1,1]$ is needed. In the unshifted two-entry version it suffices to count total degrees **in those two entries alone**. The same parameter count applies to the normalized quantum separability question. The bound concerns sign descriptions of the real set. It does not give a circuit-size bound or equations for a complex Zariski closure.

## 8. Exact nuclear norm even for symmetric cubics

**Theorem.** For every fixed order $j\ge3$, deciding if a rational tensor has nuclear norm at most **one** is $\exists\mathbb R$-complete over either $\mathbb R$ or $\mathbb C$. The same real rational inputs work simultaneously over both fields. They are fully symmetric and entrywise nonnegative. The conclusion holds also for the norm defined using only symmetric simple tensors. All instances in the reduction have norm at least one. For even order at least four, the entries can be strictly positive and the middle flattening a density matrix.

Use the Euclidean norm on each factor. The nuclear norm is the least sum of the absolute coefficients of products of unit vectors, with phases or signs permitted. The convex hull of this compact set of atoms is compact by finite-dimensional convex elimination, so the minimum is attained. The same argument applies to phased powers. Polynomially many atoms suffice in fixed order, giving existential membership. See [Friedland and Lim](https://arxiv.org/abs/1410.6072) for earlier tensor nuclear norm hardness and the equivalence of the two norms on symmetric tensors. The reductions below give the required equalities directly.

### Even orders

Take the normalized array of Section 5. For any perfect matching of the $2d$ sites the multilinear functional pairing matched vectors by $v^{\mathsf T}w$ has absolute value at most one on every unit product. Its value on the array is one, by full symmetry and trace normalization. A nuclear decomposition of cost at most one must attain equality in all these inequalities on every nonzero atom. Thus any pair of vectors of an atom are proportional after conjugating one of them. There are at least three sites, so all the vectors are phase multiples of one real unit vector. The combined coefficient must be positive since each matching evaluates the real power to one and equality holds in the triangle inequality. This is precisely a positive decomposition into real powers. Conversely any such decomposition has cost one, by the trace.

### A three-way format

Take the bipartite state $\rho_{ab,cd}$ of Section 5. Regard its array as a tensor $U_{a,b,(c,d)}$ of order three. The functional with value
$$
 \sum_{a,b} v_a w_b Z_{ab}
$$
on $v\otimes w\otimes Z$ has norm at most one on unit products by Cauchy–Schwarz. It evaluates $U$ to one. Thus a decomposition of cost at most one must have equality on every atom. Absorb all phases into the last factor and take nonnegative coefficients. Then $Z=\bar v\otimes\bar w$ on every atom, so the decomposition is a separable decomposition of $\rho$. Conversely a separable decomposition gives cost one. For the real case Section 5 gives real products whenever complex products exist.

### Full symmetry in arbitrary order

Append unit one-dimensional factors to reach the desired order $j$. This does not change the nuclear norm, by insertion and contraction. For a tensor $V$ on $j$ Euclidean or Hermitian spaces embed these as distinct orthogonal summands of a common space and average over the $j!$ permutations of the tensor factors. Denote the result by $S(V)$. We have
$$
 \|S(V)\|_*=\|S(V)\|_{*,\mathrm{sym}}
 =\frac{j^{j/2}}{j!}\|V\|_* .
$$
For unit vectors $z_i$ in the distinct summands the identity
$$
 S(z_1\otimes\cdots\otimes z_j)
 =\frac{1}{2^j j!}
 \sum_{\epsilon\in\{\pm1\}^j}
  \Big(\prod_i\epsilon_i\Big)
  \Big(\sum_i\epsilon_i z_i\Big)^{\otimes j}
$$
proves the upper bound even with symmetric atoms. Each vector inside the power has norm $\sqrt j$.

For the lower bound choose a norming multilinear functional $B$ of product norm one on the original spaces, by finite-dimensional duality. Use the same symmetrization on the dual, extending each argument by orthogonal projection onto its designated summand. On any unit input vectors $w_1,\ldots,w_j$ the absolute value of $S(B)$ is at most $\operatorname{per}(M)/j!$, where $M_{ab}$ is the norm of the projection of $w_a$ to summand $b$. Each row has Euclidean norm one. The [Carlen–Lieb–Loss permanent inequality](https://arxiv.org/abs/math/0508096) bounds this ratio by $j^{-j/2}$. The distinct summands give $S(B)[S(V)]=B[V]/j!$, proving the claim.

For odd $j$ incorporate the vector $(1,\ldots,1)$ of length $j$ into the first factor by tensor product. This multiplies the nuclear norm by $\sqrt j$, by the scaled isometry and its inverse on the image extended by projection. Apply $S$ and multiply by $j!/j^{(j+1)/2}$. The resulting symmetric tensor has rational entries, with both norms equal to the original norm of $U$. Its entries are nonnegative. These constructions use only polynomial-size arrays and preserve the threshold exactly.

Applying this to Section 7 at $D=4$ gives rational curves in the symmetric nuclear norm problem of degree at most two after clearing the common positive denominator. For odd orders the local dimension in the grouped construction is $O_j(k^2)$. For even orders one can instead use Section 7 directly with $D=j$ and local dimension $O_j(k)$.
