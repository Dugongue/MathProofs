# When revealing an observation preserves ordinary capacity

A finite channel $`W(y\mid x)`$ reads a vertex $`x`$ of a graph $`G`$. A new graph makes its outcome visible. Its unrestricted Shannon capacity measures exactly how much a stationary information inequality on the original graph can fail. This gives a criterion for independent observations at **all** optimal weak limits, allowing overlapping observation sets and adaptive choices between experiments.

In particular, partition a graph into any number of cells and delete every edge between cells. The capacity is unchanged **if and only if** there is a fixed probability vector $`p`$ on the cells such that, for every stationary source, the relative entropy rate of its cell process from independent draws with law $`p`$ is at most its loss from optimality. There is no assumption of independence at the input.

## The graph and the variational formula

Let $`G`$ be a nonempty finite simple graph on $`V`$. Equal or adjacent vertices are confusable. A code is a set of words with each distinct pair nonconfusable in at least one coordinate. Write $`\alpha(G^n)`$ for the largest code size in the strong power and $`A=\Theta(G)=\sup_n\alpha(G^n)^{1/n}`$. The supremum is the limit by concatenation. Use bits throughout.

Take a rational channel $`W`$ to a nonempty finite set $`S`$, discarding any never used outputs. Choose a common denominator $`d`$. Form a graph $`H_y`$ by replacing each vertex $`x`$ by $`d W(y\mid x)`$ independent copies, omitting empty fibers. Join two fibers completely just when their original vertices are adjacent. Put

```math
H=\bigsqcup_{y\in S} H_y,\qquad B=\Theta(H)/d.
```

For a stationary source $`X`$ on $`G`$, let $`D_G(X)`$ be the least mutual information rate of two jointly stationary copies which are confusable at every site. For a jointly stationary pair $`(X,Y)`$ on $`V\times S`$ and a positive probability vector $`q`$ on $`S`$ define

```math
\begin{aligned}
L_q(Y)&=-h(Y)-\mathbb E\log q(Y_0),\\
L_W(Y\mid X)&=-h(Y\mid X)-\mathbb E\log W(Y_0\mid X_0).
\end{aligned}
```

These are the normalized limits of block relative entropies to the independent law and to the memoryless channel given the input block, respectively. In the second formula $`h(Y\mid X)=h(X,Y)-h(X)`$. We restrict comparisons to pairs for which $`W(Y_0\mid X_0)>0`$ almost surely.

**Theorem 1.** We have $`B\ge A`$ and

```math
\log B=\min_{q>0}\ \sup_{X,Y}
\left\{D_G(X)+L_q(Y)-L_W(Y\mid X)\right\}.
\tag{1}
```

The minimum over probability vectors is unique. Denote the minimizer by $`p`$. It is also the unique limiting vector of expected output frequencies in uniform words from asymptotically optimal codes of $`H`$. Both $`p`$ and $`B`$ are independent of the common denominator.

In particular $`B=A`$ exactly when some $`q`$ makes

```math
L_q(Y)\le \log A-D_G(X)+L_W(Y\mid X)
\tag{2}
```

hold for every comparison pair. For a deterministic channel $`Y`$ is forced to be the specified reading, $`L_W=0`$, and $`d=1`$ realizes the edge deletion assertion. For a stochastic channel the comparisons in (2) include changes to its conditional law at the indicated cost.

When $`B=A`$, apply (2) with independent readings from $`W`$ given the full input. The last term vanishes. Every weak limit of sources with $`D_G(X)\to\log A`$ therefore has independent readings with law $`p`$. Indeed $`L_p`$ is the supremum of the normalized finite-block divergences, by entropy subadditivity and stationarity. Each such divergence is continuous, and passing a source through a memoryless channel is continuous on finite marginals.

## A finite inequality and its best constant

For $`y^n\in S^n`$ set

```math
M(y^n)=\max_{\mathcal C\text{ code in } G^n}
\sum_{x^n\in\mathcal C}\prod_{i=1}^n W(y_i\mid x_i).
```

For each output string,

```math
\alpha(H_{y_1}\boxtimes\cdots\boxtimes H_{y_n})=d^n M(y^n).
\tag{3}
```

Lifting a base code by all choices of copies gives the lower bound. Conversely in each coordinate for each base letter with positive multiplicity choose one of its copies independently and uniformly. Keep only the words consistent with these choices. Their projections form an injective code since equal letters in the same position now have equal copies. The expected sum of the projected weights is the original size divided by $`d^n`$. This proves (3).

Different output strings distinguish. Consequently $`\alpha(H^n)=d^n\sum_{y^n}M(y^n)`$. The sum is at least $`\alpha(G^n)`$ by using the same maximum base code for each string. This proves $`B\ge A`$.

For any positive probability vector $`q`$ put

