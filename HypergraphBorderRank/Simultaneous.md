# Simultaneous border Waring hardness in every fixed degree

Fix $d\ge2$. Given $r$ linearly independent degree-$d$ forms, simultaneous Waring rank is the smallest number of powers of linear forms whose span contains the list. Simultaneous border Waring rank uses limits of lists of that rank or less. Equivalently encode the list as a tensor with one free factor and $d$ symmetric factors and use summands $a\otimes x^{\otimes d}$. We use symmetric array coordinates, related to polynomial coefficients by multinomial factors in characteristic zero.

**Theorem.** It is NP-hard to distinguish lists having simultaneous Waring rank $r$ over the rationals from lists whose tensor has ordinary complex border rank greater than $r$, even with zero-one symmetric array entries and full column rank in the list flattening. In fact the negative instances have border cactus rank greater than $r$ for the full Segre variety. Both the number of variables and the list length may grow. The threshold equals the evident flattening lower bound. This statement concerns simultaneous decompositions, not the Waring rank of one form.

The degree-two case and the graph and linear-section construction are from [D. Ganz, Complex Tensor Border Rank Is NP-Hard, Chapters 3–4](https://hexagonmath.org/pdf/2612.02001v1). The higher-degree extension replaces the pair correction by alternating corrections on every support size through $d$.

## A selector

Start with a graph $G$ for three-colourability. Pad by isolated vertices so its order $m$ satisfies $k=2m+1>d$. Use $k$ parts. For each vertex and each of two copies make a part with three genuine colours and a dummy. The remaining part contains two selectors $s_1,s_2$. Pairs in the same part are forbidden. Among ordinary parts forbid exactly equal genuine colours at adjacent vertices in the same copy. Selector $s_a$ forbids exactly the dummy choices in copy $a$. Write $V$ for the set of all symbols and call a pairwise compatible subset a clique. A full clique meets each part and exists exactly when $G$ is colourable.

Let $U\subseteq\mathbb Q^V$ consist of vectors with all part sums equal. A reference transversal (one choice per part, with compatibility irrelevant) and its single-part replacements give a zero-one basis since their differences give the independent within-part differences. The dimension is $u=1+\sum_P(|P|-1)$. In a yes instance even the full clique indicators span $U$. Indeed for each selector choose a proper colouring in the active copy and all dummies in the other. Use also all replacements of a single dummy by a genuine colour in the inactive copy. The two baselines account for the selector coordinates and the differences account for all zero-sum ordinary parts.

## Support coordinates

Use one extra coordinate $0$ outside $V$. In a symmetric order-$d$ array, the support of an entry means the set of distinct indices from $V$ in its tuple, ignoring all occurrences of $0$. Require the entry to be zero on noncliques and equal to a common scalar $c_S$ for each fixed clique support $S$. All sizes through $d$ occur, including the empty set. Define
$$
 q_i=\sum_{S\ni i}(-1)^{|S|-1}c_S
$$
and require $q\in U$. Call the resulting space $W$. Its free data are $c_\varnothing$, all $c_S$ with $2\le |S|\le d$, and $q\in U$, since the singleton coefficients can be solved for individually. Write $a$ for the number of clique supports of sizes $2$ through $d$. Then $r=1+a+u$.

Over $\mathbb C$ every projective rank-one point in $W$ is represented by a pure power. Indeed a nonzero simple tensor invariant under every pair swap has all factor lines equal. For $x^{\otimes d}$, the support relations give $x_i^d=x_i x_0^{d-1}$, forcing $x_0\ne0$. Normalize $x_0=1$. Comparing two and one occurrences of $i$ gives $x_i^2=x_i$, and the forbidden pairs force the selected symbols to form a clique $C$. Conversely the power of $(1,\mathbf1_C)$ satisfies all conditions except possibly the part sums. For $i\in C$ and $b=|C|\ge2$ the alternating correction equals
$$
 \sum_{j=0}^{d-1}(-1)^j\binom{b-1}{j}
 =(-1)^{d-1}\binom{b-2}{d-1}
$$
by Pascal cancellation. For $b=1$ it is one, and off $C$ it is zero. Consequently the allowed points are exactly the empty clique, cliques of sizes $2$ through $d$, and full cliques. Indeed any nonzero multiple of a nonempty clique indicator has equal part sums only for a full clique.

The empty power and the powers for sizes $2$ through $d$ give a binary basis of the kernel of $q$. Restricting to the free nonsingleton coordinates gives the triangular inclusion matrix $[S\subseteq C]$ with diagonal one. For each vector of the reference transversal basis of $U$, take the array having just those singleton support coordinates and all other support values zero. This completes a binary basis of $W$, constructed in polynomial time for fixed $d$. Use it as the input list. For a yes instance, the full clique powers supply all missing directions by the selector argument and the nonzero common correction factor. Thus $r$ rational powers suffice.

## Limits and schemes

The intersection of the full Segre variety with $\mathbf P W$ is scheme-theoretically reduced. Every closed point is in the chart with all zeroth coordinates nonzero. Normalize each factor's zeroth coordinate to one. Symmetry of the entries with a single nonzero index forces the coordinates in all factors to agree, already as equations of schemes. The support equations then include $x_i^2=x_i$ for every $i$. A quotient of the resulting finite product of copies of $\mathbb C$ is reduced. In a no instance the intersection has length only $1+a<r$.

For completeness, suppose the list tensor belonged to the border cactus locus of length at most $r$ for the product of the list space and the $d$ factor spaces. On the open set of list flattening rank $r$, any actual spanning scheme of length at most $r$ must have length $r$. Indeed the restriction of the linear system of the last $d$ factors to the scheme has rank at least $r$ by contraction in the first factor, and its target has dimension the scheme length. It is therefore surjective. The kernel of that restriction equals the annihilator of the list image by inclusion and codimension. In particular projection to the last $d$ factors factors scheme-theoretically through their Segre intersection with the projectivized list image. This projection is a closed immersion on the scheme because the restricted sections give the complete linear system of an invertible sheaf on a finite scheme. Explicitly, choose a section nonvanishing at all support points. After dividing by it the coordinate ratios span the entire finite coordinate algebra, so the affine coordinate map is surjective.

The property that a projective linear space contains a length-$r$ subscheme of the Segre variety is closed in the Grassmannian. Use the closed incidence with the projective Hilbert scheme of length-$r$ subschemes, imposing vanishing of the linear equations on the universal finite flat family, and project. The list image varies regularly on the full-rank open set. Thus the property survives the border operation there, even if the limiting scheme in the original product no longer spans the tensor. This contradicts the computed length for a no instance. Since ordinary border rank bounds border cactus rank from above, the theorem follows.
