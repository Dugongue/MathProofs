# A sharp sample bound for entropy reductions with one known orbit size

Consider the following sampling model. The positive case is **disjoint** orbits, the negative case identical orbits. An algorithm sees only independent samples on request from either of two uniform distributions on sets of $\ell$-bit labels. The first set has known size $K$. In the positive case the second has size $J\ge K/M$ with $1\le M\le K$ an integer. It can be arbitrarily larger than the first. There is no lower bound on the ratio of the target stabilizer order to the source stabilizer order. We allow an adaptive choice of sampler, arbitrary private coins and an output of at most $L$ bits, with fixed length after padding. Take $\ell\ge1$. The goal is a circuit whose output entropy is at least one bit above a common integer threshold in the positive case and at least one bit below in the negative case. Logs are binary.

**Theorem 1.** Put
$$
 s=\max\{1,\min\{M,(K/L)^{1/3}\}\}.
$$
When $L\ge 2^{30}\ell s$, the optimal worst-case number of samples for a single entropy reduction is $\Theta(s)$, provided the universe has room for two sets of size $K$. The upper bound needs no such room assumption. It uses a uniform construction polynomial in $\ell,L$ and the presentation lengths. The lower bound allows unbounded postprocessing. It concerns arbitrary sets in this model, with no access to a group or the objects defining the sets.

For example, allowing output length of order $\ell q$ for a budget of order $q$ samples gives the attainable scale
$$
 q=\Theta\!\left(\max\{1,\min\{M,(K/\ell)^{1/4}\}\}\right).
$$
The exponent is sharp for this budget convention. Indeed choose a sufficiently large constant multiple of $\ell q$ for the upper bound, and substitute $L=O(\ell q)$ in the lower bound proved below, which holds for every $L$.

## 1. A mixture and a collision test in one circuit

Use an integer parameter $r\ge1$. A mixture drawing from the second sampler with probability $1/(1+r)$ and from the first otherwise, hiding the choice, has entropy $\log K$ on negatives. On positives the label determines the choice, so the gain over $\log K$ for $a=K/J$ is
$$
 \log(1+1/r)-\frac{1}{r+1}\log(a/r).
$$
This choice maximizes the gain guaranteed at $a\le r$ in the continuous ratio model, by differentiating the binary entropy minus the second sampling probability times $\log r$. Take $16r$ copies. The total gain is at least $16$ for $a\le r$, since $(1+1/r)^r\ge2$. For $a>r$ it is at least $16-16\log(a/r)$.

For $K<2^{22}$ take $r=M$. Otherwise put
$$
 r=\min\{M,\max\{16,\lceil(4096K/L)^{1/3}\rceil\}\}.
$$
In all cases $r\le2^{22}s$. If $r=M$ the mixture suffices. Otherwise $K\ge2^{22}$, $16\le r\le\sqrt K/2$ and $Lr^3\ge4096K$. In fact $K/r^2\ge128\log K$. For $r=16$ this follows at $K=2^{22}$ and then by monotonicity of $K/\log K$. For $r>16$ use $r^3\le5000K/L$ and $L\ge2^{30}\ell$.

When $r<M$ independently draw $r+1$ samples from the second set. Output the indicator of any repeat, followed by $B=\lfloor L/2\rfloor$ fresh fair bits on a repeat and $B$ zeros otherwise. All outputs together fit in $L$ bits. Write $P_j$ for the repeat probability at size $j$ and $t=r(r+1)/2$. The entropy contribution is $P_j B$ plus a number in $[0,1]$. In the negative case $P_K\le t/K\le1/4$. The exact $P_K$ is computable by the product of the successive probabilities of avoiding earlier samples.

Even when $J>K$ we must avoid a loss from the repeat indicator. **Thin the random output** by using only
$$
 B'=\min\{B,\lfloor 8K/t\rfloor\}
$$
fair bits in place of $B$, with unused positions fixed. Then $P_K B'\le8$, so at $a\le r$ the total entropy exceeds $16r\log K+P_K B'$ by at least eight.

For $a>r$, the product bound for avoiding repeats gives $P_J\ge1-\exp(-t/J)$, also when there are more samples than elements. If $t\le J$, then
$$
 (P_J-P_K)B'\ge\frac{t}{4J}\min\{L/3,7K/t\}\ge 28a/r .
