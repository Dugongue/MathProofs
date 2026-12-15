# Symmetric border rank of weighted permutation cubics

Work over $\mathbb C$. For a matrix $X=(x_{ij})$ of nine independent variables and six nonzero coefficients define
$$
 F_c=\sum_{\pi\in S_3}c_\pi\prod_i x_{i,\pi(i)},\qquad
 \rho(c)=\frac{\prod_{\pi\ {\rm even}}c_\pi}{\prod_{\pi\ {\rm odd}}c_\pi}.
$$
The Waring rank is the minimum number of cubes of linear forms summing to a form. Symmetric border rank uses the closure of these sums. This problem concerns the symmetric polarization on a nine-dimensional space. Keeping the rows as separate input spaces gives a different tensor of format $3\times3\times3$.

**Theorem.** The following conditions are equivalent.

* The symmetric border rank of $F_c$ is at most sixteen.
* The Waring rank of $F_c$ is at most sixteen.
* $\rho(c)=1$.
* A nonzero scalar and invertible individual rescalings of the nine variables carry the permanent to $F_c$.

When these conditions hold both ranks equal sixteen. Otherwise both are at least seventeen. In particular the permanent and determinant lie on opposite sides of this threshold.

## 1. An incidence test for border rank

Let $T=\mathbb C[y_{ij}]$ act by differentiation with $y_{ij}=\partial_{x_{ij}}$. Use the perfect pairing between forms of equal degree and operators of that degree. Write $F^\perp$ for the ideal of operators annihilating $F$.

For $r=15,16$ let $\mathcal G_r$ be the closure of pairs $(I_2,I_3)$ of spaces of quadrics and cubics vanishing on the same $r$ distinct projective points in the space of linear forms, with both spaces of codimension $r$. This is a closed subvariety of a product of Grassmannians. The independence requirement holds on a dense open set. Indeed powers of linear forms span in each degree by polarization, so successive choices can achieve independence in each degree separately. The two open conditions intersect by irreducibility.

A cubic $F$ has symmetric border rank at most $r$ exactly when a pair in $\mathcal G_r$ satisfies
$$
 I_2\subset (F^\perp)_2,\quad T_1 I_2\subset I_3,\quad
 I_3\subset (F^\perp)_3,\quad \dim(T_1 I_2)^\perp\ge r. \tag{1}
$$
Indeed on actual configurations $I_3^\perp$ is the span of the cubes by evaluation. Multiplication gives the middle containment and hence the dimension bound. The first containment follows from the next two by perfect pairing in degree one. These conditions are closed and projection to the space of cubics is closed by projectivity. This proves necessity since sums from general configurations are dense among sums. Conversely the spaces $I_3^\perp$ form a vector bundle over the irreducible closure. The preimage of the dense configuration locus is dense by local triviality. Its image consists of sums of at most $r$ cubes, giving the converse by continuity.

For the lower bounds only the necessary conditions (1) will be used. No sufficiency of an arbitrary truncated ideal or its saturation is assumed.

## 2. Reducing the problem to holes

Give $y_{ij}$ the row and column weights $(e_i,e_j)$ under independent row and column scalings. All terms of $F_c$ have the same weight, so its apolar ideal is invariant. Each quadratic weight consists of a row multiset of size two and a column multiset of size two. The corresponding piece of $(F_c^\perp)_2$ is a single line.

* With either index repeated the only monomial is apolar.
* With two different rows and two different columns there are two matchings of that rectangle. Both monomials differentiate $F_c$ to nonzero multiples of the same remaining variable. Their kernel is one line.

There are $6\cdot6=36$ lines and $\dim T_2=45$. After degenerating by row and column scalings we may assume $I_2$ is a sum of these lines. Indeed choose integer row and column exponents separating all quadratic weights, possible by avoiding finitely many proper hyperplanes. Order the lines by exponent, use an echelon basis and let the scaling parameter tend to zero after dividing each basis vector by the power of its leading term. The limits are the distinct pivot lines. The cubic subspace may be carried along by compactness. All inclusions in (1) persist since scaling preserves the apolar ideal.

At $r=16$ the omitted apolar lines, called holes, number $36-(45-16)=7$. Write $h=\dim(T_1 I_2)^\perp$. We will prove
$$
 h\le16,\qquad h=16\ \Longrightarrow\ \rho(c)=1. \tag{2}
