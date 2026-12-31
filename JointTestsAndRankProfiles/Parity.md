# Joint parity tests for tensor rank and border cactus rank

## Results

For every fixed rational $1<\rho<11/10$ there is a deterministic polynomial-time reduction from 3-SAT to a binary three-way tensor $T$ and a positive integer $B$. It has the following simultaneous guarantees.

* For satisfiable inputs, ordinary tensor rank over **every field** is at most $B$.
* For unsatisfiable inputs, border cactus rank over the algebraic closure of **every field** is greater than $\rho B$.

The tensor has format $3m\times(3m+1)\times 3m$. Every column uses one private row and one common row. The number of ones is $O_\rho(m)$. Border cactus rank is taken for the three-factor Segre embedding, allowing finite schemes and taking Zariski closure. Thus the negative conclusion includes geometric border rank and ordinary rank.

For every fixed rational $1<\rho<10/9$ there is also a **randomized** polynomial-time reduction. Completeness holds for every outcome. Soundness holds simultaneously over all fields with probability at least $1-2^{-m}$, with $m$ the final number of parity equations. The format is $3m\times(5m/2+1)\times(5m/2)$ and the number of ones is $O_\rho(m\log(2m))$. We do not obtain deterministic uniform hardness up to this second limit.

Nunley [N, Sections 3–8] proves the deterministic gap below $12/11$. We use his six edge vectors and his recovery of table entries by rational functions, and the exact one-extra-row theorem [G]. The change is to charge tests for a whole collection of variables at once. A quotient can depend on choices at many variables. We bound the loss for *all* choices by recovering many rectangles with one basis. For the deterministic result we keep the two long queries of a projection test within bounded components. This allows one joint estimate per component even though the full instance can be connected.

## 1. A clustered parity gap

For every fixed sufficiently small rational $\eta>0$ it is NP-hard to distinguish, for $M$ parity equations on three disjoint variable classes $X,Y,Z$, between minimum violation counts at most $\eta M$ and at least $(1/2-\eta)M$. Each equation uses one variable of each class. The occurrence counts are bounded by a constant depending only on $\eta$, and the bipartite graph on $Y,Z$ joining co-occurring variables has bounded component size, also depending only on $\eta$. Repetitions are allowed. Delete unused variables.

Here are details of the source gap to ensure the component requirement. Use bounded-degree Label Cover with fixed alphabets, perfect completeness and arbitrarily small constant soundness [LC, Theorem 5]. Write $\pi:[L]\to[R]$ for the projection from the large-alphabet endpoint $u$ to the small-alphabet endpoint $v$ of a uniformly sampled edge. Use three sign tables $X_v,Y_u,Z_u$, the first on the $R$-cube and the others on the $L$-cube. Make $X_v$ odd by identifying antipodal entries with opposite signs. The other two tables are independent even at the same endpoint.

Choose independent uniform sign strings $x,y$ of lengths $R,L$ and independent noise signs $w_j$ with probability $\delta$ of being negative, for fixed rational $0<\delta<\eta$. Test
$$
 X_v(x)Y_u(y)Z_u(y\cdot(x\circ\pi)\cdot w)=1 .
$$
This is the long-code parity test of Håstad [H] with the last two tables separated. Absorb any sign arising from folding into the right side. Enumerating the constant-size choices with their integer multiplicities gives the desired equations. Correct dictators fail with probability $\delta$. All $Y,Z$ edges stay at one $u$.

For soundness let $\pi_* S$ consist of coordinates with odd multiplicity in the projection of $S$. Fourier expansion on the uniform cubes gives the following expected product for a fixed edge:
$$
 \sum_{S\subseteq[L]} (1-2\delta)^{|S|}
 \widehat Y_u(S)\widehat Z_u(S)\widehat X_v(\pi_*S).
$$
The empty projection contributes zero. Choose a constant $D$ so $(1-2\delta)^D<\eta$. By Cauchy–Schwarz and Parseval the tail $|S|>D$ costs at most $\eta$. If the average product exceeds $2\eta$, Cauchy–Schwarz over edges and sets, using the squared $Z$ coefficients as one factor, gives
$$
 \mathbb E_e\sum_{1\le |S|\le D}
 \widehat Y_u(S)^2\widehat X_v(\pi_*S)^2>\eta^2 .
