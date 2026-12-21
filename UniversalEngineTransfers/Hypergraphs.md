# Finite hypergraphs recover the entropy threshold

Use the tests of [EntropyRounding.md](EntropyRounding.md). A test $e$ has a price $w_e>0$, arity $k_e=|I_e|\ge1$, and requires one specified letter $a_{ei}$ at each of its distinct sites. The numerical threshold is

$$
\Gamma=\max_{p}\min_e w_e\prod_{i\in I_e} p_i(a_{ei}).
$$

Here is a spectral realization of this number using ordinary finite objects, including when many tests share the same required letter at a site.

## Admissible hypergraphs

Take finitely many vertices typed by sites and finitely many edge occurrences typed by tests. An occurrence of type $e$ uses exactly one vertex of each type in $I_e$. At any vertex the required letters on incident edges must be distinct. Thus the maximum vertex degree is bounded by the largest alphabet size. Different vertices of the same type are permitted.

For nonnegative vertex masses $z_v$ with positive total define

$$
R_t(H,z)=
\frac{\displaystyle\sum_{f\in E(H)}
k_{e(f)}(t/w_{e(f)})^{1/k_{e(f)}}
\left(\prod_{v\in f}z_v\right)^{1/k_{e(f)}}}
{\displaystyle\sum_v z_v}.
$$

**Theorem.** The supremum of $R_\Gamma(H,z)$ over admissible finite hypergraphs and masses equals one. The answer is unchanged if the bipartite incidence graph is required to have girth greater than any prescribed integer. Consequently $\Gamma$ is the unique positive $t$ giving supremum one.

For common arity $k$ put $z_v=x_v^k$. Then $\Gamma^{-1/k}$ equals the supremum of the weighted hypergraph quotients

$$
\frac{k\sum_f w_{e(f)}^{-1/k}\prod_{v\in f}x_v}{\sum_v x_v^k}.
$$

The upper estimate is related to the incidence labeling method for hypergraph spectral radii of [Lu and Man](https://arxiv.org/abs/1402.5402). The converse below uses copies at several scales to convert shared letter probabilities into actual incidences.

## Universal upper bound

Choose maximizing laws $p_i$. On an edge of type $e$, with vertex $v_i$ at site $i$, the arithmetic-geometric mean inequality gives

$$
k_e (\Gamma/w_e)^{1/k_e}\left(\prod_{i\in I_e}z_{v_i}\right)^{1/k_e}
\le \sum_{i\in I_e} p_i(a_{ei}) z_{v_i}.
$$

On summing, distinctness of the required letters at a vertex bounds its total contribution by $z_v$. This proves the upper bound.

## Finite realization at many scales

Take a minimizing law $\pi$ in [the entropy formula](EntropyRounding.md), deleting the zero-weight tests for this construction. Let $m_i=\sum_{e:i\in I_e}\pi_e$ and omit sites with $m_i=0$. On these active data the two optimality identities are

$$
\sum_{e:i\in I_e,\ a_{ei}=a}\pi_e=m_i p_i(a),
\qquad
\prod_{i\in I_e}p_i(a_{ei})=\Gamma/w_e.
$$

All probabilities on retained incidences are strictly positive.

Choose $b>1$ and for each positive letter probability write

$$
h_{ia}=\left\lceil\log_b(1/p_i(a))\right\rceil,\qquad
1\le p_i(a)b^{h_{ia}}<b.
$$

Let $h$ be the largest of the finitely many shifts. For integers $N\ge1$ and a large parameter $L>0$ make the following finite sets.

* At site $i$ and level $l=0,\ldots,N-1+h$, create $\lceil Lm_i b^{-l}\rceil$ vertices of mass $b^l$.
* For test $e$ and level $j=0,\ldots,N-1$, create $\lfloor L\pi_e b^{-j}/b\rfloor$ edges. Each requests at site $i$ a vertex of level $j+h_{i,a_{ei}}$ with the letter $a_{ei}$.

These requests can be met without repeating a letter at any vertex. Indeed at any fixed site $i$, level $l$ and letter $a$ the requested edges all come from the single level $j=l-h_{ia}$. If this level exists, their number is at most

$$
L m_i p_i(a)b^{-j}/b
= Lm_i b^{-l}\,p_i(a)b^{h_{ia}}/b
\le L m_i b^{-l}.
$$

Assign them injectively to the available vertices. The different letters can be assigned independently.

Each edge of type $e$ and level $j$ contributes at least $k_e b^j$ to the numerator of $R_\Gamma$, by the second optimality identity and the lower shift bound. Put $M=\sum_i m_i=\sum_e k_e\pi_e$. At fixed $N,b$ as $L\to\infty$, the numerator divided by $L$ has lower limit at least $NM/b$. The denominator divided by $L$ tends to $(N+h)M$. Therefore the supremum is at least $N/(b(N+h))$. First let $N\to\infty$ and then let $b\downarrow1$. This gives one, matching the upper bound.

For $t>\Gamma$ every summand is enlarged by at least the minimum of the finitely many factors $(t/\Gamma)^{1/k_e}>1$. For $0<t<\Gamma$ all are decreased by a common strict factor. This proves uniqueness.

## Extra girth without loss

For completeness here is a direct finite-cover argument. In the bipartite incidence graph assign a distinct formal generator to each undirected edge and choose an orientation, using the inverse symbol in the other direction. Fix a desired bound $g$. On the finite set of reduced words of length at most $g$, right multiplication with cancellation by one generator, restricted to words whose result still lies in the set, is a partial bijection. Extend it to a permutation and use its inverse for the reverse symbol. Every nonempty reduced word of length at most $g$ sends the empty word to that word under the successive permutations, since all its prefixes have length at most $g$. In particular it induces a nonidentity permutation.

Let $G$ be the finite group of the resulting permutations, using composition in traversal order. Replace each graph vertex by copies indexed by $G$. Along an oriented edge connect a copy indexed by $u$ to the copy indexed by $u$ multiplied on the right by the assigned permutation. This gives a graph cover. A cycle of length at most $g$ would project to a nonbacktracking closed walk, hence a nonempty reduced word acting by the identity in the group, a contradiction.

The cover preserves the two vertex types of the incidence graph and all local incidences. It therefore defines an admissible hypergraph. Copy the vertex masses. Both the numerator and denominator are multiplied by $|G|$, so the quotient is unchanged.

The theorem concerns arbitrarily close finite witnesses. It does not require that any one finite hypergraph attain the supremum.
