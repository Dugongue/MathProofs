# A four-basis obstruction in dimension twelve

**Abstract.** Consider the coordinate basis of $\mathbb C^{12}$ and three diagonal twists of the Fourier basis of one abelian group of order twelve. Suppose the twists have cube-root entries and the four bases are mutually unbiased. We prove that no unit vector is unbiased to all four. More quantitatively, every unit vector has an outcome in one of these measurements whose probability differs from $1/12$ by at least $2^{-56}$. The candidate vector has no restriction on its phases. The proof classifies all the allowed twists, converts four-term cancellations to linear congruences, and uses reduction in characteristic two. In particular it applies to the order-four Hadamard instance of the phased Fourier–Hadamard construction.

## 1. Setting and result

Two orthonormal bases in dimension $d$ are mutually unbiased if the squared magnitude of every cross inner product is $1/d$. A family is strongly unextendible if no single unit vector has squared overlap $1/d$ with every vector in the family.

Let $G$ be abelian of order twelve, let $F$ have columns $g\mapsto\chi(g)/\sqrt{12}$ for all characters $\chi$ of $G$, and write $I$ for the coordinate basis. Put $\omega=e^{2\pi i/3}$ and for $f:G\to\mathbb F_3$ let $D_f$ be diagonal with entries $\omega^{f(g)}$. Column permutations and column phases do not affect any claim below.

**Theorem.** Suppose

$$
I,\qquad D_{f_0}F,\qquad D_{f_1}F,\qquad D_{f_2}F
$$

are mutually unbiased. Then $G\cong\mathbb F_3\times\mathbb F_2^2$. After a common diagonal unitary and column operations the bases have the form

$$
\mathcal B_f=(I,F,D_fF,D_{-f}F).
$$

There are exactly $864$ labeled functions $f$ giving this form on the indicated group. For every unit vector $v$,

$$
\max_{B\in\mathcal B_f,\ b\in B}
\left|\,|\langle b,v\rangle|^2-\frac1{12}\right|
\ \ge\ 2^{-56}.
$$

The same bound holds for the original quartet. In particular the maximum size of a family consisting of $I$ and cubic twists of one abelian Fourier basis in dimension twelve is four, and none of its four-basis examples can occur inside a larger family of arbitrary complex mutually unbiased bases.

## 2. Classifying the twists

Call a function $f:G\to\mathbb F_3$ balanced in differences if for every $s\ne0$ each value of $f(g+s)-f(g)$ occurs four times. This is the usual perfect nonlinearity condition. The bases $F,D_fF$ are mutually unbiased exactly when $f$ is balanced in differences. Indeed the unnormalized character sums of $g\mapsto\omega^{f(g)}$ must all have magnitude $\sqrt{12}$. Expanding the squared magnitudes and applying Fourier inversion gives zero autocorrelation at each nonzero shift. A sum of twelve cube roots vanishes exactly when the three multiplicities are equal, by $1+\omega+\omega^2=0$ and the fact that $\omega$ is nonreal. The same criterion applies to two twists by taking their difference.

Write $G=\mathbb F_3\times B$ with $|B|=4$. For a balanced-in-differences function define

$$
m(x,t)=\#\{y\in B:f(x,y)=t\},\qquad A=\mathbb F_3^2.
$$

Regard $m$ as an element of the integral group ring of $A$. Multiplication is convolution, $\delta_a$ is the basis element at $a$, and the involution $*$ negates the group argument and conjugates coefficients. At $(h,t)$ the coefficient of $mm^*$ counts pairs with first-coordinate difference $h$ and function-value difference $t$. Summing over the four possible differences of the $B$ coordinates gives

$$
(mm^*)(h,t)=
\begin{cases}
16 & h\ne0,\\
12+12\,\mathbf 1_{\{t=0\}} & h=0.
\end{cases}
$$

In $\mathbb F_2[A]$ every element $w$ satisfies $w^*=w^2$ and $w^4=w$, since $2a=-a$ and $4a=a$ in $A$. Thus $mm^*=0$ modulo two implies $m^3=0$ and then $m=0$ modulo two. Also $\sum m=12$ and $\sum m^2=24$, the latter by the coefficient at zero. Each nonnegative even entry satisfies $m^2\ge2m$, so every entry is zero or two. For each $x$ there is one missing value $M(x)$, and

