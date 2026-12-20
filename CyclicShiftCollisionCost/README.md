# How much rank error does a collision cost?

A binary question can separate two labels. What does a failure to separate them cost if the answer must be a linear map? For cyclic shifts of odd prime order, we can price every leaf exactly. A single reflection is optimal on every unresolved leaf under uniform weights. This gives a finite link between [adaptive collision tests](../TensorCollisionLaws/README.md) and the shift construction in the introduction of the [Tate preprint](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/paper.pdf).

Written proofs for review. No priority claim or Lean certification. The results below concern classical transcripts followed by matrix outputs. The arithmetic manuscripts use a broader linear model.

## 1. An exact price for every prior

Let $p$ be an odd prime, $F$ any field and $S_x e_j=e_{j+x}$ on $F^p$, with labels and indices in $\mathbb Z/p$. Take any fixed nonzero auxiliary matrix $C$ of rank $r$, possibly rectangular. The target for label $x$ is $S_x\otimes C$. A leaf must output a single matrix $A$ of matching shape. Allow arbitrary entries and no factorization constraint. Charge

$$
d_x(A)=\frac{\operatorname{rank}(A-S_x\otimes C)}{pr},
\qquad \delta=\frac{p-1}{p}.
$$

For nonnegative masses $w_x$ in a nonempty leaf $L$, put $W=\sum_{x\in L}w_x$ and $M=\max_{x\in L}w_x$. Then

$$
\boxed{\min_A\sum_{x\in L}w_x d_x(A)
=\delta\min\{W/2,W-M\}.}
$$

**Proof.** For distinct $x,y$, the difference of the shifts has rank $p-1$. After multiplying by a permutation it becomes the difference of the identity and a single cycle, whose fixed vectors are constant, even in characteristic $p$. Tensoring multiplies rank by $r$. Subadditivity now gives $d_x+d_y\ge\delta$.

If the smallest error $a$ is at least $\delta/2$, the cost is at least $\delta W/2$. Otherwise choose a minimizer $i$. The cost is at least $w_i a+(W-w_i)(\delta-a)$. Its minimum over $0\le a\le\delta/2$ occurs at an endpoint, giving the stated lower bound.

Outputting the most likely shift tensored with $C$ costs $\delta(W-M)$. For the other endpoint use $J e_j=e_{-j}$. The permutation $S_x^{-1}J$ has one fixed point and $(p-1)/2$ transpositions. Each transposition contributes rank one to the difference from identity over every field. Hence $J\otimes C$ costs $\delta W/2$. This proves equality.

The same pair inequality and reflection give **worst-case radius** $\delta/2$ for every leaf of size at least two, even with randomized outputs and worst-case expected loss. For singleton leaves it is zero. The auxiliary factor cancels exactly in this metric, even when the approximating matrix can mix its coordinates. This is a statement about rank distance to a product target. It does not assume catalytic majorization.

## 2. The optimal adaptive policy

For any finite family of admissible trees on the labels, sum the boxed formula over leaves and minimize over trees. This is exact since each output can be chosen independently. Randomizing the tree cannot improve this prior average. For a budgeted menu the same formula supplies a stopping cost in a recursion. At each residual set take the lesser of that cost and the minimum sum of the two child optima over feasible next questions, with remaining budgets updated. Induction on the number of unused questions proves the recursion. Repeated deterministic queries can be omitted.

For a uniform input, if $s(T)$ counts labels alone at their leaf, the optimum for $T$ is

$$
\frac{\delta}{2}\left(1-\frac{s(T)}p\right).
$$

This distinguishes two depth-two partitions for $p=7$. Sizes $(4,1,1,1)$ and $(3,3,1)$ each have six unordered colliding pairs. Their optimal mean errors are $12/49$ and $18/49$. A pair count loses information needed for rank loss.

With unrestricted binary questions of depth at most $b$, write $L=2^b$. For $L<p$ at most $L-1$ leaves are singletons. Isolate that many labels and assign all remaining labels to one leaf using distinct length-$b$ codes for the groups. The exact optimum is therefore $\delta(p-L+1)/(2p)$, and it is zero for $L\ge p$. This is also the minimum worst-case expected loss with public randomness. A uniform prior gives the lower bound, and a uniformly random cyclic translation of the partition equalizes the per-label risks. Use the actual shift on singletons and the same reflection elsewhere.

