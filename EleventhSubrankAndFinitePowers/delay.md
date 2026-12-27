# How many powers does asymptotic subrank cost on sums of tree tensors?

For a fixed tree with $h$ edges and an arbitrary direct sum $X$ of bond assignments on that tree, write $Q_k=Q(X^{\otimes k})$ for ordinary subrank and $A=\widetilde Q(X)$ for asymptotic subrank. The loss in predicting $Q_k$ from $A$ is at most **$h-1$ powers**, up to a polynomial in $k$ and $\log A$. This exponent is optimal even for $h$ summands. For three parties there is no logarithmic dependence on $A$ in the prefactor. These bounds are uniform in the field, the bond dimensions and the number of summands.

## 1. Model and result

Place an identity tensor of dimension $x_j\ge1$ on each edge $j$ of a fixed tree with $h+1$ vertices. Group the endpoints incident to each vertex into a single factor. Denote this tensor by $B(x_1,\dots,x_h)$ and put

$$
X=\bigoplus_{i=1}^m B(x_{i1},\dots,x_{ih}).
$$

The summand label is visible at every vertex. The tensor product groups corresponding vertices. Subrank means the largest size of a diagonal tensor obtainable by independent local linear maps. All logarithms are natural.

**Theorem 1.** For $k\ge h\ge2$ there is a constant $C_h$ depending only on $h$ such that

$$
\frac{A^{k-h+1}}{[C_h k(1+\log A)]^{C_h}}
\le Q_k\le A^k.
$$

For $h=2$ and every $k\ge1$,

$$
Q_k\ge\frac{A^{k-1}}{8k^2}.
$$

For every fixed $k\ge h-1$ there are examples with $A$ arbitrarily large and $Q_k=O_{h,k}(A^{k-h+1})$.

