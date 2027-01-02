# Exact spectra of the gaps between three projection packing experiments

Fix a finite simple graph $G$. In a common space of dimension $d>0$ put an orthogonal projection $P_v$ at each vertex, allowing zeros. The score is $\sum_v\operatorname{rank}(P_v)/d$. The error is the maximum operator norm of $P_vP_w$ on edges, with the empty maximum zero. Let $A_{\mathbb Q}$ and $A_{\mathbb C}$ be the suprema over all orders at zero error over the indicated fields, with standard inner product. Let $a$ be the decreasing limit, as $z\downarrow0$, of the supremum at error at most $z$ over complex matrices. Denote the triple by $\chi$.

A left-c.e. real is a limit of a computable increasing sequence of rationals, allowing repetitions. A d.c.e. real is a difference of two left-c.e. reals. These terms concern values, not the enumerability of individual bits.

**Theorem.** The following statements hold even for connected simple cubic graphs of arbitrarily prescribed minimum girth.

1. For any ordered left-c.e. reals $x_0\le x_1\le x_2$ there is an integer $N$ and a single graph with
   $$
      \chi(G)=(N+x_0,N+x_1,N+x_2).
   $$
   This is an exact characterization up to common integer translation among graphs with left-c.e. limiting score.
2. The arithmetic gaps $A_{\mathbb C}-A_{\mathbb Q}$ over all graphs are **exactly** the nonnegative d.c.e. reals. Moreover, among graphs with left-c.e. limiting score, the pairs
   $$
     (A_{\mathbb C}-A_{\mathbb Q},\,a-A_{\mathbb C})
   $$
   are exactly all pairs of nonnegative d.c.e. reals, with no joint restriction.
3. If $x_2$ is an integer strictly above $x_1$, one can additionally prescribe any rational $0<\alpha<1$. At every sufficiently small positive error tolerance $z$, the actual maximum is $N+x_2$, and the logarithm of the least dimension attaining it is $\Theta(z^{-\alpha})$ over either field. Neither strict supremum is attained.
4. In (3) the arithmetic gap can be **any** nonnegative d.c.e. real while both strict scores are Martin-Löf random modulo one. For these examples the minimum dimensions to come within $2^{-j}$ of either strict score at zero error eventually exceed every total computable function of $j$.

The left-c.e. condition on $a$ in the joint classification is important. We do not settle the upper-comparison problem at the end of Boundary Domains II.

## Inputs and strategy

We use NuShen's [Boundary Domains I](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/I/paper.pdf) and [Boundary Domains II](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/II/paper.pdf), abbreviated I and II. II, Theorem 9.1 treats algebraic gaps. II, Theorem 31.1 prescribes the degrees of two gaps among c.e. degrees. We need control of the real numbers, including cancellation of their common noncomputable parts.