$$
At each endpoint independently draw a Fourier set according to the squared coefficients of $Y$ or $X$, then a uniform member, with arbitrary fallback for an empty set. When the sets are $S,\pi_*S$ with nonzero contribution, a random member of $S$ projects to the chosen member of $\pi_*S$ with probability at least $1/D$. This beats Label Cover soundness chosen below $\eta^2/D$. This proves the gap with the required incidence structure.

## 2. The joint table estimate

Work in $m$ separate three-dimensional coordinate blocks. Each variable $v$ has $k_v$ occurrences in distinct blocks with a pair of binary vectors $A_{vi},B_{vi}$ in each. Assume at most three variables per block, and write $E_{v0},E_{v1}$ for the two spans of the respective occurrence vectors. At a variable prescribe $t_v\le 2k_v$ tests. Each test has one symbol per occurrence, either $A$, $B$ or blank. Let $a_j$ be the sum of the indicated $A$ vectors, $b_j$ the sum of the indicated $B$ vectors. A test asks a subspace to contain some
$$
 \lambda_j a_j+\mu_j b_j,\qquad(\lambda_j,\mu_j)\ne(0,0).
$$
All statements allow arbitrary fields and simultaneous choices of the pairs. Fix the occurrence vectors before choosing any tests. Fix a small rational constant $\epsilon>0$. Suppose $k_v\ge k_*$ and $k_*\ge C_\epsilon\log(2m)$ for a sufficiently large constant. Suppose each test independently uses at each cell one of four equiprobable letters $A,B,0,0'$ with both zeros read as blank.

**Joint estimate.** Except with probability at most $2^{-2m}$ the following holds. Choose any subset $I$ of active variables, any old space $S$ spanned blockwise by binary vectors, and any pairs for their tests. Put $U=S+$ the span of these test combinations. If
$$
 \dim(U/S)<\sum_{v\in I}t_v-\epsilon m ,
$$
then for some $v\in I$ one of its two spans has image of dimension at most $\epsilon k_v$ modulo $U$.

To prove this, suppose the implication fails. Select a basis of $U$ from old generators and active combinations, beginning with a basis of $S$. There are more than $\epsilon m$ nonbasis active rows. For each variable having such rows, take at least half its nonbasis rows on which the same side has nonzero coefficient. For this side choose $\lceil\epsilon k_v\rceil$ occurrences whose vectors are independent modulo $U$. These choices give disjoint rectangles of total area
$$
 H\ge \epsilon^2 m k_*/2.
$$
Use the selected occurrence columns separately for each variable. **No joint independence between different variables is needed.**

Erase the chosen side's letter in each rectangle to the ordinary zero, leaving the opposite letter and the primed blank distinguishable. For fixed choices there are at most $4^{N-H}3^H$ visible arrays for $N$ cells. In the ambient $3m$-space extend the common basis of $U$ by the chosen vectors for one variable, then by coordinate vectors to a basis $Q_v$. None of the erased rows enters the common basis. At a selected row let $y$ be its combination after erasure, and $\gamma$ its nonzero chosen coefficient. The erased bit at a chosen occurrence is minus the corresponding coordinate of $Q_v^{-1}y$ divided by $\gamma$. Indeed the original row lies in $U$. This recovers all bits using the same $O(m)$ coefficient indeterminates throughout.

For clarity, the basis completions cost at most $2^{3m}$ choices **per distinct completion if recorded naively**. We avoid that expense as follows. Fix a single completion of the common basis by coordinate vectors. In its quotient coordinates choose pivot rows for each variable's independent selected occurrence columns. There are at most $(3m)^{\lceil\epsilon k_v\rceil}$ choices per variable. Solving on just those rows recovers the same coefficients since the projected $y$ lies in the span of those columns. Equivalently, complete $Q_v$ by retaining all the coordinates of the common completion except these pivots. The total number of labels, indices and pivots recorded is $O(m)$ since $\sum k_v\le3m$. Including the old generators, ordered basis, subsets and side choices, there are at most $2^{O(m\log(2m))}$ descriptions. Old generators can be chosen from the eight possible triples in each block.

