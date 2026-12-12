# Parity tensor networks with false positives

**Conditional written theorem.** We use the [planar spectral functionals and two-error inequality](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L303) in OpenAI's December 12 release. Its [formalization scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md) excludes the general tensor bounds. We derive a finite inequality in terms of the support **after parity reduction**, independent of the magnitudes of the integers before reduction. For a family of local error budgets the optimal cost is exact.

## Model

Fix finitely many distinct sites $S$ in the plane, at least two. Write $\Delta(I)$ for half the perimeter of the convex hull of $I$, with segment length for two points. All logarithms are binary. Label $i\in[h]$ has $d_i$ possible values and appears at a set $I_i\subseteq S$ of at least two sites. Its occurrences are separate input coordinates. A tuple is valid when each label agrees across its sites. The validity tensor $Y$ is a product of shared indices, with
$$
M=|\operatorname{supp}Y|=\prod_i d_i,\qquad
w(Y)=\sum_i\Delta(I_i)\log d_i.
$$

An integer tensor $Z$ accepts an input when its entry is odd. Require acceptance on all valid tuples. For $U\subseteq[h]$, let $N_U$ count accepted tuples on which every label **outside** $U$ agrees. Thus $N_\varnothing=M$.

Let $\mathcal P$ be the supremum of the planar logarithmic spectral functionals in the cited theorem. If $Z$ is a sum of restrictions of wire products, with branch $j$ having total weighted length $w_j$, then
$$
\mathcal P(Z)\le C:=\Delta(S)\log\sum_j 2^{w_j/\Delta(S)}.
$$
Indeed, take a direct sum at every site before adding the output blocks. This allows different wiring graphs in each branch. A wire of alphabet size $d$ contributes its Euclidean length times $\log d$. Counting witnesses gives examples directly. A variable shared by two sites is a wire, and a local tensor counts accepted private witnesses given the local input and incident wire values. Summing over branches and shared witnesses computes $Z$. All witness sets here are finite. The bound allows arbitrary local tables including signed counts, and even complex restrictions provided the resulting tensor is integral.

## The inequality

For every nonempty $A\subseteq[h]$ put $S_A=\bigcup_{i\in A} I_i$. Give these subsets nonnegative rates $r_A$ satisfying
$$
\sum_{A \colon A\cap U\ne\varnothing}r_A\ \ge\ \log(N_U/M)
\qquad (\varnothing\ne U\subseteq[h]).
$$
Then
$$
\boxed{\displaystyle
C\ \ge\ \mathcal P(Z)\ \ge\ w(Y)-\sum_A\Delta(S_A)r_A.} \tag{1}
$$
In particular, taking only the full subset gives a penalty of at most $\Delta(S)\log(N_{[h]}/M)$. Saving $s$ units of weighted length in the aggregate cost $C$ compared with $w(Y)$ requires at least $M(2^{s/\Delta(S)}-1)$ accepted invalid tuples.

### Proof

Use $k$ tensor copies, grouping corresponding occurrences into words of length $k$. For each nonempty $A$ take an integer $m_A=\lceil k^2 2^{kr_A}\rceil$. The following random check preserves all valid tuples. For each $i\in A$, pick a root site in $I_i$. For every other site choose an independent random function from the words of label $i$ to $\mathbb Z/m_A$, assigning independent uniform values to different words. Add the function evaluated at the nonroot word and subtract it evaluated at the root word. Sum all such differences for the labels in $A$ and require zero. Checks for distinct $A$ are independent.

If any label in $A$ disagrees, the sum is uniform by conditioning on everything except one function value on a mismatched pair. Thus a tuple with mismatch set $U$ passes with probability $\prod_{A \colon A\cap U\ne\varnothing}m_A^{-1}$. The number of odd entries of $Z^{\otimes k}$ with mismatch set exactly $U$ is at most $N_U^k$. Consequently the expected number of surviving invalid odd entries is at most
$$
\sum_{\varnothing\ne U\subseteq[h]}
 N_U^k\prod_{A \colon A\cap U\ne\varnothing}m_A^{-1}
\le (2^h-1) M^k/k^2.
$$
Fix checks attaining this bound or better.

Multiply $Z^{\otimes k}$ entrywise by the pass indicators to form $X_k$. Each sum checked is a sum of local functions, so the character expansion of its zero indicator is an average of $m_A$ products of one-site phases supported on $S_A$. Equivalently the indicator is a restriction of one shared index of dimension $m_A$ on $S_A$, with the scalar normalization absorbed at one site. Entrywise multiplication is a restriction of tensor product by identifying equal local indices. Complex phases are legitimate because the resulting indicator is exactly zero or one over the integers. Hence
$$
\mathcal P(X_k)\le k\mathcal P(Z)+\sum_A\Delta(S_A)\log m_A.
$$
The checks are auxiliary tensors only in this inequality. They need no implementation in the original wire model.

Now $Y^{\otimes k}=X_k+G_k+L_k$ with $G_k$ even entrywise and $L_k$ the indicator of surviving invalid odd entries. The relative Frobenius norm of $L_k$ is at most $\sqrt{2^h-1}/k$. Apply the two-error bound with denominator exponent zero and congruence exponent one to obtain $\liminf_k\mathcal P(X_k)/k\ge w(Y)$. Dividing by $k$ proves (1).

## Exact costs for local budgets

Suppose every $I_i$ is a pair. Fix positive divisors $b_i\mid d_i$ and allow
$$
N_U\le M\prod_{i\in U} b_i\quad\text{for every }U.
$$
The minimum of $C$ is exactly
$$
\sum_i \Delta(I_i)\log(d_i/b_i).
$$
Use only singleton rates $r_{\{i\}}=\log b_i$ for the lower bound. For the reverse inequality partition each alphabet into classes of size $b_i$. One wire per pair transmits the class. Testing class equality instead of exact equality gives exactly the displayed budgets, as for each allowed pair each first endpoint value has $b_i$ second endpoint choices. There is one branch and no multiplicity.

For the unit equilateral triangle, the three pair labels of size $d$ give the support of the matrix multiplication tensor. Permitting a factor $b$ per relaxed pair costs exactly $3\log(d/b)$ for $b\mid d$. With only a total budget $N_{[3]}\le Bd^3$, (1) gives $3\log d-\tfrac32\log B$. In particular a factor $d^{o(1)}$ of additional accepted inputs saves only $o(\log d)$ even if different branches use different graphs and their counts cancel modulo two. This is a lower bound for the specified distributed witness model, with no assertion about unrestricted Boolean circuit size.
