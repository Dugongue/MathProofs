# Twisted multistate broadcasts from critical Ising factors

Let $d\ge3$ and $c=(d-1)^{-1/2}$. A tree broadcast is specified by a stationary law at a chosen root and independent child transitions given the parent. Each oriented edge carries a kernel, and its reverse carries the time-reversed kernel for the common stationary law. Thus the choice of root does not change the law.

## Finite-state symmetry transfer

Let $P$ be a reversible kernel on a finite state space $\Omega$ with stationary law $\pi$. Let a finite group $G$ act by permutations preserving both $\pi$ and $P$. Write $P_g(s,t)=P(s,g^{-1}t)$. Suppose the reference $P$-broadcast on the $d$-regular tree has a factor $F$ from IID vertex labels whose label space carries a measure-preserving $G$-action. Assume $F$ commutes almost surely with each fixed tree automorphism and each global $G$-action. Then every assignment of oriented kernels in $\operatorname{conv}\{P_g:g\in G\}$, with reverse kernels given by time reversal, admits a sampler from fresh IID vertex labels relative to the kernels. A single Borel rule works for every assignment and commutes with all tree automorphisms on every input.

First take Borel versions of the conditional distribution of $F(W)_v$ given the labels in radius-$R$ balls. Make the conditional probability vector invariant under the rooted ball automorphism group by averaging over that group. Every rooted ball automorphism extends to the whole tree, so the average is still a version. Make the rule pointwise $G$-covariant by replacing an averaged rule $A$ by
$$
w\longmapsto |G|^{-1}\sum_{g\in G}g^{-1}A(gw).
$$
The summands are versions of the same conditional law and the two averaging operations commute. Transport the resulting rule from a model rooted ball to all rooted balls. Invariance makes the transport independent of the identification. Write the local rules as $A_{R,v}$. For IID labels $W$, martingale convergence gives $A_{R,v}(W)\to\delta_{F(W)_v}$ simultaneously at all vertices almost surely.

For an oriented edge $uv$, choose an independent twist $a_{uv}\in G$ according to weights representing its kernel and set $a_{vu}=a_{uv}^{-1}$. The reverse of $P_g$ is $P_{g^{-1}}$ since $\pi(s)P(s,g^{-1}t)=\pi(t)P(t,gs)$. Choose weights as Borel functions of the kernel using barycentric coordinates in the first affinely independent subcollection in a fixed list whose convex hull contains the kernel. Such a subcollection exists by Carathéodory's theorem. Generate the edge randomness using independent continuous vertex priorities. The lower-priority vertex supplies the uniform channel whose index is the priority rank of the other endpoint among its neighbors. Conditional on priorities, different edges use distinct independent channels. In a priority or ranking tie use the identity twist. These zero-probability cases preserve pointwise symmetry. Keep the reference labels independent of all edge variables.

Let $L_{v,u}$ be the product along the unique path from $v$ to $u$, multiplying new twists on the left. At $v$ evaluate $A_{R,v}$ on labels $(L_{v,u}^{-1}W_u)_{u\in B_R(v)}$. Output the state of the limiting point mass when the probability vectors converge to one, and choose a fixed state otherwise. This is Borel and graph-equivariant on every input.

For the law, condition on the twists and choose a root. Write $h_v$ for the path product from that root, so $h_v=a_{uv}h_u$ and $L_{v,u}=h_u h_v^{-1}$. The local rule at $v$ is $h_v A_{R,v}((h_u^{-1}W_u)_u)$. These transformed labels are IID with the reference input law, so the output is $h_v$ applied to the reference broadcast spin. Its law at the root remains $\pi$, and the edge transition from $s$ to $t$ is
$$
P(h_u^{-1}s,h_v^{-1}t)=P(s,h_u h_v^{-1}t)=P(s,a_{uv}^{-1}t).
$$
Every finite-subtree probability is a product of edge transitions times the root mass. Integrating the independent twists averages these factors separately and proves the claim.

The same conclusion holds on finite or countably infinite trees of maximum degree at most $d$. Complete to a regular tree by adding rooted $(d-1)$-ary branches at missing neighbor slots. Give their vertices fixed local slot and word addresses, split original IID labels to supply IID labels to those vertices, use $P$ on the added edges, and restrict the output. Original tree isomorphisms lift by preserving addresses, and restriction preserves the specified finite-subtree laws.

## The four-state polytope

