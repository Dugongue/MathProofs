# A conditional fixed-parameter algorithm for the full Skolem zero set

**Status.** This is an informal deduction from the effective many-term abc inequality in [the many-term inequality note](ManyTermABC.md), hence from the claimed [OpenAI, *Vojta’s conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) and the geometric argument in that note. The arithmetic inputs are substantial. There is no claim of independent certification, priority or practical performance. [Bacik, Ouaknine and Worrell](https://arxiv.org/pdf/2507.11234) give a randomized polynomial-time algorithm at fixed order for the **bounded** Skolem problem with the search horizon in binary. Here the goal is an algorithm for all nonnegative times and repeated characteristic roots. The separate December announcement of Skolem decidability is not an input to this deduction.

## Statements

1. **A bound independent of the heights of the bases.** Consider $\sum_{i=1}^s P_i(n)\alpha_i^n$ with $\alpha_i\ne0$, polynomial degrees at most $d$ and all numbers and coefficients in a common number field of degree at most $D$. Let $H$ bound the absolute logarithmic heights of the polynomial coefficients. For $n>C(s,d,D)(1+H)$ any zero splits into cancellations within the classes of bases having root-of-unity ratios. The constant is computable. In particular, if no two distinct bases have a torsion ratio, every zero past this threshold is a simultaneous root of all $P_i$.
2. **Full Skolem problem.** Given a rational linear recurrence of order $r$ and its initial values, of total binary length $B$, one can compute the complete zero set as a finite list of indices and a finite union of arithmetic progressions. The deterministic bit complexity is at most $f(r)(B+1)^c$ for a computable function $f$ and an absolute constant $c$. In particular the decision problem is fixed-parameter tractable in the order, conditional on the stated inputs.
3. **Polynomial targets for affine dynamics.** Given an affine update on $\mathbb Q^m$, a rational starting point and a Boolean combination of polynomial equalities on the state, the hitting times are effectively ultimately periodic, allowing arbitrary Jordan blocks. The algorithm is fixed-parameter tractable in $m$ and the maximum degree of a target polynomial.
4. **Pell graphs.** In [Rigidity and universal iteration on a product of Pell curves](PellRigidity.md), the polynomial-target conclusion for an irreducible integral graph closure extends to every exponent matrix, removing the diagonalizability requirement under the stronger arithmetic input. Disconnected or crossing graphs need separate treatment.

A cutoff for all individual zeros linear in $B$ would be false with repeated roots. The sequence $u_n=n-N$ has order two and a zero at the binary input $N$. The algorithm recovers these possibly large indices by exact polynomial arithmetic.

## A uniform cancellation lemma

Take a minimal nonempty vanishing block of terms at a particular $n\ge0$, omitting terms with $P_i(n)=0$. It has length $l\ge2$. Put $p_i=P_i(n)$ for its coefficients, and normalize by one base $\alpha_1$ so $\beta_i=\alpha_i/\alpha_1$ with $\beta_1=1$. Within this proof relabel the chosen block from $1$ to $l$. Write
$$
U=h([1:\beta_2:\cdots:\beta_l]),\qquad V=\sum_{i=1}^l h(p_i),\qquad
Q=[p_1:p_2\beta_2^n: \cdots:p_l\beta_l^n].
$$
We have $V\le c_1(s,d)(1+H+\log(n+1))$ by the elementary height inequalities for sums and products, and
$$h(Q)\ge nU-V.$$
The second estimate follows by multiplying each coordinate by $p_i^{-1}$ and bounding the projective height of that multiplier vector by $V$. For $l=2$ the vanishing gives $h(Q)=0$ directly.

For $l\ge3$ let $E=\mathbb Q(\beta_i,p_i:1\le i\le l)$ and $F=\mathbb Q(Q)\subseteq E$. A finite contact prime of $Q$ lifts to a prime of $E$ where some $\beta_i$ or $p_i$ has nonzero valuation. Counting both positive and negative valuations by heights, and allowing for the normalization of the two fields, gives
$$
R_F(Q)\le 2D\left(V+\sum_i h(\beta_i)\right)\le2D(V+lU).
$$
The normalized logarithmic discriminant $\delta_F$ is at most $\delta_E$ and bounded by $c_2(s,D)(1+U+V)$. For clarity, a primitive element for $E$ can be chosen as a linear combination of the displayed generators with integer coefficients between zero and $D^2$. Each distinct pair of embeddings excludes at most one slice of the coefficient grid, so the grid cannot be covered. The height of this element is bounded by the sum of generator heights plus $\log(2sD^2)$. Multiply it by the positive leading coefficient of its primitive minimal polynomial to obtain an integral generator, increasing height to at most $D+1$ times the original height. Bound the absolute field discriminant by that of this generator and each conjugate difference by twice the product of the two maxima with one. All constants are effective.

Apply the many-term bound with tolerance one, which is applicable since this block is minimal. Together with the two-term calculation it gives
$$
nU\le c_3(s,D)(1+U+V).
$$
When some base ratio is nontorsion, $U\ge\eta(D)>0$ effectively. Indeed each $h(\beta_i)\le U$. One can enumerate a finite superset of degree-at-most-$D$ algebraic numbers of height at most one by bounding the coefficients of their primitive minimal polynomials. Discard zero and roots of unity and take positive certified lower bounds for the remaining heights, using Kronecker’s theorem and approximations. Include one in the minimum. Therefore
$$
n\le c_4(s,d,D)(1+H+\log(n+1)).
$$
Since $\log(n+1)\le\sqrt n$ on nonnegative integers, the last term is absorbed for $n>4c_4^2$. Increasing the computable constant yields item 1 after partitioning all nonzero terms at a zero into minimal blocks. The estimate works uniformly also when the coefficients specialize to zero in some positions.

## From a recurrence to the bounded and algebraic parts of its zero set

Write the sequence as $u_n=w A^n v$ using a rational companion matrix, a row $w$ and a column $v$. The first $r$ terms can be tested immediately. Thereafter use the restriction to $\operatorname{im} A^r$, on which the update is invertible, with starting vector $A^r v$. Choose a rational basis of this space. If the space is zero the entire tail vanishes. Relabel the restricted data by $A,w,v$ and the indices by $n\ge0$, restoring the shift $r$ at the end. Write $m\le r$ for the new dimension.

Over the splitting field, of degree at most $r!$, the sequence has the form
$$
u_n=\sum_{i=1}^s P_i(n)\alpha_i^n
$$
for the distinct nonzero eigenvalues and polynomials of degree below their respective algebraic multiplicities. The heights of the coefficients of all $P_i$ are at most $c_5(r)(1+B)$ with computable $c_5$. Here are details to make the input dependence explicit. The basis restriction and the first $m$ terms use at most a computable function of $r$ rational arithmetic operations. Each height stays bounded by a computable multiple of $1+B$ by the sum, product and inverse inequalities. Root heights are bounded by the coefficient heights of the characteristic polynomial plus a dimension-dependent constant by the minimal-polynomial height bound or the local root bound. Solve for the polynomial coefficients from these $m$ terms using the matrix with columns $j^e\alpha_i^j$ for $0\le j<m$ and $0\le e<\operatorname{mult}(\alpha_i)$. This confluent Vandermonde matrix is invertible since the $\alpha_i$ are distinct and nonzero. Determinant expansion and the same height inequalities give the asserted bound without needing numerical root separation.

By item 1 there is a computable integer $N=c_6(r)(1+B)$ such that every zero for $n>N$ is a sum of separately vanishing torsion classes. Test the interval $0\le n\le N$ by rational recurrence arithmetic.

Set
$$
L=\operatorname{lcm}\{1,\ldots,2(r!)^2\}.
$$
Any root of unity in the splitting field has order dividing $L$, since $\varphi(a)\ge\sqrt{a/2}$ by the prime-power formula for Euler’s function. Hence two eigenvalues belong to the same torsion class exactly when their $L$th powers coincide.

**Computing the tail without factoring over the splitting field.** Put $T=A^L$. Compute the rational multiplicative Jordan decomposition
$$T=S(I+J),$$
where $S$ is semisimple invertible, $J$ is nilpotent and the factors commute. One direct algorithm takes $p$ to be the squarefree part of the characteristic polynomial of $T$, starts with $S_0=T$ and repeats
$$
S_{i+1}=S_i-p(S_i)p'(S_i)^{-1}.
$$
On a generalized eigenspace of eigenvalue $\lambda$, the nilpotent error $S_i-\lambda I$ is replaced by an error divisible by its square, by the Taylor identity and $p'(\lambda)\ne0$. Thus inverses exist at each step and $2^i\ge m$ suffices. Take $J=S^{-1}T-I$.

For $0\le a<L$ and $0\le j<m$ form rational polynomials
$$
Q_{a,j}(t)=w S^j\left(\sum_{e=0}^{m-1}\binom te J^e\right)A^a v.
$$
Then for $n=a+Lt>N$, $t\ge0$ an integer, one has
$$
u_n=0 \quad\Longleftrightarrow\quad Q_{a,j}(t)=0\quad\text{for all }0\le j<m.
$$
Indeed let $E_\lambda$ denote the projector to the $\lambda$-eigenspace of $S$ and set $b_\lambda(t)=wE_\lambda(I+J)^t A^a v$. Then $Q_{a,j}(t)=\sum_\lambda\lambda^j b_\lambda(t)$. Vandermonde inversion makes simultaneous vanishing equivalent to all $b_\lambda(t)=0$. Each $\lambda^t b_\lambda(t)$ is exactly the contribution to $u_n$ of the group of generalized eigenspaces of $A$ having common $L$th power $\lambda$. This follows by restricting $A^{a+Lt}=T^t A^a$ to those spaces. These are precisely the torsion classes above. Thus the forward implication uses the cancellation lemma, and the reverse implication is immediate from the decomposition.

If all the polynomials for this residue are identically zero, output the whole progression above $N$. Otherwise take their gcd, compute its rational linear factors, and keep the nonnegative integral roots in the tail. Restore the initial index shift. This computes the zero set, including roots far beyond the search cutoff.

## Bit complexity

All costs of computing the numerical constants in the height lemma and many-term abc for $l\le r,D=r!$, including proof searches in the cited geometric input, depend only on $r$. They enter $f(r)$. The absence of a practical estimate for these costs is an important limitation.

Outside the initial scan and polynomial factorization, the rational linear algebra, gcd calculations, Newton steps and production of all the displayed coefficient arrays use at most a computable function of $r$ arithmetic operations. This includes $L$ and the number of residues. With fractions reduced after each operation, bit lengths remain at most $f_1(r)(B+1)$, by the elementary bit bounds for each operation. For the scan one can clear a common denominator $D_A$ of the matrix and use integer powers of $D_A A$, clearing vector denominators too. After $j$ steps the entries have $O(j(\log m+\log(2+\|D_A A\|_{\max})))$ additional bits by the matrix product bound. Thus the entire scan has bit cost bounded by a computable function of $r$ times a fixed power of $B+1$. For the tail use [Lenstra, Lenstra and Lovász, polynomial-time factorization over the rationals](https://doi.org/10.1007/BF01457454), after clearing denominators. The number of linear factors per residue is at most $m-1$ unless the whole residue was already handled. The degrees, bit lengths and output lengths therefore give a bound of the claimed form with absolute polynomial exponent. This proves item 2. It gives no polynomial-time claim when the order is unbounded.

## Orbit consequences

For item 3 homogenize the affine update and take its action on the vector of all state monomials through the largest target degree $k$. This is an ordinary rational matrix of dimension at most $\binom{m+k}k$ by polynomial substitution. Each equation tested on the orbit is a rational linear observation of that matrix orbit, hence a recurrence of bounded order by Cayley–Hamilton. Compute the zero sets by the algorithm above. For an arbitrary Boolean combination, the algorithms can all use the same period $L$ for the dimension bound. On each residue, split at the finitely many progression starts and individual exceptional indices. Between these indices the atomic truth values are constant along the residue. Sorting and ordinary Boolean evaluation therefore preserve the fixed-parameter bit bound in the full input length, including when there are many target equations.

For item 4 the previous rigidity result puts the update in monomial form on the Pell group $\Gamma=\{\pm(3+2\sqrt2)^n:n\in\mathbb Z\}$. The exponents evolve by one integral affine update, the signs by a finite deterministic map. For any prescribed signs, a Laurent polynomial target becomes a sum of algebraic coefficients times powers of $3+2\sqrt2$ with integral affine exponents. Whenever this sum vanishes, two largest exponents differ by at most a computable constant depending on its coefficients, by dominance in the positive real embedding. Branch on such a pair and its bounded difference, impose that linear equality, combine the terms and repeat. This is the elementary reduction in [One Pell curve](OnePell.md). It gives a finite union of systems of linear equalities on the exponent vector. Each equality tested along the exponent orbit is a scalar rational recurrence. Intersect its computed time set with the ultimately periodic sign schedule and combine the tests. This proves item 4 for one fixed irreducible update. It leaves intact the single-curve example with a crossing graph and undecidable iteration. $\square$
