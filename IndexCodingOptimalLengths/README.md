# Vector linear index coding at rate three with arbitrary optimal block lengths

For a finite side-information digraph $G$ and a field $k$, write $L_l(G)$ for the minimum length of a linear broadcast when each message is a vector in $k^l$. Receiver $i$ requests message $i$ and knows the messages $j$ on outgoing arcs $i\to j$. Equivalently $L_l(G)$ is the least rank of a fitting block matrix with diagonal blocks $I_l$ and zero blocks on all missing off-diagonal arcs. Indeed a rank factorization gives a broadcast of the basis rows followed by receiver combinations and subtraction of known messages. Conversely, for any linear broadcast permitting recovery, each requested coordinate vanishes on the common kernel of the broadcast and that receiver's known coordinates. It is therefore a linear combination of them, giving fitting rows from the broadcast alone after moving the known terms to the other side.

**Theorem.** For every additive submonoid $S\subseteq\mathbb Z_{\ge0}$ there exists a single digraph with an independent triple such that over every field
$$
L_l(G)=3l+\mathbf 1_{\{l\notin S\}}\qquad(l\ge1).
$$
Furthermore, for each fixed field it is undecidable whether the vector linear rate three is attained, even under the promise of this formula with the positive attaining set either empty or cofinite. The reduction has the same alternative over all fields.

Thus an independent-set lower bound can give the exact asymptotic rate without being attained at any finite block length. The optimal asymptotic rate remains three even allowing nonlinear broadcasts over any finite field. Indeed fixing all other messages leaves the three independent receivers with no side information about their three messages, so the restricted broadcast must distinguish all triples.

