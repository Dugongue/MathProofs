# When high girth determines the analytic rank after double subdivision

Let $G$ be a simple $\Delta$-regular graph on $n$ vertices, $\Delta\ge3$. Replace every edge by a path of three edges to obtain $H$. Color its vertices properly with three colors, for example by giving all original vertices the first color and the two interior vertices of each path the remaining colors. In the graph tensor $T_H$ a vertex has a variable in its color's mode, and each edge has a private variable in the remaining mode. Sum the trilinear monomials consisting of each edge's variable and its two endpoint variables. This is the graph tensor of *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank*, Hexagon 2612.04195.

**Theorem.** Fix the prime power $q$ and $\Delta\ge3$. Put $\lambda=q-1$, $\gamma=2q-1$, and let $r$ be the unique positive fixed point of

$$
f(x)=\lambda\left(\frac{q+x}{\gamma+qx}\right)^{\Delta-1}.
$$

Then $\operatorname{AR}_{\mathbb F_q}(T_H)/n$ converges to the same limit along every sequence of such graphs $G$ with girth tending to infinity if and only if

$$
|f'(r)|=\frac{(\Delta-1)(q^2-\gamma)r}{(q+r)(\gamma+qr)}\le1 .
$$

If the inequality fails there are two sequences with distinct limits. In particular universality fails for every fixed $\Delta\ge3$ and all sufficiently large fixed $q$.

The proof uses the standard tree recursion, interpolation and first-moment methods for spin systems. Related general work includes A. Dembo, A. Montanari and N. Sun, *Factor models on locally tree-like graphs*, arXiv 1110.4821, and A. Galanis, D. Štefankovič and E. Vigoda, *Inapproximability for Antiferromagnetic Spin Systems in the Tree Non-Uniqueness Region*, arXiv 1305.2902. For bipartite locally tree-like graphs see also A. Sly and N. Sun, *The computational hardness of counting in two-spin models on d-regular graphs*, arXiv 1203.2602. We give the calculations and the large-girth construction directly.

## Reduction to two spins

The bias is the average of a nontrivial additive character evaluated on the trilinear form, and the analytic rank is minus its base-$q$ logarithm. Averaging all private edge variables first imposes that the nonzero vertex variables form an independent set. Consequently the bias is the independence polynomial of $H$ evaluated at $\lambda$, divided by $q^{|V(H)|}$. Sum over the two internal vertices of each path. With spins zero and one meaning unoccupied and occupied on the original vertices, the path weights are

$$
M=\begin{pmatrix}1+2\lambda&1+\lambda\\1+\lambda&1\end{pmatrix}
=\begin{pmatrix}\gamma&q\\q&1\end{pmatrix}.
$$

For activity $t\ge0$ define

$$
Z_G(t)=\sum_{\sigma\in\{0,1\}^{V(G)}} t^{\sum_v\sigma_v}
 \prod_{uv\in E(G)} M_{\sigma_u,\sigma_v}.
$$

Thus $\operatorname{AR}(T_H)/n=1+\Delta-(\log Z_G(\lambda))/(n\log q)$, using natural logarithms from now on. This reduces the problem to the normalized logarithm of $Z_G$.

## The regime of a common limit

For $0<t\le\lambda$ replace $\lambda$ by $t$ in $f$ and call the resulting map $f_t$. It is strictly decreasing, positive and bounded, with one positive fixed point $r_t$. The fixed point increases with $t$. Also $r_t<\sqrt\gamma$, since $f_t(\sqrt\gamma)=t/\gamma^{(\Delta-1)/2}<1$. The expression for the absolute derivative at the fixed point follows by differentiation. As a function of $r_t$ it increases up to $\sqrt\gamma$, by differentiating the rational expression. Therefore if $|f'(r)|\le1$ the same inequality holds for each $f_t$ at its fixed point.

We verify that under this condition $f_t$ has no two-cycle, including at equality. For a smooth map $h$ with nonzero derivative write

