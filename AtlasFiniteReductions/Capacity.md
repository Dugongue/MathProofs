# 275 · Shannon capacity on dense Cayley graphs of simple groups

For a nonempty finite graph $G$ write $\Theta(G)=\lim_k\alpha(G^{\boxtimes k})^{1/k}$.
The limit equals the supremum by supermultiplicativity. In a strong power two distinct words are nonadjacent if some coordinate has two distinct nonadjacent letters.

**Theorem.** Fix any rational $0<\epsilon<1/4$. The following algorithmic tasks are equivalent as existence questions.

1. Compute graph Shannon capacity to any prescribed positive rational absolute error.
2. Return a rational estimate within a factor of two of capacity on the promised inputs below.
3. Return a rational estimate to absolute error $N^{1/2-\epsilon}$ on those inputs.

The inputs in 2 and 3 are adjacency matrices of Cayley graphs $X$ on
$\mathrm{SL}_d(\mathbb F_{4d})$, with $d\ge4$ a power of two. Write $N$ for the group order. Both $X$ and its complement are connected, their degrees differ from $N/2$ by at most $N^{1/2+\epsilon}$, and their adjacency operators on the orthogonal complement of the constants have norm at most $N^{1/2+\epsilon}$. We also promise $\Theta(X)\ge 2N^{1/2-\epsilon}$.

