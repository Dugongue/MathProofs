# Finite approximation and isolated points in the asymptotic spectrum distance

We consider [de Boer, Buys and Zuiddam, *The asymptotic spectrum distance, graph limits, and the Shannon capacity*, Remark 4.6 and Problems 7.3–7.4](https://arxiv.org/pdf/2404.16763). Our answers are as follows.

* **Problem 7.3.** Finite graphs are not dense. Even countable graphs can have arbitrarily large distance from every finite graph. We compute this distance exactly for a family. More generally we characterize the finite closure by uniqueness of spectral evaluations under extension.
* **Problem 7.4.** Every finite graph with two nonadjacent vertices is a limit of pairwise distinct finite classes strictly above it. The class of complete graphs is isolated. So is the empty graph if included. These are exactly the exceptions, also in the infinite space if infinite approximants are allowed.
* **Remark 4.6.** The pointwise maximum of the infinite graph spectrum is itself a spectral point. It is the finite-palette fractional clique cover number.

We use the authors' graph class of cardinality at most the continuum with finite clique cover number. We switch throughout to **complements**. Thus our graphs $X$ have finite chromatic number, the order is ordinary graph homomorphism, addition is complete join $X+Y$, and multiplication is the OR product $X\vee Y$. Two ordered pairs are adjacent in the OR product when at least one pair of corresponding entries is adjacent. Graphs are simple. Complete graphs $K_t$ in our notation represent edgeless graphs in the source. A spectral point is a real-valued monotone, additive and multiplicative function normalized at $K_1$ to one and at the empty graph to zero. Distance is the supremum of differences in absolute value over spectral points. We identify graphs at distance zero.

## 1. The two extremal extensions of every finite spectral point

For a spectral point $f$ of finite graphs define
$$
 f_-(X)=\sup_{A\subseteq V(X),\, |A|<\infty} f(X[A]),
 \qquad
 f_+(X)=\inf_{X\to H,\, H\ {\rm finite}} f(H).
$$
Both are finite since $X$ has a finite coloring. They agree with $f$ on finite graphs. Every monotone extension has values between them.

**Theorem 1.** Both functions are spectral points of the larger graph semiring.

**Proof.** Both are monotone by image restriction and composition. For $f_-$, finite subsets of joins and OR products lie in joins and OR products of finite induced subgraphs, respectively. Conversely all those finite constructions embed. Taking suprema gives the identities.

For $f_+$, composing with the join or product of two finite target maps gives the upper inequalities. If $X+Y\to H$ for finite $H$, then the two images are disjoint and completely joined. They give the reverse inequality for addition.

The critical fact for multiplication is a finite factorization. Suppose $\phi:X\vee Y\to H$ with $H$ finite, and both arguments nonempty. For each $x$ put $S_x=\phi(\{x\}\times V(Y))$. Let $K$ be the finite graph on the distinct sets $S_x$, joining two if every pair across them is an edge of $H$. Then $x\mapsto S_x$ is a homomorphism. Similarly form the finite graph $D$ on the distinct column palettes $T_y=\phi(V(X)\times\{y\})$ with the same cross-adjacency rule, receiving $Y$. Every $S\in V(K)$ intersects every $T\in V(D)$, since their row and column meet. Choosing **one color in each intersection** gives a homomorphism $K\vee D\to H$. An edge witnessed by $K$ is preserved by the row palettes, and one witnessed by $D$ by the column palettes. Thus $f(H)\ge f(K)f(D)\ge f_+(X) f_+(Y)$. The case of an empty graph is immediate. This proves the theorem.

In particular, taking $f=\chi_f$, the finite fractional chromatic number, gives the greatest spectral point of the infinite class. Indeed every point restricts to a finite point bounded by $\chi_f$, hence is bounded by $(\chi_f)_+$. Here and below we use the classical finite maximum theorem as stated in §2 of the source. Alternatively, a finite fractional coloring of total weight $a/b$ gives OR powers with colorings of size at most $(1+n\log |V|)(a/b)^n+1$ by independent random color classes and a union bound, so every spectral point is bounded by that ratio.

The value $(\chi_f)_+(X)$ is the infimum of $a/b$ over assignments to each vertex of $b$ distinct colors from a common finite palette of $a$ colors, with disjoint assignments on edges. Indeed every such coloring factors through its finite Kneser graph of color subsets, and conversely pull back finite fractional colorings, using rationality of finite linear programming optima. The two extensions of $\chi_f$ need not agree. In the terminology of Remark 4.6 this proves that the asymptotic clique covering number on the original graphs is a spectral point.

## 2. Characterization of the closure

**Theorem 2.** An infinite graph $X$ has distance zero from the set of finite graphs if and only if $f_-(X)=f_+(X)$ for every finite spectral point $f$. In that case finite induced subgraphs approximate $X$ arbitrarily well from below and finite homomorphic images approximate it arbitrarily well from above.

Indeed, for each finite $H$ we have
$$
                  2d(X,H)\ge f_+(X)-f_-(X)                         \tag{1}
$$
since both extensions take the same value at $H$. Conversely let the evaluations agree and fix $\epsilon>0$. For every finite spectral point $f$ choose a finite induced $A\subseteq X$ and a finite target $B$ of $X$ with $f(B)-f(A)<\epsilon$. Each such strict test holds in an open neighborhood of $f$ in the pointwise topology. The finite spectrum is compact by the source theorem, also directly as a closed subset of the product of intervals $[0,\chi(H)]$ over finite graphs. Take a finite subcover. Combine its finitely many induced subgraphs by taking the induced subgraph on the union of their vertices, and its targets by categorical product with adjacency in all coordinates. Call the results $A_*,B_*$. Then
$$
 A_*\to X\to B_*,\qquad 0\le f(B_*)-f(A_*)<\epsilon
$$
for all $f$, by inclusion and projection. Every infinite spectral point lies between these two evaluations at $X$. This proves both assertions, restricting $B_*$ to the image if desired.

**Countable reduction.** In fact for every finite graph $H$,
$$
 d(X,H)=\sup_f\max\{|f_-(X)-f(H)|,\ |f_+(X)-f(H)|\}.
$$
Both extremes occur as spectral evaluations, and every other extension is between them. All these distances can simultaneously be realized by a single at most countable induced subgraph of $X$. Retain a copy of every isomorphism type of finite induced subgraph occurring in $X$, taking the induced graph on the union. This preserves the lower extension. To see that it also preserves the upper one, recall that $X$ maps to a fixed nonempty finite target if and only if each finite induced subgraph does. Indeed the edge requirements on maps into that target are closed cylinder conditions in a compact product of finite discrete spaces, and the hypothesis is their finite intersection property. The empty target causes no exception since the empty graph is detected separately. Thus even an uncountable obstruction to finite approximation has a countable witness.

## 3. Countable examples with exact positive distance

Fix integers $3\le b<t$. Let $Y$ be the disjoint union in the ordinary sense, with **no** cross edges, of all Kneser graphs
$$
                   KG(2m+\lfloor\sqrt m\rfloor,m),\quad m\ge1.
$$
Each has fractional chromatic number at most three by its defining sets. Their chromatic numbers are unbounded by [Lovász's Kneser theorem](https://doi.org/10.1016/0097-3165(78)90022-5). In particular $Y$ itself is only an auxiliary graph. Write $\times$ for categorical product. Set
$$
                  X= K_b\ \sqcup\ (K_t\times Y),
$$
where $\sqcup$ again means disjoint union with no cross edges. Projection and inclusion give $K_b\to X\to K_t$, so it belongs to the allowed class.

Every finite induced subgraph has fractional chromatic number at most $b$. Indeed each piece in the product projects to one of the displayed Kneser graphs, and a finite disjoint union reuses one palette after passing to a common multiple of the denominators. Therefore $f_-(X)=b$ for **every** finite point, using the $K_b$ lower bound.

On the other hand every homomorphism $K_t\times Y\to H$ into a finite graph forces $K_t\to H$. Color each $y$ by the ordered $t$-tuple of its images. As $\chi(Y)$ is infinite, two adjacent vertices get the same tuple. Between any two different indices of that tuple the image vertices must be adjacent, proving the assertion. Thus $f_+(X)=t$ for every finite point.

Consequently the distance from $X$ to any finite graph is at least $(t-b)/2$. If $t-b$ is even this bound is attained at $K_{(t+b)/2}$, since **every** infinite spectral point takes a value in $[b,t]$. These graphs also have Shannon OR-capacity exactly $b$, by the lower extension and the clique lower bound. This shows that even fixing the zero-error capacity at three permits arbitrarily large distances from all finite graphs.

## 4. Converging strictly from above

Suppose $X$ has an edge. For $r\ge3$ use the generalized Mycielski graph $M_r(X)$ with copies of $V(X)$ on layers $0,\ldots,r-1$ and one apex. Put the original edges in layer zero. Across each consecutive pair of layers put all edges projecting to edges in $X$. Join the apex to all vertices of the final layer. These are all the edges. The construction stays in the allowed class, by mapping it to the corresponding construction on a finite complete graph.

**Theorem 3.** For every spectral point on the allowed class,
$$
          f(X)\le f(M_r(X))\le\frac{r-1}{r-2} f(X).                 \tag{2}
$$
Moreover these graphs converge through pairwise distinct spectral classes, strictly above $X$.

**Proof.** The base copy gives the lower bound. Delete any one of the $r-1$ layers above zero, leaving the apex. Below the deletion the graph maps to $X$ by projection. Above it the graph including the apex is bipartite and maps to an edge in $X$. These parts have no cross edges.

In the $n$th OR power choose an independent random deletion index in each coordinate. Every vertex survives with probability at least $((r-2)/(r-1))^n$. There are at most $(r+1)^n$ layer patterns including the apex, even for infinite $X$. Thus
$$
        L_n=\left\lceil(1+n\log(r+1))
                    \left(\frac{r-1}{r-2}\right)^n\right\rceil
$$
independent choices suffice to cover the power with positive probability, by a union bound over the patterns. Each resulting box maps to the $n$th OR power of $X$. Map each vertex using the first box covering it, into the corresponding summand of a complete join of $L_n$ copies of that power. Applying $f$, taking $n$th roots and passing to the limit proves (2). In particular distance is bounded by $\chi(X)/(r-2)$. This uses the actual chromatic number, always finite in our convention.

To see strictness let $u=(\chi_f)_-(X)\ge2$. For finite graphs $A$ with an edge use the cone formula of [Tardif](https://doi.org/10.1002/jgt.1025), also recalled by [the fractional Haemers construction paper](https://arxiv.org/pdf/2507.09811#page=3),
$$
 \chi_f(M_r(A))=g_r(\chi_f(A)),\qquad
 g_r(x)=x+\left(\sum_{j=0}^{r-1}(x-1)^j\right)^{-1}.
$$
Every finite piece of $M_r(X)$ embeds in $M_r(A)$ for a finite induced piece $A$ of $X$ with an edge, and conversely each $M_r(A)$ embeds. Take a directed limit over finite pieces ordered by inclusion. By continuity,
$$
               (\chi_f)_-(M_r(X))=g_r(u).
$$
This is strictly greater than $u$ and strictly decreases with $r$. This proves the assertion. In fact $M_{r+1}(X)\to M_r(X)$ by merging the first two layers into the base.

For clarity, strict increase for finite graphs also follows without the numerical cone formula. Take an optimal dual fractional clique $w$, with nonnegative vertex weights summing to $\chi_f(A)$ and every independent set of weight at most one. If the cone had a fractional coloring of this same total mass, take the color interval of that length and assign a measurable set of length one to each vertex, disjoint on edges, by realizing the finite coloring with intervals. Almost every color sees an independent set of weight one at the base, since its mean weight is one. For a positive-weight vertex $v$ a color outside its assigned set must therefore occur on a positive-weight neighbor almost everywhere on that complement. Thus the copy of $v$ at the next layer cannot acquire new colors of positive measure, and its color set stays the same up to null sets. Induct over the layers. The last layer then leaves no colors of positive measure for the apex, a contradiction.

Finally a nonempty edgeless $X$ represents $K_1$ up to homomorphic equivalence. All graphs with an edge have every spectral value at least two. This isolates $K_1$ and also the empty graph at zero. These exceptions are relevant to the literal universal quantifier in Problem 7.4. In the original conventions our approximants for a graph $G$ are $\overline{M_r(\overline G)}$.

As a topological consequence the countable space of nontrivial finite classes is homeomorphic to the rationals by the classical characterization of countable metrizable spaces without isolated points.

## Scope

The extension arguments do not settle completeness of the entire infinite space (Problem 7.2), nor left continuity on rational fraction graphs (Problem 7.1). In Section 3 the obstruction is uniformity of a finite target over infinitely many pieces. Section 4 gets uniform control in the reverse direction using only the finitely many layer patterns. [Check.py](Check.py) tests finite instances of those maps and the palette factorization. The limit conclusions use the arguments above.
