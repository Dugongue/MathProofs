# A gap in the cost of approximation under local noise

Fix a [stage](Spectrum.md) $a$ and put $J=J_a$. Take the word law of a universal prefix-free machine relative to $J$, condition on success and identify words computably and bijectively with pairs of natural numbers. The [spectrum theorem](Spectrum.md) supplies this distribution from a single lower power. The two labels are mathematical readouts of that statistic. No separate physical particles are assumed to produce them.

Pass each label through a stochastic matrix with countably many outputs and uniformly computable entries. Given the labels the two channels act independently. Let $P$ be the resulting probability matrix. A channel has uniformly tight rows if for every $\epsilon>0$ there is a single finite output set carrying at least $1-\epsilon$ in **every** row.

## Four errors and the theorem

Use the infimum error at rank at most $r$ in each model.

* Total variation distance to probability matrices of ordinary real rank at most $r$. Rank is the supremum over finite submatrices.
* Total variation distance to mixtures of at most $r$ product probabilities.
* Total variation distance to local measurement outcomes on a shared pure state of Schmidt rank at most $r$, without additional shared randomness.
* Squared Hilbert space distance from the unit vector of coefficients $\sqrt{P_{ij}}$ to vectors of Schmidt rank at most $r$.

Write $E_r$ for any of these errors. A modulus gives a sufficient rank at every accuracy $2^{-k}$. Let $\Omega$ be the unconditioned success mass and $\Omega_r$ a $J$-computable nondecreasing rational approximation from below.

**Theorem.** If neither channel has uniformly tight rows, all four errors satisfy

$$
E_r\asymp\Omega-\Omega_r .
$$

For each model the oracles computing a modulus are exactly those computing $J'$, with **no base oracle supplied**. If even one channel has uniformly tight rows, the ordinary halting set $0'$ supplies a common modulus. Every computably enumerable degree occurs as the least degree in this second case. Thus no least degree strictly between $0'$ and $J'$ occurs.

The source comparison is [OpenAI, IV, Lemma 7.5](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). For two nondecreasing approximations computable in $J$ to the same $J$-random limit, the errors have ratio tending to one. Each error dominates every positive $J$-computable decreasing sequence tending to zero by a factor tending to infinity. For the latter fact compare an approximation with itself minus that sequence. Universality gives the required randomness by IV, Lemma 3.3.

## Upper bounds

Use the first $k$ halting programs in a fixed effective enumeration relative to $J$. Normalize their weights. After the channels this gives a mixture of at most $k$ products. Its total variation cost is at most the missing weight divided by $\Omega$. A mixture also has ordinary rank at most $k$ and can be realized by measuring shared Schmidt labels and sampling locally.

The entrywise square root of a mixture requires another argument. In a mixture of $k$ products, conditional on a row the column distribution is a convex combination of $k$ fixed column laws. Round its mixing vector to a finite net of mesh $1/k$ in the sum norm. Rounding down the first $k-1$ coordinates to multiples of $1/(2k^2)$ and putting the remainder last uses at most

$$
N(k)=(2k^2+2)^k
$$

vectors. Keep row weights unchanged. The total sum of absolute changes is at most $1/k$. The new square-root matrix has at most $N(k)$ row directions, hence Schmidt rank at most $N(k)$. The squared distance from the original square-root vector is bounded by the sum of absolute probability changes, including the preceding truncation, since $(\sqrt{x}-\sqrt{y})^2\le|x-y|$. Take the largest $k$ with $N(k)\le r$ for large $r$. The comparison above applied to the first $k$ programs and the error $1/k$ proves all upper bounds. In particular $J'$ suffices, since it computes $\Omega$ and the approximation, and fixed constants can be absorbed by a precision shift.

If one channel has uniformly tight rows, $0'$ can choose a cutoff working in every row. Strict excess beyond a proposed cutoff is enumerable by finite partial sums over a row and a search over rows. A suitable cutoff exists. Restrict to those outputs on this side and normalize for the probability models. Simply truncate the vector for the last model. The number retained bounds the rank in all four cases and the omitted mass bounds the error.

## A common lower estimate

For finitely many disjoint row classes and disjoint column classes pair corresponding classes. Let $b_i$ be the square roots of the paired masses of a competing law, or the norms of the projections of a competing vector onto the rectangles. Then

$$
\sum_i b_i\le\sqrt r .
$$

