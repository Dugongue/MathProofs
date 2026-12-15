# The exact price of adaptive verification with a shared error budget

Suppose a hidden answer consists of $n\ge1$ independent symbols. Each alphabet has at least two elements and all tuples occur. A question reads one coordinate, costing $c_i>0$ for coordinate $i$. One may use fresh copies of the same readout, each at most once. Supply at least $2t+s+1$ copies per coordinate. Across the entire transcript an adversary may substitute a wrong symbol at most $t$ times and visibly erase at most $s$ replies. The entire tuple must be recovered.

Relabel so $c_1\ge\cdots\ge c_n$. Put $C=\sum_i c_i$. The least fixed price and least adaptive worst-case price are respectively
$$
 P=(2t+s+1)C,\qquad
 D=s c_1+(t+1)C+
 t\max_{1\le i\le n}\left(c_i-\sum_{j>i}c_j\right).
$$
In particular $D=n(t+1)+t+s$ for unit costs. Under unequal prices, a strategy can be optimal by taking the most expensive symbol first.

## Sufficiency

The fixed strategy asks $2t+s+1$ copies per symbol and uses the surviving strict majority. For the adaptive strategy visit coordinates in the displayed order. Upon entering coordinate $i$, let $b_i$ be the remaining flip allowance, initially $t$. Ask until some symbol has appeared $b_i+1$ times. It must be the true symbol. Count the other surviving replies at this coordinate as $u_i$ errors and put $b_{i+1}=b_i-u_i$. This spends at most $2t+s+1$ copies at any one coordinate.

Erasures cost at most $s c_1$ in total. The surviving replies cost exactly
$$
 \sum_i c_i(b_i+1+u_i)
 =(t+1)C+\sum_i u_i\left(c_i-\sum_{j>i}c_j\right).
$$
The coefficients come from the extra wrong reply now and one fewer required correct reply at every later coordinate. Since the last coefficient is positive and $\sum_i u_i\le t$, the claimed upper bound follows.

## Necessity

If a fixed strategy takes fewer copies of one coordinate, two tuples differing only there can be made indistinguishable by erasing up to $s$ differences and splitting the rest between two flip allowances.

Fix a prefix size $i$ for the adaptive lower bound. Start with any tuple. Erase the first $s$ requests to coordinate one, answering all other requests truthfully. Even on this run every coordinate must eventually receive at least $t+1$ surviving replies. Otherwise a different tuple changing just that coordinate can give the same transcript by lying on those replies. The same erasures are allowed.

Let $a$ be the last coordinate among the first $i$ to receive its $(t+1)$st surviving reply on this run. Follow the run up to the instant just before that reply. The erasures have already been spent, the other $i-1$ coordinates in the prefix each have at least $t+1$ surviving replies, and $a$ has exactly $t$. Now give the next $t$ answers on $a$ a different fixed value, starting with the pending reply when $t>0$. Answer everything else honestly. Up to the end of this block of lies, the transcript is consistent both with the original tuple and with the alternative using that different value at $a$. The latter can explain the initial $t$ true replies as its lies. Thus at least one further reading of $a$ is necessary. This also covers $t=0$ by taking the pending first reading.

Every coordinate outside the prefix still needs at least one surviving reply since its value is unconstrained by all other coordinates. The price on this run is at least
$$
 s c_1+(t+1)\sum_{j\le i}c_j+t c_a+\sum_{j>i}c_j
 \ \ge\ s c_1+(t+1)C+t\left(c_i-\sum_{j>i}c_j\right).
$$
Maximize over $i$. This proves equality against arbitrary interleavings. $\square$

## Application to shared matrix measurements

Suppose a finite family of linear measurements $A_i:V\to Y_i$ has joint map onto $\bigoplus_i Y_i$ and every $Y_i$ is nonzero. Recovering $v$ modulo the common kernel is exactly recovering the tuple of independent symbols $A_i v$. Thus the prices above apply to noisy copies of those measurements, with one arbitrary vector substitution counted as one error.

For example, take a forest of differences of Hermitian compressions with proper frame sizes $d_i<r$. For generic frames on an ambient space of dimension $r$, if $\sum_i d_i^2\le r^2-1$ the graph rank theorem gives surjectivity, since the codomain has that dimension sum. At equality the only ambiguity is a scalar matrix. This connects exact identification to verification prices. Adding other allowed comparisons can introduce dependencies and can invalidate the independent-symbol lower bound.
