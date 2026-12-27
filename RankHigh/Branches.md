# Rational recurrences, differential equations and zeta values as fractional Haemers offsets

Write $h_k(G)$ for the infimum of rank divided by block size of fitting matrices for a finite simple graph $G$, with identity diagonal blocks and zero blocks at distinct nonadjacent pairs. Fields $k$ have characteristic different from two.

Use the field $L$ of controlled reals from [the elliptic integral proof, Section 1](Rays.md). Thus after a positive rational affine rescaling into $(0,1)$ the number is a two-sided rank endpoint. This means a finite system of polynomial equations on signs, closed under reversal, has an event of rank $xD+O(\eta)$ whenever the maximum residual rank is $\eta$ in dimension $D$, with models of vanishing relative defect. A sign is an involution, its event is half the sum of the sign and identity, and reversal fixes the signs and reverses words. The system and bounds are uniform over the indicated fields. We use the real closed field property from that proof and [the graph conversion](Appendix.md). For each $y\in L$ there is a finite graph with $h_k(G)=N+y$ for one integer $N$ simultaneously over these fields.

**Theorem.** Suppose $v_{n+1}=A(n)v_n$, where $v_0$ is a rational column and $A$ a square matrix of rational functions over the rationals, defined at every nonnegative integer and with finite limit $A_\infty$ at infinity. For $z\in L$ with $|z|\rho(A_\infty)<1$, where $\rho$ denotes spectral radius, every entry of
$$
 \sum_{n\ge0} v_n z^n
$$
belongs to $L$.

Consequences include all $\zeta(s)$ for integers $s\ge2$, the exponential and the positive-argument logarithm on $L$, and values obtained by continuation of ordinary linear differential systems with rational function coefficients, as specified below. This supplies exact offsets. It does not establish a noncomputable graph value.

## 1. A rank table

First suppose $\rho(A_\infty)<1$. Products $A(n-1)\cdots A(i)$ are uniformly bounded for $0\le i\le n$. Indeed a fixed power of the limit has operator norm less than one by Jordan form, hence consecutive products of that length contract uniformly sufficiently far out. In particular the columns are bounded. By a rational affine coordinate change write each component as a fraction in $[0,1]$, say $r_{n,i}=1/2+v_{n,i}/M$ for a sufficiently large positive integer $M$. Their update is affine with rational function coefficients and unchanged linear part.

We describe local tests on a table of signs. Row $n$ has sites $(n,j)$ for $0\le j\le n$ and a fixed finite number of entries per site. Each test is a polynomial with dyadic coefficients, using data at $(n,j),(n,j+1),(n,0),(n+1,0)$ as applicable, with guards $j=n,j<n,n=0$ allowed. For completely arbitrary matrices in these positions we test sign squares as well. Let $\delta_n$ be the largest residual rank of the row's tests. We shall have, for each designated event matrix $E_{n,i}$ at $(n,0)$ in common dimension $d$,
$$
 \left|\operatorname{rank} E_{n,i}-d r_{n,i}\right|
 \le C\sum_{l=0}^n(l+1)^C\delta_l . \tag{1}
$$
The same holds for $I-E_{n,i}$ with fraction $1-r_{n,i}$. Any finite initial segment admits exact models with diagonal events and permutation auxiliaries in some common dimension, including reversed equations.

Here are details. Use the event polynomials $(I+J)/2$ even for an unverified sign entry $J$. Include square tests for all letters accessed by a test, so errors in each such idempotence cost $O(\delta_n)$. An addition of two ranks to a third is imposed by conjugating separate copies of the two events by products of two fresh signs, making the conjugates annihilate in both orders and requiring their sum equal the third. Rank error is $O(\delta_n)$: repair signs on the invariant kernels of their square defects by identity extension, then trim each image to the kernel of the opposite event by postcomposing with a projection within the image. The rank losses are bounded by the product ranks. This proves additivity to the required error and works for sums bounded by $d$ at the target. Exact coordinate models use permutations, each a product of two involutions by reflecting cycles. Fixed integer multiples and rational subdivisions within the same size bound follow by repetitions. Identity and zero are allowed constants.

