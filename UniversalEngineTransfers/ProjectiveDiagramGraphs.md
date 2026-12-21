# Finite diagrams of projective schemes as graphs on one smooth cubic

Fix an infinite field $k$ finitely generated over its prime field and $d\ge0$. Put $r=\max(2,d+1)$.

**Theorem.** There is one smooth cubic $Y/k$ with full largest-plane scheme $F$ a disjoint union of copies of $\mathbb P^r_k$. Use the single closed relation on $F$ given by vector intersection dimension exactly $f+1$, where $f$ is the dimension common to all largest geometric planes. Write $\mathcal S(G)$ for the scheme of assignments of such planes to the vertices of a finite simple graph $G$ subject to this test on its edges.

For any finite category $\mathcal C$ and functor $X$ from $\mathcal C$ to projective $k$-schemes of dimension at most $d$, there are a contravariant functor $G$ from $\mathcal C$ to finite simple graphs and graph homomorphisms, and a natural isomorphism
$$
                                 X\cong\mathcal S\circ G .
$$
A graph homomorphism acts on assignments just by selecting vertex coordinates, allowing repetitions. Identities and composition hold on the graphs themselves. No planes are named. For example, simultaneous symmetries of a projective scheme by any finite group can be realized by graph automorphisms, and all the corresponding fixed-point schemes are preserved.

[Bounded dimension universality](BoundedDimensionUniversality.md) uses dimension $\max(2,d)$ for objects alone. Here an extra coordinate when $d\ge2$ permits prescribed morphisms as well. We make no optimality claim for this increase.

## 1. The relative statement

We construct a **fixed finite binary language** on $\mathbb P^r$. For a projective scheme $Z$ of dimension at most $d$ and any finite list of morphisms
$$
                       t_b: Z\longrightarrow\mathbb P^r
$$
there is a conjunction isomorphic to $Z$ in which designated variables are exactly the $t_b$. Additional relations already satisfied by those variables can be retained. Thus any morphism into a scheme already presented in this language can be realized by forgetting variables.

Embed $Z$ together with the graphs of all $t_b$ by a Segre embedding of a product of projective spaces. Then pass to a sufficiently high Veronese to obtain a quadratic presentation as in [bounded dimension universality](BoundedDimensionUniversality.md). Add homogeneous coordinates set to zero by all their products if needed. Choose $n\ge r+3$ coordinates $z_i$ in which every intersection $Z_I$ with $z_i=0$ for $i\in I$ has dimension at most $r-1-|I|$. This is possible by successive avoidance. In particular $r$ coordinates never vanish simultaneously and $r-1$ vanish at only finitely many geometric points.

Each $t_b$ is read by a finite list of linear slices in these coordinates. In the Segre tensor hold all positions except the specified factor fixed. Each resulting vector is proportional to $t_b$ and at each point at least one vector is nonzero. Under the Veronese change multiply each slice by every monomial needed to reach the new degree. The vectors again have the same properties, and coordinate changes just rewrite their linear forms.

Fix a target $t=t_b$. For each linear slice $v$, each pair of target indices $j,l$, and every original position $a$, use the vector of quadratics
$$
                         z_a(v_j e_l-v_l e_j).
$$
At every point these vectors span the rank $r$ hyperplane annihilating $t$ under the coordinate pairing. The annihilation is an identity on $Z$, also for nilpotents. Take a basis of their $k$-linear span consisting of vectors $L=(L_0,\ldots,L_r)$ with the following two properties.

1. $L$ is nowhere zero on $Z$.
2. At every point of every $Z_I$ with $|I|=r-1$, no two different entries of $L$ vanish together.

Indeed at any geometric point the bad locus for the first condition has codimension $r$ in the space of choices. The space of points has dimension at most $r-1$, so a general choice avoids it. At the finitely many points for the second condition, an $r$-dimensional hyperplane in $k^{r+1}$ over the residue field cannot be contained in a codimension-two coordinate subspace. Thus these conditions hold on a nonempty open. Over the infinite field we may choose a basis there by successively avoiding previous spans.

It suffices to present the morphisms $[L]$ as projective variables, and impose
$$
                                 L\cdot t=0
$$
as a fixed binary relation for each. The vectors span the indicated hyperplane bundle locally, by the invertibility of suitable minors at every point. These equations therefore recover the prescribed $t$ on schemes.

## 2. Evaluating scalar quadratics without a choice of affine chart

Use all original tuples $Z_J$ on $r+1$ positions, with binary cross-consistency on their shared coordinates. By the common pivot argument of [bounded dimension universality, Section 1](BoundedDimensionUniversality.md) these decode on schemes to $[z]$. Every tuple containing the pivot $i$ is normalized with $z_i=1$.

The scalar quadratics to evaluate are the defining quadrics of $Z$ and the entries of all $L$. Let $\Gamma$ be a finitely generated multiplicative subgroup of $k^\times$ containing $-1$, an element of infinite order and a finite set of nonzero field generators. Clear denominators into the ring generated by $\Gamma$, using a common multiplier for all entries of each $L$. This leaves its projective variable unchanged. Write each scalar quadratic $p$ as a sum of monomials $\mu z_j z_l$ with $\mu\in\Gamma$, allowing repeated indices and repeated summands.

Choose distinct indices $\beta,\gamma$. For each $i$ choose $I_i$ of size $r-1$ containing $i$ but not both $\beta,\gamma$. The finite set
$$
                            D=\bigcup_i Z_{I_i}
$$
has no point where both $z_\beta,z_\gamma$ vanish. Choose
$$
                          h=\lambda(z_\beta+t z_\gamma)^2,
                                  \qquad t,\lambda\in\Gamma
