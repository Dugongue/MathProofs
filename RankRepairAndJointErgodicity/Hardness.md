# The descriptive complexity of the joint ergodicity classification

Fix $\ell\ge 2$. Give tuples $a=(a_1,\ldots,a_\ell)$ of integer sequences the product topology, so finite initial segments are discrete. We study the equivalence in [Borys Kuca, *Joint ergodicity – 40 years on*, Definitions 1.10 and 4.1–4.2, Problem 17](https://arxiv.org/pdf/2603.18974#page=34).

On a probability space with commuting invertible measure-preserving transformations $T_1,\ldots,T_\ell$, write $U_i(n)=T_i^{a_i(n)}$, using the same notation for the actions on functions. All limits below use the uniform average over $1\le n\le N$ as $N\to\infty$, with convergence in $L^2$ and bounded test functions.

* Joint ergodicity $J$ means that the averages of $\prod_i U_i(n)f_i$ converge to $\prod_i\int f_i$ for every tuple of tests.
* The condition $B$ requires two things. On the product probability space the averages of $(\bigotimes_i U_i(n))F$ must converge to $\int F$ for every test $F$. On the original space the averages of $U_i(n)U_j(n)^{-1}f$ must converge to $\int f$ for every test $f$ and every pair $i\ne j$.

Let $\mathcal E_\ell$ consist of the tuples for which $J\Leftrightarrow B$ on **every** such system. The equivalence is tested separately on each system. A tuple may belong to the class even when both conditions fail on many systems.

**Theorem.** The class $\mathcal E_\ell$ is complete coanalytic ($\boldsymbol\Pi^1_1$-complete) under continuous reductions from zero-dimensional Polish spaces. In particular it is not Borel. Given any fixed positive integer envelope $g(n)\to\infty$, the same conclusion holds for the subset satisfying

$$
1\le a_i(n)\le g(n),\qquad a_i(n)\longrightarrow+\infty
$$

in every coordinate. For $\ell=1$ the equivalence is automatic.

The set of well-founded trees on the natural numbers is complete coanalytic. This follows by taking complements in [Kechris, *Classical Descriptive Set Theory*, Theorem 27.1](https://doi.org/10.1007/978-1-4612-4190-4). A tree is a prefix-closed subset of $\mathbb N^{<\mathbb N}$, with the topology of pointwise convergence of membership bits. It is well-founded if there is no infinite sequence all of whose prefixes belong to the tree. We will turn a tree continuously into a tuple in $\mathcal E_\ell$ exactly when the tree is well-founded.

The key distinction is between weak and strong convergence. On an infinite branch we arrange weak cancellation of averages of one difference while keeping their norms large. Long independent averages in the other direction turn this weak cancellation into joint ergodicity.

## 1. The coanalytic upper bound

Use the full shift $\Omega=(\{0,1\}^\ell)^{\mathbb Z^\ell}$ with the coordinate shifts and any shift-invariant probability law. These laws form a compact metrizable space in the weak topology. For each law the tests in $J$ and $B$ can be restricted to cylinder indicators, using products of cylinder indicators on separate copies in the product test. Indeed finite cylinder functions are dense, bounded functions admit $L^2$ approximations with their sup norms bounded, and a telescoping expansion controls errors in a product. For each test the squared error at each fixed $N$ is continuous in the law and the sequence tuple, as it is built from finitely many cylinder probabilities and finitely many values of the sequences. Convergence for all these tests is Borel.

If the equivalence fails on any system, some tuple of indicator tests witnesses the failure, by linearity and bounded approximation. In the product test use rectangles. Record the values of these at most $\ell$ indicators along the $\mathbb Z^\ell$-orbits as the tracks of a point of $\Omega$, padding unused tracks with zeros. The resulting factor preserves the failure at the origin, and the successful condition descends by pullback. Thus the complement of $\mathcal E_\ell$ is precisely the projection of the Borel set of pairs of tuples and shift laws on which the tests disagree. The extra envelope and divergence requirements are Borel as well. Restricting to standard probability spaces gives the same classification, since the shift counterexamples are standard.

## 2. Frequencies assigned to tree nodes

Write $\mathbb T=\mathbb R/\mathbb Z$, $e(t)=\exp(2\pi i t)$ and $\widehat\nu(\alpha)=\sum_n\nu(n)e(n\alpha)$ for a finite probability law on integers. Use distance modulo one.

Enumerate all nonempty finite sequences as $s_1,s_2,\ldots$ with every proper nonempty prefix before its extensions, for example by increasing length plus sum of entries with ties broken lexicographically. Let $h_j=|s_j|$, $B_j=2^{h_j}$. At node $s_j$ give each binary string $b$ of length $h_j$ a distinct digit position. For $i=1,\ldots,B_j$ in lexicographic order, set

$$
L_0=0,\qquad p_{j,b}=5L_{j-1}+j+8+3i,\qquad
L_j=\max_b p_{j,b},\qquad q_j=2^{L_j},\qquad q_0=1 .
$$

The weight at this position is $w_{j,b}=2^{-p_{j,b}}$. For each $s_j,b$ sum along corresponding nonempty prefixes to obtain

$$
c_{j,b}=\sum_{r=1}^{h_j} w_{i(r),b|r},
\qquad s_{i(r)}=s_j|r .
$$

All centers are on the grid $\Gamma_j=q_j^{-1}\mathbb Z/\mathbb Z$. The sum of every weight in all blocks after $j$ is at most

$$
\eta_j=2^{-j}q_j^{-5},
$$

since their exponents are distinct integers greater than $5L_j+j$.

The $3^{B_j}$ sums

$$
\beta_j(\epsilon)=\sum_b \epsilon_b c_{j,b},
\qquad \epsilon_b\in\{-1,0,1\},
$$

are distinct even modulo $\Gamma_{j-1}$. In the difference of two sums all earlier blocks disappear modulo this grid. The current digits have coefficients of magnitude at most two. The first nonzero term is larger in absolute value than the sum of all subsequent magnitudes, by the geometric ratio $1/8$. Also the entire difference in the current block has absolute value less than $1/(2q_{j-1})$. This proves the property. In particular every nonempty sum lies at distance at least $1/q_j$ from the previous grid.

## 3. Finite laws and their peaks

Let $Q_j=q_j^4$ and $\varepsilon_b=(-1)^{b_{h_j}}$. Put

$$
\nu_j(n)=\frac1{Q_j}\prod_{b\in\{0,1\}^{h_j}}
  \big(1+\varepsilon_b\cos(2\pi n c_{j,b})\big),
\qquad 0\le n<Q_j ,
$$

and zero elsewhere. This is a probability law. In the expansion of the product the frequencies are the distinct sums $\beta_j(\epsilon)$ with coefficients

$$
A_j(\epsilon)=2^{-|\operatorname{supp}\epsilon|}
\prod_{b\in\operatorname{supp}\epsilon}\varepsilon_b .
$$

All nonzero frequencies average to zero over $Q_j$ consecutive integers. The factors are nonnegative, and the constant coefficient is one. By symmetry under $\epsilon\mapsto-\epsilon$ the transform at $\beta_j(\epsilon)$ equals $A_j(\epsilon)$ exactly. At every other point of $\Gamma_j$ the transform is zero.

The sum of the absolute coefficients is $2^{B_j}\le q_j$. The normalized geometric sum of length $Q_j$ at a frequency of distance at least $1/(4q_j)$ from zero has modulus at most $2q_j/Q_j$. Consequently, at any point $\alpha$, the total contribution from all peaks except a possible single peak within $1/(4q_j)$ of $\alpha$ is at most $2/q_j^2$ in modulus. That single contribution has modulus at most the absolute coefficient of the peak. Also $\widehat\nu_j$ is $2\pi Q_j$-Lipschitz by its probability formula.

For a tree $\mathcal T$ use the following law of an integer $d$ at stage $j$.

* If $s_j\in\mathcal T$, use $\nu_j$.
* Otherwise use the uniform law on $\{1,\ldots,j\}$.

Write $\lambda_j$ for this choice. We first analyze the laws themselves and then pass to ordinary Cesàro averages.

### Well-founded trees

For a well-founded tree,

$$
\widehat\lambda_j(\alpha)\longrightarrow 0
\quad\text{at every }\alpha\ne0 .
$$

The uniform stages have this property. If it failed on present nodes at a fixed nonzero point, the peak estimate would put that point within $1/(4q_j)$ of a sum of a bounded number of signed centers along an infinite subsequence. Indeed the possible contributing coefficient must stay bounded away from zero, while each extra term halves it.

From those nodes take a subsequence having a common prefix $s$ with the next entry tending to infinity. To see that such a subsequence exists, descend to a child with infinitely many extensions in the list as long as possible. Continuing forever would give a branch. At the stopping prefix each child has finitely many extensions in the list, and one can take distinct children with indices tending to infinity.

The enumeration indices of these children tend to infinity. From the first such child onward the total of all possible later weights, including that child's block, tends to zero. Each center on the subsequence thus approaches the finite set of binary-label centers at $s$, with center zero for the empty prefix. The original point must be a bounded signed sum of members of this finite set, hence dyadic. But every fixed nonzero dyadic point belongs to $\Gamma_{j-1}$ eventually and is then a nonpeak grid point of $\widehat\nu_j$. This contradiction proves the assertion.

### A branch and a continuous measure

Suppose $x$ is an infinite branch. For an infinite string of independent fair bits $b$, let

$$
\alpha(x,b)=\sum_{r\ge1}w_{i(r),b|r},\qquad s_{i(r)}=x|r .
$$

Give this sum an independent uniform sign and let $\mu$ be its law on the circle. This is a symmetric nonatomic measure. At the first differing label prefix the two truncated sums are distinct on the current grid and subsequent tails have total difference less than one grid step. Thus the unsigned map is injective and its law is nonatomic.

For each fixed $k\ge1$ let $\alpha_1,\ldots,\alpha_k$ be independent with law $\mu$ and put $\alpha=\sum_i\alpha_i$. Then $\alpha\ne0$ almost surely by conditioning on the last draw. We claim that for every fixed integrable function $F$ of these draws,

$$
\int F(\alpha_1,\ldots,\alpha_k)\widehat\lambda_j(\alpha)\,d\mu^k
\longrightarrow0. \tag{1}
$$

On stages whose node is absent the pointwise convergence holds at every nonzero point. On present nodes off the branch, none of the draws has a digit in block $j$. Thus their sum is within $k\eta_j$ of $\Gamma_{j-1}$. Every nonzero peak lies at least $1/q_j$ from that grid. For sufficiently large $j$ the point is outside all those peak neighborhoods, and since $\alpha\ne0$ it also stays outside the shrinking neighborhood of zero eventually. The peak estimate proves convergence off the branch. This use of the **current** digit block allows arbitrary cancellation in the earlier blocks.

On the branch, the $k$ binary strings almost surely have distinct prefixes for all sufficiently large depths $h_j$. Their signed truncated sum is then a peak with coefficient

$$
2^{-k}\prod_{i=1}^k(-1)^{b^{(i)}_{h_j}} .
$$

The independent signs chosen for the frequencies do not affect this coefficient. The difference between the transform at $\alpha$ and that coefficient is at most $2\pi Q_j k\eta_j$, which tends to zero. After lifting $F$ to the bit and sign space, its integral against the displayed product tends to zero by approximation in $L^1$ by functions of the signs and finitely many initial bits. The later bits are independent and the product has mean zero. Dominated convergence for the approximation error proves (1).

At the same time, the case $k=1$ gives

$$
\int |\widehat\lambda_j(\alpha)|^2\,d\mu(\alpha)
\longrightarrow \tfrac14
\quad\text{along the branch stages}. \tag{2}
$$

## 4. The two time coordinates

Use at stage $j$ the times $(m,m+d)$ with $m$ uniform on $\{j+1,\ldots,2j\}$ and $d$ independent of $m$ with law $\lambda_j$. If $\ell>2$, append $\ell-2$ independent uniform times from $\{j+1,\ldots,2j\}$. A stage average means expectation with respect to this finite law.

In the well-founded case, suppose first that all $T_i$ are ergodic. The spectral theorem and the pointwise Fourier convergence above give

$$
\sum_d\lambda_j(d)\,T_2^{\pm d}g\longrightarrow\int g
\quad\text{in }L^2 .
$$

Indeed the spectral measure of the centered part gives no mass to frequency zero. In the joint average take the $d$-average first. Its error after multiplication by $T_1^m f$ has norm at most $\|f\|_\infty$ times the preceding error for $g$. The usual mean ergodic theorem on $T_1$ now gives the two desired means, since shifting a whole interval does not change the norm of its centered average. Independent additional coordinates contribute their own ergodic averages, bounded in sup norm. The same argument on simple tensors gives the product condition by density and contractivity. For the first two difference tests average $T_2^{\pm d}$ first and then use that every remaining transformation preserves constants and norms. For differences involving an additional coordinate average that independent coordinate first. Thus both $J$ and $B$ hold for the stage averages. If any $T_i$ is nonergodic, a nonconstant invariant indicator in its slot alone rules out both $J$ and the product condition for any choice of times.

## 5. On a branch the difference fails but joint ergodicity holds

Use the stationary real centered Gaussian shift $T$ with covariance

$$
\rho(h)=\int e(h\alpha)\,d\mu(\alpha).
$$

More explicitly, take the coordinate variables $X_i$, $i\in\mathbb Z$, of a Gaussian process with $\mathbb E X_iX_j=\rho(i-j)$ and $T X_i=X_{i+1}$. These finite covariance matrices are real and positive semidefinite by symmetry and integration of squared absolute values. The consistent Gaussian laws define a shift-invariant probability by the extension theorem. See also [El Abdalaoui and Lemańczyk on Gaussian systems](https://arxiv.org/pdf/0903.0503#page=15). Use this same invertible transformation in all slots.

The difference of the second and first times is $d$. By (2),

$$
\left\|\sum_d\lambda_j(d)T^d X_0\right\|_2^2
=\int|\widehat\lambda_j|^2\,d\mu\longrightarrow\tfrac14
$$

along branch stages, although $X_0$ has mean zero. If convergence held for all bounded inputs it would extend to $X_0$ by truncation, since the operators are contractions. Thus $B$ fails.

For $J$ we prove for all bounded $f,g$ that

$$
\mathbb E_{m,d}\, T^m(f\cdot T^d g)
\longrightarrow \mathbb E f\,\mathbb E g
\quad\text{in }L^2 . \tag{3}
$$

Expectations without subscripts use the Gaussian law. First take $f=\exp(iY)$ and $g=\exp(iZ)$ for real finite linear combinations $Y,Z$ of the process coordinates. Set $W_d=Y+T^d Z$ and $H_d=\exp(iW_d)$. The Gaussian characteristic function gives

$$
\mathbb E H_d=\mathbb E f\,\mathbb E g\,\exp(-c_d),
\qquad c_d=\mathbb E(Y\cdot T^d Z).
$$

Here $c_d$ is a fixed linear combination of terms $\rho(d+r)$. For each positive integer $k$, the average of $c_d^k$ over $\lambda_j$ tends to zero. Expand the power, write each covariance as a Fourier integral, and apply (1) with $F=\prod_i e(r_i\alpha_i)$ in each term. Since $c_d$ is uniformly bounded, the exponential series proves that $\mathbb E_d\mathbb E H_d\to\mathbb E f\,\mathbb E g$.

It remains to control the centered averages uniformly in $d$. For any integer $u$ and independent uniform times in the same interval,

$$
\mathbb E_{m,m'}|\rho(m-m'+u)|^2
\le \iint\left|\frac1j\sum_{m=1}^j e(m(\alpha-\beta))\right|^2
\,d\mu(\alpha)d\mu(\beta)\longrightarrow0.
$$

The inequality drops a factor of modulus one from the integral. The diagonal has measure zero, so dominated convergence applies. This bound is uniform in $u$ and also bounds the mean of absolute values after taking a square root.

For $h=m-m'$ the Gaussian formula yields

$$
\mathbb E\big[(T^m H_d-\mathbb E H_d)\overline{(T^{m'} H_d-\mathbb E H_d)}\big]
=\exp(-\operatorname{Var} W_d)
\big(\exp(\mathbb E(W_d\cdot T^hW_d))-1\big).
$$

The variances are bounded independently of $d$. Thus the absolute value is at most a fixed constant times a finite sum of terms $|\rho(h+r)|$ and $|\rho(h\pm d+r)|$ with fixed shifts $r$. Averaging the bound just proved yields

$$
\sup_d\left\|\mathbb E_m T^m H_d-\mathbb E H_d\right\|_2
\longrightarrow 0 .
$$

This proves (3) for the phases and hence for their finite linear combinations. The latter span is dense in $L^2$ by uniqueness of Fourier transforms of finite measures on finite-dimensional marginals and density of cylinder functions. Indeed a function orthogonal to the phases defines the zero signed or complex measure on every finite marginal, hence vanishes. Approximate first $f$ with $g$ fixed and bounded, then $g$ with the first approximant fixed and bounded. The errors are uniform by the product bound in $L^2$, proving (3) for bounded inputs. Taking $g=1$ also gives ordinary ergodicity of $T$. Extra independent slots therefore contribute their means, proving $J$.

## 6. Passing from finite laws to sequences

At each $j$ there are two possible finite laws on positive integer tuples, depending on the single tree bit at $s_j$. Replace each by a rational law on its finite support with sum of absolute probability errors at most $1/j$. Use a common denominator $P_j$ for the two laws, chosen independently of the tree. Each rational law can be written as the empirical law of one ordered list of length $P_j$. Choose those lists in advance. The perturbation changes every stage average on fixed bounded inputs by $o(1)$ in $L^2$, and the same holds on the single $L^2$ test $X_0$ for the difference.

Every coordinate at stage $j$ lies between $j+1$ and $2j+Q_j$. Choose integers $R_j$ so that $g(n)\ge 2j+Q_j$ for all $n\ge R_j$. Put a finite prefix of $S_0\ge R_1$ all-one tuples at the start. Repeat the chosen list in a block of positive length $M_j$ divisible by $P_j$. With $S_j=S_{j-1}+M_j$, fix the lengths independently of the tree so that

$$
M_j\ge j S_{j-1},\qquad S_j\ge(j+1)P_{j+1},\qquad S_j\ge R_{j+1}.
$$

Concatenate these blocks. The resulting tuple obeys the prescribed envelope and tends to infinity in every coordinate. It depends continuously on the tree because each finite initial segment reads only finitely many membership bits.

For any of the tests with stage averages converging to the required limit, the averages at block endpoints converge by weighted averaging. At an intermediate index of block $j\ge2$, the contribution of the incomplete final list is bounded in norm by a fixed test-dependent constant times $P_j/S_{j-1}\le1/j$. The rest is a mixture of the preceding endpoint and whole lists from this stage. This proves convergence at all indices. Conversely at $S_j$ the preceding blocks have relative mass at most $1/(j+1)$, so the nonzero norms along the branch stages persist at those endpoints.

We have obtained both conditions, or failure of both, on every system for a well-founded tree. Every ill-founded tree gives a system with $J$ true and $B$ false. This continuous reduction and the upper bound prove the theorem.
