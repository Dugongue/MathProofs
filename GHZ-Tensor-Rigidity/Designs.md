# Graph isomorphism inside one rank profile

Use the [network conventions](README.md). A four-group triple design of type $m^4$ and index $m$ has four groups of $m$ points. Each triple meets three groups and each pair from different groups lies in exactly $m$ triples. Here triples are distinct.

**Theorem.** Fix an integer $q\ge2$ for all edge dimensions. To each simple graph $G$ on $n\ge3$ vertices one can assign such a design $\mathcal D(G)$ with $m=12n+2$. Graph isomorphism is equivalent to local GL isomorphism of the associated tensors allowing an arbitrary permutation of the sites. At each fixed $n$ all these tensors have the same cut ranks under the given labelling, equal local dimensions and the same ordinary, border and asymptotic tensor ranks over every field. The latter three ranks are all $q^{2m^3}$.

Thus the problem specified by the block lists is GI-complete. The dense tensors can be exponentially larger than the lists. The complexity statement concerns the list representation. General design isomorphism has a long history, including [M. J. and C. J. Colbourn, *The complexity of combinatorial isomorphism problems*](https://doi.org/10.1016/S0167-5060(08)70859-8).

## Construction

Put $N=6n+1$, so $m=2N$. Form the symmetric zero-one matrix $A$ of size $N$ by padding the following $3n$ square matrix with zero rows and columns. Here $J$ is all ones and $P$ is the adjacency matrix of $G$.

$$
\begin{pmatrix}
P&I&J\\
I&I&0\\
J&0&0
\end{pmatrix}
$$

Put $B_{ij}=1-2A_{ij}$. In each of the four groups $X,Y,Z,W$ label the points by $[N]\times\{+1,-1\}$. For a triple from $X,Y,Z$ with points $(i,\sigma),(j,\tau),(k,\upsilon)$ include the triple exactly when

$$
\sigma\tau\upsilon=B_{ij}.
$$

For each other choice of three groups require that the product of signs be $+1$. These signs are **integer labels**, including when the tensor field has characteristic two.

Each cross pair has $N$ completions in each of the other two groups. Each group triple contributes $m^3/2$ blocks. A graph isomorphism applied to each of the three active index blocks on both axes preserves the construction.

## Recovery without marked groups

By [edge recovery](Recovery.md) a tensor isomorphism induces a hypergraph isomorphism. Conversely every hypergraph isomorphism induces a tensor isomorphism by reindexing the edge factors at each site.

Zero pair codegrees recover the groups. On each choice of three groups write the incidence array with entries $+1$ on blocks and $-1$ elsewhere. In each direction classify the slices obtained by fixing one point, identifying two slices if equal up to an overall sign. On an ordinary group triple there is one class in each direction. On $XYZ$ there is just one class in the $Z$ direction and more than one in each other direction. Indeed the classes along $X$ are the rows of $B$ up to sign, and similarly for $Y$. Padding supplies a common $+1$ coordinate, excluding opposite base rows or columns, and the active rows are nonconstant. Thus $XYZ$ and $Z$ are intrinsic. Exchanging $X,Y$ transposes the symmetric matrix.

On each of $X,Y$ the unique largest class is the padded class, since $N-3n>3n$ and no active row or column is zero in $A$. Take a fixed point in $Z$ and let $S_{xy}$ be its signed incidence matrix. Choose $r,c$ in the two largest classes. Then

$$
S_{xy} S_{xc} S_{ry} S_{rc}=B_{ij}
$$

for $x=(i,\sigma)$ and $y=(j,\tau)$. All point signs cancel, and the padding entries equal one. This recovers $B$ with every row and column duplicated. Halve each identical-row class and each identical-column class, retaining multiplicities. This operation is well defined up to independent permutations since every distinct type retains a representative. Recover $A$ and remove the zero padding.

In the bipartite graph of the remaining matrix the first row and column blocks have degrees at least $n+1$, the second have degree two and the third degree $n$. The paths with degree pattern high, two, two, high pair the first row $i$ with exactly the first column $i$. Thus the high-degree submatrix recovers $P$ up to simultaneous permutation, even for graphs with isolates. This proves reflection.

There are $4m$ points and $2m^3$ blocks. In the other direction, block-list isomorphism reduces to ordinary GI by the bipartite incidence graph. Point degrees are $3m^2/2$ and block degrees are three, so the sides are intrinsic here. The restriction $n\ge3$ costs nothing since adding three isolated vertices to both graphs preserves and reflects isomorphism.

## Indistinguishable ranks

For any cut, each crossing triple contributes exactly two separated cross-group pairs counted with incidence. Thus its number of crossing triples is $m/2$ times the number of separated pairs from different groups. The cut rank is $q$ to that power. This fixes every cut independently of $P$.

The cut $XY\mid ZW$ meets every triple. Its rank $q^{2m^3}$ bounds border rank from below by closedness of the matrix rank conditions. Expanding all the edge sums gives exactly that many simple tensors. The argument persists under every grouped tensor power, giving the assertion about asymptotic rank. This proves the four-group rank equality directly in the setting of [Henry, v2, Theorem 2](https://zenodo.org/records/25858620).

There are at least $2^{\binom n2}/n!$ distinct orbits at these same ranks. Even allowing a one-way [catalytic degeneration](Degeneration.md) after choosing the site identification gives exactly the same graph comparison. For each identification the local ranks agree, and the catalyst is attached with the same labels on both sides.