$$
Here $P_J\ge t/(2J)$, $a>r\ge16$, $t\ge r^2/2$ and $Lr^3\ge4096K$. This more than pays for $16\log(a/r)$ by $\ln x\le x$ for $x\ge1$. If $t>J$, then $P_J-P_K\ge1/4$ and $B'\ge128\log K$ by the bounds on $L$ and $K/r^2$. This too pays for the loss, since $a\le K$.

Thus relative to $16r\log K+P_KB'$ the ideal negative entropy is at most one bit higher and the positive entropy at least eight bits higher. Use $B'=0$ when omitting the repeat test. Take the floor of the reference plus five for the threshold, or evaluate the reference within $1/4$ before taking this floor. The logarithm term can be approximated by computing the integer part of $\log(K^{64r})$ and dividing by four. All other arithmetic uses rational probabilities. The sample count is $O(s)$. The ideal rational mixture can be approximated with binary coins as in [Fullness](Fullness.md), to total variation error at most $1/(4L)$ for the whole output, including any sampler errors. By conditioning on agreement the entropy changes by at most $1+1/4$, preserving both threshold inequalities. This proves the upper bound.

## 2. The information bound

Fix a possible $J\le K$ and a universe subset of size $K+J$. Let $S$ be a uniformly random $K$-subset of it. Take the source set $S$ and the target either $S$ or its complement inside this subset. Write $Z_0,Z_1$ for the random outputs on identical and disjoint sets, including the randomness of $S$. For any algorithm making at most $q$ samples the **average entropy advantage** is
$$
 H(Z_1\mid S)-H(Z_0\mid S)
 \le H(Z_1)-H(Z_0)+I(S;Z_0).
$$
On identical sets a stream of just $q$ independent samples conditioned on $S$ suffices for every adaptive strategy. The stream has conditional entropy $q\log K$ and unconditional entropy at most $q\log(K+J)$. Independent coins cannot increase the information about $S$, so
$$
 I(S;Z_0)\le q\log(1+J/K).
$$

To compare the unconditional laws, presample two streams of length $q$ in each experiment. Conditional on all $2q$ labels being distinct their joint marginal law is identical by symmetry. The probability of any repeat is at most $2q^2/J$ in each experiment by a union bound. Hence the output laws can be coupled with error at most $\delta=\min(1,2q^2/J)$. The case $\delta=1$ is trivial. Conditioning on the event of disagreement gives a bound $1+\delta L$ on the entropy difference. In particular a common threshold with gap two requires
$$
 1\le q\log(1+J/K)+2q^2L/J.
$$
For $s>1$ choose $J=\lceil K/s\rceil$. Then $J\ge K/M$, $J/K\le2/s$ and $J\ge s^2L$. Consequently $q>s/16$. For $s=1$ at least one sample is necessary. This proves Theorem 1. The mutual information term uses the identical-set experiment. Applying entropy continuity separately for each fixed $S$ against samples on the larger universe would lose a factor depending on output length.

## 3. Applications to group actions

For graph and dense tensor actions in [Fullness](Fullness.md) let $K=|G|/h_0$, where the source stabilizer order $h_0$ is supplied. The target bound $h_1\le M h_0$ gives exactly the required $J\ge K/M$. With polynomial $M$, the single circuit gives promise nonisomorphism in $\mathsf{NISZK}$ by [Entropy Approximation](https://www.wisdom.weizmann.ac.il/~/oded/PSX/niszk.pdf#page=6). A direct version tolerates $h_0\in[D,(1+1/(8M))D]$ with $D$ supplied. Use just the mixture with $r=M$ and replace $K$ in the threshold calculation by $|G|/D$. The upward displacement is at most $16M\log(1+1/(8M))<3$ bits. With the same rounding and sampling errors the two threshold inequalities still hold.

For an unrestricted target take $M=K$. The sample bound then holds without any symmetry promise on the target, but the circuit size may be exponential in the original input length. The lower bound for arbitrary hidden sets is not a lower bound for reductions that inspect graphs or tensors. In particular no unrestricted polynomial-time containment in $\mathsf{NISZK}$ follows here.
