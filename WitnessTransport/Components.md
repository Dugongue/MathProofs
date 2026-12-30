# Connected components and a motivic formula

Use the [surface construction](Surface.md). Each accepting witness $u$ gives an endpoint $e_u\in\Gamma\cap C^N$ differing from $a^N$ in exactly $h$ positions. Let $M$ be the reduced complex two-marked stable-map locus defined there in degree $h$.

**Theorem.** For $s$ accepting witnesses, $M$ has exactly $s$ connected components. Each is projective, irreducible and rational of dimension $h-1$. They are mutually isomorphic. In the Grothendieck ring of complex varieties with $\mathbb L=[\mathbb A^1]$,
$$
 [M]=s\sum_{k=1}^h k!\,S(h,k)(\mathbb L-1)^{h-k}
     =s\sum_{\pi\in\mathfrak S_h}\mathbb L^{\operatorname{des}(\pi)} .
$$
Here $S(h,k)$ counts partitions of a labeled $h$-set into $k$ nonempty unordered blocks. A descent is a position where the next entry of a permutation is smaller.

## 1. Components

Evaluation at the second mark separates the finitely many endpoints into disjoint open and closed pieces. On each piece use coordinates $a=0,b=\infty$ on $C$. The smooth-domain maps on the active factors are $t\mapsto c_i t$ with $c_i\ne0$, up to a common scaling. Normalizing one coefficient to one gives an injective algebraic family from a torus of dimension $h-1$, birational to its image in characteristic zero.

Every boundary point lies in its closure. Use the ordered partition $J_1,\ldots,J_k$ of the active coordinates from [Section 4 of the construction](Surface.md). A prescribed chain has coefficients $c_i$ on the active components, using one local coordinate with special points $0,\infty$ per component. For $\epsilon\ne0$ use the one-component maps
$$
 t\longmapsto c_i\,\epsilon^{j-1}t\qquad(i\in J_j).
$$
To extend the family take the domain in $(\mathbb P^1)^k\times\mathbb A^1$ defined by
$$
 X_{j+1}Y_j=\epsilon X_jY_{j+1},\qquad t_j=X_j/Y_j.
$$
The two sections with all coordinates zero or all infinity give the marks. Over $\epsilon\ne0$ the domain is a single line with $t_j=\epsilon^{j-1}t_1$. Over zero it is a chain of $k$ lines. On line $j$ the earlier coordinates are infinity, the later ones zero and $t_j$ varies. Near a node the two free coordinates satisfy $(1/t_j)t_{j+1}=\epsilon$, the others being determined there. Away from nodes the varying coordinate gives a smooth relative chart, using reciprocal coordinates toward infinity. These charts give a flat family of nodal curves.

Use the regular maps $c_i t_j$ for $i\in J_j$ and constant $a$ on the other, inactive factors. Every component of the special fiber has a degree-one projection, so the family is stable. The limit is the prescribed chain. This proves density. The pieces are projective by projectivity of the stable-map spaces and closed evaluation conditions. Thus each is one irreducible rational component.

A permutation of the factors of $Y^N$ matching one set of active positions to another fixes the first endpoint and sends one second endpoint to the other. It induces an isomorphism of the corresponding reduced pieces. It need not preserve the entire graph $\Gamma$.

## 2. The class

Ordered partitions into $k$ blocks give $k!S(h,k)$ strata per endpoint, each piecewise isomorphic to $(\mathbb C^\times)^{h-k}$ by the normalized families in the surface proof. Additivity gives the first expression.

Write each block increasingly. Concatenation gives a permutation with cuts at block boundaries. Every descent must be cut and each ascent may independently be cut or left uncut. A cut contributes weight one and an uncut gap contributes $t-1$, giving total weight $t^{h-1-\operatorname{des}(\pi)}$ for a given permutation. Complementing the values exchanges descents and ascents. Substituting $t=\mathbb L$ proves the formula. The specialization to compactly supported Euler characteristic gives $h!s$.

## 3. Counting and transport

In the circuit input format, counting connected components of this reduced locus is $\#\mathsf P$-complete under parsimonious reductions. All components in a given instance have the same abstract isomorphism type even though their number realizes an arbitrary witness count.

Given two verifier presentations with a [matching](Matching.md), pad the smaller variable list by variables fixed to zero so the number of variables agrees, then pad by zero test expressions so $N$ agrees. These operations preserve solutions uniquely. Match the endpoints by translating their witnesses. For each endpoint, send the active positions in increasing order to the active positions in increasing order, and do the same for inactive positions. The resulting permutations induce an isomorphism of the full reduced loci by gluing on the open and closed endpoint pieces. Given one endpoint label the relevant permutation is obtained in polynomial time.

For a uniformly padded family with the [coherent translations](Actions.md), these isomorphisms compose exactly. The order-preserving identifications of the two position sets compose, and so do the maps of witness labels. This gives an action on the disjoint union over tags, with a polynomial-time description of its action on any supplied component.