$$
The equality cases will also exclude $r=15$ by adding one carefully chosen hole.

## 3. Counting the cubic coefficients

Represent the nine variables as cells. Let $s$ count square holes, marking the corresponding cells. Let $a,b$ count holes given by horizontal and vertical sides, respectively, each joining two cells on a line. Put $n=a+b$. Let $d$ count holes in rectangles with distinct rows and columns. Thus $s+n+d=7$. In the counts below all sides refer to holes.

A cubic belongs to $(T_1 I_2)^\perp$ when every first derivative annihilates $I_2$ under the pairing. Use coefficients in the basis $x^\alpha/\alpha!$ so that differentiation simply removes one factor. An unomitted square or side kills each coefficient containing it. An unomitted rectangle imposes a nonzero proportionality on coefficients formed by multiplying either matching by a fixed third variable. The ratio is that of the coefficients of $F_c$ obtained by completing the two matchings with the missing row and column. These conditions separate by the multisets of row and column indices. Denote their multiplicity types by $3,21,111$.

* Type $(3,3)$ contributes $s$. Types $(3,21)$ and its transpose contribute the number $J$ of incidences of marked cells with sides. Types $(3,111)$ and its transpose contribute $L$, the number of rows and columns with all three sides present.
* Type $(21,21)$ with repeated indices $r,c$ and single indices $i,j$ has monomials $x_{rc}^2 x_{ij}$ and $x_{rc}x_{rj}x_{ic}$. The former requires a mark at $rc$ and the latter requires both sides at $rc$. They are tied unless the rectangle is a hole. Hence the total contribution is $B+X$, where $B$ counts incidences of marks with rectangle holes and $X$ counts horizontal-vertical side pairs meeting at a cell which is marked or whose corresponding rectangle is a hole.
* Write $M$ for the joint contribution of $(21,111)$ and its transpose. Fix repeated row $r$ and singleton row $i$. The three possible monomials are indexed by the column occupied by $i$. A vertex is active if the opposite side in row $r$ is present. Vertices $j,k$ are tied unless the rectangle on rows $r,i$ and columns $j,k$ is a hole. At most one parameter survives per connected component entirely active. In the intact triangle consistency around the cycle requires $\rho(c)=1$. Indeed for each directed edge $j\to k$ the numerator places $i$ in $j$, $r$ in $k$ and the remaining row in the unused column. These are three distinct permutations of one parity. The denominators exchange $j,k$ and exhaust the opposite parity.
* Write $N$ for the contribution of $(111,111)$. The six permutations are tied along transpositions, giving $K_{3,3}$ with one edge removed per rectangle hole. The weights are consistent by $F_c$ itself. Thus $N$ counts components.

In particular
$$
 h=s+J+L+B+X+M+N.
$$

## 4. Bounds and equality

Elementary incidence bounds give
$$
 J\le\min(2n,4s,n+\tbinom{s}{2}),\quad L\le\lfloor n/3\rfloor,\quad
 B\le\min(sd,4s,4d),\quad X\le ab\le\lfloor n^2/4\rfloor .
$$
Only a side between two marks contributes twice to $J$. Two rectangles share at most two corners, and two cells belong to at most two common rectangles. Thus $B\le s+2$ if $d=2$, and $B\le d+2$ if $s=2$. Likewise $B\le 2s+1$ if $d=3$ and $B\le 2d+1$ if $s=3$. Also $X\le4(s+d)$ by counting corners. If $L>0$ and $n=3,4,5$ then $X\le 0,2,4$ respectively. A transverse side meets a full line in at most one cell with two incidences, and a parallel extra side with a transverse one adds at most one more incidence.

For $d=0,\ldots,7$ the respective upper bounds for $N$ are
$$
 1,\ 1,\ 1,\ 2,\ 2,\ 3,\ 3,\ 4.
$$
The edge connectivity is three. Three components on six vertices allow at most four edges in a simple bipartite graph, four components allow at most two, and five components allow at most one.

Always $M\le2n$ by counting active vertices. For $d\le1$ every triangle remains connected so $M\le 2L$. For $d=2$ at most one row pair or one column pair loses two edges. Each of its two orientations gains at most one component over the intact bound. A gain requires a side on the repeated line. Hence $M\le2L+\min(2,n)$. If $a=b=1$ this improves to $M\le1$, and if $n=3,L=1$ it improves to $M\le3$, since only one affected orientation can contribute. For $d=3$ we have $M\le2L+n$. At most one row pair and one column pair are affected by two or more deletions each. The gains are bounded by active vertices on their repeated lines, counting each side at most once.