The critical ferromagnetic Ising factor admits the required action. In the Gaussian observation construction, simultaneous sign change of spins and planted Brownian motions negates the observation and the posterior mean, by symmetry of the conditional expectation. Fubini gives negation of the time integrals of the posterior means and hence of the IID Wiener innovations. Almost-sure recovery from innovations then gives $\varphi(-W)=-\varphi(W)$ for the Brownian-input spin factor. Applying the same $\varphi$ to independent Brownian label channels gives a product factor equivariant almost surely under all signed coordinate permutations, including interchange of the channels. [OpenAI, *The sharp factor-of-IID threshold for the free Ising model on regular trees*, Propositions 4.1 and 8.6](https://github.com/openai/math/tree/main/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026)

Use spin space $\{-1,1\}^2$. On an oriented edge specify the transition from $X$ to $Y$ by
$$
\mathbb E[(Y_1,Y_2)^{\mathsf T}\mid X]
=c\begin{pmatrix}x+z&y+w\\y-w&x-z\end{pmatrix}(X_1,X_2)^{\mathsf T},
\qquad
\mathbb E[Y_1Y_2\mid X]=c^2tX_1X_2.
$$
The constant and these three conditional moments specify every row by Fourier inversion. All oriented edge parameters may vary subject to transpose reversal and
$$
|x|+|y|\le(1+t)/2,\qquad |z|+|w|\le(1-t)/2.
$$
The resulting four-state broadcast admits one relative sampler from IID vertex labels, including the faces of this polytope.

This region is exactly the hull of the eight signed permutation twists of the critical two-bit product. The twist on the two linear characters is one of $\pm I,\pm S,\pm D,\pm J$, where $S$ swaps the coordinates, $D=\operatorname{diag}(1,-1)$, and $J$ has off-diagonal entries $1,-1$. Its multiplier on the parity character is the product of its signs. The first four matrices give $t=1$ and the signed coordinate vectors of the $(x,y)$ plane. The last four give $t=-1$ and the signed coordinate vectors of the $(z,w)$ plane. In any mixture the total weight of the first set is $(1+t)/2$. The two scaled planar diamonds are exactly the displayed inequalities. The result characterizes this twist hull.

An equal mixture of the identity and swap gives linear block $c(I+S)/2$ and parity eigenvalue $c^2$. Its spectrum $\{1,c,0,c^2\}$ rules out an independent pair of binary kernels under any state relabeling. Such a product has nonconstant eigenvalues $\lambda,\mu,\lambda\mu$ and cannot have exactly one zero among them. A second allowed kernel equally mixes the identity and the flip of the second coordinate. Its linear block is $c\operatorname{diag}(1,0)$ and its parity coefficient is zero. These two symmetric kernels do not commute because their linear blocks do not commute. They may be used in any edge pattern.

For the first kernel, the maximum common state-independent mass in a transition is $\sum_t\min_s P(s,t)=1-c$. In fact, with $q=(1-c)/2$ and $p=1-q$, column minima at the two equal-bit outputs are $q^2$, and at the two differing-bit outputs they are $pq$. In any representation by independent common resets and residual parent-dependent transitions, the residual probability must therefore be at least $c>1/(d-1)$. The probability of an infinite retention cluster is then positive, so the usual independent finite-cluster construction does not apply. [Lyons, *Factors of IID on Trees*, §3](https://arxiv.org/html/1401.4197#S3)

## Exact thresholds in nonbinary families

Take two Ising-bit transitions with parameter $r\in[-1,1]$ and then swap the child coordinates with probability $\alpha\in[0,1]$. For every fixed $\alpha$, the homogeneous four-state broadcast is a factor of IID if and only if $|r|\le c$. In the allowed interval, independent random flips with sign mean $r/c$ turn the critical product into the product at $r$. Composing with the random swap stays in the eight-twist convex hull. Conversely, the normalized sum of the two bits is a mean-zero, variance-one eigenfunction with eigenvalue $r$. Its correlations at distance $n$ are $r^n$, and the regular-tree factor correlation bound forces $|r|\le c$. [Backhausz–Szegedy–Virág, *Ramanujan graphings and correlation decay in local algorithms*](https://arxiv.org/abs/1305.6784)

For every state size $k+1$, $k\ge2$, take $k$ independent Ising-bit transitions and retain the number $i$ of positive signs. The child count is the sum of independent $\operatorname{Bin}(i,(1+r)/2)$ and $\operatorname{Bin}(k-i,(1-r)/2)$ variables. This law depends only on the parent's count, so discarding the full bits preserves the broadcast law with conditionally independent child transitions. The stationary law is $\operatorname{Bin}(k,1/2)$. For $|r|\le c$, apply the one-bit sign transfer to $k$ independent label channels and count. For $|r|>c$, the centered normalized count $(2i-k)/\sqrt{k}$ has eigenvalue $r$ and the same correlation obstruction. Thus the count-chain threshold is again exactly $|r|\le c$.
