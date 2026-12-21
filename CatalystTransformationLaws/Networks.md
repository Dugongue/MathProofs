# A sharp local dimension law for networks of entangled states

## Model and theorem

Take a fixed finite hypergraph on sites $V$ with edges $e$ of cardinality at least two. A finite probability list $p$ defines a shared pure state on $e$ by
$$
              |p;e\rangle=\sum_i \sqrt{p_i}\bigotimes_{v\in e}|i\rangle_v .
$$
Use separate registers for different edges. The source $P$ and target $Q$ are tensor products of such states with lists $p_e,q_e$. Identical edges may be merged by tensor product. In particular this includes networks of arbitrary pure bipartite states by local changes of basis. Allow zero padding of the system spaces.

At each vertex $v$ allow an additional register of dimension at most $\lfloor\exp(b_v L)\rfloor$, where $b_v>0$. Define $B(n,L)$ to be the largest absolute overlap of
$$
    \left(\bigotimes_v U_v\right)(P^{\otimes n}\otimes Z)
      \quad\text{with}\quad Q^{\otimes n}\otimes Z
$$
over local unitaries and arbitrary shared pure auxiliary states $Z$ in the extra registers. Each site may mix all its registers. There is no requirement that $Z$ factor over edges. The return is measured by joint overlap with the target product. Use natural logarithms.

Write $h_e=H(q_e)-H(p_e)$ for the Shannon entropy difference. For nontrivial cuts $S$ let $\partial S$ consist of edges meeting both sides and let $b(S)=\sum_{v\in S}b_v$. Define
$$
 C=\max_S\frac{|\sum_{e\in\partial S} h_e|}
                      {\min(b(S),b(V\setminus S))},
\qquad
 R=\max_v \frac{1}{b_v}\max\left\{\sum_{e\ni v}(h_e)_+,\sum_{e\ni v}(-h_e)_+\right\}.
$$
Always $C\le R$ by charging each crossing edge to an incident site on the cheaper side and considering the two signs separately.

**Theorem 1.** Along any sequence $L\to\infty$ and positive integers $n=o(L)$,
$$
 \frac{\pi^2}{2} C^2
 \ \le\ \liminf\frac{L^2}{n^2}(1-B(n,L))
 \ \le\ \limsup\frac{L^2}{n^2}(1-B(n,L))
 \ \le\ \frac{\pi^2}{2} R^2 .                                    \tag{1}
$$
In particular the sharp constant follows if $C=R$. This includes all networks with all entropy changes of one sign, by taking a singleton maximizing $R$. It suffices that at one maximizing vertex no cancellation occurs.

**Theorem 2.** Suppose $C=R>0$. If $n\to\infty$ and $L/n\to b$ with $mR<b<(m+1)R$ for an integer $m\ge0$, then
$$
                     B(n,L)\longrightarrow \cos\frac{\pi}{m+2}.    \tag{2}
$$
When $L/n\to0$ the limit is zero. No value at a positive jump is asserted.

