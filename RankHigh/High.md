# One rank price, three growth tests for fractional Haemers approximation

Work over $\mathbb Q$. Let $R_N$ be the closed cone of linear rank vectors on $N$ labels and write
$$
 K_N=\{H\in R_N:H([N])=1\}.
$$
Thus $H(I)$ on an unnormalized finite arrangement denotes the dimension of the span of the subspaces indexed by $I$. Write $h$ for the fractional Haemers bound, $U$ for the [universal graph](Universal.md), $\beta=1/h(U)$ and $D=\{q\in\mathbb Q:q<\beta\}$. The cut $D$ is enumerable and has the degree of uniform approximation of $h$, as in the [planar classification](Planar.md). All reductions of index sets below are ordinary computable reductions.

**Theorem.** There exist a fixed $N$, an integer linear form $A$ on $R_N$ and a singleton coordinate $H(Y)$ such that the support function
$$
 f_*(p)=\max_{K_N}\big(A+pH(Y)\big)
$$
has the following properties. Its only varying coefficient is one price. For $m\ge2$ put $p_m=2/m$, $l_m=(p_m+p_{m+1})/2$ and $d_m=(l_m+p_m)/2$. Let
$$
 g_m=f_*(l_m)+f_*(p_m)-2f_*(d_m).
$$

1. The Jensen gaps $g_m$ are nonnegative and uniformly computable relative to $D$. Their strict positivity set is $\Sigma^0_1(D)$-complete. Equivalently, deciding nonaffinity on the disjoint intervals $[l_m,p_m]$ is complete for this class.
2. For **every** partial $D$-computable function $f: \mathbb N\rightharpoonup\mathbb N$ there is a strictly increasing computable sequence $m_n$ such that
$$
 g_{m_n}=0 \quad\text{if } f(n)\text{ is undefined},\qquad
 0<g_{m_n}\le 2^{-f(n)} \quad\text{otherwise}.
$$

Here are three consequences stated for the **same** support curve. Consider only strictly increasing computable sequences $m_n$ with every gap positive, and put $a_n=1/g_{m_n}$.

* Some $a_n$ sequence has no total computable eventual upper bound if and only if some finite graph has a noncomputable rational fractional Haemers bound.
* Some $a_n$ sequence eventually exceeds every total computable function if and only if two-row closedness is $\Pi^0_2$-hard.
* Some $a_n$ sequence eventually bounds the settling times of the first $n$ halting bits if and only if $D$ computes the halting set. This holds in particular under the universal right-c.e. offset conjecture.

These are equivalences and do not establish highness. The gaps use only a **compact** normalized body, without an unbounded lift parameter or a second optimization over the maximizing face.

## 1. A compact reference objective

We need a choice of fixed rank forms $P,Q$ on a separate group of labels with span dimension $F$. Put
$$
 x_j=2/(j+1),\quad y_j=2/(j(j+1)),\quad
 \phi_j(p)=p x_j-y_j \qquad (j\ge2).
$$
The forms satisfy, for every $m\ge2$,
$$
 p_mP+Q\le \phi_m(p_m)F .
$$
There is equality with $P=x_m F$ and $Q=-y_m F$ for arbitrary $F\ge0$. We give the construction, adapting the triangular chains of D. Ganz, *Universal optimal rate sets by changing one receiver price* (unrefereed manuscript).

On a space of dimension $d$ take idempotents $E,Z$ and matrices $T,B,V,R,C$ with relations
$$
 TE=ET,\qquad TB=BT,\qquad B=B(I-E),\qquad VB=I-E,
$$
$$
 B=TR,\qquad T=BVT,\qquad E-Z=CTE .
$$

Suppose each residual rank including idempotence is at most $\eta$. Set $X=\operatorname{rank}E$, $J=\operatorname{rank}Z$. Uniformly for $n\ge2$,
$$
 \frac{2}{n-1}X-J\le \frac{2}{n(n-1)}d+O(\eta). \tag{1}
