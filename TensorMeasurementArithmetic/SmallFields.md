# The price of observation over a fixed finite field

How much does it cost to identify a hidden tensor when each reading is a scalar contraction? There are two different answers even for a pure tensor in $(\mathbb F_2^2)^{\otimes m}$, allowing zero.

* Arbitrary linear readings need $m\log_2 3+e\log_2 m+t+O_e(1)$ queries.
* With rank-one readings the exponential growth rate is $3/2$ per mode, even with adaptivity.

Here $e$ arbitrary substitutions and $t$ marked erasures are allowed. More generally we compute the exponential rate for growing probe rank, and give a sufficient rank for attaining the unrestricted cost to within an additive constant for fixed $e$. The first bound comes from a theorem that applies to **every** finite promise, including arithmetic witness sets. The unrestricted estimate has constants independent of the field size.

## 1. Near the sphere bound using restricted questions

Let $Y$ be any set of $M\ge2$ possible signals. A question is a function from $Y$ to $\mathbb F_q$. Count the worst-case depth of a deterministic adaptive decision tree that always identifies the signal, even with at most $e$ changed replies and $t$ marked erasures. Repetition is allowed. No computational bound is imposed.

Write

$$
V(r,b)=\sum_{j=0}^{\min(r,b)}\binom rj(q-1)^j,
\qquad
k=\min\{r\ge0:M V(r,e)\le q^r\},
$$

with $V(r,b)=0$ for negative $b$. Suppose there is a distribution on allowed questions $f$ such that

$$
\Pr[f(x)=f(y)]\le 1/q+\epsilon
\quad(x\ne y),\qquad
0\le\epsilon\le(1-1/q)/2.
$$

**Theorem 1.** The minimum depth $D$ satisfies

$$
k+t\le D\le k+t+O_q(e+1+k\sqrt{\epsilon}).
$$

The upper bound can use a fixed menu of $O_q(k^5)$ distinct questions. The choices within the menu can depend on replies. When $\epsilon\le 1/(2q^2)$ there is also the **field-uniform** upper bound $k+t+O(e+1+qk\sqrt\epsilon/\ln q)$ with an absolute implied constant. For arbitrary scalar linear probes on any $Y\subseteq\mathbb F_q^N$ uniform coefficients give $\epsilon=0$. Thus $D=k+t+O(e+1)$ over every finite field. In particular, with $H=\log_q M$,

$$
D=H+e\log_q(1+H)+t+O_e(1).
$$

Indeed $k>e$ and for $r\ge e$ the volume lies between $c_e(1+r)^e$ and $(e+1)q^e(1+r)^e$ for some $c_e>0$, by the binomial formula. Use the lower bound at $k$ and the upper bound at $k-1$. The latter gives $k\le H+e\log_q k+O_e(1)$, hence $k=O_e(1+H)$. Substitution gives the claimed expansion.

### Proof

Erase the first $t$ questions. For any fixed signal, there are precisely $V(r,e)$ possible received strings in $r$ subsequent questions with no further erasures, padding the strategy to fixed length. Choose the positions and nonzero additive errors. Each resulting string reconstructs those errors by replaying its questions on the given signal. The sets of strings must be disjoint across signals. This proves the lower bound. For the upper bound simply repeat each erased question until a field reply is received.

**Balancing all possible answers.** For a provisional run of $k$ field replies, let $r$ be the number still to come. For each surviving $x$ write $b_x$ for its remaining error allowance, subtracting the number of mismatches so far. Define

$$
W_r=\sum_x V(r,b_x),\qquad U_r=W_r/q^r .
$$

Initially $U_k\le1$. At a step with $r\ge1$ put

$$
c_x=V(r-1,b_x)-V(r-1,b_x-1),\quad C=\sum_x c_x,\quad
C_a=\sum_{f(x)=a}c_x .
$$

The child weight for reply $a$ is $\sum_x V(r-1,b_x-1)+C_a$. The average over the $q$ possible replies is exactly $W_r/q$ by the binomial recursion. Expanding a square gives

$$
\mathbb E_f\sum_a(C_a-C/q)^2
=\sum_{x,y}c_x c_y\left(\Pr[f(x)=f(y)]-1/q\right)
\le V(r,e)W_r+\epsilon W_r^2.
$$