## 3. One sparse test distribution for every tree

The recent [split basis](../TensorCollisionLaws/README.md) gives a complementary guarantee when the objective is false acceptance. Let $Q$ be a finite menu of binary questions and $\mathcal A$ a nonempty downward closed family of allowed path sets. On $N\ge2$ labels and ordered nonconstant $h$-tuples, $h\ge2$, let $K_T$ indicate a common leaf. There is one probability distribution on at most

$$
R=1+\sum_{S\in\mathcal A}(2^{|S|}-1)
$$

such tuples that gives **exactly the uniform nonconstant collision probability for every admissible tree**, including every random mixture.

Indeed let $u_q,v_q,s_q$ indicate unanimous one, unanimous zero and disagreement. Growing a leaf at $q$ subtracts from $K_T$ a product of path unanimity indicators times $s_q$. Substitute $v_i=1-u_i-s_i$. The constant and products on allowed supports using $u_i$ or $s_i$ with at least one split suffice, giving $R$ coordinates. Average the evaluation vectors over nonconstant tuples. Their first coordinate is one. If more than $R$ positive weights remain, a linear dependence has coefficients summing to zero. Subtract a multiple of it until one weight vanishes while all remain nonnegative. Iterate. Linearity handles mixtures.

Apply this to a binary communication tree with $h$ parties, each bit determined by one local input and the transcript. Assume every diagonal input is accepted, and the tree restricted to diagonal inputs respects the menu and budgets. For each fixed public seed, a common diagonal transcript forces every mixture of those labels to follow it, by induction on bits. Thus a collision forces a false acceptance. If the expected diagonal length under uniform labels and public coins is $B$, the same sparse distribution forces false acceptance probability at least

$$
\frac{N^h 2^{-(h-1)B}-N}{N^h-N}.
$$

For a fixed seed let $p_l$ be the diagonal leaf probabilities. The collision probability on independent uniform labels is $\sum_l p_l^h\ge 2^{-(h-1)H(p)}$ by Jensen, with entropy in bits. Prefix coding bounds entropy by mean length. Average over seeds and use Jensen again, then remove the $N$ constant tuples. This combines the collision dimension with the [transcript entropy method](../ArithmeticEngineCollisions/README.md). It requires a common menu across seeds. The [parity wire theorem](../ParityWireCostWithFalsePositives/README.md) uses different hypotheses because parity cancellation can destroy the rectangle argument.

## 4. Where the resource theories meet