$$
nonzero there, with all partial sums starting at $h$ nonzero there as well. First avoid finitely many $t$ and then finitely many $\lambda$. For each $p$ use the sequence $B_0=h$, followed by the partial sums giving $h+p$, then one final increment $-h$ giving $B_m=p$. Only the last entry is allowed to vanish on $D$.

For every $i$ and successive pair of entries use a variable
$$
                 S_{i,l}=[(z_a^2)_{a\in I_i},B_{l-1},B_l]
                            \quad (1\le l\le m).
$$
For every $r$-element set $H$ and each single entry also use
$$
                            T_{H,l}=[(z_a^2)_{a\in H},B_l].
$$
All are variables in $\mathbb P^r$. They have no common zero within any one tuple on $Z$. For each vector $L$ and each pair of different entries $p,q$ of it, add
$$
                          P_{i,p,q}=[(z_a^2)_{a\in I_i},p,q]
$$
for every $i$. These tuples are defined everywhere by property 2 in Section 1.

Impose cross-consistency on shared named positions, treating occurrences from different sequences as separate except for the intended final entries. In each tuple compare the anchor entries named $z_a^2$ by cross multiplication with the squares of an original tuple containing those indices. On $S=S_{i,l}$ impose
$$
                  z_i^2\big(S[B_l]-S[B_{l-1}]\big)=S_i(B_l-B_{l-1})(z)
$$
using an old tuple containing $i$ and the at most two positions of the increment. Use $z_i^2 S[B_0]=S_i h(z)$ to start the sequence. Here $S_i$ denotes its anchor named $z_i^2$. For defining equations impose zero on the last position of the final $S$ tuple for every $i$. For each vector $L$ take a separate projective variable and require all its pairs to agree by cross multiplication with the corresponding $P$ tuples.

These are a fixed finite list of templates. Scaling a position by an arbitrary element of $\Gamma$ uses a chain of the binary graphs of generators and inverses. For a monomial multiplier scale the anchor on the right in a private copy of $S$. For the square in $h$ scale the $\gamma$ position of the old tuple by $t$ when $i\ne\gamma$. When $i=\gamma$ scale the $\beta$ position by $t^{-1}$ and move the multiplier $t^2$ to the right-hand anchor. This keeps the left side unchanged.

## 3. Checking exactness

On a pivot chart at $i$, the old tuples used in the $S_{i,l}$ equations have the prescribed entries. The anchor comparisons and the initial equation determine all positions of $S_{i,1}$ as multiples of its $i$ anchor, using the first increment for its last position. That anchor is therefore a unit locally. The shared pair consisting of the anchor and preceding partial sum propagates this conclusion through the sequence. The last terms of the defining equations now show that the decoded point belongs to $Z$.

Hence every old tuple is determined, and every unit coordinate is available as pivot. For $T_{H,l}$ some anchor is a unit in the decoded vector locally, since $r$ positions never vanish together. Consistency with the $S$ tuple at that pivot and the other anchor comparisons determine $T_{H,l}$. The $P$ tuples at a unit pivot are determined by comparisons with final entries of the corresponding sequences.

For any remaining $S$ or $P$ tuple, each pair consisting of an anchor and one other entry has the prescribed cross equation by a $T$ tuple containing that anchor. The two nonanchor entries have the prescribed cross equation by the corresponding $S$ or $P$ tuple at a unit pivot. Since the intended tuple is nowhere zero, these comparisons force it uniquely. They also determine $[L]$ by property 1 of Section 1. The annihilator equations recover each external target variable. Conversely all intended tuples solve the equations by homogeneous identities on $Z$. This proves the relative statement, including uniqueness over nonreduced schemes. Empty schemes use a fixed impossible condition together with the specified variables.

## 4. Realizing a finite diagram strictly

Choose a presentation $A_i$ in the fixed language for each object $X_i$ of the diagram. For each arrow $b:j\to l$ choose a block $B_b$ expressing the graph of $X(b)$ on two designated copies of the variables of $A_j,A_l$. Apply the relative statement to $Z=X_j$ with lists of its own coordinate maps and of the coordinate maps of $X_l$ composed with $X(b)$. Include the tests of the two object presentations. Projection to the first object is an isomorphism from this block, and the second object is the given image. The extra variables are unique.

For an object $i$ make a conjunction as follows.

* For each arrow $a:i\to j$, including the identity, take an object block $A_j$ indexed by $a$.
* For each composable pair $i\xrightarrow{a}j\xrightarrow{b}l$ take the block $B_b$ with its designated variables identified with the blocks indexed by $a$ and $ba$. Give this occurrence private auxiliary variables.

Projection to the identity block gives an isomorphism to $X_i$. Indeed all other object values are forced by the arrows from the identity block, all comparisons hold by functoriality, and the auxiliaries are unique. This argument also works when different composites coincide.

For $u:i'\to i$ send every block indexed by $a$ to the corresponding block indexed by $au$, and each block indexed by $(a,b)$ to the block for $(au,b)$. Send variables and test occurrences by their positions in these copies. This preserves every incidence and is strictly contravariant by associativity. On solutions the induced map is $X(u)$.

Translate these conjunctions by [Unlabelled plane graphs](UnlabelledPlaneGraphs.md), using private rigid graphs per variable and the prescribed paths per binary occurrence. Keep separate occurrences even for equal tests. No degree splitting or extra connecting edges are needed here. A map on variables and occurrences preserving types and argument positions induces a graph homomorphism by sending each added vertex to the corresponding position in its gadget. This assignment preserves identities and composition literally. The uniqueness of all auxiliary solutions makes the object isomorphisms natural, proving the theorem. $\square$
