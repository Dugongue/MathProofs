# One contracting game on an interval

Use the [open games](Games.md) and the binary coding of the [power axis](Basis.md).

**Theorem.** There are fixed computable functions

$$
R:[0,1]^3\longrightarrow[0,1],\qquad Q:[0,1]\longrightarrow[0,1]
$$

and a fixed set $M$ of legal moves such that the following rule realizes every effectively open game on sequences of natural numbers. From state $s$ the first player chooses $a\in M$, the second chooses $b\in M$, and the new state is $R(s,a,b)$. The first player wins upon reaching $Q>0$, including at time zero. A play missing the target forever loses.

The map $R$ can be made a strict contraction in the state, uniformly in the moves. Both functions and the changes of initial state below are Gevrey of every order greater than one, with computable derivatives of every order. The legal moves form a fixed effective countable intersection of open sets, dense in a compact set of Hausdorff dimension zero.

In particular a single initial-state map of the lower power on the prescribed compact set yields the probability of degree $W$ in [Games](Games.md). The maps do not evaluate the winning predicate themselves.

## Encoding moves and histories

Take positive weights
$$
w_1=2^{-16},\qquad w_{i+1}=\exp(-\exp(4/w_i)).
$$
They are uniformly computable and $w_{i+1}<w_i^2/16$. Write $v(z)=\sum_{i\ge1}z_iw_i$ and $V=v(2^{\mathbb N})$. Gaps separating tapes first differing at $i$ are at least $w_i/2$. The extremely fast tails give Hausdorff dimension zero by covering with the $2^i$ cylinders. Encode a sequence of natural numbers by blocks of ones of the indicated lengths terminated by zeros. Precisely the tapes with infinitely many zeros occur. Their images form $M$. The required infinitely many zeros give an effective intersection of relatively open conditions, and $V$ itself is effectively closed. This is a homeomorphism from Baire space to $M$.

For an index $e$ and input tape $y$ the initial state is $v(0\,1^e0y)$. For subsequent states prescribe

$$
R(v(z),v(p),v(q))=
w_1+\sum_{i\ge1}(z_iw_{3i-1}+p_iw_{3i}+q_iw_{3i+1}).
$$

The leading one means a round has been played. Unpack each triple to recover the previous state and both moves. Continue until the leading zero and the index are seen. Every finite history can thus be read without confusion about its length. A finite inspection at any earlier round requires only finitely many digits now. The successful histories of the universal open game form an effectively open subset of $V$ on reachable encodings. Indeed enumerate all finite verifications obtained by unpacking, allowing digits beyond those used to be arbitrary. A cylinder requiring a first-player move alone can be recognized at the end of that round, with the second move ignored. This delay does not change the winner.

## Smooth estimates

Put $b(t)=\exp(-\exp(1/t))$ for $t>0$ and zero otherwise. Let $H$ be the integral from zero to $t$ of $b(x)b(1-x)$, divided by its integral on $[0,1]$. It is constant outside that interval, strictly increasing inside and flat at both ends.

For $0<t\le1$ on the complex disk $|z-t|\le t^2/8$ one has $|1/z-1/t|\le1/7$, hence $\Re\exp(1/z)\ge\exp(1/t)/2$. The Cauchy integral formula gives

$$
|b^{(k)}(t)|\le k!8^k t^{-2k}\exp(-e^{1/t}/2).
$$

These bounds tend to zero at the left endpoint for each fixed order. For $x\ge1$ the function $x^{2k}\exp(-e^x/2)$ decreases beyond $4\log(k+2)$. Thus by the product rule and integration, $H$ and any fixed polynomial in $H$ have order-$k$ derivative bounds $C^{k+1}k!\log(k+2)^{2k}$ for an effective constant $C$. The positive normalizing integral has an effective lower bound by restriction to the middle third. Derivative estimates, the explicit formulas away from the endpoints and the endpoint bounds give effective approximations including the integral.

We will interpolate a function given on a compact subset of a line. Across each gap of length $d$ add its endpoint increment times the step $H$ rescaled to that gap and constant beyond it. Suppose the endpoint increments are bounded in absolute value by $C_0\exp(-\exp(1/d))$. Scaling costs $d^{-k}$. Maximizing as above adds at most a factor $C_1^{k+1}\log(k+2)^k$. The derivative supports on distinct gaps have disjoint interiors. Hence the resulting bound is

$$
C_2^{k+1}k!\log(k+2)^{3k}.
$$

This implies the Gevrey bound $C_\sigma^{k+1}(k!)^\sigma$ for each $\sigma>1$, since $k!\ge(k/e)^k$. For the value series we check telescoping and absolute convergence below. For derivatives, the same estimates with half the exponential retained make the tails uniformly small as the remaining gap lengths go to zero. This proves termwise smoothness. Finitely many exceptional large gaps can be absorbed in the constants.

## Extending the update and the initial states

Extend each of the three separate digit sums defining $R$ on $V$ by step interpolation, constant off the hull. At a gap for digit $i$ the increment is at most $2w_{i+1}$ since all output indices are at least $i+1$. This is at most $2\exp(-\exp(1/d))$ by the gap lower bound. The sums are increasing on $V$. After the gaps through digit $i$ are accounted for, total residual oscillation is bounded by $2^i$ times twice the first unused output weight, tending effectively to zero. This proves telescoping and preserves the range.

For the state component the slope on each gap is at most $4\|H'\|_\infty w_{i+1}/w_i$. It can be made below $1/2$ throughout by decreasing the initial dyadic $w_1$ if necessary, before fixing any of the maps. Higher derivatives vanish on $V$. Thus even contraction in the state is compatible with exact recovery of the history.

For the initial map $g(y)\mapsto v(0\,1^e0y)$ use the same construction on the original Cantor set. The gaps at digit $i$ are at least $(r-l)2^{-i^3}/2$, while the increments are at most $2w_{i+1}$. The recursion gives $1/w_i\ge 2^{i^4}$ for all sufficiently large $i$ by induction, so the interpolation estimate applies. The same residual bound proves telescoping. All estimates give effective tails for each derivative order.

## A positive target

For each enumerated successful cylinder choose a rational interval containing its part of $V$ and meeting no other part, using the gaps. In enumeration step $j$ with interval length $d$ put a positive bump on that interval by rescaling $H(1-H)$ and multiplying by $2^{-j-1}\exp(-\exp(1/d))$. Use at most one cylinder per step, with zero contribution on idle steps. The scaling estimate and geometric factors give the same derivative bounds and effective tails even for overlapping intervals. Sum the bumps for $Q$. Positivity on $V$ is now exactly membership in the enumerated union. This proves the theorem.

## Why the choice of moves matters

For comparison, replace $M$ by an effectively compact nonempty move set and keep the continuous computable update and open target. Let $U_0$ be the target and let

$$
U_{n+1}=U_n\cup\{s\mid \exists a\ \forall b\ R(s,a,b)\in U_n\}.
$$

These sets are open. Compactness of the response set makes the universal condition open in $(s,a)$ by a finite subcover. With the usual effective compactness and an effective dense sequence of possible first moves, this also makes each $U_n$ effectively open uniformly in $n$. If some first move guarantees entry into $\bigcup_n U_n$ for all responses, one finite stage already works by compactness and nesting. Thus the union is a fixed point. Outside it the second player can avoid it forever. Every winning initial state therefore admits a finite horizon and membership at computable initial states is semidecidable. Our move set omits the countably many eventually-one tapes in $V$, and this compactness conclusion no longer applies.
