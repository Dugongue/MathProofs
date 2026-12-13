# An effective radical bound for arbitrary length and unequal exponent equations

Write $c_m=\binom{m-1}{2}$. All effectivity statements below assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). In particular the use of an effective exceptional set in this preprint is essential.

**Theorem 1.** Given $m\ge3$, $b\ge1$ and rational $\epsilon>0$, one can compute $C$ such that for every number field $E$ of absolute degree at most $b$ and all $z_i\in E^\times$ with $\sum_{i=1}^m z_i=0$ and no proper nonempty vanishing subsum,

$$
h([z_1:\cdots:z_m])\le
(c_m+\epsilon)(\delta_E+R_E(z))+C.
\tag{1}
$$

Here $h$ is absolute logarithmic height, $\delta_E=\log|\operatorname{disc}(E)|/[E : \mathbb Q]$, and $R_E$ sums $\log\#\kappa(v)/[E : \mathbb Q]$ over finite places at which the valuations of the coordinates are not all equal.

For primitive rational integer tuples the radical is just the log radical of the product. The bound recovers the coefficient three of the [four-term argument](../BrowkinBrzezinskiNConjectureHoldsForFourIntegers/) and gives a computable bound in every length. For $m\ge5$ it does not give the proposed coefficient $2m-5$ of [Browkin and Brzeziński](https://artefacts-discovery.researcher.life/full_text/DA-2/b4/b454fe563255359f879217a088e015db/full_text/8415a403048c5756f392b86da2303c78.pdf). We will also give a smaller coefficient on each higher-dimensional variety before exceptional-set descent.

The application is to the variable-exponent setting of [Hexagon 2612.00881](https://hexagonmath.org/2612.00881) and the [high powers construction](../HighPowersAreAdditivelyRigidAndGiveDiagonalHasseFailures/Proof.md). We allow arbitrary primes in the bases.

**Theorem 2.** Fix $m\ge3$ and a positive rational $\eta<1/c_m$. Given nonzero integer coefficients $a_i$, one can compute the complete finite list of solutions
$$
\sum_{i=1}^m a_i x_i^{n_i}=0,\qquad
x_i\in\mathbb Z,\quad |x_i|\ge2,\quad n_i\in\mathbb Z_{>0},
\quad \gcd_i(x_i)=1,\quad
\sum_i 1/n_i\le 1/c_m-\eta
$$
with no vanishing proper nonempty subsum. The bit lengths of the powered terms are at most a computable constant depending on $m,\eta$ times $1+\sum_i\log(1+|a_i|)$. In particular existence with the exponents allowed to vary belongs to NP for fixed $m,\eta$.

## 1. Logarithmic differentiation on any exceptional subvariety

Let $Y$ be any positive-dimensional geometrically integral subvariety of the projective hyperplane $\sum z_i=0$ contained in no coordinate or proper subsum hyperplane. Work over a number field $K$ of definition, enlarging it as needed. Write $f:X\to Y$ for a smooth projective resolution with reduced inverse image $\Delta$ of the coordinate boundary a simple normal crossings divisor. Put $d=\dim X$, $L=K_X+\Delta$ and $A=f^*\mathcal O(1)$.

**Claim.** For some integer $1\le w\le\binom{m-d}{2}+d-1\le c_m$ there are global sections of $L^{\otimes w}$ giving the rational map $[z_1:\cdots:z_m]$. Thus $wL-A$ has a nonzero global section.

Set $u_i=z_i/z_m$, in particular $u_m=1$. Their logarithmic differentials are sections of $\Omega^1_X(\log\Delta)$ and span its generic fiber because the $u_i$ generate the function field. The dual logarithmic tangent bundle tensored with $L$ identifies with $\Omega^{d-1}_X(\log\Delta)$. Take all wedges of $d-1$ of the logarithmic differentials, including the empty wedge if $d=1$. They give global twisted vector fields spanning generically.

In a local frame of $L$, write $D$ for any of the resulting logarithmic vector fields. For a row $a=(a_i)$ of regular functions use the row operation
$$
T_D(a)_i=D(a_i)+a_i\, (d\log u_i)(D).
$$
This is regular including at the boundary. It preserves the relation $\sum a_i u_i=0$ by differentiation. Begin with **all** constant relation rows, using a basis, and make rows by all words in these operations. Filter their span over the function field by word length.

We check that the rank grows strictly at each step until it is $m-1$. If two successive spans agree, the earlier one is stable under the operations by the product rule. Multiply its columns by $u_i$. The resulting subspace is stable under ordinary differentiation by all derivations over the constants, since the chosen vector fields span generically. A reduced row echelon basis then has constant entries. Indeed its derivatives are in the same space and have zeros at all pivots, hence vanish. The common constants are $K$ by characteristic zero and geometric integrality.

Let $R$ be the constant relation space of the $u_i$. If $b$ is a constant column annihilating that differentiated subspace after column multiplication, then for every $a\in R$ we have $\sum a_i b_i u_i=0$. Thus componentwise multiplication by $b$ preserves $R$. Since the all-ones row belongs to $R$, all powers of $b$ belong to $R$. Polynomial interpolation puts the indicator of each distinct value of $b$ in $R$. No proper subsum vanishes, so $b$ is constant across indices. This proves that the annihilator has dimension one, giving the asserted growth.

Choose independent rows in order of increasing length until reaching $m-1$, retaining a basis at each level. At length zero there is at least one row. Through length one there are at least $d+1$ independent rows, since derivatives of the ones row have last entry zero and span rank $d$ by the logarithmic differentials. Hence the sum $w$ of the chosen lengths is at most
$$
d+\sum_{j=2}^{m-1-d}j
=\binom{m-d}{2}+d-1,
$$
where the tail is empty if $m-1-d=1$. At least one positive length is necessary since the coordinate ratios are not all constant.

Take the signed maximal minors. On changing the frame of $L$ by a unit $g$, a row of length $j$ changes by a factor $g^{-j}$ plus a combination of rows of strictly smaller length, by the product rule. Those lower rows are generically spanned by the earlier selected rows, so the minors change exactly by $g^{-w}$ as rational functions and hence as regular functions on the overlap. Thus these are global sections of $L^{\otimes w}$. Their vector spans the kernel, giving the asserted map. Dividing the minors by the corresponding coordinate sections of $A$ wherever these are nonzero glues to a nonzero regular section of $wL-A$. This proves the claim.

## 2. Effective descent with the leading coefficient retained

By the claim $L$ is big since $A$ is big. Use a height presentation $L=U-V$ with $U,V$ very ample, with projective coordinates for each. Off the common zero set of the minors we have an **effective** inequality
$$
h(f(x))\le w(h_U(x)-h_V(x))+C_Y.
\tag{2}
$$
Indeed multiply the tuple of minors by all products of $w$ coordinates of $V$ and $\ell$ of $U$, retaining all entries of the tensor product. The resulting sections of $(w+\ell)U$ are restrictions of degree $w+\ell$ polynomials in the $U$ coordinates for $\ell$ sufficiently large by Serre vanishing applied to the homogeneous ideal sheaf. Search for such representations by linear algebra. The height of their evaluated tuple is exactly $h(f(x))+w h_V(x)+\ell h_U(x)$ by the Segre formula. The polynomial coefficient bound at each place gives (2) with a computable constant.

Apply Theorem A over $K$ to $(X,\Delta)$ with the big bundle $L$ itself and degree bound $b$. Use the same height presentation on both sides and a rational tolerance $0<\rho<1$ such that $c_m/(1-\rho)\le c_m+\epsilon$. Restrict to the isomorphism open of $f$ and remove the zero locus of the minors and the proper closed exceptional set supplied by Theorem A. For $y=f(x)$ on the resulting open with $E_0=K(y)$ and $[E_0:K]\le b$, this gives
$$
h(y)\le \frac{w}{1-\rho}
\big(\delta_{E_0}+R_{E_0}(y)\big)+C'_Y .
\tag{3}
$$
Indeed the reduced inverse boundary is detected by the vanishing of a coordinate of the reduction of $f(x)$ outside finitely many computable bad primes. One can spread the map and the equality of the two boundary supports out by clearing denominators in the equations, chart formulas and radical-ideal certificates, and exclude all such primes in the input to Theorem A. At every remaining place the coordinates of a locally primitive representative meet that boundary precisely when their valuations differ. Excluded primes can only decrease the count.

For $y$ given over $E$ as in the theorem, put $E'=EK$. Then $[E_0:K]\le b$ and $E_0\subset E'$. The sum of log root discriminant and truncated count cannot decrease on extension. At a counted place the loss in the normalized count is bounded by the relative different contribution, since the different exponent is at least the ramification index minus one. Also $R_{E'}\le R_E$. Finally $\delta_{E'}\le\delta_E+C_K$ effectively. Take a fixed integral generator $\alpha$ of $K$ with monic minimal polynomial $p$ over the rationals. The relative different of $E'/E$ divides the ideal generated by $p'(\alpha)$ by the monogenic order bound, since the minimal polynomial over $E$ divides $p$ integrally. Its normalized log norm is therefore bounded by the fixed normalized log norm of $p'(\alpha)$ in $K$. Thus (3) gives (1) on this open.

Start with the full hyperplane and repeat on each geometric component of the excluded closed sets in the target. They are proper since the resolution is birational and projective and the removed subsets upstairs are proper. Discard components in coordinate or proper subsum hyperplanes. At dimension zero simply bound the heights of the finitely many algebraic points. This finite descent computes a maximum for the additive constants, preserving the coefficient in (1).

For clarity, all geometric choices preceding an application of Theorem A are effective in characteristic zero. One can even search through projective equations, affine covers and morphism charts over number fields. For a resolution, smoothness, birational inverse on dense opens, boundary support and smooth transverse boundary components are checked by elimination and the Jacobian criterion after splitting the components. Existence is guaranteed by log resolution. The differential operations and generic row ranks use rational function arithmetic. To obtain the height presentation, take a high power of a fixed very ample bundle for $V$ and search for sections embedding by $L+V$, testing regularity, generation and the closed immersion by algebraic equations. For instance one may supply the inverse morphism on the projective image as part of the search. Existence follows by ample twisting. All log norm and coefficient constants may be rounded upwards. Thus this procedure needs no algorithm for the geometric slope in Theorem B of the preprint.

## 3. Unequal exponents

Let $H=\log\max_i |a_i x_i^{n_i}|$ and $W=\sum_i\log(1+|a_i|)$. The common divisor of the powered terms divides $\prod |a_i|$, since at each prime one base is a unit. Thus the projective height is at least $H-W$. The log radical is at most
$$
W+\sum_i\log|x_i|\le W+H\sum_i1/n_i.
$$
Choose a fixed positive rational $\epsilon$ with $(c_m+\epsilon)(1/c_m-\eta)<1$. Apply (1) with $b=1$. It follows that
$$
(1-(c_m+\epsilon)(1/c_m-\eta))H
\le (1+c_m+\epsilon)W+C.
$$
This gives the claimed bound and a terminating search since $n_i\log 2\le H$. For the NP assertion the certificate gives the bases and exponents. The verifier rejects excess lengths and exponents larger than a fixed linear bound in the input size before powering. Every required multiplication and subsum test is then polynomial time. The algorithm computing the fixed bound need only be run once for $m,\eta$.

## 4. A computable starting exponent over moving fields

For any fixed $m,b$ there is a computable $D_0$ such that in any signed relation of at most $m$ nonzero $D$th powers in a field of absolute degree at most $b$, for $D>D_0$ every minimal vanishing subsum has all base ratios roots of unity.

Indeed take a minimal subsum of length $s$, divide the bases by the last one and write $P=[u_1:\cdots:u_s]$ with $u_s=1$. Length two is immediate. In the other cases use (1) with $\epsilon=1$, $E=\mathbb Q(P)$ and coordinates $\pm u_i^D$. Their height is $D h(P)$, and the radical is at most $2(s-1)h(P)$ by counting the zeros and poles of each $u_i$. A primitive element for $E$ is an integer combination of the ratios with coefficients between zero and $b^2$, by avoiding the hyperplanes where two embeddings coincide. It has height at most $h(P)+\log(sb^2)$. Its primitive minimal polynomial has coefficients at most $2^b\exp(b(h(P)+\log(sb^2)))$ by Mahler measure. Multiplying the generator by the leading coefficient gives an integral generator with conjugates bounded by twice this coefficient bound by the root estimate for the original polynomial. The power basis discriminant therefore gives an effective linear bound for $\delta_E$ in $1+h(P)$. We conclude that
$$
D h(P)\le C_{m,b}(1+h(P))
$$
with a computable constant.

If a ratio is not a root of unity, $h(P)$ is bounded below by a computable positive number depending only on $b$. For height at most one enumerate the finitely many minimal polynomials by the same coefficient bound, remove zero and roots of unity by algebraic tests, and approximate the remaining positive heights until a positive lower bound is certified, using Kronecker's theorem. This computes $D_0$. In particular the threshold in the explicit diagonal threefold construction in the linked high powers proof can in principle be computed by taking $m=5,b=12$. No small numerical bound is asserted.
