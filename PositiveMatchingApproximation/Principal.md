# A single extra input on a rank-two positive semidefinite family

Let $J$ denote the $N$ by $N$ all-ones matrix. For $0<h\le1$ put $a=e^{-h}$, $b=e^h$ and
$$
X_S=aJ+(b-a)\mathbf1_S\mathbf1_S^\top,\qquad S\subseteq[N].
$$
Each matrix is positive semidefinite with nonnegative rank at most two. Every positive entrywise power has the same properties. Each matrix has only two possible entry values, and its larger entries form a principal block.

For the permanent, the following statements hold in the binary arithmetic circuit model with real constants. The inputs are matrix entries.

* On the $X_S$ alone, monotone circuits of size $O(N^2)$ achieve factor two.
* On the same family **plus the single input $J$**, the minimum monotone size for factor two is $\exp(\Theta(Nh))$ when $A/\sqrt N\le h\le1$, for a sufficiently large constant $A$.
* On the enlarged family, signed circuits of size $O(N)$ compute the permanent exactly.

The lower bound allows arbitrary degrees. It only needs a lower estimate at $J$ and upper estimates on the $X_S$.

## The two easy computations

Write $e_k$ for the elementary symmetric polynomial. Expanding by the positions using the second summand gives
$$
\operatorname{per}(X_S)=\sum_{k=0}^N (N-k)!k!a^{N-k}(b-a)^k e_k(\mathbf1_S)^2.
$$
Indeed choose $k$ rows and $k$ columns in $S$, match them, then complete the permutation. Replace each indicator by $(X_{ii}/b)^D$ with $D=2N$. These new coordinates agree on $S$ and equal $z=e^{-4hN}$ elsewhere. The displayed expression with the new vector $v$ computes $\operatorname{per}(aJ+(b-a)vv^\top)$ by the same expansion. Each entry increases by a factor at most $1+(e^{2h}-1)z$, so the permanent increases by a factor at most
$$
\exp(N(e^{2h}-1)e^{-4hN})\le \exp(2hN e^{-2hN})\le \exp(1/e)<2.
$$
Repeated squaring and the recurrence adjoining one variable at a time for all elementary symmetric polynomials cost $O(N^2)$ gates.

For a signed circuit, interpolate a polynomial $f$ of degree at most $N$ in the trace at the $N+1$ distinct traces of the $X_S$ indexed by $|S|$. Their permanent depends only on this cardinality. Use
$$
f(\operatorname{tr}X)+(N!-f(N))
\frac{\sum_i (X_{ii}-a)(X_{ii}-b)}{N(1-a)(1-b)}.
$$
The correction vanishes at every $X_S$ and gives the required adjustment even when the trace of $J$ coincides with a corner trace. Horner evaluation uses linear size.

## The hard computation and a generalization

We also allow $P$ to be the edge polynomial of an arbitrary permutation-invariant distribution of loopless $D$-regular multigraphs on $N$ vertices for fixed positive $D$. Each graph contributes its probability times its edge monomial, with multiplicity. Examples include the normalized hafnian, undirected Hamilton tours, and uniform relabelings of any regular template. Put $n=DN/2$. For the normalized permanent take $D=2$, $n=N$, and use the undirected multigraph of a uniform permutation, keeping loops and counting a loop twice toward degree. On symmetric matrices this gives precisely $\operatorname{per}(X)/N!$.

For either choice assume $F$ monotone of size $s$ with $F(J)\ge1/K$ and $F(X_S)\le K P(X_S)$ for all $S$, where $K\ge1$. We prove
$$
\log K+1\ge cnh^2\qquad\text{or}\qquad \log(s+n)\ge cnh
$$
with $c>0$ depending only on $D$. The upper bound by sampling follows as in [Dense](Dense.md) using a union bound over the $2^N+1$ inputs. This finite union works also with repeated variables.

Suppose both left sides are little-oh of their respective scales along a sequence. This contradiction formulation suffices, since a failure of uniform constants would give such a sequence. Normalize circuit coefficients at $J$ to obtain a probability law $Q$ on monomials. Identify opposite orientations. Write $d$ for degree, $u_i$ for incidence counts and $\Delta=\sum_i|u_i-D|$. With $L=2\log K$ the comparison becomes
$$
\mathbb E_Q X_S^m\le e^L P(X_S)
$$
for exponent vector $m$. The empty and full blocks give by Jensen $h|\mathbb E_Q d-n|\le L$.

### Detecting incidence errors with principal blocks