After clearing the denominators of an update and rearranging signs, the two sides are nonnegative integer sums of monomials $n^p$ times ranks of inputs, outputs or identity. The leading multiplier of each output is a nonzero integer at every $n$. For each occurrence of an underlying rank $a$ (including constants) first encode a rank $b$ with
$$
 B(n+1)^h b=a
$$
for fixed $h$ at least all the degrees and $B$ at least the sum of all absolute coefficients plus one. To implement multiplication by $n$ for a given operand keep a partial sum at each site $j$, require zero at $j=0$, increment by the operand into the next site for $j<n$, and identify the final sum at $j=n$ with an event at site zero. For the first guard use the additional test $j=0$. Adding the operand once more implements multiplication by $n+1$. Use one independent family of entries for each successive multiplication. Apply these operations to the divided ranks $b$, equate the resulting two sums, and impose the fixed rational initial data similarly at $n=0$. All operands for a multiplication may be kept at site zero. The additions have enough room by the choice of $B,h$. On any finite segment all desired fractions are rational, so clearing denominators gives the asserted models, using the next row's input events where needed.

Each running sum has error $O((n+1)\delta_n)$ and only a fixed number of successive multiplications occurs. Consequently after multiplying through by $B(n+1)^h$ all errors still cost at most a fixed polynomial in $n+1$ times $\delta_n$. Dividing by the nonzero integer output coefficient gives the intended affine recursion on ranks with this additive error, with its constant term multiplied by $d$. The uniform bound on transition products proves (1). The complement statement also follows by repairing the designated sign within its square defect.

## 2. Reading all tests with fixed words

Use two fixed shifts $S,T$, each a product of two signs, one sign $X$ and one sign $D_i$ per entry type. For site $(n,j)$ replace its letter of type $i$ by
$$
 ((S^n T^j)D_i(T^{-j} S^{-n})X)^2 .
$$
No shift relations are required. Thus for any fixed signs the evaluation gives a single table to which (1) applies. Conversely any finite requested rectangle of sign data is obtained up to simultaneous common amplification. Take a tensor factor per site on a sufficiently large finite rectangular torus, each factor a direct sum of two copies of the desired space. Use cyclic tensor shifts taking the addressed site to the origin, $X$ the swap of the two summands there, and $D_i$ the tensor product over sites of $\operatorname{diag}(J_{n,j,i},I)$ for the prescribed signs, with unused sites filled by identity. Squaring cancels all factors except the origin where it duplicates the desired letter. The shifts are permutation matrices. For symmetric prescribed signs every generator here is symmetric as well.

Use the binary branching construction of [the elliptic integral proof, Sections 2–4](Rays.md), with $c=3$. A word of length $n$ containing $j$ letters of the second kind represents $(n,j)$. Carry pairs of variable registers for $S^n,T^j$ and their inverses, initialized to identity. Advance by multiplying by $S$ on every step and $T$ on the second kind only, with inverse updates in reverse order. Include $S,T$, their inverses, $X,D_i$ as fixed coordinates (for $S,T$ include their individual signs too). Include separate counter powers for $n,j,n-j$ with the common fixed zero-test operators as in that proof. Guards use their zero tests or complements. One-step neighboring sites use one more multiplication. All variable group registers are products of two signs with reversed inverses, possible in the intended models since the powers are permutations.

For precision we detail how the estimates are used. Let $0<x<1$ be a controlled input with a two-sided presentation at fraction $x$. Use the tuple $\mathbf Y$ just described, the root $P$, two tails $T_1,T_2$, maps $\Phi_1,\Phi_2$, endpoint readout $B_x$ and acceptance event $W$ with exactly the copying, commutation and initialization equations of that proof. In particular $PW=P$, $\Phi_l(W)=WB_x$, and $\Phi_l(\mathbf Y)=f_l(\mathbf Y)$ where $f_l$ is the indicated update. The endpoint generators commute with the tuple and $W$, and are outside the copied tuple. Each substituted report has size $O(n+1)$ because each register evolves by multiplication by fixed words. The rank of $P$ is $d=D/3+O(\eta)$.