Here $0\le c_x\le V(r,b_x)\le V(r,e)$ and $C\le W_r$. Choose one question with sum of squares at most this bound. Every reply then satisfies

$$
U_{r-1}\le (1+q\sqrt\epsilon)U_r+
q\sqrt{V(r,e)/q^r}\sqrt{U_r}.
$$

Taking square roots, or squaring the next right-hand side, gives

$$
\sqrt{U_{r-1}}\le (1+q\sqrt\epsilon/2)\sqrt{U_r}
+\tfrac q2\sqrt{V(r,e)/q^r}.
$$

The sum over $r\ge1$ of the last square root without its prefactor is $O(e+1)$ with absolute constant. In fact

$$
V(r,e)/q^r\le \min\left(1,2^e((q+1)/(2q))^r\right)
$$

by inserting the weights $2^{e-j}$ in the binomial sum. The base $(q+1)/(2q)$ is at most $3/4$, giving a uniform geometric tail beyond a constant multiple of $e+1$. Therefore after $k$ replies the number $J=U_0$ of surviving signals obeys

$$
J\le \exp(qk\sqrt\epsilon)\,O(q^2(e+1)^2).
$$

This argument uses the current allowance of each signal, even on histories with inconsistent reports.

**Finishing the list.** For any family in which each pair is separated with probability at least $\eta>0$, a list of $J\ge2$ signals can be resolved with at most

$$
\left\lceil 2(2e\ln 2+2\ln J+1)/\eta\right\rceil
$$

further field replies. Take that many independent questions. For a given pair the number $Z$ of differences has $\mathbb E[2^{-Z}]\le\exp(-\eta L/2)$ for length $L$. Thus the probability of $Z\le2e$ is at most $2^{2e}\exp(-\eta L/2)$. A union bound supplies a deterministic list separating all pairs in more than $2e$ places. This allows even a fresh budget of $e$ errors in the final list. In our case $\eta\ge(1-1/q)/2$, proving the claimed depth.

**A menu fixed before play.** Sample $O_q(k^5)$ questions independently to approximate the collision probabilities on all pairs to within an extra $\delta=1/(16q^2 k^2)$ from above. For a centered indicator $Z$ and $0\le u\le1$, the bound $\exp(uZ)\le1+uZ+u^2 Z^2$ gives $\mathbb E\exp(uZ)\le\exp(u^2)$. With $u=\delta/2$, the probability of exceeding the mean by $\delta$ in a sample of length $L$ is at most $\exp(-L\delta^2/4)$. Use $M^2\le q^{2k}$ in a union bound. Freeze a successful sample, retaining multiplicities as weights. The empirical distribution now separates each pair with probability at least $(1-1/q)/4$, and $k\sqrt{\epsilon+\delta}\le k\sqrt\epsilon+O_q(1)$. Both arguments above work with these parameters.

**Uniformity in the field.** In the smaller collision range the empirical collision probability is at most $1/q+1/q^2\le2/q$. Also $qk\sqrt{\epsilon+\delta}\le qk\sqrt\epsilon+1/4$. The sample can be taken of size $O(q^4 k^5\ln q)$ by the same bound. For $q\ge16$ a fixed pair differs in at most $2e$ places of a length-$L$ random finishing list, $L\ge2e$, with probability at most

$$
2^L(2/q)^{L-2e}\le q^{-L/2+2e}.
$$

Thus $O(e+1+\log_q J)$ further probes suffice by a union bound. The bound on $J$ proves the field-uniform estimate. The finitely many smaller fields are covered by the preceding argument, taking the largest of their constants. $\square$


## 2. How much rank does a sensor need?

Allow a probe tensor in the dual tensor space that is a sum of at most $R$ pure tensors. Its answer is the scalar pairing with the hidden tensor. For mode dimensions $n_1,\ldots,n_m$ put

$$
\theta_i=\frac{(q-1)q^{n_i-1}}{q^{n_i}-1},
\qquad \beta=\prod_{i=1}^m\theta_i.
$$

**Theorem 2.** For every promise $Y$ in this tensor space, with the notation of Theorem 1, the optimal depth $D_R$ satisfies

$$
D_R-t\le O_q\left(\frac{e+1+\ln M}{\min(1,R\beta)}\right).
$$

