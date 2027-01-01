# Seven-term matrix multiplication over commutative rings

## Statement

Consider the **ordered** Brent equations for $2\times2$ matrix multiplication, with all three factor matrices of every term retained. In the following convention they are the 64 entries of

$$
\sum_{s=1}^7 A_s\otimes B_s\otimes C_s
=M=\sum_{a,b,c=1}^2 E_{ab}\otimes E_{bc}\otimes E_{ca}.
\tag{1}
$$

Let $\mathcal B$ be this affine scheme over $\mathbb Z$ in 84 variables. Let $U\subset(\mathbb P^1)^3$ be the open of ordered triples of lines that are pairwise complementary. Over a ring a line here is a rank-one locally free direct summand of the free module of rank two. It need not have a global generator.

**Theorem.** There is an isomorphism over $\mathbb Z$

$$
\mathcal B \simeq
\coprod_{1\le h\le 840}
\mathrm{GL}_2^2\times U\times \mathbb G_m^{12}.
\tag{2}
$$

In particular the scheme is smooth of relative dimension 23, and the Brent ideal is radical over $\mathbb Z$ and after base change to any field. The Jacobian has rank 61 at every field-valued point. No rank assumptions on any of the 21 matrices are needed.

For equivalence of decompositions use permutations of terms, rescaling the three factors of a term by units with product one, and simultaneous changes

$$
(A_s,B_s,C_s)\longmapsto
(g_1 A_s g_2^{-1},\ g_2 B_s g_3^{-1},\ g_3 C_s g_1^{-1})
\tag{3}
$$

with $g_i\in\mathrm{GL}_2$. Over a nonzero connected commutative ring $R$ with identity, the equivalence classes are in bijection with

$$
\{[L]\in\operatorname{Pic}(R)\mid L\oplus L\simeq R^2\}.
\tag{4}
$$

Thus uniqueness holds over local rings, including nonreduced local rings. We give a connected ring where uniqueness fails under (3) and the indicated rescalings and permutations.