For each fixed test type let $M$ be its report multiplied by its guards. On the root, substitute the initial registers and compress the fixed address signs to the root, repairing their square defects of rank $O(\eta)$ there. This gives a single table of dimension $d$. Write $M_{n,j}$ for the guarded evaluation on this table with true Boolean guards. The rank estimate is
$$
 \operatorname{rank}M(\mathbf Y)=
 \sum_{n\ge0}3^{-n}\sum_{j=0}^n\binom nj\operatorname{rank}M_{n,j}+O(\eta). \tag{2}
$$
For a designated event $E_{n,i}$ or its complement let $F$ be its report guarded by $j=0$, with no other guard. Then
$$
 \operatorname{rank}(WF(\mathbf Y))=
 \sum_{n\ge0}(x/3)^n\operatorname{rank} F_{n,0}+O(\eta). \tag{3}
$$

Indeed the branching estimates apply to general fixed report polynomials. At each word $w$ split the substituted rank over $P,T_1,T_2$. The root contribution differs from the true guarded report rank by $O((n+1)^2\eta)$ by telescoping and the counter estimate in [Section 5 of the universal graph proof](Universal.md). The tails contribute one third of the respective next ranks to the same accuracy by the copying equations. For the weighted report the next products acquire $B_x$, multiplying their ranks by $x$ to this accuracy: the endpoint generators preserve the image of each substituted weighted report up to leakage of rank $O((n+1)\eta)$ by commutation. Removing the leaking blocks and repairing the restricted signs gives the two-sided estimate there. The root weight is identity on $P$ up to the stated error. Thus (2) and (3) follow by summing since $\sum(n+1)^2(2/3)^n$ converges. The order of substitutions is immaterial for deciding the indices, as $S$ and $T$ powers are kept in separate registers. The guard in (3) leaves just one word at each depth.

## 3. Charging defects and recovering the value

Write $s_n=r_{n,i}$ or $1-r_{n,i}$ as appropriate. By (1)–(3),
$$
 \operatorname{rank}(WF)\le D\theta+K\sum_M\operatorname{rank}M+O(\eta),
 \qquad \theta=\tfrac13\sum_{n\ge0}s_n(x/3)^n ,
$$
for a fixed positive integer $K$. Indeed (2) pays at least $\sum_l3^{-l}\delta_l$ up to $O(\eta)$, and the coefficient of $\delta_l$ in (3) after applying (1) is at most a constant times $(l+1)^C(x/3)^l$, bounded by a constant times $3^{-l}$ because $x<1$.

Introduce an event $J=WF$ and for each test an event $J_M$ with $MJ_M=0$, including reversals. Thus the sum of the rank of $J$ and $K$ copies of every $\operatorname{rank}J_M$ is at most $D(\theta+Kp)+O(\eta)$ for $p$ test types. Require this sum to equal $(1+Kp)$ copies of the rank of a new event by rectangular comparisons as in [the implicit function proof](Control.md). In the models all readouts can be coordinate events, so partial coordinate matchings suffice. Consequently $(\theta+Kp)/(1+Kp)$ is an upper endpoint once we prove asymptotic equality.

Use the branching tree models through depth $m$ of [Section 4](Rays.md), with independent tensor factors for the address table, counter test and successive endpoint systems. Choose table entries to cover all tests through depth $m$, including neighbors, with the exact sign data of Section 1. All those signs can be symmetric since the events are coordinate and permutations factor into symmetric signs. Hence tested reports and reversals vanish to arbitrarily small relative error for fixed $m$ by improving the counter model. Take $J_M=I$. On each node take $J$ equal to the product of $W$ and the intended guarded coordinate event, using a basis where the endpoint readout is coordinate. The reversed equation holds to the same accuracy because the address and counter signs are symmetric and $W$ commutes with those operators. The rectangular comparison matches up to bounded rounding losses. The final tree level has vanishing proportion as $m$ grows. If the input fractions tend to $x$, the normalized rank of $J$ tends to $\theta$ by the tree weights and geometric domination, proving equality.

For the two choices of report the values of $\theta$ add to $1/(3-x)$, a controlled real. Using the implicit function lemma with positive affine coefficients on the two upper outputs separately, and adding controlled constants, gives upper endpoints for $\theta$ and its complement whenever interior. The endpoint cases are rational. This gives two-sided control as in [Section 1](Rays.md). Undoing the affine change in Section 1 now proves the theorem for $\rho(A_\infty)<1$ and arguments $0<z<1/3$ in $L$.