If $R\beta\ge\ln 2$, one also has

$$
D_R\le k+t+O_q(e+1+k\exp(-R\beta/2)).
$$

In particular $R\beta\ge 2\ln(k+1)$ suffices for the sphere bound up to $O_q(e+1)$ additional queries. If $R\beta\ge 2\ln(2q(k+1))$, the field-uniform estimate gives overhead $O(e+1)$ with absolute constant. If $Y$ contains zero and every pure tensor, then

$$
D_R-t\ge \max\left(k,\frac{e+1}{R\beta}\right).
$$

**Proof.** Contract any nonzero tensor successively with independent uniform nonzero covectors. Conditional on a nonzero intermediate result the next contraction is a nonzero linear map of the next covector. Its kernel has codimension at least one. The chance of retaining a nonzero result is at least $\theta_i$ in mode $i$. This proves a hit probability of at least $\beta$ for every nonzero difference of signals.

Take $R$ such independent product probes and form their sum with independent uniform field coefficients. Conditional on at least one hit, the final pairing with a difference is uniform. Pair collision probability is at most

$$
1/q+(1-1/q)(1-\beta)^R\le1/q+(1-1/q)\exp(-R\beta).
$$

The first upper bound follows by the finishing-list argument on all signals, since $1-\exp(-u)\ge(1-\exp(-1))\min(1,u)$. The second follows from Theorem 1.

For the lower bound erase the first $t$ readings and follow zero replies thereafter. Each pure signal must give at least $e+1$ nonzero predictions on this one path, or it could imitate zero. Form a random pure signal by taking independent uniform nonzero vectors in each mode. A fixed nonzero product probe hits this signal with probability exactly $\beta$, by counting. A sum of $R$ such probes hits with probability at most $R\beta$ by a union bound. Taking expectations along the fixed path proves the result. $\square$

### An exact exponential rate

Fix $q,n\ge2$, all $n_i=n$, and write

$$
\lambda=\frac{q^n-1}{(q-1)q^{n-1}}>1.
$$

Let $Y_m$ contain zero and every pure tensor and satisfy $\ln|Y_m|=\exp(o(m))$. Assume $e+1=\exp(o(m))$ and $\ln R_m/m\to\rho$. Theorem 2 gives

$$
\lim_{m\to\infty}\frac{\ln(D_{R_m}-t)}{m}
=\max(0,\ln\lambda-\rho).
$$

Here $\ln$ is the natural logarithm. The lower bound takes full account of adaptivity. The first upper bound uses a fixed list, so the same exponential rate holds for fixed schedules without erasures. The promise may include every tensor of rank at most a polynomial in $m$ and no others, since listing the summands bounds the logarithm of the count by a polynomial.

For zero and pure tensors alone there are exactly $1+(q-1)((q^n-1)/(q-1))^m$ possibilities. The factor lines determine the product line and can be recovered from its mode flattenings. Over $\mathbb F_2$ with $n=2$ this gives $1+3^m$ signals and $\lambda=3/2$. For fixed $e$, rank $\lceil 2(3/2)^m\ln(k+1)\rceil$ already gives the unrestricted depth up to a bounded additive error. These conclusions concern the rank of the **questions**, even when the signal has rank one.

### An exact separation in eight binary coordinates

Take zero and the 27 nonzero pure tensors of format $2\times2\times2$ over $\mathbb F_2$. Allow one substitution and no erasures.

| Allowed probes | Adaptive minimum | Fixed schedule |
| --- | ---: | ---: |
| Rank at most one | 10 | At least 11 |
| Rank at most two | 8 | At least 9 |
| Arbitrary linear | 8 | At least 9 |

The lower bounds below are direct. The two adaptive upper bounds use a finite computation, specified in full below.

The sphere bound gives $k=8$ since $28(1+8)=252\le256$ and $28(1+7)>128$. For rank one suppose nine questions suffice. Follow six zeros. For each nonzero signal $x$ let $c_x$ be the number of times its prediction was one. The zero signal needs four possible strings in the last three questions. Each other signal needs at least $2-c_x$ strings, since $c_x=0$ leaves four and $c_x=1$ leaves one. The disjoint-string argument gives

$$
8\ge 4+54-\sum_{x\ne0}c_x.
$$