```math
P(q)=\sup_{n,y^n}
\left(\frac{M(y^n)}{\prod_i q(y_i)}\right)^{1/n}.
```

Summing over output strings gives $`P(q)\ge B`$. In fact there exists a positive $`p`$ for which

```math
M(y^n)\le B^n\prod_i p(y_i)
\qquad\text{for every }n,y^n.
\tag{4}
```

Here is a short proof using [Zuiddam's asymptotic spectrum theorem](https://arxiv.org/abs/1807.00169). It gives a graph parameter $`f`$ additive under disjoint union, multiplicative under strong product, dominating independence number, and satisfying $`f(H)=\Theta(H)`$. Take $`p(y)=f(H_y)/\Theta(H)`$. Positivity follows from nonemptiness, and (3) gives (4). In particular **every** minimizing spectral point on $`H`$ will yield the same individual prices $`f(H_y)`$.

Indeed for any $`p`$ satisfying (4), the output string distribution $`Q`$ in a uniform word of a code $`\mathcal E`$ of $`H^n`$ satisfies

```math
Q(y^n)\le \frac{\Theta(H)^n}{|\mathcal E|}\prod_i p(y_i).
```

Taking log ratios and averaging bounds its relative entropy from the product by $`n\log\Theta(H)-\log|\mathcal E|`$. This divergence dominates the sum of the divergences of its one-site marginals by entropy subadditivity, which in turn dominates $`n`$ times the divergence of their average by convexity. With asymptotically optimal codes the average marginal therefore tends to $`p`$, proving uniqueness. Thus $`\min_q P(q)=B`$ with a unique minimizer. The definitions of $`M`$ and $`P`$ do not use $`d`$.

For a uniform word from a code $`\mathcal C`$ of $`G^n`$, passed through the actual channel, we have the related **pointwise** estimate

```math
\Pr(Y^n=y^n)\le\frac{B^n}{|\mathcal C|}\prod_i p(y_i).
\tag{5}
```

Unlike an estimate on average empirical frequencies, this controls even the exponential probability of atypical sets of output words.

## From finite comparisons to stationary comparisons

For a distribution $`a`$ on any nonempty finite graph $`F`$, let $`d_F(a)`$ be the minimum mutual information of a confusable pair with both marginals $`a`$. We recall the bounds needed here,

```math
d_F(a)\le\log\alpha(F),\qquad
D_G(X)=\lim_n n^{-1}d_{G^n}(\operatorname{law}(X_1^n)).
\tag{6}
```

For the first bound work on the positive support, with $`J`$ the matrix of confusability. A maximum-entropy coupling has entries $`u_iJ_{ij}u_j`$ with $`u_i>0`$. In detail, one obtains a feasible coupling positive on all allowed entries by assigning small symmetric edge masses and completing the diagonal. Mixing towards this coupling rules out zeros on allowed entries at the maximum by the entropy derivative. The log entries are a sum of row and column potentials by orthogonality to variations with zero margins. Symmetry by uniqueness gives the stated form by averaging the two potentials. For a probability vector $`b`$, one has $`b^\top J b\ge1/\alpha(F)`$. Indeed keeping the sum of masses at two adjacent vertices fixed, the expression is affine in their split. Move all their mass to one endpoint without increasing it and continue until the support is independent, then use Cauchy–Schwarz. Thus $`u^\top Ju=1`$ gives $`\sum_i u_i\le\sqrt{\alpha(F)}`$, and the mutual information is $`2\sum_i a_i\log(u_i/a_i)\le2\log\sum_i u_i`$.

For the second identity let $`a_n`$ be the maximum joint entropy for a confusable coupling of the block marginal. This sequence is subadditive by restriction. Its normalized limit bounds every admissible stationary joint entropy rate from above. In the reverse direction concatenate independent maximizing paired blocks and randomize the origin uniformly in a block. These stationary laws have entropy rate $`a_n/n`$. Each marginal tends to the original stationary law on fixed windows, since a boundary is rarely seen. A weak subsequential limit is admissible and has entropy rate at least the limiting rate by upper semicontinuity, which follows from the infimum formula for entropy rate. Subtracting this maximum from twice the original entropy rate proves (6).

Fix a positive $`q`$ and a string $`y^n`$. Write

```math
w(x^n)=\prod_i\frac{W(y_i\mid x_i)}{q(y_i)}.
```

For any distribution $`a`$ supported where $`w>0`$,

```math
d_{G^n}(a)+\mathbb E_a\log w\le n\log P(q).
\tag{7}
```

To prove this, repeat the input distribution independently $`m`$ times. The minimum mutual information of these repeated blocks is exactly $`m d_{G^n}(a)`$, by subadditivity of joint entropy and the reverse construction with independent minimizing pairs. Couple the two copies by sharing the empirical distribution of the $`m`$ blocks and then minimizing mutual information inside each type. Sharing the type costs at most $`|V|^n\log(m+1)`$ bits. Inside a type the product of the $`m`$ weights has a constant value $`w_*`$, and any code there has size at most $`P(q)^{nm}/w_*`$ by using the repeated output string. Apply (6) on the induced type graph, average, divide by $`m`$ and let $`m`$ grow. This proves (7).

For a jointly stationary comparison pair share the output block $`Y_1^n`$ and use minimum-information couplings of the input conditional on that block. The cost on input blocks alone is at most

```math
I(X_1^n;Y_1^n)+\mathbb E\, d_{G^n}(\operatorname{law}(X_1^n\mid Y_1^n)).
```

Indeed adjoining the shared block to the second copy gives exactly this expression by the chain rule. Apply (7), divide by $`n`$ and take limits. With $`I_{\rm rate}`$ denoting the limit of normalized block mutual informations, this gives

```math
D_G(X)-I_{\rm rate}(X;Y)+
\mathbb E\log\frac{W(Y_0\mid X_0)}{q(Y_0)}
\le\log P(q).
\tag{8}
```

The left side is the objective in (1).

## Sharpness for every comparison vector

Fix $`n,y^n`$ and a code $`\mathcal C`$ attaining $`M(y^n)`$, discarding words of weight zero. Choose words of this code with probability proportional to $`w`$. For a chosen word $`Z`$,

```math
H(Z)+\mathbb E\log w(Z)
=\log\left(\frac{M(y^n)}{\prod_i q(y_i)}\right).
\tag{9}
```

Use blocks of length $`s^2`$ with $`s\ge2`$. If $`G`$ has two nonconfusable vertices, prescribe the first at positions $`0,\ldots,s-1`$ and the second at $`s,2s,\ldots,(s-1)s`$. Differences of the second and first sets include $`1,\ldots,(s-1)s`$ and, allowing reversed order, cover all nonzero residues modulo $`s^2`$. On the remaining positions place $`\lfloor(s-1)^2/n\rfloor`$ independent choices of $`Z`$ in order, with repetitions of $`y^n`$ in the output. Fill any spare input sites by a fixed vertex. On every spare and prescribed site choose a fixed output having positive probability at the corresponding input.

Concatenate independent such blocks with a uniform origin. Then $`Y`$ is periodic with random phase so $`I_{\rm rate}(X;Y)=0`$. Two confusable copies of $`X`$ necessarily have the same phase by the prescribed sites. The code property forces identical choices in each block. Thus $`D_G(X)=h(X)`$, the entropy of the independent choices divided by $`s^2`$, as conditioning on phase costs at most $`\log s^2`$ bits. The prescribed and spare sites have vanishing proportion as $`s`$ grows and bounded log ratios. By (9) the left side of (8) tends to $`n^{-1}`$ times the right side of (9). For complete $`G`$ every code is a singleton and periodic repetition with a uniform origin works without prescribed sites.

Taking the supremum shows that the optimal value in (8) is exactly $`\log P(q)`$ for every $`q`$. Minimizing now proves (1) and all the assertions of Theorem 1.

## Several experiments and adaptive readings

Let $`W^a`$ be finitely many rational channels on the same $`G`$. Choose an experiment with positive rational probabilities $`r_a`$, recording both the experiment and the outcome. The channel is $`W(a,y\mid x)=r_a W^a(y\mid x)`$.

**Theorem 2.** This combined channel has $`B=A`$ if and only if there exist probability vectors $`p^a`$ for which every deterministic adaptive procedure below satisfies the following bound. Draw a uniform word of any code $`\mathcal C`$ in $`G^n`$. The procedure chooses one previously unqueried position and one experiment based on the past, then observes a fresh output of that experiment there. It can stop early. For every event $`E`$ of the transcript,

```math
\Pr(E)\le\frac{A^n}{|\mathcal C|}\Pr_*(E),
\tag{10}
```

where the reference procedure makes the same decisions but draws each response freshly from $`p^a`$ for the selected experiment. Consequently the condition is independent of the positive rational choice of $`r`$.

**Proof.** If $`B=A`$, the minimizing $`p`$ for the combined channel has experiment marginal $`r`$. To see this, apply (5) to codes approaching capacity on $`G`$. As in the proof of (4), their mean output marginals converge to $`p`$, and their experiment marginals are exactly $`r`$. Write $`p(a,y)=r_a p^a(y)`$. Cancel the factors $`r_a`$ in (5) for any fixed experiment string. A complete adaptive transcript specifies one such selection of experiments and outcomes at all positions, even if their order was chosen adaptively. The probability of that transcript equals the probability of the indicated outcome string with this fixed selection. Thus the bound holds on complete transcripts. Extend early stops by arbitrary further queries and sum. Conversely, apply (10) to all fixed experiment strings and multiply by the corresponding experiment probabilities. This gives (4) with $`B`$ replaced by $`A`$, forcing equality.

For any optimal weak limit of stationary sources, the conclusion is exact equality of actual and reference transcript laws for queries at arbitrary distinct integer sites. Indeed the combined readings are independent with law $`p`$. Conditioning on any fixed finite list of experiment choices gives the required product law since these choices are independent of the input. Each adaptive transcript reduces to such a list. The result extends to countably many queries by equality of the finite distributions.

## Two individually valid readings can fail together

There is a connected graph of diameter two with **only one optimal weak limit**, and two deterministic binary readings which agree on that limit. Each individually satisfies (2) for all sources. Yet their fair mixture, recording the chosen reading, has $`B>A`$.

Use the complementary pair from [Chen, Chen, Liang, Mao and Zuoning, Lemma 16.1 and Appendix B](https://arxiv.org/pdf/2612.24294#page=24). We include its relevant properties. On the 63 nonzero binary vectors of length six let

```math
b(x,y)=x\cdot y+\left(\sum_i x_i\right)\left(\sum_i y_i\right).
```

In $`P`$ distinct vectors are nonadjacent for $`b=1`$, and in $`Q`$ for $`b=0`$. The diagonal in $`P\boxtimes Q`$ is a 63-code. A fitting matrix means a matrix with ones on the diagonal and zeros on distinct nonadjacent pairs. Its rank bounds capacity since tensor powers restrict to identity matrices on codes. For $`P`$ the binary matrix $`1+b(x,y)`$ has rank at most seven. For $`Q`$ represent $`x`$ by the even subset of eight sites given by $`(x,\sum_i x_i,0)`$, complementing sets of size six. These sets remain distinct since the originals omitted the last site. Intersection parity is unchanged by complementation. Assign a two-set $`\{i,j\}`$ the vector $`2(e_i-e_j)`$ in a fixed ordering, and a four-set $`S`$ the vector $`2\mathbf1_S-\mathbf1`$. They lie in a seven-dimensional real hyperplane and have squared length eight. Two distinct representatives of even intersection give orthogonal vectors. Indeed two two-sets must be disjoint, a two-set is contained in or disjoint from a four-set, and two four-sets meet in two points since complementary four-sets cannot occur. Thus the Gram matrix divided by eight fits $`Q`$.

Form $`G`$ by joining $`P,Q`$ and a 70-vertex independent set $`I`$ completely to one another. Then $`A=70`$. The lower bound is immediate and the upper follows by partition into 70 cliques, placing the vertices of $`P`$ in distinct classes, those of $`Q`$ in distinct classes, and one letter of $`I`$ in each class. A clique label process bounds $`D_G`$ by its entropy rate, since on each block one can share the labels and draw conditionally independent lifts, then apply (6). Thus at any optimal weak limit these labels are independent uniform by upper semicontinuity of entropy rate. For each individual vertex of $`I`$ one can leave its class free of all other vertices. It therefore has mass $`1/70`$. All mass lies on $`I`$ and the process there is independent uniform. This law is itself optimal since a confusable pair on $`I`$ agrees.

Split $`I`$ as $`I_7,I_{63}`$ of the indicated sizes. The first reading partitions $`G`$ into $`I_7\cup P`$ and $`I_{63}\cup Q`$. The second switches $`P,Q`$. For the first reading the disclosed graph has capacity 70. Indeed the small cell admits a binary fitting matrix of rank at most seven and the large one of rank at most 63. To join a graph of fitting rank at most $`t`$ to an independent $`t`$-set, factor its fitting matrix through $`t`$ dimensions and append the standard basis on both sides for the new vertices. Cross entries are unrestricted. Use the identity on $`Q`$ for the large cell and take a block diagonal sum across cells. The second reading has the same bound over the reals by reversing the roles, and $`I`$ gives equality in both cases.

For the combined experiment take denominator two. Its disclosed graph is the disjoint union of the two disclosed graphs. It contains as an induced subgraph the disjoint union of an independent 126-set and copies of $`P`$ and $`Q`$, by keeping only the independent letters in the two large cells and only $`P,Q`$ in the two small ones. The capacity of $`P\sqcup Q`$ is at least $`2\sqrt{63}`$. In length $`2m`$, use all $`\binom{2m}{m}`$ balanced component strings pairing each occurrence of $`P`$ with one of $`Q`$ and placing a diagonal code on every pair. Adding an independent 126-set raises capacity by at least 126, by summing codes over choices of positions in that set and using the binomial theorem with any base strictly below the original capacity. Consequently

```math
B\ge (126+2\sqrt{63})/2>70.
```

Thus exact behavior at all optimal limits can coexist with a strict gain upon disclosure. The uniform loss bound in (2) has genuine extra content. These results test the effect of unrestricted reoptimization. They do not give an ordinary capacity of halting degree.