Here are upper bounds for $h$ with impossible entries left blank.
$$
\begin{array}{c|rrrrrrrr}
d\backslash s&0&1&2&3&4&5&6&7\\\hline
0&7&16&16&16&14&11&11&11\\
1&11&14&15&15&14&14&14\\
2&12&15&15&15&14&13\\
3&13&15&15&15&15\\
4&11&14&14&14\\
5&8&11&12\\
6&5&8\\
7&4
\end{array}
$$
To obtain the table set $n=7-d-s$ and add the bounds, splitting $L=0$ from $L>0$ when $3\le n\le5$. For $(d,s)=(1,3)$ and $L=1$ use $J+B\le8$. If the three marks lie on the full line then the rectangle meets at most two of them. Otherwise $J\le4$. For $(d,s)=(2,3)$ use $X+M\le2$ since $X>0$ forces $a=b=1$.

Equality $h=16$ requires $d=0$ and $s=1,2,3$. In these three cases the bounds force respectively
$$
 (L,J,X,M)=(2,4,4,4),\ (1,6,4,2),\ (1,7,2,2).
$$
Thus $M>0$ with all triangles intact, proving (2). Every mark has at least two incident sides. For $s=1,2$ this follows from $J$ and the maximum degree four. For $s=3$ the full line supplies three of the four sides. The fourth must be transverse since $X>0$, so $J=7$ requires all three cells on the full line to be marked.

Now suppose six holes give $h\ge15$. Some unmarked cell has at most one incident side since $2(6-s)<2(9-s)$. Omit its square as well. Its cube now provides a new independent coefficient, giving $h\ge16$ with seven holes and a mark of degree at most one. This contradicts the equality condition. Applying (1) excludes symmetric border rank at most fifteen.

## 5. Attainment and a flat limit

Each cell appears once among even permutations and once among odd permutations, so individual rescalings and a common factor preserve $\rho$. Conversely when $\rho=1$ set, in one-line permutation notation,
$$
 \gamma=\frac{c_{321}c_{213}}{c_{123}}=\frac{c_{231}c_{312}}{c_{132}} .
$$
In $\gamma\,{\rm per}(X)$ scale $x_{22},x_{33},x_{23},x_{32}$ respectively by
$$
 c_{321}/\gamma,\quad c_{213}/\gamma,\quad c_{231}/\gamma,\quad c_{312}/\gamma.
$$
The six coefficients are now precisely $c_\pi$. Finally
$$
 96\,{\rm per}(X)=
 \sum_{\substack{\alpha,\beta\in\{1,-1\}^3\\ \alpha_1=\beta_1=1}}
 \alpha_2\alpha_3\beta_2\beta_3(\alpha^{\mathsf T}X\beta)^3 .
$$
Sign cancellation forces each of the last two row and column indices to occur oddly, hence every index occurs once on its respective side. Each surviving coefficient receives six orders from sixteen summands. This completes the proof.

One equality pattern can be realized directly as a flat limit of the sixteen sign points. Take projective points with coordinates $z_{ij}=u_i v_j$, where
$$
 u=(1,t\alpha_2,t\alpha_3),\qquad v=(1,t\beta_2,t\beta_3).
$$
In the chart $z_{11}=1$ the family is described by
$$
 \mathbb C[t,u_2,u_3,v_2,v_3]/
 (u_2^2-t^2,u_3^2-t^2,v_2^2-t^2,v_3^2-t^2).
$$
It is free of rank sixteen over $\mathbb C[t]$ by the squarefree monomial basis. Quadratic evaluation spans this basis since two slots suffice for each of the row and column factors, with index one filling unused slots. Cubic evaluation also spans by multiplying by $z_{11}$. Hence both kernels specialize with constant codimension. For $t\ne0$ the cubes still span the permanent by row and column scaling, so the limiting pair satisfies (1). In degree two every rectangle minor vanishes. At $t=0$ every monomial with a repeated row or column index other than one vanishes. This leaves precisely the seven holes consisting of the square at cell $11$ and the two full lines through it. The rank of evaluation confirms that these relations exhaust the kernel.