The directed zero pattern matters here. For the related fractional Haemers bound on undirected graphs see Bukh and Cox, [On a fractional version of Haemers' bound](https://arxiv.org/abs/1802.00476). We prove a result for directed side information.

## 1. A directed incidence construction

An arbitrary zero requirement from one vertex to another means omitting the corresponding arc. Include every off-diagonal arc not expressly omitted. Start with three anchor vertices with all six arcs between them absent. Use the order $l$ identity $I$ throughout.

At rank $3l$, the identity submatrix on the anchors forces every other block to be the product of its row at the anchor columns and its column at the anchor rows, by the Schur complement. Thus each vertex carries a row $R$ of three blocks and a column $C$ of three blocks, with $RC=I$. For anchors these are the coordinate rows and columns. We specify two types of additional vertices.

* A row vertex in chart $i$ is constrained to have its column supported only at $i$, by zeros from the other two anchors. Thus its row has invertible block $i$. We may normalize that block to $I$, so the column becomes the coordinate column. We may force other row coordinates to zero by zeros to anchors.
* A column vertex in chart $i$ uses the dual rule. Its column block $i$ can be normalized to $I$ and its row to the coordinate row. We may instead normalize to $-I$ with the opposite row sign.

Indeed left multiplication of any vertex row by an invertible matrix and right multiplication of its column by the inverse preserve all requirements. From now on a displayed row or column is a fresh vertex of the corresponding type unless declared reused. All incidence requirements are directed zeros from row vertices to column vertices. The unmentioned halves of the vertices have no further restrictions. Columns are written as lists of blocks in top-to-bottom order.

## 2. Fixing a common coordinate system

Use two column vertices
$$
A=(I,0,-U),\qquad B=(0,I,-V)
$$
in charts one and two, with free last blocks. Use three row vertices, one in each chart, each incident to both columns. Such rows have form $(CU,CV,C)$. The first and second charts force $U,V$ invertible. Change the common ambient basis by multiplying all rows on the right by $\operatorname{diag}(U^{-1},V^{-1},I)$ and all columns on the left by its inverse. Renormalize the anchors and individual vertices in their charts. This preserves the zero and identity requirements, and now $A=(I,0,-I)$ and $B=(0,I,-I)$. The third-chart row of the frame is $(I,I,I)$.

A column in chart one with third block zero incident to this frame row is
$$
D=(I,-I,0).
$$
Conversely a row in chart one with third coordinate zero incident to $D$ is $F=(I,I,0)$. These constants use only the graph constraints. They also give a consistent choice of frame in every dimension over every field.

## 3. Directed product and subtraction

Represent each named matrix $X$ by a chart-three row incident to $D$. Its form is $(X,X,I)$. Use two columns
$$
A_X=(I,0,-X),\qquad B_X=(0,I,-X)
$$
in charts one and two, imposing the indicated zero coordinates and incidences with the variable row. Thus any row in chart three can receive $X$ in its first or second coordinate by incidence with $A_X$ or $B_X$. To impose $X=I$ require incidence of its variable row with $A$. To impose $X=0$ one may force a zero first coordinate. Equalities use a row for one variable incident to the first column for the other.

* For $XY=Z$ make a column in chart two normalized to $-I$ there, with third block zero. Incidence with a fresh row $(I,Y,I)$ forces the column to be $(Y,-I,0)$. Here the first coordinate of the fresh row uses $A$. Require incidence with a fresh row $(X,Z,I)$ to impose the product.
* For $X-Y=Z$ take a column in chart one incident to $F$ and to a fresh row $(Z,0,I)$. Its form is $(I,-I,-Z)$. Require incidence with a fresh row $(X,Y,I)$.

Thus any finite list of noncommutative polynomial equations over the integers can be imposed. Addition is expressible via subtraction. Introduce named intermediate results for every operation. All incidences except tests of the final residuals can be satisfied by evaluation at arbitrary inputs.

## 4. One extra broadcast symbol

Suppose for every $l$ the input system admits assignments with each residual of rank at most a fixed $c\ge1$. Write each residual as a sum of $c$ fresh variables using exact gates and test these variables individually for zero. Use a distinct fresh row $(X,0,I)$ and private column $(I,0,0)$ for each such test $X$, omitting the arc from that row vertex to its private column vertex. The row receives its first coordinate via $A_X$ and the column is in chart one with other coordinates zero. At rank $3l$ this gives precisely the intended zero tests. Thus the fitting rank equals $3l$ if and only if the original equations have an exact solution.

In an approximate assignment choose the summands of each residual to have rank at most one. Form the rank-at-most-$3l$ matrix of all row-column products as above. The only errors are the private tests. Write each needed correction as a column times a row. Stack the columns on the distinct test row vertices and concatenate the rows on the private column vertices, with zero elsewhere. Add the single resulting outer product to the fitting candidate. All cross-test arcs are present, and no diagonal is touched since row and column vertices are disjoint. This proves the upper bound $3l+1$.


## 5. Which block lengths can be optimal?

The polynomial systems required here are given in Section 2 of [Fractional minimal rank three with arbitrary attainment sets](../FractionalRankThreeSpectra/README.md). We state the precise dependencies.

* For $S\ne\{0\}$ take the matrix-unit equations for the finite list of positive generators of $S$, requiring orthogonal systems whose diagonal units sum to the identity. Each system contributes a dimension multiple of its order, and every such sum is realizable. Repeating one generator's system as often as possible and padding with zero gives uniformly bounded residual ranks.
* For $S=\{0\}$ take invertible $A,B,T$ with $A^2=B^3$, $TA=BT$ and $AB-BA$ invertible. The proof in [the uniform nonattainment construction](../UniversalUnattainedRank/README.md), Sections 1 and 2, excludes positive-dimensional solutions and supplies approximations of residual ranks at most eight in multiples of six. Zero padding to arbitrary sizes gives a bound of thirteen. Inverses are imposed by variables and both multiplication equations.
* For undecidability use the equations in Sections 1–3 of [the finite quotient reduction](../UndecidableInnerRankAttainment/README.md). Exact solutions exist eventually in every size if the input finitely presented group has a nontrivial finite quotient, and never in positive size otherwise. The same approximation bound of thirteen applies. Deciding which alternative occurs would contradict Bridson and Wilton, [The triviality problem for profinite completions](https://arxiv.org/abs/1401.2273).

All constructions of the digraph are finite and use only the equations and the supplied error bound. The independent triple gives the lower bound $3l$ and Section 4 gives the matching formula. $\square$

In particular these same digraphs also have acyclic induced subgraphs of maximum order exactly three. Indeed a topological ordering of an acyclic induced subgraph gives a block triangular submatrix with identity diagonal, so its order times $l$ is bounded by $3l+1$ for every $l$. Hence the order is at most three.