Indeed coarsen a rank-$r$ probability matrix to these classes including remainders. Rank is preserved as an upper bound by finite truncation and closure. If the resulting matrix is $Q$ with marginals $u,v$, the matrix $M_{ij}=Q_{ij}/\sqrt{u_i v_j}$, zero at vanishing denominators, is a contraction by Cauchy–Schwarz under $Q$. Its trace is at most $r$ by the singular value bound. Thus the square of the sum of diagonal square roots is at most $\operatorname{tr}(M)\sum_i\sqrt{u_i v_i}\le r$. This includes product mixtures. For local measurements apply the square roots of the paired effects to each unit product term of a Schmidt decomposition. Cauchy–Schwarz bounds the sum of norms for each term by one. The Schmidt coefficients sum to at most $\sqrt r$. The same argument works for rectangle projections of a vector, which can be assumed of norm at most one by radial projection.

If the actual paired masses are at least $w_i$, the total variation error is at least the sum of $(w_i-b_i^2)_+$. For vectors use the sum of $(\sqrt{w_i}-b_i)_+^2$ by orthogonality and the reverse triangle inequality. Hence in all cases

$$
E_r\ge\sum_i w_i-2\sqrt{r\max_i w_i}.
$$

A channel without uniform tightness has a rational $\eta>0$ and a computable sequence of inputs and disjoint finite decoding intervals with success above $\eta$. Given the previous right endpoint, some row has more than $\eta$ beyond it. Search for a strict finite witness. Use this construction on both sides. Any token can now be sent as a pair of input labels with a fixed positive chance of simultaneous recovery.

Let $T(p)$ be the enumeration stage of a halting program $p$ of the given universal machine, padded to make each stage effectively finite. A single auxiliary prefix-free machine reads $p$ and $T(p)$ additional bits $z$, then outputs the input pair encoding the token $pz$. Use dovetailing to find the unique halting prefix. By universality and independent recovery the observed paired mass for that token is at least $c2^{-|p|-T(p)}$, with one $c>0$. Conditioning on success only increases the input weights. Apply the lower estimate to finite lists with $T(p)\ge m$ and take a supremum. This gives

$$
E_r\ge c\sum_{T(p)\ge m}2^{-|p|}-2\sqrt{cr\,2^{-m}} .
$$

At $m=3\lceil\log_2(r+1)\rceil$ the subtracted term is $O(1/r)$. The sum is another approximation error for $\Omega$ and the comparison proves the lower bound.

## Recovering the whole jump from a rank modulus alone

Use another single prefix-free machine. On the prefix $1^e0$ wait for ordinary oracle program $e$ with oracle $J$ to halt, say in $T$ steps. Use $T$ further bits to name distinct tokens with the prefix included. The preceding estimate on these $2^T$ rectangles gives

$$
E_r\ge v_e-2\sqrt{r v_e 2^{-T}},\qquad v_e=c_0 2^{-e-1}
$$

for a fixed positive rational $c_0$. Thus for a modulus $R$, choosing a fixed $C$ with $2^{-e-C}\le v_e/2$ forces $2^T\le16R(e+C)/v_e$ whenever $e$ halts. The modulus alone bounds the running time of any halting $J$-program.

To reconstruct $J$, evaluate a requested finite-jump bit or earlier jump column by compiling a $J$-program that simulates the defining halting question using only the corresponding lower oracle. This is possible by projecting the tagged join. For a query to $J_b'$ the program uses only arithmetic columns and columns strictly before $b$. For a finite jump it uses the preceding finite jump. Simulate this compiled program up to the bound just obtained, counting an oracle call as one machine operation irrespective of the time spent externally answering it. Answer the projected queries recursively. Every call has finitely many children and descends strictly through the stages followed by the finite ranks. Induction gives termination. Once $J$ itself is available, apply the same time bound to arbitrary $J$-programs to decide $J'$.

## Sharpness on the tight side

Fix a computably enumerable set $A$, with positive integer first entry stages. Use identical channels. An input token encoding a triple $(e,t,z)$ with $|z|=t$ is transmitted with probability $2^{-e-1}$ if $e$ first enters at $t$. All remaining probability goes to a common blank. This is computable by finite inspection. For bounded $e$ only finitely many tokens can pass, proving uniform tightness. With $A$ known, list all transmitting tokens through $e=k$ and include the blank. The omitted mass on one side is at most $2^{-k}$, giving a common rank bound.

Conversely a prefix machine reads $1^e0$, waits for first entry and then reads $t$ bits to output the same token on both sides. Universality and the two transmission factors give each paired rectangle mass at least $c_1 2^{-3e-3-t}$. The preceding estimate with $2^t$ rectangles bounds the first entry time from the rank at precision $3e+C_1$ for a fixed sufficiently large $C_1$. Hence every modulus computes $A$.