$$
Indeed idempotents can be repaired by retaining them on the invariant kernel of the defect and setting zero on a complement. Make $T$ block diagonal across $E$ by deleting the off-diagonal blocks. These changes cost $O(\eta)$ by the commutator relation and leave all residuals of order $O(\eta)$ by telescoping. Write $r_i=\operatorname{rank} T^i$. Comparing factorizations from $B=TR$, $T=BVT$ gives $\operatorname{rank}(T^iB)=r_{i+1}+O(\eta)$. From the source identities $\operatorname{rank}(BT^i)=\operatorname{rank}((I-E)T^i)+O(\eta)$. Commuting $B$ through the power costs $O(i\eta)$. Thus
$$
 r_i-r_{i+1}=\operatorname{rank}(T^iE)+O((i+1)\eta)
 \ge X-iJ-O((i+1)\eta),
$$
since $E-Z=CTE$ bounds the kernel dimension of $T$ on the invariant image of $E$ by $J+O(\eta)$. Sum from $i=0$ to $n-1$ and divide by $\binom n2$ to get (1). Taking (1) for $n=m+1$ gives $p_mX-J\le\phi_m(p_m)d+O(\eta)$.

For exact equality take shift chains of lengths $1,\ldots,m$, one each, with $T$ advancing the position and killing each last position. Let $E$ select the longest chain, $Z$ its final position, and $C$ move backwards on that chain, zero elsewhere and at its start. The map $B$ takes position $t$ on chain $j<m$ to position $t+1$ on chain $j+1$ and kills the longest chain. Use its partial inverse for $V$, and for $R$ use the same rule as $B$ without advancing $t$. This gives the asserted equations and $X/d=x_m$, $J/d=y_m$.

For clarity we detail the passage to rank forms. Use the [algebraic appendix](Appendix.md) with a four-corner presentation as in [the matrix pencil reduction](Models.md). Take a partition by four sign events with swaps conjugating the first $e$ to the others. Use sign events supported on $e$ for $E,Z$, interpreting the unit as $e$, and $euv e$ with fresh signs for other entries. Include all equations and formal reversals. For residual rank at most $\eta$ in ambient dimension $l$, the corner rank is $l/4+O(\eta)$ by the sum, annihilation and conjugacy equations. Compressing the relations to the corner costs $O(\eta)$ by the support equations. Thus
$$
 4p_m X-4J\le\phi_m(p_m)l+O(\eta).
$$
Exact chains lift on four copies: for a desired entry $W$ put
$$
 M=\begin{pmatrix}0&W^\top\\W&0\end{pmatrix},\qquad
 v=\begin{pmatrix}M&I\\ I-M^2&-M\end{pmatrix}
$$
and let $u$ swap the first two copies and fix the rest. They square to identity and $uv,vu$ have first corners $W,W^\top$. Coordinate projections and swaps therefore give all the reversed equations too.

Convert to the conflict graph of partitions by the appendix. Write $b$ for the partition count, $a_i$ for the number of partitions containing vertex $i$. In any packing of idempotents of ranks $r_i$ with mutual annihilation on conflicts, the sign residuals are bounded by a constant times $\Delta=bl-\sum a_i r_i$ by the appendix. For one fixed integer $K\ge4$ sufficiently large, this gives
$$
 K\sum_i a_i r_i+4p_m r_E-4r_Z
 \ \le\ (Kb+\phi_m(p_m))l ,
$$
using $E,Z$ also for their positive-part vertices. All coefficients on the left are nonnegative. The exact models give equality after the fixed repetitions of the conversion.

Use one subspace per vertex and put $r_i=H(i\mid N_i)=H(N_i\cup\{i\})-H(N_i)$, where $N_i$ is its conflict neighborhood. These increments give a packing in dimension $F$: choose that many independent columns in each subspace modulo the span of its neighbors and left inverse rows killing the neighbors. Conversely any packing yields the given increments on its images by the same annihilation condition. At equality the images span the ambient space since every partition is full. Consequently
$$
 P=4r_E,\qquad Q=K\sum_i a_i r_i-4r_Z-KbF
$$
give the reference objective, extended by continuity to the cone. For $p_{m+1}\le p\le p_m$ interpolate the consecutive bounds. The exact optimum per dimension is $B(p)=\phi_{m+1}(p)$ there since the chain of length $m+1$ is sharp at both ends. In particular $0<B(p)<1$ throughout $0<p\le1$, and $B(p)\ge \phi_j(p)$ for every $j$ by the exact chains.

## 2. Isolating positive answers with a finite rank template

