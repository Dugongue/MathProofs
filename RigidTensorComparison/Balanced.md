# Hidden decompositions in equal dimensions

**Theorem.** Fix $c\ge2$, put $r=n+c$ and assume $n\ge2c+2$. Over any field, the following class of $n\times n\times n$ tensors is recognizable in polynomially many field operations and equality tests. Membership means that over an algebraic closure there is a presentation
$$
T=\sum_{i=1}^r x_i\otimes y_i\otimes z_i
$$
in which any $n$ vectors from each of the three lists are independent. Call this property full spark. For a source in this class, prescribed-determinant comparison against arbitrary targets reduces to one ordinary TI pair over the ground field with the same polynomial cost bound. Over represented finite fields the decision itself is deterministic polynomial time. The same statements hold for $c=1$ with the distinct-weight condition below.

The input gives no factors. The proof uses minor spaces in the tradition of compound-matrix methods for canonical polyadic decomposition, including [Domanov and De Lathauwer](https://arxiv.org/abs/1501.07251). We give the argument over arbitrary fields including the label descent and comparison steps.

## Contraction points

Let the spaces be $V,W,L$. Write $s=c+1$ and $k=s+1$. On $V^*$ take the degree $k$ forms given by the $k$-row $k$-column minors of the contracted matrix $T(h)$. Assume first that the displayed presentation exists. By expansion these forms span precisely the squarefree products $x_I=\prod_{i\in I}x_i$ for $|I|=k$. Indeed their coefficient columns are
$$
\left(\bigwedge_{i\in I}y_i\right)\otimes\left(\bigwedge_{i\in I}z_i\right).
$$
Put the first $n$ columns of $Y$ in identity form and project to a coordinate $k$-set $B$ in that factor. Only subsets of $B$ together with the $c$ extra indices can contribute. The corresponding $Z$ vectors are independent since $k+c\le n$, hence so are their different $k$-wedges. Every relevant $Y$ minor is nonzero by completing with the remaining basis columns. This kills every coefficient in a relation, proving the span assertion.

For each $s$-set $J$ let $h_J$ be a nonzero covector annihilating the $n-1$ columns indexed by the complement. It is unique up to scale, nonzero on every column in $J$. The $x_J$ form a basis of $\operatorname{Sym}^s V$ by evaluation at these points and the dimension $\binom{n+s-1}s=\binom rs$. In degree $k$, modulo the minor span, $x_J V$ has dimension at most one because it kills multiplication by the $n-1$ complementary columns. Together these spaces span the quotient. Evaluation at the $h_J$ annihilates the minors and separates these spaces since $x_J x_j$ for $j\in J$ evaluates nontrivially only at $h_J$. Thus the evaluations form a basis of the dual quotient.

Set $U=(\operatorname{Sym}^s V)^*$. Embed this dual quotient into $U\otimes V^*$ by dualizing polynomial multiplication. Its image is
$$
H=\langle \operatorname{ev}^{s}_{h_J}\otimes h_J:|J|=s\rangle.
$$
The first factors are a basis and the second factors pairwise nonproportional. Therefore the algebra of $X\in\operatorname{End}(U)$ with $(X\otimes I)H\subset H$ is exactly diagonal in that basis. This argument uses no division by factorials.

## Recognition from the tensor

Construct $H$ and the algebra by the indicated linear equations. Require dimension $\binom rs$ for both, commutativity and étaleness for the algebra. Use its universal primitive projector on $H$ to recover the second line in each projected tensor, checking dimension one and rank one. All operations on geometric labels are as in [Algebra](Algebra.md).

On both sides of $T(h_J)$ take the image spaces. In the promised case they are the spans of the $y_i$ and of the $z_i$ for $i\in J$, since all $s$ coefficients are nonzero and the two sublists independent. For every pair of contraction labels intersect their image spaces separately on the two sides. Keep both lines when both intersections have dimension one. Since $2s\le n$, the intersections are precisely the spans on the common indices. Every singleton occurs by choosing two $s$-sets with that intersection. Discard repeated pairs of projective lines by normalized coordinates.

Require exactly $r$ resulting pairs. Choose normalized vectors $y_i,z_i$ on those lines and require independence of the $r$ products $y_i\otimes z_i$ and containment of all slices in their span. Independence in the promised case follows by applying the covector dual to a chosen basis column of $Y$, leaving only this index and at most $c$ extras, with independent $Z$ vectors. Vary the chosen basis to cover all indices.

Explicitly, if the pair algebra is $D$, the map
$$
D\longrightarrow W\otimes L,\qquad u\longmapsto\operatorname{Tr}_{D/K}(u\,y\otimes z)
$$
is the column map after splitting. Its unique inverse on its image recovers all $x_i$ as a single vector over $D$. Check full spark of each array by the complementary $c$-column test in [Configurations](Configurations.md), using ordered distinct tuples of labels. These final tests certify a presentation, proving sufficiency as well as necessity. The entire construction is intrinsic up to rescaling terms and reordering them. In particular any promised presentation gives the same unordered list of rank-one tensors. The polynomial exponent may depend on $c$.

## Comparison and the one-relation case

For $c\ge2$ use the degree one Gale points of the first list. Their dimension as vectors is $c$ and every $c$ are independent. All three original lists contain frames. Apply [the frame comparison](Configurations.md) and [the determinant algebra](Algebra.md). The tests are invariant, so a target failing recognition cannot match.

For $c=1$ each list is a frame. Normalize representatives in each list so their sum is zero, by multiplying by the coordinates of the unique relation. These coordinates are nonzero and the normalization is unique up to one common scalar per list. Over $K$ the relation is the kernel line of the column map expressed by the trace as above. Express $T$ in the resulting product vectors with coefficients $\lambda_i$. They are unique by independence on two sites, nonzero, and defined up to common scale. Require the $\lambda_i$ pairwise distinct. A comparison permutes the weights up to common scale. One matched pair therefore determines a candidate scale and hence the full permutation. Use the same matching and deduplication procedure on pairs of labels in place of pairs of Gale frames. This proves the asserted extension.

## Examples and infinitesimal stabilizers

For every fixed finite field and every allowed $n,c$ with $c\ge2$, take the $r$ conjugates of a field generator of degree $r$. Use $(1,t,\ldots,t^{n-1})$ in each slot at each conjugate and sum. The tensor descends and all required minors are Vandermonde determinants.

In fact for every promised presentation any infinitesimal stabilizer is scalar at each site. To verify this, work over the algebraic closure with dual numbers. The first action preserves the span of the contraction minors by change of bases. Thus a moved point $h_J+\epsilon u$ must still annihilate $x_J x_i$ for every $i$ outside $J$. Since $x_J(h_J)\ne0$, this forces $u$ to annihilate all complementary columns, hence $u$ is proportional to $h_J$. These contraction points include the dual basis lines of any $n$ chosen columns, as well as a line supported on each pair of dual basis indices with both coordinates nonzero. For the latter annihilate the other $n-2$ columns and one extra column. A diagonal operator preserving all these lines is scalar. Cycling the sites proves the claim. The scalar sum must vanish. Thus the pair transfers are scalar even though the comparison may permute the hidden terms.