The field input is [de Groote's uniqueness theorem](https://doi.org/10.1016/0304-3975(78)90045-2) for optimal seven-term decompositions. See also [Bläser, Christandl and Zuiddam](https://arxiv.org/pdf/1705.09652#page=5) for use of de Groote's theorem over arbitrary fields. The integral simplex description below is related to [Grochow and Moore's construction](https://arxiv.org/pdf/1612.01527#page=14) and their [question about arbitrary rings](https://arxiv.org/pdf/1708.09398#page=7).

For the issue of distinguishing the dimension of the variety of algorithms from that of the raw factor solutions, see [Li, Bao and Zhang, preprint §3.4](https://arxiv.org/pdf/2303.09754#page=15) and the subsequent clarification in [Li, Zhang and Ke, Remark 5.1](https://arxiv.org/pdf/2310.11686#page=12). The latter gives the dimension 23 at Strassen's solution over $\mathbb C$, accounting for the fourteen independent rescalings. We prove (2) for the full equations, keeping nilpotents throughout the classification.

## The model

Use the lines spanned by $x_1=e_1$, $x_2=e_2$, $x_3=-e_1-e_2$ and put $f_1=e_1^*$, $f_2=e_2^*$, $f_3=0$. Write $P_{ac}$ for projection onto line $a$ along line $c$ when $a\ne c$. For any permutation $(a,b,c)$ we have $P_{ac}=x_a(f_a-f_b)$ since the covector takes values one and zero on $x_a,x_c$ respectively. Then

$$
M=I^{\otimes3}-\sum_{(a,b,c)}P_{ac}\otimes P_{ba}\otimes P_{cb},
\tag{5}
$$

where the sum runs over the six permutations. To prove the formula, expand the sum with factors $x_a(f_a-f_b),x_b(f_b-f_c),x_c(f_c-f_a)$ over all labels, including repetitions which give zero. Each mixed choice of covectors omits some label position and vanishes on summing its $x$ by $\sum x_i=0$. The two other choices give $I^{\otimes3}-M$ since $\sum x_i f_i=I$.

The same formula holds for any triple in $U$. It suffices to check locally, where generators of the first two lines form a basis and a generator of the third has both coordinates units in that basis. Rescaling the basis identifies this triple with the model triple. Simultaneous conjugation preserves $M$.

Over a field every solution of (1) is equivalent to (5) by the field theorem above. We put the minus sign of each of the six terms in its third matrix. Changes of scalar factors are understood as part of the equivalence. In particular precisely one term has invertible matrices, and in each remaining term all three matrices have rank one. The issue over general rings is to control deformations invisible over residue fields.

## The tangent calculation in every characteristic

Work at the model solution over a field. For a nonzero simple tensor $u\otimes v\otimes w$ with factors in the four-dimensional matrix spaces, its space of first variations is

$$
T(u,v,w)=
\{u'\otimes v\otimes w+u\otimes v'\otimes w+u\otimes v\otimes w'\}.
$$

It has dimension ten, by completing each of $u,v,w$ to a basis. The two-dimensional kernel on factor variations consists of infinitesimal rescalings with sum of scalars zero.

We first find the kernel of summation on the direct sum of the seven ten-dimensional spaces. Use the common matrix basis

$$
p_0=I,\qquad p_1=P_{13},\qquad p_2=P_{21},\qquad p_3=P_{32}.
$$

This is a basis even over $\mathbb Z$. In the standard coordinates the last three matrices are $E_{11}-E_{12}, E_{22}, E_{11}+E_{21}$, respectively. Their reverse projections are $p_0-p_i$. In these coordinates the seven centers of the variation spaces, up to signs, are

- $p_0\otimes p_0\otimes p_0$,
- the three even permutations of $p_1\otimes p_2\otimes p_3$,
- the three odd permutations of $w_1\otimes w_2\otimes w_3$ with $w_i=p_i-p_0$.

Denote a coordinate $p_i\otimes p_j\otimes p_k$ by its word $ijk$. The first four variation spaces have disjoint coordinate supports. Each occupies exactly the ten words differing from its center in at most one slot, and any two centers differ in all three. Their sum is thus a 40-dimensional coordinate subspace $S$.

Project the other three spaces modulo $S$. In an odd space with center $w_i\otimes w_j\otimes w_k$ take as basis its center and the nine variations replacing a single $w_a$ by $p_0$ or by one of the two $p_b$ with $b\in\{1,2,3\}\setminus\{a\}$. To see the kernel, consider the following coordinates outside $S$.

1. The three all-distinct nonzero odd words force the three center coefficients to vanish. A replacement by a different nonzero index repeats an index in its all-nonzero word.
2. The nine words obtained from an odd word by replacing one letter by zero force the nine $p_0$-replacement coefficients to vanish. Each pair of distinct nonzero letters at specified positions occurs in just one permutation. A nonzero replacement cannot contribute to such a word. If it preserves a second nonzero slot, that slot's letter already identifies the original odd permutation uniquely, so the changed letter cannot agree with the required odd word.
3. The nine words with a zero and two copies of one nonzero letter each give one relation on two of the remaining eighteen coefficients. For instance $0jj$ receives the common sign $-1$ from replacing the third letter by $p_j$ in the unique odd permutation having $j$ second, and from replacing the second letter by $p_j$ in the unique odd permutation having $j$ third. Every nonzero replacement appears in exactly one such relation, since it duplicates exactly one other letter.

These words are indeed outside $S$. A word with a zero and two equal nonzero letters is at distance at least two from each even permutation, and a word with a zero and a distinct ordered pair from an odd permutation cannot agree with an even permutation in that pair. The three lists account for 21 of the 24 complementary coordinates. The remaining three are $111,222,333$, all zero on the odd spaces. Thus the projected kernel has dimension nine in every characteristic. Since the first four spaces sum directly onto $S$, the kernel of summation on all seven spaces has that same dimension.

The nine independent directions are exactly the changes (3) modulo scalar matrices in each position. Indeed the infinitesimal changes from $g_i=I+\epsilon X_i$, $\epsilon^2=0$, preserve the tensor sum. If each term has zero variation, the identity term forces $X_i-X_{i+1}$ to be scalar, by the description of the kernel for a single simple tensor. Subtracting scalar matrices leaves a common $X$. Then $[X,P_{ac}]$ is proportional to $P_{ac}$ for every projection. The trace of the commutator is zero and the projection has trace one, so each commutator vanishes. Our matrix basis forces $X$ scalar. This gives $3(4-1)=9$ independent variations of terms. Adding the fourteen rescaling directions proves that the full Jacobian kernel on 84 factor entries has dimension 23 and consists entirely of variations from the indicated equivalences.

## Local rigidity without a reducedness assumption

Let $R$ be local with maximal ideal $\mathfrak m$. By the field theorem, after a permutation, lifted basis changes and lifted unit rescalings, a given solution agrees with the model modulo $\mathfrak m$. The lifts exist since a matrix invertible modulo $\mathfrak m$ has unit determinant.

First suppose $R$ is Noetherian. For every $j\ge1$ we can make the solution agree with the model modulo $\mathfrak m^j$, keeping the same order of terms. Indeed, given agreement at order $j$, the factor differences in $\mathfrak m^j/\mathfrak m^{j+1}$ satisfy the linearized equations at the model, since the higher products vanish in this quotient. This is the preceding kernel calculation with coefficients in a residue-field vector space. Hence the differences can be canceled by infinitesimal basis changes and rescalings. Lift the corrections to matrices $I+X_i$ and units $1+u$ with entries of $X_i$ and elements $u$ in $\mathfrak m^j$, choosing the third rescaling in each term to make the product exactly one. These actual equivalences give agreement at order $j+1$.

Write $(A,B,C)$ for the exceptional term after the initial residue normalization. Under all corrections $ABC$ changes by conjugation. Therefore $ABC=I$ modulo every $\mathfrak m^j$, and hence exactly by Krull intersection. Use (3) with $(g_1,g_2,g_3)=(I,A,AB)$ to make this term $(I,I,I)$.

In this normalization, any two solutions related by (3) and unit rescalings preserving the exceptional triple are related on the remaining factors by simultaneous conjugation and unit rescalings. Indeed the three $g_i$ must be proportional by units. This assertion also holds over $R/\mathfrak m^j$. Thus modulo every $\mathfrak m^j$ the six remaining terms of the normalized solution are obtained from the model by simultaneous conjugation and rescalings, with the same labels throughout.

All their factor traces are units, already by reduction. Divide each matrix by its trace. Modulo every $\mathfrak m^j$ the resulting matrices are simultaneous conjugates of the corresponding model projections. The product of the three original traces in each term equals $-1$ modulo every $\mathfrak m^j$. Consequently by Krull intersection that trace product is $-1$ exactly and every equality between labeled projections in the model holds here as well if expressed by simultaneous-conjugation-equivariant matrix identities. In particular repeated labels agree, and for the resulting six matrices $P_{ab}$ we have

$$
P_{ab}^2=P_{ab},\qquad P_{ab}+P_{ba}=I,\qquad
P_{ab}P_{ac}=P_{ac}\quad (a,b,c\text{ distinct}).
\tag{6}
$$

They have trace one and determinant zero. The images of $P_{ab}$ and $P_{ac}$ coincide by the last equality and its reverse. They form a line $L_a$ because these are idempotents of rank one modulo the maximal ideal. The second equality gives complementary lines $L_a,L_b$, and $P_{ab}$ is projection onto $L_a$ along $L_b$. This recovers (5) up to the individual trace factors. It implies genuine equivalence to the model over $R$ by the local basis argument for $U$.

For general local $R$ take the finitely generated $\mathbb Z$-subalgebra generated by the 84 entries of the initially residue-normalized solution, and localize at the contraction of $\mathfrak m$. This Noetherian local ring maps into $R$, contains the solution, and has the same congruence to the integral model modulo its maximal ideal. The preceding argument applies there and the equivalence extends to $R$. This avoids any separation or completeness assumption on $R$.

## Recovering the scheme and the equivalence classes

For arbitrary base ring $R$ the exceptional slot is locally constant on $\operatorname{Spec} R$. In each residue field exactly one slot has invertible factors, so the seven corresponding determinant opens are disjoint and cover the spectrum. They are therefore open and closed. Work on a piece with fixed exceptional slot. Its first two matrices $A,B$ are arbitrary invertible matrices and its third is $(AB)^{-1}$, since $ABC=I$ in every local ring. Normalize as before by $(I,A,AB)$.

The other eighteen traces are units after this normalization. Divide by them. Choose the least remaining slot as the reference and assign it the order $(1,2,3)$ in (5). The other five slots can be assigned the five remaining permutations in $5!$ ways. In every residue field exactly one assignment agrees with the projection pattern. Indeed the reference triple is $(P_{13},P_{21},P_{32})$, determining all three lines as its three images, and all six projections are distinct by their images and kernels.

Each assignment is closed on this piece. To test it in residue fields, form the three reference matrices and their complements in $I$, and require the other trace-normalized matrices to equal their assigned entries among the six. The assignments thus define disjoint open and closed pieces. On each piece the matrix identities for that assignment hold exactly over $R$ by the local result, since the labels must agree with the uniquely determined residue assignment and equality can be checked at all maximal ideals. Thus (6) recovers three global lines in $U$ as images of idempotents. Rank one and complementarity may be checked locally. Each of the six nonexceptional slots has two free unit parameters, its first two traces, with third trace determined by product $-1$.

Conversely, choose the exceptional slot and an assignment, $A,B$ invertible, an ordered triple in $U$, and twelve units. Use the projections of that triple and the six prescribed triples of traces to form the six terms of (5), together with $(I,I,I)$. Undo the change $(I,A,AB)$. This gives exactly the original data back by construction. All operations commute with base change, including the open and closed partitions, and images of idempotents commute with base change since they are direct summands. This proves (2) by the functor of points, with $7\cdot5!=840$ choices. Smoothness follows since the factors are open subschemes of smooth schemes of relative dimensions $8,3,12$ respectively. Their products over $\mathbb Z$ and over any field are reduced.

On a connected base the slot and assignment are single choices. Once the exceptional term is normalized, equivalence reduces to simultaneous changes of basis on the three lines, their permutation and removable unit rescalings. If $R^2=L_1\oplus L_2$, the third line is the graph of an isomorphism $L_1\to L_2$ because it is complementary to both. Thus all three lines have the same class in $\operatorname{Pic}(R)$. A triple with class $[L]$ is carried to the two coordinate summands and diagonal in $L\oplus L$ by using that graph isomorphism. Conversely that triple exists whenever $L\oplus L\simeq R^2$. This proves (4).

For a concrete example take $R=\mathbb R[x,y]/(x^2+y^2-1)$, a domain since $1-x^2$ is not a square in $\mathbb R(x)$. Put

$$
P=\frac12\begin{pmatrix}1+x&y\\y&1-x\end{pmatrix},
\qquad L=\operatorname{im} P .
$$

This is an idempotent of rank one. A quarter turn exchanges its image and kernel, so $L\oplus L\simeq R^2$. But on the unit circle $(x,y)=(\cos t,\sin t)$ its image is spanned by $(\cos(t/2),\sin(t/2))$. A global generator would be a nowhere-zero continuous multiple of this vector on $[0,2\pi]$. Its scalar multiplier would have to change sign between the endpoints, an impossibility. Thus this class and the free class give inequivalent solutions of (1).

As another consequence, over a finite field of order $q$ the number of ordered factor solutions is

$$
840\,|\mathrm{GL}_2(\mathbb F_q)|^2(q+1)q(q-1)(q-1)^{12}.
$$

The middle factors count the ordered triples of distinct projective points. Over $\mathbb F_q[t]/(t^h)$, $h\ge1$, multiply that number by $q^{23(h-1)}$. Each field point lies in a product of standard affine charts in (2), open in affine 23-space. Every lift stays in that chart, where each coordinate has $q^{h-1}$ lifts.

## A positive gap at minimum rank

[Li, Bao and Zhang, preprint Question 3.23(2)](https://arxiv.org/pdf/2303.09754#page=15) ask whether the gaps between Jacobian upper bounds and symmetry lower bounds vanish at minimum rank. In the rectangular format $(2,2,3)$, the answer is negative even for the strongest of their three bounds. We exhibit a length-eleven solution with finite algorithm stabilizer and the weak D-property whose actual local dimension in the raw factor variables is at least 41. The bound in [their equation (3.16)](https://arxiv.org/pdf/2303.09754#page=14), reading the third squared dimension as $p^2$ in place of the printed $q^2$, is

$$
2^2+2^2+3^2+2\cdot11-3=36 .
$$

Hence the gap from Jacobian nullity is at least five. This example does not address the restriction to square matrix products.

Work over $\mathbb C$. By [Alekseyev's lower bound](https://doi.org/10.1016/0196-6774(85)90019-7) the tensor rank is at least eleven, using cyclic permutation of the three spaces. To attain it, write the third space as a plane $W$ plus a line $D$ in $\mathbb C^3$. Use the model (5) for the plane and the four coordinate terms

$$
(E_{ij},\ E_{j3},\ E_{3i}),\qquad 1\le i,j\le2
$$

for the line, initially taking $W$ as the first two coordinates and $D$ as the third. In (5) put each minus sign on the third matrix. Factors are extended by zero on the complementary block as appropriate. Use $s$ for the term of (5) indexed by $(1,3,2)$ and $t$ for the coordinate term $(i,j)=(1,1)$. They have $A_s=A_t=P_{12}=E_{11}$. Whenever $A_t=\alpha A_s$, $\alpha\ne0$, the change

$$
B_s\longmapsto B_s+\lambda B_t,\qquad
C_t\longmapsto C_t-(\lambda/\alpha)C_s
\tag{7}
$$

preserves the tensor sum by cancellation. Take $\alpha=\lambda=1$ for the indicated point $q$.

The algorithm stabilizer means the group preserving the unordered individual simple tensors, with the sandwich action taken projectively. It is finite. It suffices to check the subgroup fixing every term individually under the sandwich action, since the permutations of terms and permitted permutations of slots contribute finite groups. Fixing a simple tensor preserves the line of each matrix. The exceptional first factor $I$ forces $g_1,g_2$ proportional, and the six first projections then force the common matrix to preserve three distinct lines, so it is scalar. The exceptional second and third matrices, projection from $\mathbb C^3$ onto $W$ in the chosen coordinates and inclusion back into $\mathbb C^3$, force $g_3$ to preserve $W,D$ and act by a scalar on $W$. The mixed second factor in (7) is nonzero on each summand, forcing the two scalars of $g_3$ to agree. Thus the projective kernel is trivial.

We also verify the [weak D-property of Definition 3.20](https://arxiv.org/pdf/2303.09754#page=13). In each slot there is a basis selected from the factors that splits by rows, so in particular separates the first row from all others under row vectorization. In slot one use the four coordinate factors. In each plane block the two projections with a given image $\langle e_i\rangle$, $i=1,2$, form a basis of row $i$ restricted to that block because their kernels differ. The altered $B_s$ originally had image $\langle x_3\rangle$, so those row bases remain available in slot two, along with both coordinate directions in column three. In slot three all plane factors are untouched, and after the change to $C_t$ both row-three coordinate vectors still occur among the remaining coordinate terms.

To prove the dimension assertion use a family through $q$.

- Allow $W,D$ to vary as an ordered complementary pair. This gives four parameters, using the usual graph charts for a plane and a line near the coordinate pair. Fix the bases supplied by these charts.
- Allow the plane solution to vary in its 23-dimensional chart from (2), with the same ordering. In particular $A_s$ remains nonzero of rank one.
- For the line solution use first a family of dimension twelve with $A_t=E_{11}$. In coordinates of the line write its second and third factors as columns $u_{ij}$ and rows $v_{ij}$ of length two. Choose them near $e_j,e_i^*$ so that the four $u_{ij}\otimes v_{ij}$ form a basis. The four first factors are then determined uniquely by (1) for format $(2,2,1)$, by changing this basis and using the dual basis in the first slot. To keep $A_t=E_{11}$ it suffices that the coefficient at $e_1\otimes e_1^*$ in each basis tensor is one for $t$ and zero for the others. Impose
  $$
  (u_{11})_1(v_{11})_1=1,\qquad
  (u_{12})_1=(v_{21})_1=(u_{22})_1=0 .
  $$
  These conditions remove exactly four of the sixteen parameters on this chart.
- Apply a sandwich transformation to the line solution alone carrying $E_{11}$ to $A_s$ in the first slot. Choose it rationally and regularly on a neighborhood of the indicated point, equal to the identity there at the model. Indeed factor $A_s$ using its first column and its first row divided by the upper left entry, then complete that column and row with the second coordinate column and row to the two invertible matrices on either side. Independently rescale the first factor of $t$ by $\alpha$ and its second by $\alpha^{-1}$. Now use (7) with parameter $\lambda$.

These $4+23+12+1+1=41$ parameters can be recovered. The exceptional plane term recovers $W$ as the image of its third factor and $D$ as the kernel of its second. Restricting $B_s$ to $D$ recovers $\lambda$ by comparison with $B_t$, and comparing the two first factors gives $\alpha$. Reverse (7), recover the plane solution and hence the chosen sandwich transformation, and undo the changes to the line solution. The recovery is rational and defined near $q$ by using entries nonzero there. Consequently the family has image closure of dimension 41 through $q$. The local dimension there is at least 41 and is bounded above by Jacobian nullity, proving the claimed gap.
