# Integral normal forms for balanced complexes with local coefficients

Let $Y$ be a finite simplicial complex in which every facet has one vertex of each color in $[d]$, $d\ge1$. Let $L$ be a local system of free abelian groups of positive finite rank on $Y$. The rank may vary between components. For nonempty $J\subseteq[d]$ take

$$
F(J)=\bigoplus_{c(\sigma)=J} L_\sigma
$$

using the fiber at the barycenter of $\sigma$ and writing $c$ for the set of colors. Restriction to nonempty $I\subseteq J$ sends each summand by parallel transport to the summand for its subface on $I$. These maps compose because simplices are contractible. An isomorphism of diagrams permits arbitrary integral changes of basis at each support, required to commute with all restrictions.

**Theorem 1.** The following conditions are equivalent.

1. For every nonempty face $\sigma$ the reduced integral homology of its link vanishes below $d-|\sigma|-1$.
2. For **some** such local system $L$, the diagram has the following integral normal form.
3. For **every** such local system $L$, the diagram has this form.

The form is

$$
F \cong D(T) \oplus
\bigoplus_{\varnothing\ne I\subseteq[d]} P_I^{m_I}.
\tag{1}
$$

Here $P_I(J)$ is $\mathbb Z$ for $J\supseteq I$ and zero otherwise, with identity restrictions between its nonzero values. For any finite free chain complex $T$ in nonnegative degrees,

$$
D(T)(J)=\operatorname{Hom}_{\rm chain}(C_*(\Delta^J;\mathbb Z),T)
$$

uses ordinary simplex chains on $J$ and restriction of chain maps. Use the invariant factors of the **ordinary** twisted homology groups $H_i(Y;L)$ to define $T$. Each free generator contributes a copy of $\mathbb Z$ in its degree. Each nontrivial invariant factor $n$ in degree $i$ contributes $\mathbb Z\xrightarrow{n}\mathbb Z$ in degrees $i+1,i$. The multiplicities are determined by

$$
\sum_{\varnothing\ne I\subseteq J} m_I
=\operatorname{rank}F(J)-\operatorname{rank}D(T)(J).
$$

In particular equality of support ranks and twisted homology groups is necessary and sufficient for isomorphism of diagrams satisfying condition 1. Necessity follows by taking the complex of the diagram, the sum over supports of size $k+1$ in degree $k$ with the alternating restriction differential. It is exactly the twisted simplicial chain complex, oriented in increasing colors.

**Corollary 2.** Let $X$ be any finite properly $[d]$-colored simplicial complex. Take the complex $X\circ Y$ of pairs of matching colors with distinct colors on each face and simplicial projections to both factors. Give it the tensor product of the pullbacks of $L$ and any local system $M$ of abelian groups on $X$. Under condition 1, the data above determine the entire integral chain complex with these coefficients up to isomorphism natural in $(X,M)$. In particular a single choice of isomorphism works for every filtration of $X$, every subcomplex pair and all changes of coefficients in the testing factor.

Indeed its diagram is the supportwise tensor product of the two face diagrams. Any isomorphism in (1) tensors with the identity, naturally for color-preserving maps of complexes and maps of the corresponding local systems. Conversely one can recover the same data from homology alone on tests $X$ formed by joining one or two vertices of each color, with $M=\mathbb Z$. The all-singleton test gives the twisted homology of $Y$. With $a_i\in\{1,2\}$ vertices in color $i$, the ordinary Euler characteristic with these coefficients is

$$
\sum_{\varnothing\ne J\subseteq[d]}(-1)^{|J|-1}
\operatorname{rank}F(J)\prod_{i\in J}a_i .
$$

Interpolation in the variables one at a time recovers every rank.