## 4. Rescaling and applications

For $z\ne0$ choose a positive rational $\lambda>\rho(A_\infty)$ with $\lambda|z|<1$. Replacing $v_n$ by $v_n/\lambda^n$ divides the transition by $\lambda$. Choose an even $m$ with $0<(\lambda z)^m<1/3$. Each subsequence indexed by $mn+j$, $0\le j<m$, of the rescaled columns has a rational initial value and a rational function transition matrix, the corresponding ordered product of $m$ transitions. Its limit has spectral radius less than one. Apply the preceding result at $(\lambda z)^m$, multiply by $(\lambda z)^j$ and sum. The $z=0$ case is immediate.

**Elementary and hypergeometric functions.** The series with coefficients $1/n!$ gives $\exp(z)$ for all $z\in L$. The logarithmic series for $-\log(1-z)$ uses the rational ratio $n/(n+1)$ starting at $n=1$. This gives $\log y$ on $0<y\le1$ in $L$ and inversion gives the rest. Likewise all $\operatorname{Li}_s(z)$ for integers $s\ge1$ and $|z|<1$ in $L$ are covered. Any series of rational coefficients with an eventual rational function ratio having finite limit is covered in the open disk of convergence on real arguments in $L$, by discarding finitely many terms (with terminating series trivial).

**Linear differential equations.** Consider
$$
 Q(t)f'(t)=P(t)f(t)
$$
with rational scalar polynomial $Q$ and rational polynomial matrix $P$, starting with a column in $L$ at a rational point. Values at real $t\in L$ on a segment free of zeros of $Q$ belong to $L$. Indeed at a rational center $a$ take a fundamental solution with identity initial value, using the local power series theorem for linear systems. With $Q_j,P_j$ denoting shifted coefficients and $f_n$ the Taylor coefficients of a column, we have
$$
 Q_0(n+1) f_{n+1}=\sum_{j\ge0}P_j f_{n-j}
                 -\sum_{j\ge1}Q_j(n+1-j) f_{n+1-j},
$$
using zero for negative indices. Stack the fixed number of consecutive coefficients needed into one column. Its transition has finite limit with uniformly bounded norm over centers on the segment, by compactness and $Q_0\ne0$. Sufficiently small increments therefore satisfy the spectral bound, and the resulting series solves the equation there by substitution and uniqueness. Use finitely many rational intermediate centers and multiply the fundamental matrices, with the original initial data as the final right factor.

**Integer zeta values.** Even values follow from $\pi\in L$ and Euler's formula. For odd values use [the Koecher–Leshchiner identity, equation (1)](https://arxiv.org/abs/0801.1591), writing $u=a^2$:
$$
 \sum_{j\ge0}\zeta(2j+3)u^j
 =\sum_{n\ge1}
 \frac{(-1)^{n-1}}{2n^3\binom{2n}{n}}
 \frac{5n^2-u}{n^2-u}
 \prod_{l=1}^{n-1}(1-u/l^2).
$$
The series on the right is locally uniformly convergent on $|u|<1$, since the products are bounded by $\exp(\sum_{l\ge1}1/l^2)$ and the binomial factor gives exponential decay. For any fixed $j$ form the coefficient column of each summand modulo $u^{j+1}$. From $n$ to $n+1$ the update is multiplication in this truncated polynomial ring by
$$
 -\frac{n^3}{(n+1)^3}\frac{(n+1)^2}{(2n+2)(2n+1)}
 \frac{5(n+1)^2-u}{(n+1)^2-u}\frac{n^2-u}{5n^2-u}
 (1-u/n^2).
$$
Thus the transition has rational function entries and tends to $-I/4$. The theorem at argument one, reindexing from $n=1$, proves $\zeta(2j+3)\in L$.

All these constructions preserve the common-field convention. The rank errors in the table are paid with a strict geometric margin. The argument does not give arbitrary right-c.e. offsets, nor a hardness assertion for two-row closedness.