For any visible array and description, Cramer's rule gives $H=O(m^2)$ ratios of integer polynomials of degree $O(m)$ with at most $2^{O(m\log(2m))}$ signed monomial occurrences each. As in [N, Lemma 6], at most $2^{O(m\log(2m))}$ Boolean words arise over all fields combined. Indeed for each attainable word multiply the numerators at ones and denominator-minus-numerator at zeros. This integer polynomial isolates the word at its witnessing evaluation. All subset sums of the resulting polynomials differ, by evaluating at a word in the symmetric difference. Each sum uses at most $(O(m^3)+1)^{O(m)}$ monomial slots with polynomially many bits per coefficient, even allowing $2^H$ summands. Taking binary logarithms of the number of possible sums proves the word bound. The failure probability is at most
$$
 2^{O(m\log(2m))}(3/4)^{\epsilon^2 m k_*/2}.
$$
This proves the estimate after enlarging $C_\epsilon$.

**Consequence for any witness.** Suppose $W$ contains a permitted combination for every test and $S_0$ is an initial old space. For some subset $P$ of the variables and chosen bits $\sigma_v$,
$$
 \dim((W+S_0)/S_0)\ge
 \dim((S_0+\sum_{v\in P}E_{v,\sigma_v})/S_0)
 +\sum_{v\notin P}t_v-4\epsilon m. \tag{1}
$$
Start with all variables active and $S=S_0$. If the dimension of the image of $W$ modulo $S$ is at least the sum of active budgets less $\epsilon m$, stop. Otherwise apply the joint estimate to the active combinations and $S$. Since $U\subseteq W+S$, the indicated side has image of dimension at most $\epsilon k_v$ modulo $W+S$. Adjoin that entire side to $S$, remove the variable and repeat. All old spaces remain blockwise binary-generated. When $S$ grows by $d$ dimensions the image dimension of $W$ falls by at least $d-\epsilon k_v$ by subtraction. Summing proves (1) without assuming the chosen sides lie in $W$.

We require both symbols in every test. For deterministic uses there are boundedly many variables per component before repeating equations $L_0$ times. Its block count is proportional to $L_0$, so the estimate applies for sufficiently large fixed $L_0$, and the probability any row misses a side is at most $12m(3/4)^{k_*}$. Choose one successful table per component type, including orders and bit patterns. These are finite constants of the reduction. Even effective selection is possible. Failure for fixed tables is a finite disjunction of polynomial systems by minor tests, with inequations expressed by inverse variables. Dovetail certificates of ideal membership of $1$ over the integers with finite-field witnesses for each system, since every nonzero finitely generated ring over the integers has a finite residue field.

## 3. Passing to the tensor

Repeat each equation equally, writing $m$ for the new total and $u$ for the minimum number violated. Within each block use Nunley's pairs of coordinate strings
$$
 (100,001),\quad (110,011),\quad (010,111)
$$
in order $X,Y,Z$, exchanging the two choices in the last pair for an odd right side. In the consecutive-difference basis these are the opposite-edge pairs of a tetrahedron. One edge per position gives a triangle for satisfaction and a tree otherwise. Thus the rank is two or three respectively. Any two edges are independent, and both edges of a pair together with one from a different pair form a tree. This works over every field by leaf deletion.

For $s=\sum t_v$ take bases $f_1,\ldots,f_s,z$ and $c_1,\ldots,c_s$ and form
$$
 T=\sum_{j=1}^s \big((a_j+b_j)\otimes f_j+a_j\otimes z\big)\otimes c_j .
$$
The two sums in each test have disjoint nonempty supports. Thus $T$ is binary. By [G, Theorem 4.1, (4.3) and (4.5)], geometric border rank and geometric border cactus rank both equal $s$ plus the minimum witness dimension over the algebraic closure. Indeed $g_j=a_j+b_j$ is nonzero and $(g_j,a_j)$ spans the same plane as $(a_j,b_j)$. Ordinary rank over any field satisfies
$$
 R(T)\le s+2m+u .
$$
Subtract the $s$ simple tensors $(a_j+b_j)\otimes(f_j+\sigma_v z)\otimes c_j$ for a minimizing assignment. The remaining matrix in row $z$ has columns $a_j$ or $-b_j$ in the span of the selected occurrence vectors, of rank $2m+u$.

## 4. Three tests per equation, deterministically

Choose a sufficiently large constant repetition $L_0$ divisible by four. Give each $X$ variable $3k_v/2$ tests and each $Y,Z$ variable $3k_v/4$ tests. Thus $s=3m$. Use the joint estimate on individual stars of $X$ and separately on the bounded components of $Y,Z$ from Section 1. Include each incident equation block once within a component. Each family separately partitions the blocks. Only finitely many local types occur by the original degree and component bounds.