Let $\psi_m^D$ denote the output, if defined, of oracle program $m\ge2$ on empty input. Use a standard padded numbering so that specializing a program to successive inputs admits computably increasing indices (append unused states until the index exceeds the preceding one).

There are computable rationals $q_{m,i}$ in $[0,2]$ for $i\ge0$ with at most one term strictly larger than $\beta$ in each row. Such a term exists exactly when $\psi_m^D$ is defined, and then its index $i$ is at least the output. Indeed for irrational $\beta$ use the transcript argument in [the planar proof](Planar.md). Dovetail all finite first-halting transcripts branching only at actual queries, with consistent answers. Skip negative answers at negative rationals. Wait for all affirmative answers to enter $D$, then issue once the minimum of $2$ and all negatively answered rationals. Schedule at most one issue per stage, fairly and no earlier than the asserted output, using zeros at other positions. Strict excess occurs exactly on the true transcript. For rational $\beta$ hardwire it and issue $2$ once on halting with the same delay. The case distinction concerns just one fixed constant.

Put $\bar x_j=(x_j+x_{j+1})/2$, $\bar y_j=(y_j+y_{j+1})/2$ and
$$
 \epsilon_j=(p_j-p_{j+1})(x_j-x_{j+1})/32.
$$
The averaged line touches $B$ at $p_j$. Moreover
$$
 B(p)-(p\bar x_j-\bar y_j)
 \ge |p-p_j|(x_j-x_{j+1})/2
$$
because $B$ dominates both lines and they meet at $p_j$. Among the probes $p_m,l_m,d_m$ other than $p_j$, every distance to $p_j$ is at least $(p_j-p_{j+1})/4$. Indeed below $p_j$ the nearest is $d_j$ and above it the nearest, if present, is $l_{j-1}$. Thus the loss at those probes is at least $4\epsilon_j$.

