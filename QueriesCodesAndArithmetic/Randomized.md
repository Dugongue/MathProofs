# Randomization still costs a linear number of readings when one round is lost

The boxes separating deterministic rounds in *One fewer round can cost arbitrarily many linear measurements* also separate bounded-error randomized rounds. The hard distribution below is independent of the policy. Assume $k\ge2$ and $n\ge\max(10,k+1)$.

Write the vector as $X=(x_1,\ldots,x_k)$ with $x_1$ scalar and each other block of length $n$. Put $\delta=1/n^2$ and take the $n$ pointers

$$
p_j=2(2j-n-1)\delta,\qquad 1\le j\le n.
$$

Each has magnitude less than $2/n$. For each tuple $(j_1,\ldots,j_{k-1})$ and sign $\sigma\in\{-1,1\}$ form a box by requiring

$$
x_1\simeq p_{j_1},\quad
x_i[j_{i-1}]\simeq p_{j_i}\ (2\le i<k),\quad
x_k[j_{k-1}]\simeq \sigma\delta .
$$

For pointers $\simeq$ means within $\delta$, and for the final sign it means within $\delta/4$, endpoints included. All other entries range independently in $[-1,1]$. Every box has interior. At the first disagreement between two descriptions the same coordinate falls in disjoint intervals. The two labels are the unions with the respective signs.

Read the scalar and then the selected coordinate of each successive block. Even with noise the error relative to a pointer is at most $5\delta/4$, less than half the spacing. The final sign is also unambiguous. For $k-1$ batches, read the first $k-2$ pointers in sequence. In the last batch read the coordinate producing the last pointer and all $n$ final coordinates. This costs $n+k-1$.

**Theorem.** One absolutely continuous distribution on these boxes bounds the success of every randomized policy using $q$ exact linear readings or fewer in $k-1$ batches by

$$
 \frac12+(k-1)\left(\frac{4q}{n}+\frac{128\log n}{n^2}\right)+2n^{-6}. \tag{1}
$$

Here $\log$ is natural. A single reading may even return one linear functional per block separately. Summation covers arbitrary mixtures across blocks. The policy is measurable and capped on all transcripts. Batches may depend arbitrarily on previous replies.

Consequently worst-case error at most $1/3$ costs $\Omega(n/(k-1))$ readings uniformly as $n$ grows. At fixed depth the order is sharp. The same lower order holds for worst-case expected cost by truncating at twelve times that cost, rounding up, and losing at most $1/12$ in success.

## The price of hiding a coordinate

The idea of certifying heavy coordinates and comparing successive modifications comes from Lance Fortnow, *Probabilistic Computation and Linear Time Revisited* (December 2026). A dense real query may touch every coordinate. Here the weight is the diagonal of a random orthogonal projection. We compare distributions of the entire past, since changing a coordinate after a real query could invalidate earlier replies.

Take a standard Gaussian vector $Z$ in dimension $n$. A sequential experiment makes at most $q$ adaptive linear observations of it. Include any independent initial randomness in the transcript. Let $P$ project onto the span of the observed rows, $m=PZ$, and $h_j=P_{jj}$. Conditional on the transcript, the law is Gaussian with mean $m$ and covariance $I-P$. Indeed, at each step subtract the known projection of the next row. A nonzero residual, normalized, reads one independent standard Gaussian in the remaining subspace and leaves the orthogonal complement Gaussian. This also proves

$$
 \sum_j h_j\le q,\qquad \mathbb E\sum_j m_j^2\le q,
$$

by adding the squares of the innovations, counting zero for skipped rows. Conditioning on the past before each innovation handles early stopping.

Let $J$ be independent and uniform, hidden from the experiment. Compare to a second experiment where, given $J=j$, the original $Z$ was conditioned on $Z_j\in I_0$ for an interval of positive length in $[-a,a]$. The joint laws of the transcript and $J$ differ in total variation by at most

$$
 4q/n+2a^2. \tag{2}
$$