But a product probe hits at most eight nonzero signals, giving $\sum c_x\le48$, a contradiction. A fixed schedule needs three differences from zero for every signal, so ten product probes cannot supply the required $3\cdot27=81$ hits.

Even arbitrary fixed binary questions cannot attain eight. The 28 answer strings would have mutual distance at least three. Their radius-one balls would leave only four uncovered vertices of the binary eight-cube. Around each codeword the 28 vertices at distance two can be covered only by balls centered at distance three. Their three changed coordinates form triples with pairwise intersection at most one. Each coordinate belongs to at most three such triples, so there are at most eight triples. Each covers three of the 28 vertices. Hence all four uncovered vertices lie at distance two from every codeword. All 28 codewords would then fill the entire distance-two sphere about one uncovered vertex, violating the distance.

**Reproducible upper bounds.** Encode a tensor by the integer with bit $i+2j+4k$ equal to its entry at $(i,j,k)$ for zero-based indices. Form the 27 products of nonzero binary two-vectors. Index the signals by sorting these integers with zero included, starting at index zero. Take the nonzero products as probes for the first row. For the second take all distinct nonzero exclusive-or sums of two signals, giving 189 probes. Each probe defines the set $F$ of signal indices giving odd dot product with it.

Use a state $(A,B,h)$ of disjoint sets of indices with respectively zero and one mismatch so far and $h$ questions left. The following recursion returns true on exactly the solvable states by induction. Both children of a probe must be solvable. The pruning test is the disjoint-string bound, and an empty state needs no answer on an actual input.

    Win(A, B, h)
        if |A| + |B| <= 1 return true
        if (h+1)|A| + |B| > 2^h return false
        for each probe set F
            U = (A intersect F, (B intersect F) union (A minus F))
            V = (A minus F, (B minus F) union (A intersect F))
            cost = max over (C,D) in [U,V] of h|C| + |D|
            if cost <= 2^(h-1) retain (cost,U,V)
        for each retained tuple in increasing lexicographic order
            if Win(U.first,U.second,h-1) and Win(V.first,V.second,h-1)
                return true
        return false

For a short replay use memoization, testing the first child before the second and skipping the second on failure. Order each set by its integer mask $\sum_{i\in S}2^i$. Starting with all indices in $A$ and $B$ empty gives the following outputs with a fresh cache per row, counting base states too.

| Probe count | Initial $h$ | Distinct states evaluated | Result |
| ---: | ---: | ---: | --- |
| 27 | 10 | 2,355 | true |
| 189 | 8 | 257 | true |

## 3. Low-rank matrices without enlarging the field

For rank at most $r$ in $u\times v$ matrices with $1\le r\le u\le v$, set $d=r(u+v-r)$. Over fixed $\mathbb F_q$, arbitrary adaptive linear probes achieve optimal depth

$$
d+e\log_q d+t+O_{q,e}(1)
$$

for fixed $e$, uniformly in the matrix sizes and rank as $d$ grows. In fact the number of rank-exactly-$r$ matrices is

$$
q^d\frac{\prod_{i=0}^{r-1}(1-q^{i-u})(1-q^{i-v})}
{\prod_{i=0}^{r-1}(1-q^{i-r})}
$$

by factoring into two full-rank matrices and dividing by the number of intermediate bases. Each of the three products is bounded below by the positive infinite product $\prod_{j\ge1}(1-q^{-j})$. The lower ranks add at most a constant multiple of $q^d$ since the exponent increases by at least one at every rank. Apply Theorem 1.

Every fixed linear schedule needs at least $v\min(2r,u)+2e+t$ queries. The difference set contains the subspace of matrices supported on the first $\min(2r,u)$ rows by splitting the rows into two groups. With fewer tests some nonzero difference in this subspace vanishes on all but at most $2e+t$ positions by linear algebra. Erase up to $t$ differences and divide the others between the two error budgets. In particular for $u=2r$ fixed and $v$ growing, fixed linear schedules require asymptotically twice as many queries as adaptive ones for fixed $e,t$. Reading all entries through a linear error-correcting code of length $uv+O_{q,e,t}(\log(uv+1))$ attains this ratio. Indeed append random linear checks to the entries. Among nonzero differences only $O_{q,e,t}((uv+1)^{2e+t})$ have weight at most $2e+t$. Each gives independent uniform check values, so the same negative exponential moment used above rules out low total distance simultaneously with this many additional checks.