$$
f(x,y)=M(x)+s_x(y),\qquad s_x(y)\in\{1,-1\},
$$

where the two signs each occur twice.

For $h\ne0$, counting the two-point supports in each pair of rows gives

$$
16=4\bigl(3+\#\{x:M(x+h)-M(x)=t\}\bigr).
$$

In fact two complements of singletons in $\mathbb F_3$ intersect in two points if their missing points agree and in one otherwise. It follows that $x\mapsto M(x+h)-M(x)$ is a permutation. The unique polynomial of degree at most two representing $M$ is consequently $ax^2+bx+c$ with $a\ne0$.

Each balanced sign function on four letters determines a partition into two pairs, with three possible unordered partitions. For a nonzero translation $w$ in $B$, the number of agreements between $s_x(y+w)$ and $s_x(y)$, summed over $x,y$, must be four.

If $B=\mathbb F_2^2$, each of the three partitions is the coset partition by a distinct subgroup of order two. Translation by $w\ne0$ preserves both signs in exactly one partition and reverses them in the other two. Thus all three partitions must occur, once each. This is also sufficient. For a pure $B$ shift the preserving row gives four zeros, and each reversing row gives two occurrences of each nonzero difference. For $h\ne0$ the two rows at $x$ and $x+h$ have distinct partitions, even after translating the second by any $w$. Each ordered pair of signs then occurs once. The value $M(x+h)-M(x)$ occurs twice among the four differences, and each of the other values once. As $x$ varies, the doubled value runs through $\mathbb F_3$, giving four of each. There are $2\cdot3\cdot3=18$ choices for $M$, six assignments of the partitions and eight sign orientations. This gives $18\cdot6\cdot8=864$ functions before quotienting by equivalences.

If $B=\mathbb Z/4\mathbb Z$, the shift by two preserves the alternating partition and reverses the other two, so exactly one row is alternating. Consider $h=1$. For a fixed $w$, let $k_x$ count agreements of $s_x(y)$ and $s_{x+1}(y+w)$. Of the four differences at row $x$, precisely $k_x$ take the value $M(x+1)-M(x)$, and $(4-k_x)/2$ take each of the other two values. Since the three distinguished values are distinct, equal total counts require all three $k_x$ equal. The two comparisons involving the alternating row always give $k_x=2$. The other two rows have partitions by adjacent pairs, which are translates of one another. Choosing $w$ to align them gives either zero or four agreements. This rules out the cyclic case.

Finally apply $D_{-f_0}$ to all four bases. The remaining two twists have functions $f,g$ with $f,g,f-g$ balanced in differences. In any row their sign partitions must agree, since distinct partitions would give multiplicities $2,1,1$ for the difference. The orientations must be opposite, since equal signs give a constant difference in the row. Hence the missing-value function for $f-g$ is $M_f-M_g$. Its quadratic coefficient is nonzero, so the two nonzero quadratic coefficients of $M_f,M_g$ are opposite in $\mathbb F_3$. Thus $f+g=M_f+M_g$ is affine in $x$. The factor $\omega^{f+g}$ is a scalar times a character, which simply permutes and rephases Fourier columns. This proves the orbit assertion.

## 3. Four-term cancellation forces a dyadic solution

Assume a unit vector is unbiased to $\mathcal B_f$. By the coordinate basis its entries are $z_g/\sqrt{12}$ with $|z_g|=1$. Form the graph of $f$ in $G\times\mathbb F_3$ and give the point $(g,f(g))$ weight $z_g$. Write $W$ for the resulting group-ring element, zero off the graph. Unbiasedness to the other three bases says exactly that every unnormalized Fourier coefficient of $W$ has squared magnitude $12$, because the characters are $(g,t)\mapsto\chi(g)\omega^{jt}$ with $j\in\mathbb F_3$. Equivalently,

$$
WW^*=12\delta_0. \tag{1}
$$

For each displacement $(s,t)$ with $s\ne0$, its coefficient on the left is the sum of the four unit numbers

$$
z_{g+s}\overline{z_g}\qquad
\bigl(f(g+s)-f(g)=t\bigr).
$$

Four unit numbers of sum zero can be paired into opposite pairs. To see this, for numbers $w_1,\ldots,w_4$ write $S=\sum_i w_i$ and $P=\prod_i w_i$. The polynomial $\prod_i(X-w_i)$ has odd part $-SX^3-P\overline S X$. When $S=0$ the polynomial is even, including multiplicities of roots.

Choose one such pairing for each displacement. With $z_g=\exp(2\pi i\theta_g)$, every selected pair imposes a congruence

$$
\theta_{g+s}-\theta_g-\theta_{h+s}+\theta_h
=\tfrac12\pmod1. \tag{2}
$$

Any solution of these simultaneous congruences gives (1), since displacements $(0,t)$ with $t\ne0$ have empty support. If there is a solution then there is one in dyadic angles. Indeed, lifting the angles to the reals turns (2) into a consistent rational linear system for a fixed list of integer offsets. Gaussian elimination gives a rational solution. Its angles modulo one generate a finite cyclic subgroup of $\mathbb Q/\mathbb Z$ containing $1/2$. Project this subgroup onto its subgroup of order a power of two along its odd-order subgroup. This homomorphism fixes $1/2$, hence preserves every equation (2).

We may therefore suppose all weights are powers of a single primitive $2^k$-th root $\zeta$, $k\ge1$. The reduction is made only after choosing the pairings. No assumption on the original phases has been used.

## 4. A contradiction in the projected group ring

Forget the $B$ coordinate in $G\times\mathbb F_3$ and project the weights to $A=\mathbb F_3^2$, adding weights in each fiber. The image $U$ of $W$ has coefficients in $R=\mathbb Z[\zeta]$. It satisfies

$$
UU^*=12\delta_0, \tag{3}
$$

since a group homomorphism induces a ring map commuting with $*$. Each coefficient is zero or a sum of two roots, by Section 2.

**Divisibility.** Every coefficient of $U$ lies in $2R$. Here are details to account for ramification. Put $\pi=1-\zeta$ and $e=2^{k-1}$. The minimal polynomial $X^e+1$ is irreducible by the Eisenstein criterion after translation by one. Thus $R/(\pi)=\mathbb F_2$. Factoring $X^e+1$ at $X=1$ gives $2$ as a product of $e$ factors $1-\zeta^j$ for odd $j$ modulo $2^k$. Each is an associate of $\pi$, by the geometric series identity in both directions using the inverse of $j$ modulo $2^k$. In particular $2R=\pi^e R$ and $\bar\pi$ is an associate of $\pi$.

If divisibility fails, take the largest $t<e$ such that $U=\pi^t V$ coefficientwise in $R[A]$. Then $V$ is nonzero modulo $\pi$ and

$$
VV^*=\frac{12}{(\pi\bar\pi)^t}\delta_0
$$

is zero modulo $\pi$ because $2e-2t>0$. As in Section 2 this gives $V^3=0$ and $V^4=V$ after reduction, a contradiction.

If two roots $\alpha,\beta$ in a fiber satisfy $\alpha+\beta\in 2R$, then $\beta=\pm\alpha$. Otherwise $(\alpha+\beta)/2$ is a nonzero algebraic integer all of whose conjugates have absolute value strictly less than one, contradicting the nonzero integer absolute norm. Thus $T=U/2$ has coefficients zero or powers of $\zeta$, and (3) gives $TT^*=3\delta_0$. Exactly three coefficients of $T$ are nonzero.

Choose two distinct points of this three-point support and let $a$ be their difference. There are either one or three ordered pairs of support points of difference $a$. Indeed $a$ has order three, so two such pairs on three points necessarily form a chain completing an entire three-cycle. The coefficient of $TT^*$ at $a$ is a sum of an odd number of powers of $\zeta$. All reduce to one modulo $\pi$, so this coefficient cannot vanish. This contradicts $TT^*=3\delta_0$ and proves strong unextendibility.

## 5. Quantitative stability

First suppose the vector is flat in the coordinate basis. Write $\eta$ for the maximum probability deviation from $1/12$ in the other three bases. Fourier inversion gives an upper bound $\varepsilon=144\eta$ on the magnitude of every nonidentity coefficient of $WW^*$, since a measurement probability is a squared unnormalized Fourier magnitude divided by $144$.

If four unit numbers have sum $S$ with $|S|\le\varepsilon<1/2$, they can be paired so that each pair sum has magnitude at most $\varepsilon+\sqrt{2\varepsilon}$. In fact, evaluating the polynomial of Section 3 at $-w_1$ and $w_1$ gives

$$
2\prod_{j=2}^4|w_1+w_j|\le4\varepsilon.
$$

At least one of the three factors is at least one. Otherwise all three real parts $\operatorname{Re}(\overline{w_1}w_j)$ are below $-1/2$, contrary to $|S|<1/2$. Thus one factor is at most $\sqrt{2\varepsilon}$ and the remaining pair has the claimed bound. Since $|1+e^{2\pi ix}|\ge4\,\operatorname{dist}(x,1/2+\mathbb Z)$, the chosen pairings give (2) with each error modulo one at most

$$
\delta=(\varepsilon+\sqrt{2\varepsilon})/4\le\sqrt{\varepsilon/2}.
$$

We now show that errors this small would force exact consistency if $\eta<2^{-51}$. Let $C$ be the integer matrix of the selected congruences. Every row sums to zero, so its rank $r$ is at most eleven. Every row has Euclidean norm at most $\sqrt8$, since it has two positive and two negative unit occurrences before combining coincident coordinates. By Hadamard's determinant inequality all $r$-rowed square minors have magnitude at most $M=2^{17}$. Choose $r$ independent rows and $r$ columns on which the determinant has absolute value $D\ge1$. The rows are nonzero because a pair involves distinct starting points and a nonzero shift.

Lift the approximate equations to $C\theta=b+e'$ with each entry of $b$ a half-integer congruent to $1/2$ modulo one and $|e'_i|\le\delta$. Adjust only the selected $r$ angles so the chosen rows become exact with these same right-hand sides $b_i$. Each row is a combination of the chosen rows with coefficients of the form $m_i/D$, $|m_i|\le M$, by Cramer's rule applied on the selected columns. Consequently its new residual belongs to $(1/(2D))\mathbb Z$ and has magnitude at most

$$
(1+rM/D)\delta.
$$

Indeed its change is the same combination of the negatives of the original errors on the chosen rows. If $\eta<2^{-51}$ then $\varepsilon<2^{-43}$ and $\delta<2^{-22}$. This yields $2(D+rM)\delta\le 24M\delta<1$. All the new residuals must therefore vanish. Sections 3 and 4 ruled out any exact solution. Every flat vector consequently has $\eta\ge2^{-51}$.

For a general unit vector let $\gamma$ be its maximum deviation over all four bases. Replace its coordinate magnitudes by $1/\sqrt{12}$, retaining the phases and choosing arbitrary phases at zeros. Each magnitude changes by at most $\sqrt{12}\gamma$ by factoring the difference of squares. The Euclidean displacement is at most $12\gamma$. Every outcome probability changes by at most twice that displacement, by Cauchy–Schwarz and the unit norms. The resulting flat vector has $\eta\le25\gamma$. Hence $\gamma\ge2^{-51}/25>2^{-56}$, proving the theorem.

## 6. An example and the boundary of the result

Take $G=\mathbb F_3\times\mathbb F_2^2$ and label the four elements of the second factor by $0,1,2,\infty$ in any order. Put

$$
f(x,y)=xy-y^2/4\quad(y\in\mathbb F_3),
\qquad f(x,\infty)=x^2.
$$

In the finite field the first expression equals $x^2-(x-y/2)^2$. Each row therefore takes $x^2$ on $\{\infty,2x\}$ and $x^2-1$ on the complementary pair. The missing value is $x^2+1$ and the three partitions are distinct. Section 2 verifies the construction, and the theorem rules out every additional unbiased vector.

This is the $q=3$ instance of the phased Fourier–Hadamard construction of [Cárdenes Wuttig and Tindall, Eq. (15)](https://arxiv.org/abs/2609.40311), with the Walsh matrix as the order-four Hadamard matrix. The same paper reports **five** mutually unbiased bases in dimension twelve using a different phase construction. Our obstruction therefore distinguishes two constructions in the same dimension. For the broader context see [McNulty and Weigert's review](https://arxiv.org/abs/2410.23997) and the [survey of relative difference sets and bent functions](https://arxiv.org/abs/1401.3294). Recent work on extension questions includes [Sun](https://arxiv.org/abs/2610.12180) and [Yang, Liu, Li and Deng on dimension ten](https://arxiv.org/abs/2611.21188). None of those extension results is required here.

The argument does not determine the unrestricted maximum in dimension twelve or other composite dimensions. The reduction to opposite pairs uses the exact fourfold difference counts of this Fourier configuration. General families need not have that structure.