Our other input is [Every upper semicomputable real as a projective rank up to integer translation](../CommonKnowledge/Ranks.md), abbreviated R, specifically the indexed tests of Lemma 2 and the construction in §§2–4, relying on Fu, Qin, Xu and Yao [§§4–5 and Theorem 8.14](https://arxiv.org/abs/2612.47651v1). We use these as research results, including the indexed-test soundness argument in R. We do **not** deduce a vanishing-error conclusion from a zero-error rank bound. The distinction is essential because support rank can drop in a tracial limit. Sections 1–3 below establish the required extension. They identify where the Hilbert–Schmidt version of test soundness is needed. The proof is informal and depends on the cited preprint inputs.

## 1. The same arbitrary left-c.e. real in all three experiments

We prove that for $0\le x\le1$ left-c.e. there is a graph $J$ with
$$
 \chi(J)=(M+x,M+x,M+x)
 \tag{1}
$$
for some integer $M$. We first describe precisely the input from R. Write $r$ for normalized rank in a matrix algebra, or $\tau(\operatorname{supp}|Y|)$ for an operator $Y$ in the tracial matrix ultraproduct $\mathcal M$ in II, §19.1. We use the ambient trace also on corners unless renormalizing explicitly.

Use the program of R, §§1–4 for the constant sequence $x_i=x$, at one fixed index. Its data are a finite tuple of unitaries and projections, polynomial equality tests with rational coefficients, and three output projections $E_j$. For clarity, a polynomial equality test charges the rank of its residual. The two properties needed are

* on rational finite assignments the sum of the output ranks can tend to $x$ with all test ranks tending to zero,
* on $\mathcal M$, if all test ranks are at most $\eta$, then
  $$
    \sum_{j=1}^3 r(E_j)\le x+C\eta \tag{2}
  $$
  with a fixed finite constant.

The first is the signed permutation and coordinate event construction of R, Lemma 4. Its finite trees have three children per node with multiplicity divided by four at each generation. The root weight tends to $1/4$, and the exceptional bottom layer has relative size tending to zero. The all-star path reads the digits. The second assertion is the extension we prove next.

For the exact test interface, the predicate at precision $m$ on the proposed base-four integer $y$ is
$$
 0\le y<4^m,\qquad y=0\ \text{or}\ y/4^m<x.
$$
R, Lemma 2 produces word and predicate tests of bounded expression size, some activated by specified residues of $y$. False inputs have a **uniform normalized Hilbert–Schmidt gap** for the maximum active residual on matrices. Indeed the last soundness paragraph of that lemma argues by contradiction using vanishing mean squared errors in Fu et al., Theorem 8.14(ii) and Corollary 5.24. If the maximum normalized Hilbert–Schmidt residual tended to zero, all those means would still tend to zero, since the number of forbidden patterns per predicate is bounded. The shared arithmetic table would decode a single $Y$ agreeing with $y$ modulo more than $2m$ primes, forcing $Y=y$ in the indicated range and contradicting falsity. Thus the argument gives the stronger gap even though the lemma states a rank conclusion.

For each fixed false input the active list is finite. A positive trace corner of $\mathcal M$ is represented by corners of matrix algebras, lifting its projection by spectral rounding. Lift the finitely many corner unitaries to unitaries there using polar decomposition, completing the polar factors, as in II, Proposition 19.4. With corner trace renormalized, every residual's squared $2$-norm is its matrix ultralimit. The finite maximum commutes with this limit. A uniform operator bound $L$ on the tested expressions and $\|Y\|_2^2\le L^2 r(Y)$ give a fixed positive support-rank gap in every such corner. No rank continuity assertion enters.

## 2. The support-rank estimate

Here are details of transferring R, Lemmas 3–4. We use the support inequalities $r(AB)\le\min(r(A),r(B))$, $r(A+B)\le r(A)+r(B)$ and $r(A^*)=r(A)$. They follow from range supports, polar decomposition and the dimension formula for projections. On rectangular matrices use the unnormalized matrix trace tensored with $\tau$. Codimensions of kernel intersections are subadditive. Any isometry on a subprojection into the same corner extends to a unitary there by comparison of the equal-trace complements in the finite factor. Consequently compressing a unitary to a projection with leakage of rank $\delta$ costs at most $\delta$ in support rank to repair. On the kernel of the leakage the compression was already isometric.

### The digit bound

On a corner of trace $d$, suppose the static tests of R, §2 have errors at precision $m$ of rank at most $e_m$, nondecreasing. Let $B_{t,j}$ be the digit threshold events for the $t$th digit being at least $j$, $1\le j\le3$. Then
$$
 \sum_{t\ge1}4^{-t}\sum_j r(B_{t,j})
 \le xd+C_1\sum_{m\ge1}4^{-m}(m+1)^2 e_m. \tag{3}
$$

First change each unitary digit sign to a reflection by setting it equal to identity off the kernel of its square defect. This costs at most $e_t$ per sign. Bounded length changes each test error by at most a constant factor. The events are now projections. For a prescribed prefix of length $m$ let $H$ be the meet of its $3m$ sign choices. A letter commuting with the individual choices up to rank $O(e_m)$ has leakage from $H$ of rank $O(me_m)$. This follows by stacking the complementary projections in a column with kernel $H$ and applying the commutator estimates to each row. The same argument works for the adjoint.

The tested residue implications in R, §2 start with residue zero and update a residue $a$ to $4a+j$ modulo the chosen modulus on digit $j$. On $H$ the correct final guard differs from identity by rank $O((m+1)e_m)$ by induction, placing the prescribed digit factors on the right. Thus one may remove each true guard at that cost. Compress the corresponding unitaries to $H$ and repair them there. Bounded length, the leakage estimate and the gap in §1 show that a false prefix has $r(H)=O((m+1)e_m)$. This argument uses the largest error over tests without summing over the moduli.

Choose the expansion of $x$ ending in threes in case of a positive terminating value, and all zeros at zero. Split only the prefix agreeing with that expansion. At the next digit split by the three sign projections successively. When a current meet $J$ is split by $P$, the omitted part has trace $r((1-J)PJ)$, since the kernel within $J$ is the orthogonal sum of its intersections with $P$ and $1-P$. This costs $O(me_m)$ by the same stacking estimate. There are at most seven splits. Nonnested patterns have trace $O(e_m)$ by the forbidden tests. Larger valid digits give false prefixes, since their truncations are positive and at least $x$. On smaller digits the remaining tail cannot create positive excess over $x$. On all parts lost at this step or leaving by a larger digit the excess of the digit series over $x$ in compressed trace is at most $4^{1-m}$ times the trace of the part. This uses exact agreement at earlier positions and needs no later invariance. On the still agreeing part the tail bound is $4^{-m}d$. Summing and passing to the limit gives (3), including the initial repairs.

### Reaching each test and discounting the output

Use the fixed static letters, registers, three updates $f_b$, $b=0,1,*$, and root initialization of R, §§3–4, equations (5)–(7). We recall the two quantitative features needed in the transfer.

* For each test through precision $m$ there is a reporting path of length at most $C_2(1+\log(m+2))^k$. This is the binary addressing and stack construction of R, §3. The address arithmetic uses conjugation to double and one multiplication to append a bit. The static zero and parity tests at counter value $n$ have errors $O((n+1)^2\eta)$ on residuals of rank at most $\eta$. The proof for the zero test moves from odd $n$ to $n+2$ by conjugation, using the commutations with the square of the shift and with the reference sign, and from $n$ to $2n$ by the doubling conjugation with $O(n\eta)$ loss. Starting at zero and one, these rank inequalities give the same quadratic bound in a finite factor. Parity uses $n$ translations. In $\ell$ steps the counter values are at most exponential in $\ell$, so per-step rank losses are at most exponential too.
* On the star update the reporting flag $W$ is retained and the three address registers $Z_j$ are conjugated by $T^4$ for a shift $T$. The other updates set the flag to zero. The initial values are $W=I$, $Z_j=T^jD_*T^{-j}$. Thus the readout expression $p=(I+(Z_jX_*)^2)W/2$ after $l$ consecutive star substitutions is
  $$
   p_l=(I+(T^{4l}Z_j T^{-4l}X_*)^2)W/2.
  $$
  It has length $O(l+1)$ and the other two substitutions in $p_l$ vanish.

Use the projection partition $F,T_0,T_1,T_*$ of R, (7), with $F$ the root. The four partial copies of each tail map by $U_{b,l}=u_{b,l}T_b$ to the four prescribed parts of another partition, separate for each $b$. Events can be parametrized as $(1+u)/2$ on a unitary with $u^2=1$ imposed by a test. Repair the signs first as above and repair each named partition by intersecting with earlier kernels and filling the last complement. Off-diagonal products and the sum error bound the change by $O(\eta)$ since all partitions have fixed size. All test ranks remain $O(\eta)$.

As a map from four copies of the tail to the full space, the row of the $U_{b,l}$ has its adjoint as inverse up to rank $O(\eta)$ by the range tests. Indeed the diagonal initial products are exact and each off-diagonal product has rank $O(\eta)$ after insertion of the two prescribed mutually orthogonal ranges. Hence $r(T_b)=1/4+O(\eta)$ and $r(F)=1/4+O(\eta)$. For a polynomial expression $p$ with $s$ nodes in the tuple $\mathbf Y$,
$$
 r(p(\mathbf Y))=r(Fp(\mathbf Y)F)+\tfrac14\sum_b r((p\circ f_b)(\mathbf Y))+O(s\eta). \tag{4}
$$
First make the tuple block diagonal on the partition using its commutation tests. The row and its adjoint transport four copies of the tail compression, preserving rank up to $O(\eta)$ by the two inverse identities. Multiplication of transported expressions costs $O(\eta)$ per multiplication by insertion of that same inverse identity. These estimates and the copying equations on the generators give (4).

A test residual of rank $O(\eta)$ therefore has rank at most $C_3^{\ell+1}\eta$ after any chosen $\ell$ substitutions, since expression size grows at most exponentially. At the root substitute the initial tuple and repair the static unitary compressions once for all tests. This costs $O(\eta)$ per occurrence by the leakage bound. Evaluation of the specified path on the repaired letters incurs at most exponential loss by the step estimates above and bounded update size. Consequently all static tests on this one root have the bounds
$$
 e_m=C_4\exp(C_4(1+\log(m+2))^k)\eta .
$$
For a zero root the digit estimate is automatic. In all cases the weighted error in (3) is $O(\eta)$.

For the readout, (4) instead gives $r(p_l)=r(B_{l+1,j})+r(p_{l+1})/4+O((l+1)\eta)$, since the initial expression at the root is precisely the specified threshold word after collection of powers. Iterate, sum over $j$ and apply (3). The output tests identify $E_j$ with $p_0$ up to rank $O(\eta)$, so the result is at most $4x r(F)+O(\eta)=x+O(\eta)$. This proves (2).

## 3. Passing to the graph

Write every event as $(1+u)/2$ with a separate square test as above. Charge each equation residual with a common integer multiplicity greater than $C$ in (2), enlarged for the initial repairs. Also charge each $I-E_j$ once. The sum of support ranks is at least $3-x$ in the ultraproduct, since $r(I-E_j)\ge1-r(E_j)$ and the equation penalties absorb the error in (2). Rational finite witnesses approach $3-x$ by §1, taking the individual events to be projections.

By II, Proposition 19.4, the limiting cost of this finite list of rational star polynomials on unitaries is its minimum support cost in $\mathcal M$. This gives the lower bound $3-x$ in the limiting experiment, while the rational witnesses give the reverse bound even for the strict rational experiment. Thus all three costs agree. II, Proposition 7.2, Corollary 17.4 and Theorem 18.3 turn these costs into a common integer minus the cost, proving (1). Repeated tests are charged separately as required by the compilation theorem.

## 4. Selecting three different scores

Adding isolated vertices translates all three readings by their number. Disjoint union adds readings and complete join takes their coordinatewise maximum by I, Lemma 14.1 and II, §30.5. For the rational join upper bound restrict to the two perpendicular rational spans. Diagonalize their induced positive rational forms. Four copies make each diagonal factor standard by the four-square identity, so both normalized scores are bounded by their respective rational suprema. For complex positive windows we also use the quantitative part of I, Lemma 14.1. If the two components each have all scores at most $s$ at some fixed positive window, the join has the same bound at a possibly smaller positive window.

By (1) and finite addition we can realize any left-c.e. $x$ in all three coordinates up to an integer shift. Indeed fix integer bounds, translate to a nonnegative number and divide by a positive integer to land in $[0,1]$, then take that many copies. By II, Theorem 9.1 with integer gaps, for any positive integer $B$ we have the two additional triples
$$
 (-B,0,0),\qquad (-B,-B,0)
$$
up to common integer shifts. Use $B>x_2-x_0$. Form three graphs with respective readings
$$
 (x_0,x_0,x_0),\qquad (x_1-B,x_1,x_1),\qquad (x_2-B,x_2-B,x_2),
$$
again up to shifts. Raise the three shifts to a common integer by isolated vertices, then join. The coordinatewise maximum proves the desired triple. II, Theorem 8.1 makes the graph connected, simple and cubic at prescribed girth, translating by a further integer. This is an existence statement. No uniform search for strict integer bounds from arbitrary one-sided names is needed.

Conversely the strict rational reading is left-c.e. by enumerating rational projections. For complex projections one can decide each finite order and rank pattern by real closed field elimination, so the strict complex reading is left-c.e. too. This proves the characterization and the necessary arithmetic-gap restriction. Given nonnegative d.c.e. reals $u=b-c$ and $v=e-f$ with left-c.e. components, apply the construction to
$$
 x_0=c+f,\qquad x_1=b+f,\qquad x_2=b+e .
$$
Their differences are exactly $u,v$. In particular no rescaling of either gap survives.

## 5. Independent positive-window growth

Suppose $x_2$ is an integer strictly larger than $x_1$. Keep the first two graphs just constructed. The third graph can now be taken to be the integer-gap graph from II, Theorem 9.1, with gaps $0,B$ and exponent $\alpha$, adjusting the integer shift. It has a uniform cap at the desired third coordinate for small windows and reaches the cap at order $\exp(O(z^{-\alpha}))$. The other two graphs have limiting scores strictly below this cap. They therefore obey it at a fixed positive window. The quantitative join fact in §4 proves the cap for the join at all sufficiently small windows. Using only the third side attains it within the stated order bound. This argument by itself need not preserve the exponent in the opposite direction.

For the lower bound add by disjoint union the neutral graph of II, Theorem 9.1, with both gaps zero and exponent $\alpha$. It shifts every endpoint by the same integer. Full score forces full score on that component, giving the lower bound. Repetition to the product of two witnessing orders gives the upper bound. Isolated-vertex translations do not affect this reasoning. At zero window the neutral component prevents finite attainment of either strict supremum. The cubic conversion of II, Theorem 8.1 preserves strict orders up to translation and rescales the positive tolerance by at most a constant in the reverse direction. This proves (3) of the theorem.

## 6. Arbitrary arithmetic gap with two hard strict approximations

Write the prescribed gap as $u=b-c\ge0$ with $b,c$ left-c.e. Let $\Omega$ be the halting probability of a universal prefix-free machine and take
$$
 x_0=\Omega+c,\qquad x_1=\Omega+b,
$$
with $x_2$ any larger integer. Both strict scores are Martin-Löf random modulo one. Here is the prefix argument, using the standard prefix complexity characterization of randomness, as in R, Corollary 5. From the first $j$ fractional bits of either sum, with its integer part hardwired, run simultaneous lower approximations to the two summands until the sum exceeds the truncated value minus $2^{-j}$. The remaining mass of $\Omega$ is then below $2^{1-j}$, deciding halts of all programs through length $j-1$. One can output a word of length $j$ absent among their outputs. Its prefix complexity is at least $j$, so the given prefix has complexity at least $j-O(1)$.

For any computable dimension budget $b(j)$ the largest strict **complex** score through that budget is computable. For the rational case there is an extra point. Exact rational feasibility need not be decidable by real closed fields. Instead use the following additional feature of the construction.

Return to the join in §5, and call its first side $J_0$. Its strict complex value equals its strict rational value, say $y=N_0+x_0$. The other two sides have strict rational values at most $y-\delta$ for some $\delta>0$ by the strict choice of $B$. If the final graph has a rational score within $2^{-j}$ of its strict supremum at dimension $d$, the order-wise cubic identity and disjoint union imply the same for this join. Resolve the three perpendicular spans as in §4. Their individual scores have the strict rational upper bounds, and the total is the corresponding weighted sum with any unused space scoring zero. Take $y>0$ by padding. For large $j$, at least one nonzero span must score at least $y-2^{-j}$, and only the first can do so. Reading that span over the complex numbers now yields a strict complex table on $J_0$ of dimension at most $d$ with score within $2^{-j}$ of its complex supremum.

Thus success of a computable budget infinitely often in either field would yield a computable sequence of rationals within $2^{-j}$ infinitely often of one fixed random real. At each successful $j$ the first $j$ fractional bits can be specified by $j$ and a bounded choice among neighboring dyadic intervals, using $O(\log(j+2))$ bits. This contradicts the prefix bound. The domination conclusion holds separately for both fields. It concerns dimensions, with no height restriction on rational entries.

The pair-of-gaps theorem and the positive-window assertion have distinct scopes. The latter uses a specified integer third coordinate with positive second gap. No computable uniform approximation to an arbitrary graph's limiting score is asserted.