On an $X$ star take the span of the chosen combinations there, a subspace of $W$. Apply the proof of (1) with zero initial space and this one variable.

* If the variable is removed, retain its chosen side and bit. The intersection of $W$ with this side has dimension at least $k_v-4\epsilon k_v$ since the side has image of dimension at most $\epsilon k_v$ modulo the local witness.
* Otherwise mark the variable and retain both sides. The local witness lies in their sum and has dimension at least $3k_v/2-4\epsilon k_v$.

Let $S_0$ be the sum of the retained spaces, $b$ the number of blocks at marked variables. The stars are disjoint, whence
$$
 \dim(W\cap S_0)\ge m+b/2-4\epsilon m.
$$
Now use (1) within each $Y,Z$ component with the restriction of $S_0$ as old space and the span of its own test combinations as witness. Their images lie in disjoint summands modulo $S_0$, so the bounds add to a lower bound on the image dimension of $W$. Call a variable chosen in (1) fixed and a remaining one free. Count $3/4$ per free occurrence. In each unmarked block the rank of fixed sides modulo the first edge plus the free charge is as follows.

| Free positions among the last two | Contribution |
|---|---|
| None | $1$ plus the violation indicator |
| One | $1+3/4$ |
| Two | $3/2$ |

In a marked block it is at least $1$, since either a fixed edge completes a tree with the first pair or there are two free charges. Fill in all free bits and marked first bits independently and fairly. The expected violation count is at least $u$. Each block with a random bit fails with probability $1/2$. The first-stage surplus $b/2$ covers exactly this cost on marked blocks. Consequently
$$
 \dim W\ge 2m+u-8\epsilon m .
$$
Take $B=\lceil(5+\eta)m\rceil$. Choose $\eta,\epsilon$ small enough that $11/2-\eta-8\epsilon>\rho(5+\eta)$ and increase the constant repetition to absorb rounding. Each test meets only boundedly many blocks.

## 5. Five tests per two equations with random tables

Here no component condition is needed. Repeat the bounded-degree parity instance $L_0$ times with $L_0$ a sufficiently large constant multiple of $\lceil\log_2(2M)\rceil$, divisible by six. Take $t_v=5k_v/6$ for every variable, so $s=5m/2$. Use the joint estimate on the whole instance with $S_0=0$. To ensure every test has both symbols using a bounded number of fair bits, sample the entire array independently $2m+2$ times, taking the first valid array. If all trials miss the condition substitute any valid array. The probability of an invalid trial is below $1/2$ for a sufficiently large constant multiplier. The first valid array, conditional on success, has the law of one draw conditioned on validity. Hence the probability of not obtaining the joint estimate is at most $2^{-2m+1}+2^{-2m-2}\le 2^{-m}$ for $m\ge 2$.

Apply (1) and again fill in free bits independently. Fully fixed blocks have rank two plus their violation indicator. For $j=1,2,3$ free positions the fixed vectors are independent, so the rank plus the free charges is
$$
 3-j+5j/6\ \ge\ 5/2.
$$
Thus $\dim W\ge2m+u-4\epsilon m$. Take $B=\lceil (9/2+\eta)m\rceil$ and choose $5-\eta-4\epsilon>\rho(9/2+\eta)$ with rounding absorbed as before. Ordinary completeness is independent of the table estimate. Each test uses $O_\rho(\log(2m))$ occurrences. Within this accounting the limit $10/9$ has a natural explanation. The excess above $s$ never exceeds $s$ (take one vector per test), and the all-free charge $5m/2$ already exhausts the entire test budget.

## Sources

* [G] D. Ganz, [Constant-factor hardness of complex tensor border rank](https://hexagonmath.org/pdf/2612.02657v1#page=15), Theorem 4.1.
* [N] J. Nunley, [Hardness below 12/11 for three-way tensor rank versus geometric border rank](https://hexagonmath.org/pdf/2612.13162v1), Sections 3–8. The simultaneous erasure proof above extends the one-table counting argument there.
* [H] J. Håstad, [Some optimal inapproximability results](https://doi.org/10.1145/502090.502098), JACM 48 (2001), Section 5.
* [LC] [Optimal Inapproximability of Generalized Linear Equations over a Finite Group](https://doi.org/10.4230/LIPIcs.ICALP.2026.30), Theorem 5 (bounded-degree Label Cover).

These are written proofs using the cited results, without formal verification.