[Sichu Lu's discussion](https://x.com/lu_sichu/status/2134500491723964420) starts from [Scott Duke Kominers's reading](https://x.com/skominers/status/2134479832952037459) of the pigeonhole analogy. [Lu flags uncertainty](https://x.com/lu_sichu/status/2134510361923506341) about the historical connection. The mathematical connections have different strengths.

**Conversion and spectra.** [Coecke, Fritz and Spekkens](https://arxiv.org/abs/1409.5531) ask which transformations are free, how resources compose and what a returned auxiliary object can enable. [Christandl](https://arxiv.org/abs/2311.02190) treats tensor restriction as an informational conversion. Under local linear maps a flattening becomes a left and right matrix product, so its rank cannot increase. Rank multiplies under tensor products. Consequently conversion of $n$ copies of $U$ to $m$ copies of $V$ with a common nonzero tensor returned exactly implies $n\log r(U)\ge m\log r(V)$ for each fixed flattening of nonzero tensors, by cancellation. Section 1 gives a distance calculation beyond that test. All the target shifts have identical rank.

[Fritz](https://arxiv.org/abs/1810.08667) studies relaxed comparison in preordered semirings under growth hypotheses. In the Strassen setting the [exponent charts](../ExponentChartsAreSupportFunctionsOfTheAsymptoticSpectrum/README.md) evaluate a product by maximizing a weighted sum of log spectral values over a **common** spectral point. Maximizing each factor separately gives only an upper bound. This distinction also matters in [graph capacity](../AsymptoticSpectrumArcAndKneserCapacities/README.md). The Tate manuscript explicitly invokes Strassen and uses a closure argument credited to Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam. This supports a connection through tensor spectra. A direct dependence on Fritz's generalization is unverified.

**The arithmetic examples.** In the [Tate introduction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/paper.pdf), a hypothetical obstruction leads through Brauer classes and a differential to rank tests for a guessed label. If the correct fraction is at least $1-\epsilon$ and each wrong fraction at most $1-\eta$, then $k$ tensor factors give total repair and interference at most

$$
k\epsilon+(m-1)(1-\eta)^k.
$$

Here the matrices for each guess have compatible common dimensions. Fill the kernel of the correct square coefficient by a map onto a complement of its image, then normalize by the repaired inverse. The repair costs at most $1-(1-\epsilon)^k$ in rank fraction. Each wrong coefficient tensored with an invertible shift keeps its rank fraction, and subadditivity bounds their sum. This is a sufficient estimate for one controlled addition. In the manuscript three additions and local changes implement approximate exchange. The operators can still depend on the hidden label inside a linear computation. Section 1 only charges a collision when the entire output matrix is fixed by the transcript. It cannot substitute for the manuscript's exchange lower bound.

In [abc, §1.6](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/paper.pdf), the issue is the extra price of identifying a factor among $m$ choices. The shared index carries a geometric coefficient times $\log m$. The [placed parity calculation](../ParityWireCostWithFalsePositives/README.md) uses the same half-perimeter price. In the binary model exact identification costs $\lceil\log_2 m\rceil$ bits by leaf counting and fixed codes. Shared payments can change costs as in [joint purchases](../TensorCompositionLaws/Prices.md). These comparisons depend on which operations are free.

In [Schanuel, §§1.2 and 6](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schanuels-conjecture-December-11-2026/paper.pdf), the quantity is a mean truncated vanishing order. For a descending filtration $V=V_0\supseteq\cdots\supseteq V_D$ and adapted basis, its mean depth capped at $D$ is $\sum_{j=1}^D\dim V_j/\dim V$ by counting each basis vector once per surviving level. The [filtered observation spaces](../TensorCompositionLaws/Observations.md) count dimensions by successive increments instead. The elementary identity supplies no arithmetic estimate. The [adaptive transcript analysis](../ArithmeticTensorEngine/Transcripts.md) also explains why a fixed measurement bound needs care after selection.

**Catalysts.** [Blanchi](https://hexagonmath.org/2612.03051v1) studies total variation change of a finite catalyst with exact independent target output. [Tao](https://hexagonmath.org/2612.04164v1) studies contact orders at a trumping boundary, reporting a quadratic-contact rate of order $D^{-(q-1)/q}(\log D)^{1/q}$ and a quartic lower bound with log exponent $3/q$, attained in a specified example. The [simultaneous tensor catalyst problem](../ExactConversion/Catalysts.md) instead asks for one exact returned tensor across words. A concrete stability comparison in Section 1 is possible. Replace $C$ by a same-shape $C'$ while keeping the original normalization. Every loss changes by at most $\operatorname{rank}(C-C')/r$ by the two triangle inequalities, and so does the optimum for probability weights. Small total variation alone cannot imply this estimate is small. Two distinct strictly positive binary probability vectors arbitrarily close together give diagonal matrices whose difference has full rank.

**Stabilizers.** [Liu and Zhou](https://arxiv.org/abs/2612.02236) explicitly use compatible spectral points for exact stabilizer rank. Their stated $2^{n/384}$ lower bound for tensor powers of the magic state already gives a resource accounting rule. If each of $s$ summands can be expressed as a sum of at most $k$ stabilizer vectors with scalar coefficients, exact synthesis needs $sk\ge 2^{n/384}$, by expanding the sum. The same conclusion holds with any nonzero product-output auxiliary state factored off the target, even if the summands entangle it with the data. Project the auxiliary qubits onto a computational basis string with nonzero amplitude. A stabilizer vector becomes zero or a scalar multiple of a stabilizer vector, since each Pauli Z measurement either has fixed outcome or replaces an anticommuting generator by the measured signed Z after clearing the other anticommuting generators. The measured qubit then factors out. The [label-code preparation result](../ExactConversion/Wires.md) counts copies under local maps. Applying it here would require control of the stabilizer expansion of each image.

These comparisons use the stated results of the linked manuscripts where indicated. The finite shift and sparse distribution proofs above are independent of their conjectural or review status.
