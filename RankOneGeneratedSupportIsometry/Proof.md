# A support-preserving isometry of a rank-one generated code that does not extend

## Theorem

For every prime power $q>2$ there is a $(2q+4)$-dimensional subspace of $(q+4)\times(q+4)$ matrices over $k=\mathbb F_q$, with a basis of rank-one matrices and full row and column support, admitting a linear automorphism $\phi$ with
$$
 \operatorname{rowsp}\phi(M)=\operatorname{rowsp}M,\qquad
 \operatorname{colsp}\phi(M)=\operatorname{colsp}M
$$
for every codeword $M$, which has no extension to a linear rank isometry of the ambient matrix space.

This gives a negative answer to [Gorla and Salizzoni, *MacWilliams' Extension Theorem for rank-metric codes*, Question 2.10](https://arxiv.org/pdf/2304.13341#page=6) over every nonbinary finite field. Their Property 1 holds here with both auxiliary transformations equal to the identity. Over the binary field their Proposition 2.7 gives the positive answer.

## Construction

Split the left vector space as $U\oplus P$ and the right one as $V\oplus Q$, where $U,V$ have dimension $q+2$ and $P,Q$ have dimension two. Put $t=q+1$. Choose circuits
$$
 (u_1,u_2,a_1,\ldots,a_t)\subset U,\qquad
 (v_1,v_2,b_1,\ldots,b_t)\subset V.
$$
Here a circuit is a minimally dependent list. One can take a basis followed by its sum in each space. Choose nonzero representatives $p_1,\ldots,p_t$ of all lines in $P$ and $z_1,\ldots,z_t$ of all lines in $Q$.

Take the code spanned by the following rank-one matrices, writing all factors as columns:
$$
 C_i=u_i v_i^{\mathsf T}\quad(i=1,2),\qquad
 A_j=a_j z_j^{\mathsf T},\qquad
 B_j=p_j b_j^{\mathsf T}\quad(1\le j\le t).
$$
These three families occupy separate blocks. Within each family at least one list of factors is independent, so the matrices form a basis. The factors span their entire respective spaces. Choose $\lambda\in k^\times\setminus\{1\}$. Define $\phi$ to multiply $C_2$ by $\lambda$ and fix all other basis elements.

## Preservation for every word

For any column $x$ on the right, at least one $z_j^{\mathsf T}x$ vanishes. Indeed the restriction of the corresponding functional to the plane $Q$ kills a line. Thus in the $U$-component of $Mx$ the potentially contributing vectors form a proper subset of the left circuit. They are independent. Rescaling the coefficient of $u_2$ cannot change whether their sum vanishes. The $P$-component is untouched. Consequently
$$
 Mx=0\quad\Longleftrightarrow\quad\phi(M)x=0.
$$
For any column $y$ on the left, some $p_j^{\mathsf T}y$ likewise vanishes. The same argument using the right circuit gives
$$
 M^{\mathsf T}y=0\quad\Longleftrightarrow\quad\phi(M)^{\mathsf T}y=0.
$$
Taking annihilators proves both support equalities. In particular $\phi$ preserves rank and, by linearity, rank distance.

## Obstruction to extension

Every linear rank isometry of the square ambient space has the form $M\mapsto LMR^{\mathsf T}$ or $M\mapsto LM^{\mathsf T}R^{\mathsf T}$ for invertible $L,R$. For completeness, a subspace of rank at most one has either a common left line or a common right line, since two rank-one matrices with independent factors on both sides have sum of rank two. Indeed, if two left lines differ, their right lines coincide and every third nonzero member must have that same right line. The maximal such subspaces therefore form two families. Distinct members of a family meet trivially while opposite members meet in a line. An isometry preserves the families or interchanges them. After possibly transposing, the images of the matrix units have the form $c_{ij}l_i r_j^{\mathsf T}$ for two bases and nonzero $c_{ij}$, by intersections and surjectivity. The all-ones matrix has rank one, so $(c_{ij})$ has rank one. Absorbing its factors into the bases proves the assertion.

In the first case, the image of every indicated generator being proportional to itself forces $L$ and $R$ to preserve all the lines in their respective circuits. A linear transformation preserving each line of a circuit acts by a single scalar on its span. Apply it to the unique relation, whose coefficients are all nonzero. Hence the two distinguished matrices $C_1,C_2$ must be scaled by the same product of scalars, a contradiction.

In the transposed case, fixing the $A_j$ forces the lines of $Lz_j$ to be those of $a_j$. The former lie in a plane while the latter are $q+1$ independent lines. This is impossible.

## Why this depends on the field

The proof uses the full set of rational lines of a plane. Over any proper field extension there is a functional nonzero on every $z_j$ and also nonzero on both $v_1,v_2$. Choose such an $x$ and use just the $C_i,A_j$, dividing the left circuit relation coefficients by the corresponding nonzero evaluations. Then $Mx=0$ but $\phi(M)x\ne0$. Hence equality of the individual row spaces need not survive scalar extension.

## Size of the obstruction

More generally choose $h\ge2$ distinguished generators in place of two. Increase $U,V$ to dimension $q+h$, and use circuits $(u_1,\ldots,u_h,a_1,\ldots,a_t)$ and $(v_1,\ldots,v_h,b_1,\ldots,b_t)$. The same argument gives $h$ independent nonzero scaling parameters for the $C_i$, fixing all $A_j,B_j$. This yields a subgroup $(k^\times)^h$ of the support-preserving automorphism group. Its intersection with the extendable isometries is exactly the diagonal subgroup. Necessity follows from the two circuits and the transpose obstruction. For sufficiency, take $L$ equal to $cI$ on $U$ and the identity on $P$, and take $R$ equal to the identity on $V$ and $c^{-1}I$ on $Q$. Thus the subgroup exhibits $(q-1)^{h-1}$ distinct cosets modulo extendable isometries.
