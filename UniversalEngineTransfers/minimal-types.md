# A proof of minimal profile representation by type classes

This supplies an independent proof of the minimal-point assertion in *Recovering spectral evaluations from sparse channel experiments*. It uses no formula for complete joins or lexicographic products of arbitrary spectral points.

Recall that $\mathcal B$ consists of graph spectral points multiplying by $n$ on independent blow-ups $G[E_n]$. We use only the equality
$\min_{\phi\in\mathcal B}\phi(G)=\Theta(G)$ proved there by Strassen duality, and compactness of $\mathcal B$.

**Lemma.** For $\phi_i\in\mathcal B$ and positive weights $w_i$ summing to one there is $\tau\in\mathcal B$ with
$\tau(G)\le\prod_i\phi_i(G)^{w_i}$ simultaneously on all graphs.

**Proof.** A type class consists of words with the same letter counts. For a graph $G$ write $G^n[T]$ for the induced subgraph of its strong power on type class $T$, and put

$$
a_n(G)=\max_T\prod_i\phi_i(G^n[T])^{w_i}.
$$

Set $a_0=1$ for nonempty graphs. Concatenating two type classes gives a subset of a type class and shows supermultiplicativity in $n$. Thus $\tau(G)=\lim_n a_n(G)^{1/n}=\sup_n a_n(G)^{1/n}$ exists and has the claimed upper bound. It is normalized at the singleton and monotone under distinction-preserving maps, because coordinatewise maps take each type class into a type class. Put $\tau(\varnothing)=0$.

For a disjoint sum $G+H$, words with precisely $k$ positions in $G$ in a given type class induce a disjoint union over the $\binom nk$ placements, each copy a product of the corresponding two type classes. Thus
$$
a_n(G+H)=\max_k\binom nk a_k(G)a_{n-k}(H).
$$
Its root limit is $\tau(G)+\tau(H)$ by the binomial theorem. Explicitly the upper bound uses $a_k(G)\le\tau(G)^k$, and for the lower bound restrict to the binomial mode for the weights $\tau(G),\tau(H)$, where both indices tend to infinity and the largest term is at least the sum divided by $n+1$.

For a strong product, projecting a joint type to both marginal types gives $a_n(GH)\le a_n(G)a_n(H)$. Conversely take maximizing marginal types and their Cartesian product of words. It splits into at most $(n+1)^{|G||H|}$ joint types, where $|G|$ denotes graph order. A largest joint type occupies at least the reciprocal of this polynomial fraction. Independent permutations of the coordinates in the two marginal words act transitively by automorphisms of the product of the marginal type graphs. Polynomially many translates of that largest joint type cover the whole product. Indeed a random translate covers any given vertex with at least the stated reciprocal probability, and the logarithm of the number of vertices is $O(n)$, so the union bound suffices. Assigning each vertex to one covering translate and dropping edges between classes bounds every $\phi_i$ of the product by the same polynomial times its value on the chosen joint type. Take weighted products and root limits to obtain multiplicativity.

Finally lift a maximizing type of $G^n$ to all $b^n$ choices of twins in $G[E_b]^n$. This lifted subgraph has exactly $b^n$ times the original value under every $\phi_i$. For the lower bound, the independent blow-up of the original type graph by $b^n$ maps distinction-preservingly to the lift by putting the full index word on each base word. For the upper bound tag the entire index word as a disjoint-copy index. The lift splits into polynomially many refined types. Independent permutations of the twin labels at each coordinate, together with coordinate permutations, act transitively. The same covering argument shows that one refined type retains the value up to a common polynomial loss. Hence $\tau(G[E_b])\ge b\tau(G)$, with the reverse inequality by disjoint-copy tagging. This proves the lemma.

**Application.** Let $\psi$ be any pointwise minimal ordinary spectral point. On any finite list of graphs, some convex combination of the evaluation vectors from $\mathcal B$ lies coordinatewise below the evaluation vector at $\psi$. Otherwise strict separation from the downward orthant based at that vector gives nonnegative coefficients whose weighted sum is strictly larger on every point of $\mathcal B$. By compactness approximate the coefficients by nonnegative rationals and clear denominators. The corresponding disjoint sum $G$ would have $\min_{\phi\in\mathcal B}\phi(G)>\psi(G)$, contradicting the capacity formula. The lemma and the arithmetic-geometric mean inequality now produce a single point of $\mathcal B$ below $\psi$ on that list. Compactness gives such a point on all graphs simultaneously. Minimality forces equality, so $\psi\in\mathcal B$.

The type-class approach is related to [Vrana's probabilistic refinement](https://arxiv.org/abs/1903.01857). The only decompositions used above are for disjoint sums, strong products and homogeneous independent blow-ups within $\mathcal B$.