## 4. Counting restriction witnesses

Let $S$ have format $n\times n\times p$ over $\mathbb F_q$. Write $\Delta_b$ for the diagonal three-tensor of size $b$. A full witness is a triple of matrices $(A,B,C)$ of sizes $n\times n,n\times n,n\times p$ taking $S$ to $\Delta_n$ under the three mode maps. Let $w>0$ be the number of witnesses and $\kappa$ the nullity of the map sending a coefficient row to its combination of the matrix slices.

For $S\otimes\Delta_b$ the exact number of witnesses is

$$
M_b=\frac{(nb)!}{(n!)^b}w^b q^{nb(b-1)\kappa}.
$$

Indeed the slice combinations $N_j$ specified by rows of the last map satisfy $AN_jB^\top=E_{jj}$. Summing forces invertibility of both square maps. Thus $N_j$ is the outer product of the corresponding columns of the two inverse matrices. The slice image has $b$ independent diagonal blocks. A rank-one matrix in it occupies a single block, with both factors supported there. The bases force exactly $n$ columns per block. Assigning the positions gives the multinomial factor. In each block, ordered by increasing position, the bases and the active coefficient rows give an arbitrary $S$-witness. Each of the $nb$ rows also has $b-1$ unused coefficient blocks in the kernel. Conversely these choices reconstruct the witness, proving the formula.

Let $H_b=\log_q M_b$. For fixed $q,e$ as $b\to\infty$, the optimal number of adaptive scalar linear probes of the actual entries of the hidden triple is

$$
H_b+e\log_q H_b+t+O_{q,e}(1).
$$

This is an immediate application of Theorem 1. Full witness recovery can have a quadratic term $nb(b-1)\kappa$ from redundant slices alone. For powers of $\Delta_n$ with $n\ge2$ put $b=n^a$ and use the scalar tensor $S=\Delta_1$. Then $M_b=b!(q-1)^{2b}$. Over the binary field the depth for the $a$th power is $\log_2(b!)+e\log_2\log_2(b!)+t+O_e(1)$. The permutations contribute the entire leading cost in this case.

## 5. Turning the menu into a table

For the menu of Theorem 1, prepare $2e+t+1$ separate entries per question, each holding its truthful answer. Up to $e$ entries can be changed and $t$ others marked erased before play. The depth bounds persist for reading distinct entries of this table. In the upper bound take a fresh entry at each repetition. After $2e+1$ nonerased replies to one question the true answer is known by majority and further replies can be simulated. For the lower bound, any allowed corrupted path visiting distinct entries can be extended to a corruption of the entire table. Revisits can be simulated for free.

These same depths hold for one-copy acquisition from the following quantum star. For each recorded symbol $c$, numbered from zero in the alphabet of size $p'=q+\mathbf 1_{t>0}$, give the center and the corresponding leaf a fresh pair of registers in state

$$
(p')^{-1/2}\sum_{j=0}^{p'-1}\exp(2\pi i cj/p')|j\rangle|j\rangle.
$$

The center is free and each leaf costs one. Completed pairs are orthogonal for different symbols, and unmatched central registers are maximally mixed. Any strategy with classical acquisitions, arbitrary quantum memory and finite-outcome instruments can be simulated classically. Each branch probability is a linear functional of the acquired reduced state, by extending the branch maps by identities on later acquisitions. Conditional probabilities are ratios on positive histories. Thus the strategy only uses the recorded values at visited leaves, and exact correctness on finitely many tables allows a common random seed to be fixed. The converse uses measurements of completed pairs.

## Context

The volume argument uses the classical weights for search with lies, surveyed by Andrzej Pelc in [Searching games with errors](https://www.sciencedirect.com/science/article/pii/S0304397501003036). For rank-one probes, tensor identity testing and low-rank recovery see Forbes and Shpilka, [On Identity Testing of Tensors, Low-rank Recovery and Compressed Sensing](https://arxiv.org/abs/1111.0663). The bounds here concern worst-case information costs, with no efficiency guarantee for constructing a strategy. The two computed upper bounds for binary cubes use the finite recursion above. The other arguments are written proofs. No priority is claimed.