For the simplicial Segre product see [Björner and Welker, Theorem 8](https://arxiv.org/abs/math/0312516). The local condition is the integral homology version of the Buchsbaum condition. The decomposition has an algebraic precedent in S. Goto, *Maximal Buchsbaum modules over regular local rings and a structure theorem for generalized Cohen–Macaulay modules*, in *Commutative Algebra and Combinatorics*, Advanced Studies in Pure Mathematics, 1987. The point of the integral argument here is to control simultaneous choices of generators even in the presence of torsion. A lift chosen separately at every prime would not by itself give (1).

## 1. A lifting lemma over the integers

Let $A=\mathbb Z^b\oplus\bigoplus_{i=1}^t\mathbb Z/n_i$ with $1<n_1\mid\cdots\mid n_t$. Let $q$ denote the coordinate quotient from $\mathbb Z^{b+t}$ to $A$. If $u:E\to A$ is onto from a finite free abelian group, then there is a **surjective** lift $v:E\to\mathbb Z^{b+t}$ with $qv=u$ provided

$$
t=0 \qquad\text{or}\qquad \operatorname{rank}E>b+t .
$$

For $t>0$, split off preimages of the standard free generators with zero torsion coordinates, leaving a surjection from a free group of rank $m>t$ onto the torsion part. Its rows are specified modulo the respective $n_i$. We complete these to the first $t$ rows of a determinant-one matrix modulo $N=n_t$.

Work separately at each prime power $p^a$ exactly dividing $N$. The rows with $p\mid n_i$ are independent modulo $p$ by surjectivity. Lift them respecting their prescribed residues modulo the $p$-part of $n_i$. Choose the other rows freely so all $m$ rows reduce to a basis. The determinant is a unit, and an unused row below the first $t$ can be scaled to make it one. Combine by the Chinese remainder theorem.

Finally $\operatorname{SL}_m(\mathbb Z)\to\operatorname{SL}_m(\mathbb Z/N)$ is surjective. Over each local factor ordinary elimination works with elementary matrices, since a unimodular column has a unit entry. Signed swaps and rescaling by $a,a^{-1}$ on two rows are elementary products, as

$$
E_{12}(a)E_{21}(-a^{-1})E_{12}(a)
=\begin{pmatrix}0&a\\-a^{-1}&0\end{pmatrix}
$$

for the elementary additions $E_{ij}$, and multiplying by the instance $a=-1$ gives the diagonal rescaling. Lift each elementary factor using an integer coefficient zero modulo the other prime powers. Taking the first $t$ rows of the resulting integral matrix proves the lemma. The surplus rank matters. For instance the map $\mathbb Z\to\mathbb Z/5$ sending $1$ to $2$ has no surjective lift to $\mathbb Z$.

## 2. Where the surplus comes from

Assume condition 1. For every nonempty set $J$, the induced complex $Y[J]$ maps into $Y$ by a homology isomorphism below degree $|J|-1$ and a surjection at that degree, with coefficients in $L$.

First note that if the vanishing in condition 1 holds also at the empty face, it persists at the appropriate dimensions after selecting any colors. Indeed deleting one color preserves purity in one lower rank. To restore it one attaches cones along vertex links, with cones disjoint relative to their bases. Relative homology vanishes below the original dimension, by the link hypothesis. The exact sequence gives vanishing below the new dimension. Applying the same reasoning to surviving face links proves the assertion by successive deletions. This argument is for reduced integral homology, with rank zero immediate.

Now every vertex link in $Y$ satisfies the strengthened condition. In adding a color to $J$, the relative chain complex is the direct sum of the cone pairs on the selected vertex links. The local system trivializes on each cone, so relative homology vanishes below $|J|$. This proves the comparison by iteration.

For $i=|J|-1$ put

$$
E_J=Z_i(Y[J];L),\qquad A_i=H_i(Y;L).
$$

The natural map $E_J\to A_i$ is onto. **If $A_i$ has torsion, its kernel contains a primitive vector of $E_J$.** Indeed $J$ cannot already be the full set since top cycles are free. Add any one color $a$ outside $J$. The map from $Y[J\cup\{a\}]$ to $Y$ is already an isomorphism on $H_i$. By the relative sequence, the kernel is generated by top reduced cycles on links of the added vertices restricted to $J$, with constant coefficients there transported from the cone. At $i=0$ these are zero-sum combinations in a trivialization on the star. There are no boundaries in top dimension on $Y[J]$. Thus for each added vertex the indicated subgroup of $E_J$ is saturated. Indeed it is cut out inside the top chain group by vanishing outside that link and the integral cycle equations on it, including the zero-sum condition in degree zero. The kernel is nonzero because a free group cannot be isomorphic to a group with torsion. At least one of the saturated subgroups is nonzero, giving the claimed primitive vector.

Splitting off that primitive vector leaves a surjection onto $A_i$. If $A_i$ has free rank $b$ and $t>0$ torsion invariant factors, it needs at least $b+t$ generators by reduction modulo a prime dividing its smallest invariant factor. Hence $E_J$ has rank at least $b+t+1$. This proves the hypothesis of the lifting lemma at every support.

## 3. Simultaneous integral choices

Take a homology isomorphism of chain complexes

$$
g:C_*(Y;L)\longrightarrow T.
$$

One exists by splitting off lifts of bases of the free boundary groups, then applying Smith normal form to the inclusions of boundaries in cycles and discarding contractible pairs. In each degree $i$ the quotient $Z_i(T)\to H_i(T)$ is the coordinate quotient of Section 1. For every support $J$ of size $i+1$ we can therefore replace $g$ on $E_J$ by a surjection onto $Z_i(T)$ inducing exactly the same homology map.

These replacements are simultaneous. Their differences from $g$ land in $B_i(T)$ and lift to homomorphisms from $E_J$ to $T_{i+1}$. Extend each to $F(J)$ since $E_J$ is the kernel of the boundary map to a free group, hence a direct summand. All these supports in one degree are disjoint summands of $C_i(Y;L)$. Combining the extensions gives a degree-one map $h$. Replace $g$ by $g+\partial h+h\partial$. On each specified cycle the last term vanishes, so the restriction has exactly the desired value.

Now send an element of $F(J)$ to the chain map on the simplex on $J$ whose value on the oriented subface on $I$ is its restriction to $F(I)$ followed by $g$. This gives a diagram map $\Phi:F\to D(T)$.

We show that compatible lifts on proper nonempty subsets of $J$ extend to a lift of any given $u\in D(T)(J)$ restricting to their images. Put $i=|J|-1$. For $i>0$ the alternating boundary assembled from those lifts is a cycle in $Y[J]$. Its image under $g$ is the boundary of $u$ evaluated at the full simplex. It thus bounds in $Y$, hence also in $Y[J]$ by the isomorphism of Section 2. Choose a filling in $F(J)$. Its boundary components prescribe all required restrictions. For $i=0$ there are no restrictions and we start with zero instead. The difference at the full simplex between the requested and current images is now in $Z_i(T)$. By the simultaneous surjections it can be corrected by adding an element of $E_J$. Such an element has all proper restrictions zero, since the codimension-one restrictions occur in separate summands of the boundary.

Every $D(T)(J)$ is free as a subgroup of a finite free group. Construct a section support by support, lifting each basis vector with its restrictions already specified on smaller sets. In $N=\ker\Phi$ any compatible boundary extends, by taking $u=0$. At each $I$ choose a basis of the subgroup of $N(I)$ with every proper restriction zero. Each vector gives a map $P_I\to N$ by extending successively to larger supports and using zero on sets not containing $I$. Together these give an isomorphism. Indeed by induction at $J$, compatible proper restrictions have precisely one coefficient for each previously chosen vector indexed by a proper $I\subset J$, read at $I$ and then forced on intermediate sets. Subtracting the corresponding extensions leaves a unique linear combination of the new basis at $J$. This proves (1).

## 4. The converse

For a diagram $G$ denote by $C_J(G)$ the ordinary complex formed by alternating restrictions over the nonempty subsets of $J$. For nonempty $J$ and $a\notin J$ set $J'=J\cup\{a\}$. We claim that

$$
H_i(C_{J'}(G),C_J(G))=0\qquad (i<|J|)
\tag{2}
$$

for every summand of (1).

For $P_I$ the complex on $J$ is zero unless $I\subseteq J$. In that case it is the augmented simplex complex on $J\setminus I$ shifted by $|I|$, by orienting $I$ first. Thus only $J=I$ has homology, in degree $|J|-1$, which proves (2) by the relative sequence.

Write $D_k$ for $D$ applied to one generator in degree $k$. Its values are the groups of integral $k$-cocycles of simplices. $D_0$ is the constant diagram, giving (2) by contractibility. For $k\ge1$ there is an exact sequence

$$
0\longrightarrow D_{k-1}\longrightarrow
\bigoplus_{|I|=k}P_I\longrightarrow D_k\longrightarrow0
$$

by taking the coboundary of simplex cochains. Passing to relative complexes is exact, being a sum on supports containing $a$ in each degree. The long exact sequence proves (2) by induction. For a two-term summand with differential $n$ from degree $k+1$ to $k$, its diagram is an extension of $D_{k+1}$ by $D_k$. A chain map specifies a $(k+1)$-cocycle and a $k$-cochain whose coboundary is $n$ times that cocycle. Such a cochain always exists on a simplex. This proves the claim.

Apply (2) to $F$. The cone pairs of Section 2 now imply that every selected link of every vertex has reduced integral homology zero below its dimension. Indeed the relative homology is a direct sum over vertices of the added color, with each reduced link group shifted up by one and repeated a positive number of times. The case of an empty selection is automatic.

Finally, if a balanced complex has this global vanishing on every selection, so does each vertex link. In the pair of selections $J',J$, absolute vanishing in degrees $i$ and $i-1$ respectively gives relative vanishing for $i<|J|$ by the reduced exact sequence. Use the cone pairs once again. Iterating inside the original vertex links yields condition 1 for all nonempty faces, proving the converse.

## 5. Distinct monodromies with identical tests

Take $Y$ to be a four-cycle colored alternately with two colors. For each integer $s\ge1$ use the rank-three integral local system whose monodromy around the directed circle is the companion matrix $A_s$ of

$$
z^3+s z^2-(s+1)z-1.
$$

The determinant is one and the traces $-s$ are distinct. Thus the systems are pairwise nonisomorphic on this circle. Nevertheless $I-A_s$ has determinant $-1$, by evaluation at one. The twisted circle complex is acyclic, as is seen from the CW description with one vertex and one edge, whose boundary is monodromy minus identity. The two singleton supports have rank six each and the full support has rank twelve. Formula (1) therefore gives six copies of each singleton diagram and nothing else, simultaneously for every $s$. Even arbitrary colored test complexes, filtrations and additional coefficients on the testing side give naturally isomorphic integral chain complexes for all these monodromies.

## 6. Classification up to homotopy

The surplus generator argument also permits a geometric comparison. We now use ordinary spaces and maps. Assume condition 1 and suppose that $Y[J]$ is simply connected whenever $|J|\ge3$, with simple connectivity including path connectivity. Call a continuous map between colored realizations **support-preserving** here if it sends $|Y[J]|$ into $|Y'[J]|$ for every $J$. It can lose colors.

The hypotheses hold, for example, for a balanced simply connected closed combinatorial manifold. More generally it suffices for $Y$ and all links of dimension at least two to be simply connected, in addition to condition 1. To see this, induct on the rank to obtain the selection assertion for all vertex links. Starting with a selection of size at least three, adjoining each further color attaches cones on simply connected selected vertex links and preserves fundamental groups by van Kampen. The selections are connected by Section 2 with constant coefficients, since $Y$ is connected in the dimensions under consideration.

**Theorem 3.** Let $Y,Y'$ have the same rank $d\ge3$ and both satisfy these hypotheses. The following are equivalent.

* They have the same numbers of faces on each color set and the same homotopy type.
* For every finite properly $[d]$-colored $X$, the two Segre products have the same homotopy type.
* The homotopy types agree just for the $2^d$ tests of Corollary 2.

Moreover, **every** homotopy equivalence $f:|Y|\to |Y'|$ under the first condition is homotopic to a support-preserving map inducing a homotopy equivalence on every nonempty color selection. A single such map induces equivalences of the products natural in $X$.

**Proof.** The necessity follows as in Corollary 2 by ordinary Euler characteristic and the all-singleton test. We prove the stronger assertion about $f$.

We deform $f$ inductively over skeleta. At each stage all new homotopies on the skeleton extend to $Y$ by the homotopy extension property. Match up vertices within each color by a bijection and use paths to prescribe these images. Each two-color selection is a connected graph by Section 2. The two graphs to be compared have equal numbers of vertices and edges. They admit a homotopy equivalence with the prescribed vertex images. Indeed choose spanning trees, send tree edges to paths in the target tree, and use the remaining edges to realize a basis of the free fundamental group, inserting tree paths to meet the prescribed endpoints. Because $Y'$ is simply connected, the original edge maps deform to these paths relative to their endpoints in $Y'$.

Suppose $n\ge2$ and the map is already as required on the $(n-1)$-skeleton. Fix $|J|=n+1$. Write $A=Y[J]$, $A'=Y'[J]$. The pairs $(Y,A)$ and $(Y',A')$ are $n$-connected. Indeed both spaces in each pair are simply connected and Section 2 gives zero relative homology through degree $n$, so successive relative Hurewicz isomorphisms give the claim. Consequently the map on each $n$-simplex of $A$ can be deformed in $Y'$ relative to its boundary to land in $A'$. Equivalently, the boundary extends in $A'$ by injectivity on $\pi_{n-1}$, and the difference between two fillings in $Y'$ can be corrected by a sphere in $A'$ by surjectivity on $\pi_n$. Write $g:A\to A'$ for the resulting map.

Identify $H_n(Y)$ and $H_n(Y')$ by the original equivalence. Denote this common group by $H$. In the commutative diagram of surjections

$$
H_n(A)\longrightarrow H \longleftarrow H_n(A'),
$$

the two source groups are free of the same rank. Indeed these are top cycles, the lower homology groups agree by Section 2 and the Euler characteristics agree by the flag counts. There is an isomorphism $u:H_n(A)\to H_n(A')$ commuting with the two maps to $H$. To see this, choose the same invariant factor presentation for $H$ on both sides. Sections 1 and 2 lift the two surjections to surjections onto the same free group. Split these over that group and match the free kernels of equal rank.

The difference $u-g_*$ takes values in the kernel of $H_n(A')\to H_n(Y')$. Every class in this kernel is represented by an $n$-sphere in $A'$ nullhomotopic in $Y'$. Indeed lift it to $H_{n+1}(Y',A')$ and use relative Hurewicz in degree $n+1$ followed by the homotopy boundary. Since $H_n(A)$ is a direct summand of $C_n(A)$, extend $u-g_*$ to all top chains with values in this kernel. Modify $g$ on each oriented $n$-simplex by pinching off a sphere representing its assigned value, keeping the boundary fixed. Basepoints may be moved along paths in $A'$. This changes the homology map by the prescribed difference, since on an oriented top chain the additional spheres occur with its simplex coefficients. Each modification is homotopic to the old map in $Y'$ relative to the simplex boundary.

The resulting map on $A$ is an integral homology equivalence, using Section 2 below degree $n$, hence a homotopy equivalence by simple connectivity. Different $J$ at this stage share only lower faces, which stayed fixed. This completes the induction and constructs the required map $h$.

Finally a point of $|X\circ Y|$ is a pair of points in $|X|,|Y|$ with matching barycentric weights by color. Apply $h$ to the second point and redistribute the weights of the first point on the same vertices according to the new color weights. This is defined because $h$ introduces no new colors. It is continuous, as can be checked on each closed simplex of the product, and natural in color-preserving simplicial maps of $X$. Over the subcomplex obtained from any simplex of $X$ on $J$, the map identifies exactly with $h$ on $Y[J]$. Gluing one simplex of $X$ at a time along its boundary gives a homotopy equivalence on the whole product by homotopy gluing for subcomplexes. This proves the theorem.
