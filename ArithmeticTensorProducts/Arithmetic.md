# A six-copy integral diagonal and a finite formula for local growth

The patching proof of [Ganz, §12.6](https://hexagonmath.org/pdf/2612.03148v1) for subrank uses an available global diagonal. We construct it from flattenings alone, then combine localization with the simultaneous column geometry of [Tomov, §4](https://hexagonmath.org/pdf/2612.06018v1).

Use three-tensors on finite free modules. A restriction applies three linear maps. Write $Q_R$ for the largest size of a unit diagonal obtainable over $R$, zero if no positive size works. Powers group corresponding slots. Write $\widetilde Q_R$ for the supremum over positive integers $n$ of $Q_R(T^{\otimes n})^{1/n}$.

## Theorem 1. A bounded test for activation

For any integral three-tensor $T$ the following are equivalent.

1. Every flattening has rank at least two modulo every prime.
2. $Q_{\mathbb Z}(T^{\otimes 6})\ge2$.
3. Some power has integral subrank greater than one.

Thus the gcd of the two-rowed minors in each flattening decides whether the integral rate exceeds one.

**Proof.** A flattening of rank at most one stays of rank at most one in every power over that field. This gives necessity.

View $T$ as a trilinear form on covectors. The content is the gcd of the entries. A tensor with content one takes the value one on some tuple of integral covectors. Indeed the first Smith factor of its first flattening is one, so some integral linear combination of its slices has content one, by unimodular row and column changes. Repeat on the remaining slots. The argument applies on any free direct summands.

For each of the six nonconstant triples in $\{0,1\}^3$ reserve one copy. In that copy choose three covectors for the repeated symbol giving value one. Fix its covectors in the two repeated positions. In the singleton position restrict the domain to the kernel of the resulting scalar functional. This kernel is a direct summand of codimension one since the repeated triple gives one. The restriction of the trilinear form to this kernel in just that position has content one. Indeed modulo any prime the corresponding flattening loses at most one rank and so remains nonzero. Choose three covectors for the singleton symbol giving one under this restriction. Now both constant triples evaluate to one and the reserved triple evaluates to zero.

For each slot and each symbol tensor its chosen covectors across the six copies. The two resulting rows in each slot give the desired diagonal, since each nonconstant entry has its own zero factor. ∎

## Theorem 2. Localization without a diagonal hypothesis

For every integral three-tensor and every localization $R=\mathbb Z[S^{-1}]$ obtained by inverting primes,

$$
\widetilde Q_R(T)=\inf_{\mathfrak m\ \mathrm{maximal}}\widetilde Q_{R_{\mathfrak m}}(T).
$$

The supremum defining the rate is a limit. If the content is a nonunit the rate is zero. Otherwise it is one precisely when some residue flattening has rank one. For a field the residue field here is the field itself.

**Proof.** The content and six-copy arguments work over any such principal ideal domain using Smith form and maximal ideals. Nonunit content forces zero in every power globally and at a maximal ideal containing the content. Unit content gives a unit scalar in every power and hence the limit by superadditivity of logarithms. A residue flattening of rank one bounds subrank by one locally and globally. In the remaining case the sixth power supplies a diagonal of size two.

Choose any positive number $z$ strictly below the infimum. At every maximal ideal some power $k$ gives a diagonal of size greater than $z^k$ locally. Clearing denominators gives globally the same diagonal times a scalar outside that ideal. The scalars generate the unit ideal, so a finite subcollection suffices, say $b$ certificates. Take a common multiple $K$ of their exponents and raise each certificate to the corresponding power. Truncation gives a common size $r>z^K$ and the powered scalars still generate the unit ideal. For every $j$ their further $j$th powers still do so. Take $6\lceil\log_2 b\rceil$ extra copies for a diagonal of size $b$. It supplies separate blocks of $T^{\otimes jK}$, one per certificate. Map their diagonals to the same $r^j$ positions, multiplying one map per block by the corresponding Bézout coefficient. This gives a unit diagonal of size $r^j$. Taking roots and letting $j$ grow proves the lower bound. Extension of maps proves the upper bound. ∎

## Theorem 3. A finite formula for all mixed integral growth rates

Let $T_j=\sum_{e\in E_j}u_e\otimes e_e\otimes v_e$ be integral lists with independent standard middle labels. For every noninverted prime $p$ take outside column ranks $A,B$ modulo $p$ separately in each list, removing terms with either column zero. Also use $p=0$ to mean rational ranks. Write

$$
h_{jp}(t)=\min_{S\subseteq E_j}\{A(S)+t B(E_j\setminus S)\}
=\sum_i\min(a_i,t b_i),\quad
F_{jp}(s)=\sum_i a_i^s b_i^{1-s}.
$$

The pairs in the sum are obtained by taking $b_i$ equal to each slope drop and $a_i$ equal to the drop times its breakpoint. Empty lists give zero functions. For positive integers $m_j$ one has

$$
\widetilde Q_R\left(\bigotimes_j T_j^{\otimes m_j}\right)
=\min_{p,\ 0\le s\le1}\prod_j F_{jp}(s)^{m_j}.
$$

Only zero and the noninverted prime divisors of nonzero minors of the individual outside matrices need be used. In particular no minors of product matrices enter the formula.

**Proof.** At any one prime the local subrank of a list equals the largest number of labels simultaneously independent on both sides in the residue field. Indeed, such columns have left inverses locally by unit minors. Conversely a cut into $S$ and its complement covers the tensor by a first space of dimension $A(S)$ and a last space of dimension $B(E\setminus S)$ after reduction. Contracting a restricted diagonal in the middle with all ones yields a matrix of rank at most the sum. Edmonds' matroid intersection theorem identifies the minimum sum with the common independence number. This also works rationally and for all products, which remain lists.

We give the product argument to address the potential for new bad minors in powers. Suppress $j,p$. Largest minimizing sets for $h(t)$ are nested. Indeed minimizers are closed under union by submodularity, and for $s<t$ the costs of $X\cap Y$ at $s$ and $X\cup Y$ at $t$ sum to at most the cost of $X$ at $s$ plus that of $Y$ at $t$ by submodularity and monotonicity of $B$. Apply this to largest minimizers. On open linearity intervals the minimizing sets are constant by affinity. They run from empty to full since zero columns were removed.

On each successive difference block quotient the first columns by the span of earlier blocks and the last by that of later blocks. Their ranks are precisely $a_i,b_i$ by equating the two costs at the switch. For their local ranks $A_i,B_i$ on block $D_i$, testing the earlier set enlarged by $X\subseteq D_i$ at that switch gives

$$
A_i(X)/a_i+B_i(D_i\setminus X)/b_i\ge1.
$$

By Edmonds' polymatroid intersection theorem for these normalized rank functions there is a common feasible probability vector $w_i$. By the matroid base polytope theorem $a_i w_i,b_i w_i$ are inclusion probabilities of random bases on their respective sides.

In any product block let $a,b$ be products of the corresponding dimensions and $w$ the product distribution. Independent choices of bases give product bases in the graded spaces with inclusion probabilities $aw,bw$. Thus the two local ranks on any subset are at least its mass times the respective dimension. Choose complements splitting the filtrations. First columns have components only in coordinatewise earlier or equal blocks and last columns in later or equal blocks. Lifting independent columns of the own-block projections gives independence across blocks by triangularity in a linear extension. Consequently the cost of any subset at $t$ is at least the sum of $\min(a,tb)$ over product blocks. Equality holds by choosing all blocks with $a/b\le t$, a down-set whose complement is an up-set, so the relevant spans fit within the corresponding sums of dimensions.

Hence $F$ multiplies under products, and at power $n$ the local subrank is the sum of the minima of the two products over words. It is at most $F(s)^n$ for every $s$. For a nonempty profile choose a minimizer $s$ and sample independent letters with probabilities $a_i^s b_i^{1-s}/F(s)$. Writing $L$ for the sum of the log ratios, the subrank divided by $F(s)^n$ is the expectation of $\min(e^{(1-s)L},e^{-sL})$. The mean per step is zero inside, nonnegative at zero and nonpositive at one, by differentiation. By the law of large numbers for every $\epsilon>0$ the integrand is at least $e^{-n\epsilon}$ with probability tending to one. This proves the local rate. Empty profiles are immediate.

Theorem 2 now applies. Rational subrank bounds every local one above by extension, and outside the indicated primes all individual ranks agree with rational ranks. This proves the finite formula, including when all primes are inverted. ∎

## Theorem 4. Exact programming of simultaneous prime tests

Choose a finite nonempty set of primes $P$ and a finite collection of types $j$. At each $j,p$ prescribe any nonempty finite list of positive integer pairs $(a,b)$. There are integral tensors $T_j$ such that for every nonempty word of types, its grouped product has integral subrank exactly

$$
\min_{p\in P}\ \sum_{\text{one pair per position at }p}
\min\left(\prod a,\prod b\right).
$$

The same formula holds after inverting any primes leaving at least one member of $P$ noninvertible, deleting the inverted primes from the minimum. This realizes simultaneous tests in every finite degree, with no asymptotic loss.

**Proof.** For a pair take the rectangle $\sum_{i=1}^a\sum_{l=1}^b e_i\otimes e_{il}\otimes e_l$. For each type take a direct sum over primes and their prescribed pairs, multiplying each rectangle at $p$ by $d_p=\prod_{q\in P\setminus\{p\}}q$. In a product, each combination of summands is a rectangle with multiplied dimensions and scalar. A rectangle restricts to the smaller dimension by selecting a matching. For a direct sum of rectangles over a field the sum of these smaller dimensions is also an upper bound by the two-space cover argument.

Reducing modulo any surviving $p$ retains just the summands using that prime throughout, proving the upper bound. For the lower bound keep the constant-prime summands for each surviving prime and discard all others. At each such prime the matching construction gives the common minimum size times the scalar $d_p^n$ for word length $n$. These scalars generate the unit ideal after the inversions. Merge the separate blocks using Bézout coefficients in one slot as before. ∎

For example any finite family of nonempty sets of types can be used as coverage requirements. Assign one prime to each set and one square pair of side two to a type belonging to that set, side one otherwise. The exact subrank of a word is two raised to the smallest number of visits to any required set. A single visit to every set therefore suffices for activation and missing any set prevents it even in all powers.

## Theorem 5. Sharp comparison against all auxiliary lists

For integral lists $X,Y$ of unit content, the largest constant $c$ for which

$$
\widetilde Q_{\mathbb Z}(X\otimes Z)\ge c\,\widetilde Q_{\mathbb Z}(Y\otimes Z)
$$

for **all integral lists** $Z$ is

$$
c=\min_{p,\ 0\le s\le1} F_{Xp}(s)/F_{Yp}(s).
$$

The same finite prime test as in Theorem 3 suffices. In fact the bound can be approached using a direct sum of a single rectangle and a scalar times a unit diagonal.

**Proof.** All denominator functions are positive by unit content. Theorem 3 gives the lower bound by pointwise multiplication. For sharpness choose a minimizing prime and parameter $s_0$. A generic rational profile can be tested at any ordinary prime outside the finite exceptional set, so take an ordinary prime $p$. Write $g(s)=\log F_{Yp}(s)$. This function is convex since its second derivative is the variance of the log ratios with probabilities proportional to the summands. Thus $g(s)-s g'(s_0)$ is minimized at $s_0$, including for endpoint choices.

Take a rectangle of dimensions $a,b$ with $a/b$ tending to $\exp(-g'(s_0))$ along positive rationals. To it add a direct summand $p\Delta_M$. At $p$ this leaves the rectangle alone. Everywhere else the auxiliary function is $b(a/b)^s+M$, since direct sums separate in the cut minimum. As the functions of both input lists are at least one everywhere, taking $M$ sufficiently large for each rectangle forces both arithmetic minima to occur at $p$. Cancel $b$ from their ratio. Uniform convergence on the parameter interval gives the limiting ratio

$$
\frac{\min_s F_{Xp}(s)e^{-s g'(s_0)}}
{F_{Yp}(s_0)e^{-s_0 g'(s_0)}}.
$$

Evaluating the numerator at $s_0$ bounds this above by the claimed constant. This proves sharpness. ∎