Fix $p=1-q$ with $0<q<1/2$ and take independent Bernoulli variables $B_i$ of mean $p$ indicating membership in $S$. Write $\xi_i=B_i-p$. Divide both sides of the comparison by
$$
\exp\big(h(2p^2-1)n+2hpD\sum_i\xi_i\big)
$$
and average over $S$. For a monomial the log of the divided value is
$$
H=h(2p^2-1)(d-n)+2hp\sum_i(u_i-D)\xi_i+2h\sum_{ij\in m}\xi_i\xi_j.
$$
Edges occur with multiplicity.

On a target graph only the last term remains. Its nonloop edges can be greedily colored with $R=2D-1$ colors into matchings. On a matching the summands $\xi_i\xi_j$ are independent, centered, bounded in magnitude by one and have second moment $p^2q^2$. The inequality $e^t\le1+t+t^2e^{|t|}/2$ at $t=2Rh\xi_i\xi_j$, followed by Hölder across colors, bounds the exponential moment for nonloops by $\exp(C_Dnh^2 q^2)$. Each loop costs at most $e^2$. In the permutation case the number $Z$ of fixed points satisfies $\mathbb E\binom Zk=1/k!$ by counting fixed subsets, so $\mathbb E e^{2Z}\le\exp(e^2-1)$. Consequently
$$
\log\mathbb E_{m\sim Q,S} e^H\le L+C_Dnh^2q^2+e^2-1.
$$

For each circuit monomial change the independent Bernoulli means to
$$
p_i=p+\kappa hpq\,\operatorname{sgn}(u_i-D),\qquad 0<\kappa<1.
$$
Jensen applied after multiplying by the likelihood ratio of the original law to the changed law gives a lower bound on $\log\mathbb E_S e^H$ equal to the changed expectation of $H$ minus the relative entropy. The latter is at most $\sum_i(p_i-p)^2/(pq)\le N\kappa^2 h^2pq$ by $\log x\le x-1$. Nonloop quadratic terms have changed expectations at least $-\kappa^2h^2p^2q^2$ per pair, and loops contribute nonnegatively. Jensen over $Q$ now yields
$$
-L+2\kappa h^2p^2q\,\mathbb E_Q\Delta
-2\kappa^2h^3p^2q^2\mathbb E_Qd-N\kappa^2h^2pq
\le L+C_Dnh^2q^2+e^2-1.
$$
Since $\mathbb E_Qd/n\to1$, the limit superior of $\mathbb E_Q\Delta/n$ is $O_D(\kappa+q/\kappa)$. Taking $q=\kappa^2$ and then letting $\kappa$ decrease to zero proves $\mathbb E_Q\Delta=o(n)$.

### Finding a principal block

Fix small $\beta>0$. Apply the homogeneous decomposition in Section 2 of the [partition principle](Principle.md) to degrees in $[n/2,2n]$. These have mass $1-o(1)$ since $2|d-n|\le\Delta$. There are at most $(s+n)^{O_\beta(1)}$ products. In each the first factor has degree in $(\beta n/2,\beta n]$ by the stopping rule. Products with conditional mean defect $o(n)$ carry mass $1-o(1)$ by Markov, for example using threshold $n\sqrt{\mathbb E_Q\Delta/n+1/n}$.

Fix one such product. Independently sample its first factor twice, keeping a common independent sample of the remaining factors. The expected distance in $\ell^1$ between the two first incidence vectors is $o(n)$ by the triangle inequality through the full demand vector. Thus some fixed first draw has expected distance $o(n)$ from a fresh draw. Let $S$ be its support on vertices. Then $|S|\le2\beta n$ and a fresh first draw has in expectation at least $\beta n/2-o(n)$ edges wholly inside $S$. The full product degree is $n+o(n)$. By Jensen the normalized product at $X_S$ is at least $\exp(-hn+\beta hn-o(hn))$.

For the target let $I$ count edges inside this $S$. In the loopless case uniformly relabel the graph, preserving its law. In any matching color the probability that $k$ specified edges all land inside is at most $(|S|/N)^{2k}$ by sampling without replacement. Expanding the exponential moment in indicators and using Hölder across colors gives
$$
\log\mathbb E e^{2hI}\le (n/R)(e^{2Rh}-1)(|S|/N)^2.
$$
For permutations, expand over subsets of rows of $S$. The probability that $k$ specified rows land in $S$ is at most $(|S|/N)^k$, giving the bound $|S|(e^{2h}-1)|S|/N$. Both bounds are $O_D(\beta^2 hn)$. Choose $\beta$ small enough to make this at most $\beta hn/4$. The target value is $e^{-hn}\mathbb E e^{2hI}$. Comparison therefore bounds each retained product mass by $e^{-\beta hn/2}$ for large $n$. Their number is $\exp(o(hn))$, contradicting their total mass. This proves the result.