$$
Sh=h'''/h'-\tfrac32(h''/h')^2.
$$

Differentiation gives $S(h\circ g)=(Sh\circ g)(g')^2+Sg$. Fractional linear maps have zero Schwarzian, and the power $x^b$ has Schwarzian $(1-b^2)/(2x^2)$. Hence $F=f_t\circ f_t$ has strictly negative Schwarzian on the positive axis because $\Delta-1\ge2$. As $F'>0$, the function $u=(F')^{-1/2}$ satisfies $u''=-u\,SF/2>0$. A two-cycle would give fixed points of $F$ on both sides of $r_t$. The mean value theorem between consecutive ones of these three points gives $F'=1$ somewhere on each side of $r_t$. Strict convexity gives $u(r_t)<1$, contradicting $F'(r_t)=|f_t'(r_t)|^2\le1$.

On a rooted tree, a subtree's ratio of weights for spin one versus zero at its top, omitting the parent edge, is $t\prod_i(q+x_i)/(\gamma+qx_i)$ for child ratios $x_i$. A prescribed spin has ratio zero or infinity. The ratios after successive levels with $\Delta-1$ children lie in the intervals obtained by iterating $f_t$ on $[0,\infty]$, by coordinatewise monotonicity. These intervals are nested and their limiting endpoints are exchanged by $f_t$, so they shrink to $r_t$. For every fixed radius and all sufficiently large girths the ball at every vertex is a tree. Condition on its boundary spins. The root has $\Delta$ children, so its ratio converges uniformly over vertices and boundary conditions to

$$
R_t=t\left(\frac{q+r_t}{\gamma+q r_t}\right)^\Delta .
$$

Here first choose a large radius for the ratio estimate, then take girth larger than twice that radius plus one. Thus the mean occupation fraction tends to $R_t/(1+R_t)$. It equals $t\,\partial_t(\log Z_G(t))/n$. Dividing by $t$ gives an integrand bounded by one, since conditioning on all neighbors makes the odds at most $t$ by the entries of $M$. Dominated convergence, starting at $Z_G(0)=\gamma^{n\Delta/2}$, proves the common limit.

## Two first moments

Write $\mathcal H$ for entropy in nats, including $\mathcal H(u)$ for the binary entropy of $u$. For a probability matrix $P$ on $\{0,1\}^2$, with row and column probabilities of one denoted by $u,v$, put

$$
\Phi(P)=\frac{1-\Delta}2(\mathcal H(u)+\mathcal H(v))
+\frac{u+v}2\log\lambda
+\frac{\Delta}2\left(\mathcal H(P)+\sum_{ij}P_{ij}\log M_{ij}\right).
$$

We prove two bounds. Write $B$ for the maximum of $\Phi$ on symmetric probability matrices.

* For each fixed integer $g\ge3$ there are arbitrarily large simple regular graphs of girth above $g$ with normalized log partition function at most $B+o(1)$.
* For each strictly positive rational $P$ and fixed $g$ there are arbitrarily large simple bipartite regular graphs of girth above $g$ with normalized log partition function at least $\Phi(P)-o(1)$.

In these claims $o(1)$ is as the size grows with the other parameters fixed. For the first bound give each vertex $\Delta$ distinguishable half-edges and pair all $N=n\Delta$ half-edges uniformly at random, taking $N$ even. Temporarily allow loops and parallel edges. For fixed spins of proportions $p=(1-u,u)$ let $P$ record the spin frequencies on oriented edges, counting both orientations. For feasible counts the number of pairings is

$$
\frac{\prod_i (Np_i)!}
{(NP_{01})!\prod_i 2^{NP_{ii}/2}(NP_{ii}/2)!}.
$$

Indeed first select the cross-spin half-edges, match them, then pair the others within each spin. Divide by $N!/(2^{N/2}(N/2)!)$ for the probability. Using $\log l!=l\log l-l+O(\log(l+2))$, the log probability is $N(\mathcal H(P)/2-\mathcal H(u))+O(\log n)$. There are $\binom n{nu}$ spin assignments. Including their weights gives total expected contribution $\exp(n\Phi(P)+O(\log n))$ per type. There are only polynomially many types, so the expectation is at most $\exp(nB+O(\log n))$.

For the bipartite case take $n/2$ vertices on each side and a uniform bijection between the two sets of $L=n\Delta/2$ half-edges. Use a subsequence with all indicated sizes integral. Let $P$ count types from left to right and $p,p'$ be its marginals. For fixed spins of these proportions the probability of the prescribed type is

$$
\frac{\prod_i(Lp_i)!\prod_j(Lp'_j)!}
{L!\prod_{ij}(LP_{ij})!}.
$$

This follows by splitting the two sets of half-edges by partner spin and matching each block. The two binomial counts for spin assignments and the weights now give expected contribution $\exp(n\Phi(P)+O(\log n))$ from this single type.

## Ensuring large girth

For either random model the expected number of cycles of length at most $g$ is bounded for fixed $g$, including loops and pairs of parallel edges as cycles of length one and two. The same holds in the bipartite model conditional on a prescribed spin assignment and its fixed positive type $P$. Indeed there are $O(n^j)$ specifications of a length-$j$ cycle using particular half-edges and the probability of each is $O(n^{-j})$. For ordinary pairing this follows by successive exposure. In the conditional bipartite model choose the splits of the half-edges first, then use the independent random bijections within the blocks, each of size proportional to $n$.

For the upper bound, Markov's inequality gives a graph with boundedly many short cycles and partition function at most four times its expectation, by bounding both quantities simultaneously. For the lower bound discard graphs with more than a sufficiently large constant number of short cycles. By the conditional estimate at least half the expected contribution of each prescribed spin assignment and type remains. Thus some remaining graph has partition function at least half the expected contribution of the whole type.

In each selected graph remove short cycles by switches. Choose an edge $ab$ of a short cycle and an edge $cd$ on no short cycle with both endpoints at distance greater than $g$ from $a,b$. Such an edge exists for large $n$ by bounded degree and the bounded number of short cycles. Replace these edges by $ad,cb$, orienting both old edges from left to right in the bipartite case. This works also when $a=b$. A new short cycle using just one new edge contradicts the distance condition. One using both would either require an old short path between the two distant endpoint sets or a path from $c$ to $d$ of length at most $g-2$ after deleting $cd$, also impossible. Thus boundedly many switches suffice. Each changes the log partition function by at most $2\log\gamma$ since every term's two affected edge weights lie in $[1,\gamma]$. This proves the bounds.

## Strict separation

Choose a symmetric maximizer $P$. It has all entries positive. For $0<u<1$ this follows by mixing with the independent coupling of the same marginals, which gains entropy of order $\epsilon\log(1/\epsilon)$ at a zero entry while the interaction term changes by $O(\epsilon)$. At $u=0,1$ take instead independent spins with marginal moved inward by $\epsilon$. The combined entropy term then equals $\mathcal H(\epsilon)$ and dominates the linear change in weights.

Write $b=P_{01}=P_{10}$, $P_{11}=u-b$, $P_{00}=1-u-b$. Stationarity in $b$ gives $b^2/(P_{00}P_{11})=q^2/\gamma$ by differentiating $\Phi$. Thus for some $x>0$,

$$
P=\frac{1}{\gamma+2qx+x^2}
\begin{pmatrix}\gamma&q x\\q x&x^2\end{pmatrix}.
$$

Stationarity in $u$ holding $b$ fixed gives
$(\Delta-1)\log(u/(1-u))+\log\lambda-\Delta\log x=0$.
Since $u/(1-u)=x(q+x)/(\gamma+qx)$, this is $x=f(x)$, hence $x=r$.

Change $P_{10},P_{01}$ to $b+\epsilon,b-\epsilon$ respectively, keeping the diagonal fixed. The first derivative of $\Phi$ at zero is zero by symmetry. Its second derivative is

$$
\frac{\Delta-1}{u(1-u)}-\frac{\Delta}{b}.
$$

It is positive exactly when $(\Delta-1)(b/(u(1-u))-1)>1$. Substitution of the displayed matrix makes the left side $|f'(r)|$. Thus whenever $|f'(r)|>1$ there is a positive matrix with value strictly larger than $B$. By continuity a rational one works too. Apply the two bounds with increasing $g$, choosing sizes large enough to retain the strict gap. The normalized logarithms are bounded by the fixed edge and vertex weights, so taking subsequences gives two different limits, as required.

Finally, as $q$ tends to infinity with $\Delta$ fixed, $r\to\infty$ because $f(x)$ tends to infinity for each fixed $x$. We already have $r<\sqrt{\gamma}$, so $r/q\to0$. The derivative magnitude therefore tends to $\Delta-1>1$. This gives counterexamples at fixed sufficiently large field size for every degree considered.