The connection with [Vrana and Christandl's min-cut theorem](https://arxiv.org/abs/1603.03964) is through shared labels, but here the direct sum and the finite number of copies matter. The tree assumption gives exact extraction inside every word. The new estimate compares the sum over these words to its exponential rate. The proof in three parties uses a one-dimensional random walk. For more parties we combine sampling from a modified distribution with a theorem on splitting necklaces.

## 2. Exact word formula

For a word $w$ of length $k$ define $b(w)=\min_j\prod_{a=1}^k x_{w_a j}$. Then

$$
Q_k=\sum_{w\in[m]^k} b(w).
$$

Indeed the power splits into a direct sum indexed by words. In each word combine the edge coordinates, truncate all edges to their smallest dimension, then at every vertex retain only tuples of equal indices. Connectivity gives the required diagonal. Conversely cutting the edge with smallest dimension gives a flattening of that rank in this word. Summing the corresponding decompositions gives a partition-rank upper bound on the whole tensor. The [diagonal partition-rank theorem of Naslund](https://arxiv.org/abs/1701.04475) gives the reverse inequality for subrank.

For a probability vector $t$ on the $h$ edges put $z_i(t)=\prod_j x_{ij}^{t_j}$ and $A_*=\min_t\sum_i z_i(t)$. Weighted geometric means bound the minimum from above, so $Q_k\le A_*^k$. At a minimizing $t$ abbreviate $z_i=z_i(t)$, $p_i=z_i/A_*$ and $s_{ij}=\log x_{ij}-\log z_i$. Differentiating toward each vertex of the simplex gives

$$
\sum_i p_i s_{ij}\ge0\quad\text{for every }j,\qquad
\sum_j t_j s_{ij}=0\quad\text{for every }i.
$$

We prove the lower bounds with $A_*$ in place of $A$. Taking roots then gives $A=A_*$.

## 3. A reversed interval in three parties

Write $t$ for the first weight and $d_i=\log(x_{i1}/x_{i2})$. For an interior optimum the random variable $D=d_i$ with probabilities $p_i$ has mean zero. At $t=0$ its mean is nonnegative, and at $t=1$ nonpositive. If the $d_i$ all have the same weak sign, one side always realizes the minimum and $Q_k=A_*^k$. Otherwise put $\alpha=-\min_i d_i>0$, $\beta=\max_i d_i>0$.

For $n=k-1\ge1$ let $S$ be the sum of $n$ independent copies of $D$. Call a word good if $S$ lies in $[-\beta,\alpha]$ at an interior optimum, in $[-\beta,\infty)$ at zero, or in $(-\infty,\alpha]$ at one. Each good word can be extended by one letter to give weight at least the product of its original $z_i$. For an interior optimum, if $S\le0$ append a letter of value $\beta$. The second coordinate then realizes the minimum and before appending it was at least the geometric mean. The positive case uses $-\alpha$. At zero always append $\beta$, and at one always append $-\alpha$. The extensions are distinct by their prefixes.

At zero the good probability is at least $1/(n+1)$ by the mean condition and the upper bound $n\beta$ on $S$. The other endpoint follows by symmetry. In the interior let $l,g,r$ be the probabilities to the left of, inside, and to the right of the good interval. The mean and range give $l\le n(r+g)$ and $r\le n(l+g)$. Hence if $g<1/(2(n+1))$, both $l,r$ are at least $1/(2(n+1))$, and the larger is at least $1/4$. Slide a length-$n$ window across $2n$ independent letters. With probability $lr$ the first window is to the left and the last to the right. Each step changes the sum by at most $\alpha+\beta$, so one of the $n+1$ windows is good. Thus $(n+1)g\ge lr$ and in all cases $g\ge1/(8k^2)$. Sum the distinct extended words to prove the stated bound. For $k=1$ use $Q_1\ge1$.

## 4. Sampling a fractional certificate

Here is a geometric lemma used to avoid dependence on the size of the alphabet or the largest bond.

**Lemma.** Let $v_i$ be finitely many vectors with span of dimension at most $h$, let $p_i>0$ be probabilities, and let $0<\eta\le1/32$. There exist probabilities $\rho_i>0$ and numbers $0<l_i\le1$ such that

$$
\rho_i\le e^{4\eta}p_i^{l_i}
$$

and the following holds for every $N\ge(C_h/\eta)^{C_h}$. If $I_1,\ldots,I_N$ are independent with distribution $\rho$, then with probability at least one half there are coefficients $0\le a_b\le l_{I_b}$ with

$$
\sum_{b=1}^N a_b v_{I_b}=N(1-\eta)^2\sum_i p_i v_i.
$$

**Proof.** On the dual of the span use the norm $\|u\|=\sum_i p_i |u(v_i)|$. Choose a $1/2$-net of its unit sphere of size at most $5^h$, by packing disjoint radius-$1/4$ balls in the radius-$5/4$ ball. Put $L_i=\sup_{\|u\|=1}|u(v_i)|$. Then $L_i$ is at most twice the largest absolute evaluation in the net. Thus $D=\sum_i p_i L_i\le 2\cdot5^h$. The zero span is trivial, with $\rho=p$ and $l_i=1$. Otherwise set

$$
\rho_i=(1-\eta)p_i+\eta p_iL_i/D,\qquad l_i=(1-\eta)p_i/\rho_i .
$$

For $\rho_i\le p_i$ the probability bound is immediate. When $p_i<\rho_i\le1/e$, monotonicity of $-x\log x$ gives $\rho_i\log\rho_i\le p_i\log p_i$, which suffices. In the remaining case $p_i>1/e-\eta>1/4$ and $\rho_i/p_i\le1+4\eta$.

Write $x_+=\max(0,x)$. The function

$$
F_N(u)=\frac1N\sum_b l_{I_b} (u(v_{I_b}))_+
$$

has expectation $F(u)=(1-\eta)\sum_i p_i(u(v_i))_+$. Each summand before averaging is $D/\eta$-Lipschitz since $l_i L_i\le D/\eta$, and lies between zero and $D/\eta$ on the unit sphere. On a net of radius $\eta^2/(32D)$ and size at most $(1+64D/\eta^2)^h$, Chebyshev's inequality and a union bound give $|F_N-F|\le\eta/8$ simultaneously with probability at least half for the indicated polynomial sample size. By Lipschitz continuity the error is at most $\eta/4$ everywhere on the sphere.

For unit $u$ with $\mu=\sum_i p_i u(v_i)\ge0$, one has $F(u)=(1-\eta)(1+\mu)/2$ and $0\le\mu\le1$. Thus $F(u)-(1-\eta)^2\mu\ge(1-\eta)\eta$. For $\mu<0$ simply use $F_N(u)\ge0$. By homogeneity the support function $F_N$ of the convex compact set $N^{-1}\sum_b[0,l_{I_b}v_{I_b}]$ dominates evaluation at the desired normalized vector in every direction. Separation proves membership. $\square$

## 5. Splitting a certificate into short words

Put $n=k-h+1\ge1$ and $\eta=1/[32k(1+\log A_*)]$. Apply the lemma to

$$
v_i=(1,s_{i1},\ldots,s_{ih})
$$

whose span has dimension at most $h$ by Section 2. Take a power of two $r>h$ large enough that $N=nr$ meets the lemma's requirement. Take the least such power, so $N\le[C_h k(1+\log A_*)]^{C_h}$ after adjusting constants.

On a successful sample use a line of $N$ unit intervals and give interval $b$ constant vector density $a_b v_{I_b}$. These vector measures can be bisected or divided equally by dividing at most $h$ ordinary nonnegative measures. Indeed take the first coordinate and discard a coordinate $s_{ij}$ with $t_j>0$, determined by the others. Add a sufficiently large multiple of the first coordinate to each remaining signed coordinate, then normalize, discarding zero measures.

Apply [Jojić, Panina and Živaljević, Theorem 4.3](https://arxiv.org/abs/1907.09740) to split equally among $r$ recipients. There are at most $h(r-1)$ cuts, and each recipient gets at most $h$ intervals, since the number of intervals per recipient is at most the ceiling of $[h(r-1)+1]/r$. Record for each recipient the positions whose unit intervals intersect its share in positive length. There are at most

$$
N+h(r-1)=r(k+1)-h
$$

position occurrences in total, since each cut adds at most one. Hence some recipient has a set $S$ of at most $k$ positions, a union of at most $h$ consecutive runs.

Let $\theta_b$ be the fraction of unit interval $b$ received, multiplied by $a_b$. Then $0\le\theta_b\le l_{I_b}$ and fair division gives

$$
\sum_{b\in S}\theta_b=n(1-\eta)^2,\qquad
\sum_{b\in S}\theta_b s_{I_b j}\ge0\quad\text{for every }j.
$$

For the subword $w$ on these positions, every coordinate product over the whole letters dominates its fractional product because $x_{ij}\ge1$. Therefore

$$
b(w)\ge\prod_{b\in S} z_{I_b}^{\theta_b}
=A_*^{n(1-\eta)^2}\prod_{b\in S}p_{I_b}^{\theta_b}
\ge e^{-1} A_*^n\prod_{b\in S}\rho_{I_b}.
$$

The last bound uses $4k\eta+2n\eta\log A_*\le1$ and the lemma.

There are at most $(N+1)^{2h}$ possible position sets, by recording run boundaries and padding with empty runs. The event that some such set gives this last inequality has probability at least half. For a fixed set of size $j\le k$, the subword has product law $\rho^{\otimes j}$ before conditioning. Summing over words satisfying the inequality bounds the probability for this set by $e Q_j/A_*^n\le e Q_k/A_*^n$, using appendability of a fixed letter. A union bound proves Theorem 1.

## 6. Sharpness and implications for delayed extraction

Fix $h\ge2$ and $k\ge h-1$. Use $h$ summands. In summand $j$ every bond has dimension one except on edge $j$, where the dimension is $M^b$ for $j<h$ and $M$ for $j=h$. Let $M$ tend to infinity through integers and $b=\lceil\log M\rceil$. Every term of the variational objective is of the form $M^{b t_j}$ or $M^{t_h}$. The largest exponent is at least $b/(b+h-1)$, since the weights sum to one. Testing the last vertex of the simplex gives the other bound, so

$$
e^{-(h-1)}M\le M^{b/(b+h-1)}\le A\le M+h-1.
$$

Words missing any letter contribute one each. The remaining words use the last letter at most $k-h+1$ times, so $Q_k\le h^k M^{k-h+1}$. This proves sharpness. The largest dimensions grow much faster than the smallest flattening in this example.

In particular, let two three-party sums have equal $k$th subranks and let the larger asymptotic subrank be $A$. Then

$$
\frac{A}{A_{\rm smaller}}\le (8k^2 A)^{1/k}.
$$

One can replace $A$ on the right by any upper bound such as the smallest flattening rank. Thus agreement at a single sufficiently late power already constrains the asymptotic ratio. Combined with the delayed examples of *Sharp loss of subrank information in all bipartition ranks*, Section 7, the leading exponent $1/k$ in the minimum flattening is asymptotically sharp as $k$ grows, since those examples give $(k-1)^2/[k(k^2-k+1)]$ even with all earlier powers matched.

The same bounds apply to the numerical sums $\sum_w b(w)$ for **arbitrary real** $x_{ij}\ge1$. The proof after the partition-rank step uses only these inequalities and the formula for the weights. No assertion about general tensors follows solely from the tree argument.
