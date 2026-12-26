# A strong converse for arbitrary finite-group fibres

Informal proof. The alphabet at each input may be a different finite group, nonabelian groups are allowed, and there is no normality requirement. Even the group laws can be chosen anew for each piece of each output fibre. The receivers may use arbitrary functions.

We give two families with $N$ independent uniform keys. The normalized cost is the logarithm of the number of output symbols divided by the common log key size when keys have equal sizes.

* With two receivers per key, the cost required for nonvanishing success under the group restriction is at least $N^{1-o(1)}$ times the unrestricted zero-error cost.
* With **one receiver per key** and a vertex-transitive interference graph the ratio is at least $N^{1/2-o(1)}$, still with unrelated input groups.

These are asymptotic separations along sequences of graphs. The bounds below are finite and include unequal key sizes, error tending to one, and fibres partitioned into many cosets. We also prove a universal comparison with abelian subgroups in the common-alphabet case.

## A reduction for one piece

Write $M_i$ for the key groups, $L=\sum_i\log_2|M_i|$, and use base-two logarithms throughout. Assume every key is demanded. In a broadcast fibre consider one piece that is a left coset of a subgroup $H\le\prod_i M_i$. Its probability is $2^{-c}$, where $c$ is the log index. Let the conditional probability of simultaneous success on it be $\lambda>0$ and set $t=-\log\lambda$. Apply coordinatewise translations to work on $H$. Right cosets can equally be written as left cosets of conjugates.

For a receiver demanding $i$ with known coordinate set $K$ put
$$
U_{i,K}=\pi_i\{h\in H:h_j=1\text{ for }j\in K\}.
$$
At fixed known coordinates the conditional desired value is uniform on a coset of this subgroup. Thus $|U_{i,K}|\le2^t$ even if we give the receiver the piece index.

Order the coordinates. Write $H_S$ for the subgroup supported in $S$. Let $B_i,D_i$ be the projections onto $i$ of the subgroups supported respectively on the prefix ending at $i$ and suffix beginning at $i$. Set $C_i=B_i\cap D_i$ and $N_i=\pi_i H_{\{i\}}$. Telescoping the two chains of orders yields
$$
\sum_i\log[M_i:B_i]=\sum_i\log[M_i:D_i]=c.
$$
The commutator of lifts from these two supports is supported on $i$ alone. Hence $[B_i,D_i]\subseteq N_i$. Also $N_i$ is normal in $\pi_i H$ by conjugating the pure-coordinate elements. Therefore $A_i=C_i/N_i$ is abelian. The intersection index bound and $|N_i|\le2^t$ give
$$
\sum_i\log |A_i|\ge L-2c-Nt.
$$
The subgroup
$$
F=(H\cap\prod_i C_i)/\prod_i N_i\ \le\ \prod_i A_i
$$
has log index at most $c$ by restriction and cancellation. Every receiver uncertainty in $F$ still has size at most $2^t$: known coordinates trivial modulo $N_j$ can be made exactly trivial by multiplying by individual pure-coordinate elements of $H$.

**Universal comparison.** For identical $M_i=M$ and $\lambda>1/2$, every $N_i$ is trivial. Some $C_i$ is then an abelian subgroup of $M$ of log size at least $\log|M|-2c/N$. Restrict $H$ to this *same* subgroup in all coordinates. Its log index is at most $c$ and it is an exact independent subgroup, since all uncertainties were trivial. If every common abelian alphabet has exact independent-subgroup cost at least $b$ per message bit, then
$$
c\ge\frac{b}{1+2b/N}\log |M|.
$$
This works for every side-information pattern. In particular for sublinear optimal abelian cost the relative loss in the lower bound tends to zero. It transfers the nearly linear separation in [Abelian broadcast gap](../AbelianBroadcastGap/README.md) to arbitrary common groups.

## Matrices with complementary zeros

Take $q\ge2$ a power of two, $r=q^2-1$, $m>r$, $v=\binom mr$ and $d=\sum_{j=0}^{q-1}\binom mj$. Let $G$ on the $r$-subsets of $[m]$ have edges when the sets are distinct and $x=|S\cap T|$ is **not** $q-1\bmod q$. Neighbors are interfering keys. Write $\bar G$ for its loopless complement. We recall the scalar constructions from the [earlier proof](../AbelianBroadcastGap/README.md), in the spirit of Lubetzky and Stav's nonlinear index-coding separation.

1. $B(x)=\binom{x}{q-1}$ in characteristic two has diagonal one and vanishes at edges of $G$ by Lucas's theorem.
2. $P(x)=\binom{(x+1)/q-1}{q-1}$ has diagonal one and vanishes on edges of $\bar G$. Its binomial-basis coefficients belong to $\mathbb Z[1/2]$. Indeed for every odd prime the upper argument at integer inputs is locally integral, and binomial coefficients are then locally integral by density of nonnegative integers and continuity. Take forward differences at zero.
3. $R(x)=\prod_{j=1}^{q-1}(x-r+jq)$ has integer binomial-basis coefficients, the same zeros as $P$ and diagonal $c_0=q^{q-1}(q-1)!$. Write $a=v_2(c_0)$.

All three matrices factor through $d$ columns over the indicated rings, by factoring each $\binom{x}{j}$ through the incidence matrix of $j$-subsets. Thus the unrestricted asymptotic broadcast costs for $G,\bar G$ separately are at most $d$, by $B$ over the binary field and $P$ over the ternary field. The diagonal-one fit permits subtraction of known messages. Conversion of long alphabets costs vanishing relative overhead.


