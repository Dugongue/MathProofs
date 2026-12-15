# Every question can be essential at logarithmic adaptive depth

Fix nonnegative integers $s,t_0,t_1$. A world gives truthful bits on $n$ coordinates and requires one output bit $c$. Up to $s$ replies may be visibly erased, and up to $t_c$ others flipped. The output is unknown to the strategy. Each coordinate may be requested once per branch. We allow promises on the worlds, and write $D$ for least worst-case adaptive depth and $P$ for the smallest number of coordinates fixed in advance that always suffice.

**Theorem.** For sufficiently large $n$, the smallest $D$ among problems with $P=n$ is
$$
 \log_2 n-s\log_2\log_2 n+O_{s,t_0,t_1}(1).
$$
The maximum ratio $P/D$ among nonconstant solvable problems on $n$ coordinates is
$$
 \frac{n}{\log_2 n-s\log_2\log_2 n+O_{s,t_0,t_1}(1)} .
$$
In the construction attaining the first estimate every coordinate is individually indispensable to a fixed strategy. This includes the bits used for addressing and for selecting the final question.

Put $k=s+t_0+t_1$. A fixed set fails if it sees at most $k$ differences between two admissible worlds with opposite outputs. Erase up to $s$ disagreements and split the remaining discrepancies between their flip budgets. Conversely an ambiguous transcript implies such a pair. Thus to make every coordinate necessary it suffices to exhibit for each coordinate two opposite worlds with exactly $k+1$ differing bits including it.

## The universal lower bound on depth

In a decision tree of depth $d$, the labels of all internal nodes suffice as a fixed set. Follow the tree on the returned bits and stars. Since no question repeats on a branch, it encounters at most the allowed corruptions. A prefix of length $i$ with $j$ erasures has at most $\binom ij 2^{i-j}$ possibilities. Consequently
$$
 P\le\sum_{i<d}\sum_{j\le\min(i,s)}\binom ij2^{i-j}\le C_s 2^d d^s
$$
for $d\ge1$ with a constant depending only on $s$. Taking logarithms, separating the case $d\ge\log_2 P$, gives $d\ge\log_2 P-s\log_2\log_2 P-O_s(1)$ for large $P$. This proves the required lower bound for $P=n$. It also gives the upper bound on the ratio, since $p/(\log_2 p-s\log_2\log_2 p-C)$ is eventually increasing for each fixed $C$, and bounded $P$ contributes only a bounded ratio.

## Disjoint sets of addresses

Ask $m$ address bits. An address is a string of replies including any erasures. There are $N=\binom ms2^{m-s}$ addresses with exactly $s$ erasures. Choose $k$ marked positions and fix the bits on all unmarked positions. The resulting pattern consists of every address obtained by erasing $s$ marked positions and putting arbitrary bits on the remaining marked ones. Its size is the constant
$$
 C=\binom ks2^{k-s}.
$$
We can pack at least $N/C^2$ pairwise disjoint patterns. Position permutations and bit changes act transitively on the addresses with $s$ erasures and preserve the pattern family. Thus a uniformly chosen pattern contains each such address with probability $C/N$. A maximal disjoint collection of $a$ patterns meets every pattern. By the union bound $1\le a C^2/N$. This includes $k=s=0$.

## Reusing the final questions as selectors

Let $R=s+\max(t_0,t_1)+1$. Call an $h$-bit string neutral if both symbols occur more than $R$ times. The number $M$ of neutral strings satisfies $M/2^h\to1$ as $h$ increases, by counting the two tails of the binomial sum. Fix $h$ large enough that $M>16hC^2$.

Choose the least $m\ge k+1$ with $NM\ge n C^2$. Since $\binom ms2^{m-s}$ grows by a factor tending to two at each step, for large $n$ we have
$$
 N<3nC^2/M,\qquad m=\log_2 n-s\log_2\log_2 n+O_{s,t_0,t_1}(1).
$$
Indeed $N$ is within fixed factors of $n$, and $\log_2 N=m+s\log_2 m+O_s(1)$ first gives $m\sim\log_2 n$, then the displayed estimate.

The other $n-m$ coordinates form a pool. Give every pool coordinate a distinct pair consisting of a packed pattern and a neutral string. There are enough such pairs. At any address in a packed pattern the assigned pairs prescribe a menu of at most $M$ pool coordinates, one per used neutral string. At all other addresses the menu is empty.

For each possible address with at most $s$ erasures designate $h$ distinct pool coordinates as selectors. Require that no selector is used at two addresses and that every selector is outside its own address's menu. This is possible greedily. There are at most $2N$ relevant addresses for large $m$, by the binomial formula for the lower erasure counts. At each choice fewer than $2hN$ previous choices and at most $M$ menu entries are excluded, with $2hN+M<n-m$ for large $n$. A selector at one address may be the final question at another.

After receiving the address, ask its selectors, treating stars there as zero. If at most $R$ symbols differ from $c$, return $c$. Since $h>2R$ this is unambiguous. Otherwise the string is neutral. Ask the indicated menu question and return its reply, interpreting an erasure as zero, or return zero for an unused string. The depth is at most $m+h+1$ with no repeats.

Admit precisely those worlds whose honest output $c$ is preserved under every allowed corruption for $c$. We prove the claim by constructing pairs of such worlds. An address is reachable for a proposed world of label $c$ if its prefix can occur within the stated budgets for $c$. Reachability depends only on the address bits.

## Why no question can be dropped

**Pool coordinate $y$.** Let its assigned pair be a pattern and a neutral string. Make two worlds differ on all $k$ marked positions, agree with the prescribed bits elsewhere in the prefix and give $y$ value zero in the first and one in the second. Aim for labels zero and one respectively. A common reachable address must use all $s$ erasures on disagreements and exhaust both flip allowances, since each of the $k$ differences consumes at least one erasure or flip between the two worlds. Each such address belongs to the pattern. Give its selectors the specified neutral string identically in both worlds. None of them is $y$ by construction. No errors can remain on a common address. Both worlds return the intended bit by reading $y$.

At an address reachable for only one world, set its selectors to that world's label in both worlds, except for $y$ if it occurs. At most one bit deviates initially, and the total number of deviations after corruption is at most $R$. Thus the label is guaranteed irrespective of the menu. Selector sets are disjoint, so every prescription is consistent. Complete the remaining coordinates identically. Both worlds meet the promise and differ in just the prescribed $k+1$ places.

**Address coordinate.** Choose $k+1$ prefix positions including this one and let two worlds disagree on exactly those positions. No address is commonly reachable. Set every reachable address's selectors in both worlds to the corresponding world's intended label, zero or one respectively. Set all other pool coordinates identically. The same guarantee applies and both worlds meet the promise.

Every omission thus fails for some pair. This proves $P=n$ and completes both asymptotic claims. $\square$