Conditional on $J=j$ the likelihood ratio on the transcript is the posterior probability of the interval divided by its prior probability. If $h_j\le1/2$, at every $t$ in the interval the corresponding density ratio is

$$
 \frac1{\sqrt{1-h_j}}\exp\left(\frac{t^2}2-
       \frac{(t-m_j)^2}{2(1-h_j)}\right)
 \ \ge\ \exp(-2a^2-2m_j^2).
$$

This lower bound also holds for the interval ratio $R$. Total variation is $\mathbb E(1-R)_+$ under the ordinary law. Charge one on $h_j>1/2$ and at most $2a^2+2m_j^2$ elsewhere. Averaging over $j$ gives (2).

## Delaying the planted intervals

Take all addresses $J_i$ and the sign $S$ independent uniform. Draw the scalar uniformly in its interval. For each other block use independent centered Gaussians of standard deviation $s=1/(4\sqrt{\log n})$, conditioning just the designated coordinate to its required interval. For now ignore the outer cube. Given the addresses and sign, blocks are independent. All designated intervals after division by $s$ lie in $[-a,a]$ with $a=8\sqrt{\log n}/n$.

For $i=2,\ldots,k$ change block $i$ in this order. A changed block gives ordinary, unconditioned Gaussian replies through batch $i-1$. Immediately **after** that batch sample its remaining vector from the ordinary Gaussian posterior for its own rows and replies, further conditioned on the designated interval. Use that vector thereafter. If the interval has zero posterior probability keep the ordinary posterior instead. This fallback makes the rule total and has probability zero on the originally conditioned side of a comparison. Separate block readings ensure each resampling respects all past replies.

Compare the experiments with blocks $2,\ldots,i-1$ already changed and with or without the change to block $i$. Expose the sign $S$, the policy seed, all addresses except $J_{i-1}$ and the independent random sources for the other blocks. These sources may be taken as uniform seeds for conditional sampling. In particular the target interval in block $i$ is fixed. The next block, if present, is addressed by $J_i$, already exposed.

* Through the choice of rows in batch $i-1$, the ordinary experiment on block $i$ does not use $J_{i-1}$. Its predecessor uses that address as a **value** only after batch $i-2$, so the first replies that can depend on that value are in batch $i-1$. For $i=2$ the scalar is first read in batch one. No other block uses the hidden address.
* Consequently the rows on block $i$ through batch $i-1$ are a sequential experiment as in (2). Given the exposed data, all other replies up to that batch can be reconstructed from those readings and the hidden address. Include that address in the comparison. This works with several rows per batch because all are chosen before any reply.
* Under the originally planted law the remaining conditional distribution of block $i$ is exactly the posterior with the interval imposed. The rest of the computation on both sides can therefore be generated by the same kernel from this augmented transcript. In particular the change costs at most (2) even for the final joint law of output and sign.

After all changes no reply depends on the sign, so success is $1/2$. Summing (2) proves the bound before imposing the cube. Finally condition all unplanted Gaussian coordinates to stay in $[-1,1]$. There are at most $n^2$ of them and each escapes with probability at most $2n^{-8}$. This costs at most $2n^{-6}$ in total variation. Conditioning only the initial input law gives the required distribution.

## List recovery and quantum expectations

Replace the two terminal intervals by any $M$ pairwise disjoint closed intervals of positive length in $[-2/n,2/n]$, choosing the label uniformly. The same proof replaces $1/2$ in (1) by $L/M$ for success with a list of at most $L$ labels. Without noise the $k$ readings still suffice for exact identification for every finite $M$.

Put $D=1+(k-1)n$. Encode each coordinate by the two diagonal entries $(1\pm X_j/2)/(2D)$ of a density matrix. The entries sum to one and their ratio is at most three. Every exact Hermitian expectation is affine in $X$, so the same randomized lower bounds hold. The difference of the two coordinate projectors has norm one and expectation $X_j/(2D)$. It gives the binary upper bound with tolerance $1/(8Dn^2)$. The oracle here returns expectations, with no assumption about sampling individual measurement outcomes.