The construction uses a shared coherent shift, following the state-exchange mechanism of [Leung, Toner and Watrous](https://cs.uwaterloo.ca/~watrous/Papers/CoherentStateExchange.pdf). Its dimension is set by the entropy **differences** at each site. The direction of each difference determines which end of the shift needs space. The remaining transformations have equal entropy and are handled on a smaller logarithmic scale. We use the companion [moment law](../UniversalEngineTransfers/InformationMoments.md), [power theorem](../UniversalEngineTransfers/Powers.md) and [staircase theorem](../UniversalEngineTransfers/Staircase.md) as mathematical inputs.

## Cut bounds

Group sites on either side of $S$ into two parties. The squared Schmidt spectra of the system states are products over the crossing edges, since each crossing edge has the displayed expansion as its Schmidt decomposition. The catalyst has Schmidt rank at most $\lfloor\exp(L\min(b(S),b(V\setminus S)))\rfloor$. Allowing joint operations on each side only increases the optimum. The power theorem with first-order discrepancy gives the lower bound on loss in (1) for any cut with nonzero entropy difference. If $C=0$ the lower bound is automatic. The staircase theorem on a maximizing cut gives the upper bound on overlap in (2) and the zero limit.

## Entropy compensation

Choose a list $r_e$ of entropy $|h_e|$ on every edge. This is possible by interpolating continuously between a point mass and a sufficiently large uniform distribution. If $h_e=0$ use a point mass. The following pairs have equal entropy:
$$
        (p_e\otimes r_e,q_e)\quad (h_e\ge0),
        \qquad(p_e,q_e\otimes r_e)\quad (h_e<0).
$$
Use on each edge a shared auxiliary list $z_e$ of length at most $\lfloor e^{L^{3/4}}\rfloor$. For the $n$th powers of these balanced pairs a simultaneous permutation of the basis labels at every site of that edge attains the sorted overlap of the two product lists with $z_e$ appended to each. Indeed all parties send the same matched source indices to the same target indices. Unused dimensions permit any completion to a permutation. By the power theorem at order at least two, suitable lists give loss $O(n^2/L^3)$ per edge for $n=O(L)$, including zero loss in the identical case. The power theorem applies because $n=o((L^{3/4})^2)$.

Fix an integer $M\ge1$ with $nM=O(L)$. Introduce branches $j=0,\ldots,M$ in a common label register at each site. In branch $j$ place $z_e$ on edge $e$ and also
$$
  k_{e,j}=\begin{cases}n(M-j)& h_e\ge0,\\ nj&h_e<0\end{cases}
$$
copies of $r_e$. Each list is realized as the shared pure state defined above. From source branch $j$ to target branch $j+1$ the equal-entropy comparisons apply, leaving identical spectator copies of $r_e$.

## Compression and assembly

For each branch and edge compress the $k=k_{e,j}$ copies by keeping only product entries with information at most $k|h_e|+L^{3/4}$. They number at most $\exp(k|h_e|+L^{3/4})$. The excluded probability is $O(\exp(-c\sqrt L))$ uniformly in $j,e$, by the bounded-variable Hoeffding inequality for sums of $k=O(L)$ independent information variables on the positive support. No truncation is necessary for a point mass. Normalize every retained list. The corresponding state changes by exponentially small norm in $\sqrt L$, by taking its inner product with the uncompressed state. Hence the same comparisons still have loss $O(n^2/L^3)$.

Here compression need not implement the uncompressed permutations on discarded indices. For each edge take the partial matching of retained source and target system-plus-auxiliary indices induced by the uncompressed permutation, retaining only matches present on both sides. Its normalized overlap equals the overlap of the two truncated states under the old permutation. Complete the partial matching in equally padded edge registers of the two adjacent branches. The extra terms are nonnegative. All sites of an edge can use the same permutation. A site needs only a direct sum over labels of its branch spaces. For each label it may pad the joint auxiliary space to the largest local branch dimension and use a label-dependent identification of that space. To compare two adjacent labels, the product permutations above define a partial injection on retained local basis tuples, since each edge matching is injective. Extend this injection arbitrarily between the equally padded local system-plus-auxiliary spaces. The local choices agree on all fully matched tuples, and extra terms cannot decrease the overlap. Thus no product of separate worst-case edge dimensions is needed.

The logarithm of the required auxiliary dimension at $v$ is at most
$$
 \log(M+1)+O_V(L^{3/4})+
 n\max_{0\le j\le M}\left((M-j)\sum_{e\ni v}(h_e)_+
                       +j\sum_{e\ni v}(-h_e)_+\right)
 \le b_v nMR+O_V(L^{3/4}+\log(M+1)).
$$
Constants can depend on the fixed network and lists. Choose the common auxiliary as the superposition of the compressed labeled branches with amplitudes
$$
 a_j=\sqrt{\frac{2}{M+2}}\sin\frac{(j+1)\pi}{M+2}.
$$
Each site shifts its label cyclically and uses the described branch unitary, taking any permutation on the final wrap. Orthogonality of labels and positivity of entries give overlap at least
$$
 (1-O(n^2/L^3))\sum_{j=0}^{M-1}a_j a_{j+1}
  =(1-O(n^2/L^3))\cos\frac{\pi}{M+2}.
$$
The equality follows from the sine recurrence with zero boundary values.

For (1) with $R>0$ take $M=\lfloor (L-L^{7/8})/(nR)\rfloor$. The dimension bounds hold for large $L$, and $M\sim L/(nR)\to\infty$. Taylor expansion proves the upper bound on loss. When $R=0$, use just the balanced edge comparisons, which give $o(n^2/L^2)$ loss. For (2) with $m\ge1$ take $M=m$. The strict slack in $b>mR$ absorbs the compression and smoothing costs. The case $m=0$ already follows from the cut bound. This completes both proofs.

## A comparison with independent auxiliaries

Consider a star with $s$ edges, $b_v=1$, every entropy change equal to $h>0$, and $n=1$. The unrestricted optimum has leading loss $\pi^2 s^2 h^2/(2L^2)$. If the catalyst factors edge by edge, even allowing arbitrary local unitaries, the auxiliary log Schmidt ranks $L_i$ at the center must sum to at most $L$. Any strategy with loss tending to zero needs each $L_i\to\infty$ by the moment law and impossibility of exact matching. For a fixed product catalyst the optimal overlap is exactly the product of the individual edge optima with their fixed auxiliaries. To see this, flatten both states as matrices with the center as row index and all leaves as column index. The two matrices are tensor products of edge matrices, up to the natural identification of the supported center subspaces. Once the leaf unitaries are fixed, maximizing the absolute overlap over a center unitary gives the trace norm of the product of the first matrix (with leaf operations applied) and the adjoint of the second, by singular value decomposition. Isometric padding on the center leaves the trace norm unchanged. This norm factors because singular values of a tensor product multiply. Each leaf optimizes its own factor independently. Thus the product loss is asymptotic to the sum of edge losses for optimal operations. Convexity of $u^{-2}$ gives $\sum_i L_i^{-2}\ge s^3/L^2$, attained asymptotically with equal log dimensions. Thus the restricted optimal leading constant is **$s$ times larger**. The improvement requires correlations beyond a product of pure edge auxiliaries, even if the center is allowed to mix all registers.

## Higher orders on ordinary graphs

For a simple graph, let $d_*$ be the smallest first unequal information moment among edges with unequal probability multisets. If there is no such edge the conversion is exact. Otherwise for a single copy,
$$
                    1-B(1,L)=\Theta(L^{-2d_*}).                   \tag{3}
$$
Indeed for each edge write $D_e(s)=\log\sum_i p_{e,i}^{1-s}-\log\sum_i q_{e,i}^{1-s}$ on positive supports. Its first nonzero derivative at zero is the first unequal moment difference, by the power series for the logarithm. Across a cut these functions sum over crossing edges. Calling the sum $D_S$ and using zero for the empty and full cuts,
$$
             2D_{ij}=D_{\{i\}}+D_{\{j\}}-D_{\{i,j\}}
$$
for every edge $ij$. A singleton or pair cut therefore detects a nonzero derivative at order $d_*$, giving the lower bound by the moment law. The upper bound uses separate edge catalysts of log dimension $\gamma L$ rounded down in dimension, with $\gamma>0$ sufficiently small for every vertex. Losses add to leading order. The same proof gives (3) on any hypergraph when a cut detects the first edge discrepancy at its original order. The cut identity itself is specific to pair edges.

Consequently for $d_*\ge2$ on simple graphs one also has $1-B(n,L)=\Theta(n^2/L^{2d_*})$ for $n=o(L^2)$ by applying the power theorem to the same cut and the separate edge constructions. These exponent statements leave the general sharp higher-order network constants undetermined.