Use [Chen, Theorem 4](https://arxiv.org/abs/2612.24922) to obtain five fixed integer forms $(s,x,y,u,t)$ on a separate rank cone with image exactly the conic hull of
$$
 (1,x_j,y_j,0,0),\qquad
 (1,\bar x_j,\bar y_j,\epsilon_j 2^{-i},\epsilon_j 2^{-i}q_{j,i})
 \quad(j\ge2,\ i\ge0).
$$

Use a third group of labels giving the graph sector $(S,T)$ of [Offsets, Section 1](Offsets.md) for $U$, so $S$ is that group's total span, $T\le\beta S$, and equality is possible at any $S\ge0$. Introduce two further labels $Y$ and a dummy label, and let $H_0$ be the total span of all these groups including both labels, before adding further labels.

Use the [linear comparison penalties](Planar.md) with separate auxiliary labels to obtain
$$
 \Delta_u\ge|u+S-H_0|,\quad
 \Delta_s\ge|s+F-H_0|,\quad
 \Delta_x\ge|H(Y)-x-P|.
$$
For any initial arrangement vector all three minima can be attained simultaneously without changing total span. This follows from the construction inside the original span, or by taking a common approximating sequence and passing to a subsequence. Write $H_*$ for the full span including all auxiliary labels. Define
$$
 A=t-y+T+Q-\Delta_u-\Delta_s-2\Delta_x.
$$

At each probe $p=p_m,l_m,d_m$ the comparison penalties give
$$
 A+pH(Y)
 \le (\beta+B(p)) H_0
     +t-\beta u+p x-y-B(p)s .
$$
Indeed $0<p,\beta,B(p)\le1$. The last five terms together have nonpositive sum on every plain generator. On all marked generators with $p\ne p_j$ their sum is negative by the loss bound. On a marked generator with $p=p_j$ the sum is
$$
 \epsilon_j 2^{-i}(q_{j,i}-\beta).
$$
Since $s$ is the total generator coefficient and is bounded by a fixed integer $C$ on $H_*=1$ (use its coefficient sum in absolute value), the excess above $\beta+B(p)$ is at most $2C\,2^{-i}$ at $p_m$ if there is a true issue at $i$ in row $m$, and at most zero otherwise. It is always at most zero at $l_m,d_m$.

For the lower bounds use the following observation. Vectors on disjoint label lists with prescribed total spans combine with joint span the **maximum** of those spans. Approximate by scaled finite arrangements with common rational scale via repetition and rounding. Embed the smaller ambient spans inside the largest one arbitrarily and take a convergent subsequence of the resulting bounded rank vectors. This also permits any prescribed larger span via the dummy label.

For the baseline take zero in the five-form group and maximizing vectors with $S=F=1$, taking the triangular chain $m+1$ at all three probes. Set $H(Y)=P=x_{m+1}$ and the dummy rank to one. With $H_0=1$ all three penalties can be zero on extension with $H_*=1$. This gives $f_*(p)\ge\beta+B(p)$. Likewise, at $p_m$ with a true issue use its marked generator, which has a lift of some finite span by the exact image theorem. Scale the lift by a sufficiently small positive factor so its span and both $u,s$ are at most one. Now take $S=1-u$, $F=1-s$ with both auxiliary objectives optimal, take $H(Y)=x+P\le s+F=1$, and give the dummy label rank one. The same overlay gives $H_0=H_*=1$, all penalties vanish, and equality holds in the displayed comparison for this vector. The excess is strictly positive.

Since $B$ is affine on $[l_m,p_m]$ and the baseline is sharp at $l_m,d_m$, the Jensen gap equals the excess at $p_m$. For a convex function equality at the midpoint of a chord forces equality on the whole chord by monotonicity of secant slopes.

Uniform $D$-computability follows from the support construction of [Offsets, Section 4](Offsets.md). Its section with total span at most one suffices here because the support values are positive and we clear the price denominators. Positivity of the gap is exactly oracle halting. To obtain the prescribed upper bound in the theorem, use a program that outputs $f(n)+c$ on convergence, with $2^c\ge 2C$ fixed. A suitably padded index for this program is $m_n$. This completes the compact realization.

## 3. Why the three growth tests are different

For any sequence of positive gaps as in the theorem, $D$ computes integer upper bounds for the reciprocals by waiting for certified strictly positive lower approximations and rounding the resulting reciprocal bounds upwards. Conversely every total $D$-computable function $f$ can be exceeded along such a sequence by the bound $a_n\ge 2^{f(n)}$. Therefore each of the three growth properties holds for some sequence precisely when it holds for some total function computable in $D$.

First, if $D$ is not computable, the function giving the stage at which its first $n$ bits settle in the fixed enumeration is $D$-computable. No computable function eventually bounds it, since the finitely many exceptional bits could then be hardwired to decide $D$. If $D$ is computable the escape property is impossible. Use the universal graph theorem for the first conclusion.

Second, we recall the domination argument for highness. Write $\mathrm{Tot}$ for indices of total ordinary programs. This is $\Pi^0_2$-complete since $\forall i\,\exists j\,R(e,i,j)$ for decidable $R$ asks whether the program searching for a witness on each input is total. If $D$ computes a dominating function $f$, test at stage $n$ whether program $e$ halts on the first $n$ inputs within $f(n)$ steps. For total $e$ the maximum runtime is computable in $n$ and this test eventually succeeds. For nontotal $e$ it eventually fails. The jump $D'$ decides its limiting answer by searching for a stage after which it never changes.

Conversely if $D'$ decides $\mathrm{Tot}$, take a $D$-computable approximation $b(e,s)$ tending to its characteristic function. This is obtained by simulating the decision procedure for $s$ steps with the stage-$s$ enumeration of $D'$ relative to $D$, defaulting to zero on timeout. The finitely many answers along the true computation stabilize. On input $n$ find the first $s\ge n$ at which every $e\le n$ with $b(e,s)=1$ halts on $n$ within $s$ steps. Such a stage exists by stabilization on that finite list. Output one plus the maximum of zero and all outputs so obtained. For each fixed total program it is included for all sufficiently large $n$. This gives strict eventual domination. The [planar classification](Planar.md) identifies the resulting condition precisely with $\Pi^0_2$-hardness of two-row closedness.

Finally the same settling-time argument applied to the ordinary halting set proves the third equivalence, including the implication from a bound valid only eventually. If all right-c.e. offsets are realized then $D$ computes the sum of $2\cdot 3^{-j}$ over positive indices outside the halting set, from which the separated ternary digits decide halting.

The theorem supplies an unconditional family with the stated universality. It does not prove any of the three existence assertions about extreme growth along a computable subsequence.