## Using the matrices on unrelated groups

For any subset of $v$ coordinates inducing a $G$ or $\bar G$ receiver pattern, restrict $F$ to these coordinates and to chosen subgroups $A'_i\le A_i$, setting other coordinates to zero. The log index is still at most $c$. Known outside entries are now fixed. Let $T=IJ$ be a scalar matrix of inner dimension $d$, diagonal $c'$ and zeros at the off-diagonal **known** positions, reversing the usual fitting convention.

Take $d$ copies of the quotient by the restricted subgroup, applied to the input after scaling its individual entries by each row of $J$. If all these quotient images vanish, combining rows with $I$ puts the vector $(T_{ij}x_j)_j$ in the restricted subgroup for each $i$. Thus $c'x_i$ belongs to the uncertainty subgroup of that receiver. The kernel has size at most $2^{vt}$ times the kernel size of diagonal multiplication by $c'$. Consequently
$$
dc\ge \sum_i\log|c'A'_i|-vt.
$$
No addition between different input groups is used. Dyadic scalars act on odd-order groups by modular inversion and preserve all their subgroups.

For $G$ receivers take $P$ on the odd components. Use $R$ on the sum of cyclic 2-primary summands of exponent $2^e$ with $e>2a$. Multiplication by $c_0$ retains at least half their log size. Together these two parts have log size at most $3dc+3vt$.

For $\bar G$ receivers fix $1\le e\le2a$ and restrict to the order-$2^e$ cyclic summands at every coordinate, allowing different multiplicities or none. Write $S$ for this product and $F'$ for its restricted subgroup. In each binary layer $2^j S/2^{j+1}S$, $0\le j<e$, take the image of $F'\cap2^jS$. Its receiver uncertainties have size at most $2^t$. Indeed multiply a lift by $2^{e-1-j}$ to kill known entries and embed the layer injectively into the order-two subgroup of $S$. Apply $B$ on each layer. The sum of the layer codimensions equals $\log[S:F']\le c$, so the total log size of this exponent part is at most $dc+evt$. Summing over $e$ bounds all short components by $2adc+a(2a+1)vt$.

### Two receivers per key

At every vertex impose both the $G$ and $\bar G$ demands with their respective known sets. Concatenating the two unrestricted codes costs at most $2d$ asymptotically. Applying the two estimates on the same $N=v$ coordinates and using the reduction yields
$$
Kc+BNt\ge L,\qquad K=(2a+3)d+2,\qquad B=4+a(2a+1).
$$

### One receiver per key

Take the lexicographic product $G[\bar G]$ on $N=v^2$ vertices. Across different rows adjacency is determined by $G$, within a row by $\bar G$. This graph is vertex-transitive by the permutation actions on the outer set and independently inside each row. Each column induces $G$, each row $\bar G$. Apply the odd and long component estimates down the $v$ columns and the short estimates across the $v$ rows. The same inequality holds with
$$
K=(2a+3)vd+2,\qquad B=4+a(2a+1).
$$
The unrestricted cost is at most $d^2$. Encode every row internally, then treat the row broadcasts as keys for an outer code. Each receiver knows all keys in its known outer rows, can compute their inner broadcasts, and recovers its own row broadcast before applying its inner decoder. Alphabet conversion causes only lower order terms for fixed graphs.

## Strong converse and network application

Suppose every output fibre is a disjoint union of at most $J$ pieces as above and there are at most $R_0$ outputs. The groups and the bijections identifying each coordinate with a group may vary between pieces. Set $D_0=\max(BN,K)$. Each piece of mass $p$ satisfies
$$
p\lambda\le 2^{-L/D_0}p^{1-K/D_0}
$$
by the per-piece inequality, including trivially the zero-success case. Summation by concavity gives
$$
\Pr(\text{joint success})\le 2^{-(L-K\log(JR_0))/D_0}.
$$
For equal log sizes $\ell$, any fixed fractional shortfall below $N\ell/K$ in combined output and piece cost forces exponentially small joint success in $\ell$. For fixed $q$ and growing $m$, the two-receiver ratio to unrestricted coding is at least $v/(2dK)$ with limiting lower-bound exponent $1-2/(q+1)$ in $N$. For one receiver the ratio is at least $v^2/(d^2K)$ with exponent $1/2-3/(2(q+1))$. Let $q$ increase and choose $m$ sufficiently large at each step. This proves both claims for single cosets and also for $\log J=o(\ell)$ at each fixed graph.

In the [single-encoder bit network](../OneEncoderBit/README.md) replace each key sink by the receiver list. Fixing $C,X,Y$ fixes the helper and all received non-key words except $W$. If the key fibres of $W$ at each such fixing obey the piece condition, the same success bound holds with $\log R_0\le28n$, even after averaging over the fixing. All other operations are unrestricted. The weighted transfer gives the matching unrestricted comparison up to the fixed factor $(28-\delta/3)/28$ even at deletion. This comparison is a separation, not an assertion that the subgroup cost bound is sharp.

For the arithmetic keys in [the earlier application](../AbelianBroadcastGap/README.md), lengths may now come from unrelated algebraic groups. At each fixed prime assume $\log|M_i|=n h_i\log_2 p+O(1)$ at precision $n$, with positive ranks of bounded ratio. The lower bound uses their sum while the unrestricted codes can pad to the largest length. Thus the same separation exponents hold. For rational vector extensions the all-prime identification of $h_i$ with generic rank is conditional on [He–Jian, Theorem 1.3](https://hexagonmath.org/pdf/2612.08419v1). No such input is used for the finite-group theorems.