[Agentic Information Theory](https://www.gokhanmergen.com/agentic-information-theory/problems/zero-error-source-coding-side-info.html) discusses connected Cayley queries. See also the [type approach to Shannon capacity](https://arxiv.org/pdf/2611.34664). The point here is to impose the group, density and spectral restrictions simultaneously while allowing coarse error. The reduction does not decide whether any of the algorithms exists.

## Getting a symmetric graph with controlled loss

Take $G$ on $v\ge1$ vertices, $n\ge1$, and $m=n+v$. For every histogram $t$ of $m$ letters from the vertex set, let $H_t$ be the induced subgraph of $G^{\boxtimes m}$ on words with those counts. Then
$$
 \Theta(G)^n/(m+1)^v\le T:=\max_t\Theta(H_t)\le\Theta(G)^m.
$$
The upper bound follows by inclusion. For the lower bound choose a largest independent code of length $nk$ and retain a fraction at least $(nk+1)^{-v}$ of a common histogram $c$. Choose $t_i\ge\lceil c_i/k\rceil$ summing to $m$, possible by the rounding allowance $v$. Append the same suffix to every retained word to reach counts $kt$.

A common uniform permutation of the $mk$ positions puts any one padded word into $k$ successive blocks with counts $t$ in each with probability
$$
 \frac{\binom m{t_1,\ldots,t_v}^k}{\binom{mk}{kt_1,\ldots,kt_v}}\ge(m+1)^{-vk}.
$$
Indeed this ratio is also the probability of the block counts divided by the probability of the total counts under independent draws of law $t/m$. The single-block histogram $t$ is a mode. Moving one unit from a surplus coordinate to a deficit increases the multinomial probability whenever the starting probability is positive. There are at most $(m+1)^v$ histograms. Thus some permutation retains the stated fraction inside $H_t^{\boxtimes k}$. Taking $k$th roots gives the lower bound, even if $t$ varies with $k$.

The coordinate action of $K=S_m$ is transitive on each type. Pull back $H_t$ along the orbit map from $K$ of a fixed word and make each fiber a clique. This gives a Cayley graph $H$ on $K$, with adjacency determined by the difference $a^{-1}b$. Projection preserves distinct nonadjacent pairs, and a section embeds $H_t$. Consequently the two graphs have equal independence numbers in every strong power.

## Two subgroups bound the capacity

Choose a sufficiently large power of two $d>m$, set $q=4d$, and let $\Gamma=\mathrm{SL}_d(\mathbb F_q)$. Permutation matrices in the first $m$ coordinates embed $K$ since the characteristic is two. The scalar center is trivial by $\gcd(d,q-1)=1$. Thus $\Gamma$ is simple by the [simplicity theorem for projective special linear groups](https://kconrad.math.uconn.edu/blurbs/grouptheory/PSLnsimple.pdf).

Let $P$ be the block upper triangular subgroup for blocks $m,1,\ldots,1$, and $U$ the opposite block lower triangular group with identity diagonal blocks. Then $K$ normalizes $U$ and $P\cap UK=K$. With $M=[\Gamma:P]$ we have
$$
 N=q^{d^2-1}\prod_{i=2}^d(1-q^{-i}),\quad
 |U|=q^{(d(d-1)-m(m-1))/2},\quad
 1\le\frac M{|U|}=\frac{\prod_{i=m+1}^d(1-q^{-i})}{(1-q^{-1})^{d-m}}\le\frac43.
$$
Count ordered bases and divide by $q-1$ for determinant one. In $P$ there are $|U|$ choices above the diagonal, with diagonal choices numbering $|\mathrm{GL}_m(\mathbb F_q)|(q-1)^{d-m-1}$. The upper estimate follows from $(1-1/q)^d\ge1-d/q$.

Prescribe the connection set on $K$ according to $H$, excluding the identity. Include $P\setminus K$ and exclude $UK\setminus K$. For every inverse-closed completion the resulting graph satisfies
$$
 |U|\,\Theta(H)\le\Theta(X)\le M\,\Theta(H).
$$
Indeed the cosets $uK$ for $u\in U$ induce disjoint copies of $H$ with no edges between them. In a power one can use a copy of an independent code for each sequence of these cosets. Conversely partition a length-$k$ code by the sequence of left $P$-cosets, giving at most $M^k$ parts. Inside one such coset distinct left $K$-cosets are completely joined. Label the vertices of each $K$-coset by translation from $K$. Within a part, a coordinate witnessing nonadjacency must be in a common $K$-coset and remains a witness after labeling. This gives an injection into an independent code in $H^{\boxtimes k}$.

## Completing the graph

Select each free inverse orbit independently with probability $1/2$. Subtract half the all-ones matrix from the adjacency matrix. The prescribed part of this difference has norm at most $|P|+|U|m!$ by the absolute row sums. The remaining part $R$ is a sum of independent uniform signs times fixed symmetric matrices of norm at most one. Each matrix averages a translation matrix with its inverse, or is half a translation for an involution.

Fix an integer $\ell>1/\epsilon$. In the expansion of $\mathbb E\operatorname{tr}(R^{2\ell})$ only words with every sign used evenly survive. Pair equal positions in such a word. There are at most $(2\ell)^\ell$ pairings, at most $N^\ell$ labelings, and the absolute trace per word is at most $N$ by the norm bound. Therefore some completion has
$$
 \|R\|\le \sqrt{2\ell}\,N^{1/2+1/(2\ell)}
$$
since the even trace dominates the corresponding power of the norm. One can fix signs successively to minimize the conditional expected trace. Enumerating the words computes each conditional expectation exactly by parity of the unfixed signs.

Increase $d$ until
$$
 |P|+|U|m!+\sqrt{2\ell}\,N^{1/2+1/(2\ell)}+1
 < N^{1/2+\epsilon}<N/4,\qquad
 |U|\ge2N^{1/2-\epsilon}.
$$
These are effective algebraic comparisons. They hold eventually since for fixed $m$ both subgroup orders are $N^{1/2+o(1)}$. The extra one covers the diagonal adjustment for the complement. Testing the constant vector and its orthogonal complement gives the degree and spectral promises. Each graph is connected since its degree exceeds the norm on the orthogonal complement, whereas disconnection gives a second eigenvector of eigenvalue the degree. The lower capacity promise follows from the coset bound.

For fixed $\epsilon$ one can take $d=O_\epsilon(m)$ since $m!\le q^m$, $\log_q N=d^2+O(1)$ and the deviation of $\log_q |U|$ from $d^2/2$ is at most $(d+m^2)/2$. Thus $\log N=O_\epsilon(m^2\log m)$, with polynomial work in the expanded group order per query for the construction. The expansion can be very large.

## Recovering the answer

Use the same $d$ for all histograms. Task 3 implies task 2 by the lower promise. Let $Z$ be the largest factor-two answer. Then
$$
 Z/(2M)\le T\le 2Z/|U|.
$$
Their ratio is at most $4M/|U|<8$. An interval containing $\Theta(G)$ is
$$
 \left[(Z/(2M))^{1/m},\quad
 \big(2Z(m+1)^v/|U|\big)^{1/n}\right]\cap[1,v].
$$
Before intersection the upper endpoint divided by the lower is at most
$(8(m+1)^v v^v)^{1/n}$, since the lower endpoint is at most $v$ and $m-n=v$. Choose $n$ in advance so that $v$ times the excess of this factor over one is less than half the target error. Rational bisection of the roots finishes the approximation. Conversely task 1 to error $1/2$ suffices for both other tasks.
