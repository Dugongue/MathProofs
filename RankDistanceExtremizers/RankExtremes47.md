# Classification of the extremizers for support-constrained rank distance

The sharp rank-drop distance from two support bounds is attained by differences of complementary projections. We show that this form is forced even for arbitrary positive site masses, unbounded local dimensions and nonsymmetric matrices. We also characterize exactly which fields admit equality through a finite-dimensional independence condition.

## 1. Results

Group rows and columns of a matrix into sites with arbitrary positive masses. The weight $w$ adds the products of the endpoint masses over nonzero blocks. Support of a vector counts the mass of the sites where it is nonzero. All vector spaces are finite-dimensional over a common field.

Call a $k$-dimensional subspace of a coordinate space of length $n$ **MDS** if restriction to any $k$ coordinates is bijective. Equivalently every nonzero member has support size at least $n-k+1$ in ordinary coordinate count.

**Theorem 1.** Let $l\ge1$. Suppose $L$ has rank $k>l$ and minimum nonzero column and row combination supports at least $D,E$ respectively. Suppose $M$ has rank at most $l$. Equality in the sharp bound
$$
 w(L-M)=DE\,\frac{2l+1}{(l+1)^2}
$$
holds if and only if the following description applies.

1. $k=l+1$. There are $n=2l+1$ disjoint row groups each of mass $D/k$ and $n$ disjoint column groups each of mass $E/k$. A group consists of whole sites. Any unused sites are zero in both matrices.
2. Matrices $X,Y$ each have $n$ columns. Column $i$ of $X$ is supported exactly on row group $i$, and column $i$ of $Y$ exactly on column group $i$.
3. There is an idempotent $n$ by $n$ matrix $P$ of rank $k$ whose row and column spaces are MDS, with
$$
 L=XPY^{\mathsf T},\qquad M=X(P-I_n)Y^{\mathsf T}.
$$

In particular the competitor has rank exactly $l$, and every nonzero column and row combination of the competitor has mass at least $(k+1)D/k$ and $(k+1)E/k$ respectively.

**Theorem 2.** For a given field and $l\ge1$, equality is possible for some site configuration if and only if there exists an MDS space of dimension $l+1$ and length $2l+1$ over that field. Whenever possible, symmetric scalar examples exist with unit masses at $D=E=l+1$. For a finite field of size $q$, equality requires $q\ge l+1$ and is always possible for $q\ge2l$.

## 2. Equality for two large subspaces

We first classify equality in [Exact Rank Distance, Theorem 2](../ExactRankDistance/RankDistance46.md). Write
$$
 F(a,b)=\frac{a+b+1}{(a+1)(b+1)} .
$$
Suppose $N$ has rank $t>a+b$ and its column and row spaces contain respective subspaces of codimensions at most $a,b$ with nonzero minimum supports at least $D,E$. Assume $a,b\ge1$ and $w(N)=DE F(a,b)$. Put $d=D/(a+1)$ and $e=E/(b+1)$.

**Lemma 3.** Up to reordering and inactive sites, $N$ consists of exactly $a+b+1$ disjoint rectangular components. Each has row mass $d$, column mass $e$ and rank one, and every block within a component is nonzero.

*Proof.* The degree of a row site is the mass of the column sites where its block is nonzero, and conversely. Minimum degrees refer only to active sites. Write the minimum degrees as $xE$ and $yD$ on the row and column sides. Both $x,y$ are strictly between zero and one, since a value at least one forces $w(N)\ge DE$ by the activity bounds.

We recall the inequalities in the proof of the cited theorem. Removing all neighboring column sites of a minimum row lowers rank by $h\ge1$. The distinguished row space restricts injectively and hence has codimension at most $b-h$ in the remaining row space and minimum support at least $(1-x)E$. The new column space inherits codimension at most $a$ by intersection and minimum support at least $D$ there. The rank hypothesis persists. The removed weight is at least $xyDE$. The same applies after transposing. Thus with
$$
 A=F(a,b-1),\quad B=F(a-1,b),\quad z=\max\{A(1-x),B(1-y)\},
$$
we have $F(a,b)\ge xy+z$. Since $A,B>F(a,b)$, the chain
$$
 xy+z\ \ge\ (1-z/A)(1-z/B)+z
 = F(a,b)+\frac{\big(z-(a+b)/((a+1)(b+1))\big)^2}{AB}
$$
forces equality everywhere. In particular $x=1/(b+1)$, $y=1/(a+1)$, so the minimum degrees are $e,d$. Both orientations of the removal attain equality for **every** minimum site. The rank drop is exactly one, since $F(a,b-h)$ is strictly larger than $F(a,b-1)$ if $h>1$. The residual after removing the neighbor columns is an equality case with parameters $a,b-1,D,E-e$. The transposed assertion holds as well.

Every column neighboring a minimum row must have minimum degree, since the removed weight is exactly $de$ and all masses are positive. By the transposed conclusion, every row neighboring a minimum column has minimum degree too.

Fix a minimum row and its neighbor columns. Any row sharing one of these neighbors therefore has degree $e$. If it had any other neighbors outside the chosen neighborhood, its residual degree after the removal would lie strictly between zero and $e$. This is impossible. When $b>1$ the same minimum-degree calculation on the residual gives $(E-e)/b=e$. When $b=1$ the distinguished row subspace after deletion has codimension zero, so every active row site has degree at least $E-e=e$. Consequently all rows meeting the neighborhood have exactly that neighborhood. They form a full rectangular component of masses $d,e$, necessarily of rank one by the rank drop. The transposed reasoning applies to each minimum column.

To see that every component is of this form, induct on $a+b$. If $b>1$, deleting the component just obtained leaves the equality case with $a,b-1$ and unchanged scales $d,e$. The induction hypothesis applies. If $a>1$ use row deletion instead. For $a=b=1$ the residual after deleting the component has weight $2de$, and its row sites have degree at least $e$. Its active row mass is at least $D=2d$ by the surviving distinguished column subspace. Thus every active residual row has degree exactly $e$. They also had this degree in the original matrix since the removed component was isolated. The argument for every minimum row now covers the entire array. Finally the weight divided by $de$ gives $a+b+1$ components. $\square$

## 3. From isolated components to complementary projections

*Proof of Theorem 1.* Write $l'=\operatorname{rank}M$, $N=L-M$ and $t=\operatorname{rank}N$. Let $a$ be the codimension of the intersection of the column spaces of $N,L$ inside the column space of $N$, and define $b$ with row spaces. The sum of the column spaces of $L,M$ has dimension $k+a$, and the row sum has dimension $k+b$. Thus $a,b\le l'$. Factoring $N$ as the product of the concatenated column factors and the stacked signed row factors gives
$$
 t\ge (k+a)+(k+b)-(k+l')=a+b+k-l'>a+b .
$$
The bound of Exact Rank Distance is
$$
 w(N)\ge DE F(a,b)\ge DE F(l,l).
$$
Since $l\ge1$, equality forces $a=b=l'=l$. Lemma 3 applies, giving $t=2l+1$ and hence $k=l+1$. The sum spaces on both sides have dimension $k+l=t$ and are therefore precisely the corresponding spaces of $N$.

Factor each rank-one component separately to obtain $N=XY^{\mathsf T}$ with the prescribed supports. Both $L,M$ lie in these column and row spaces, so $L=XPY^{\mathsf T}$ and $M=X(P-I)Y^{\mathsf T}$ for a unique $P$. The ranks of $P$ and $P-I$ sum to $n$. Their kernels intersect trivially and therefore decompose the entire space. On these summands $P$ acts as zero and identity, proving idempotence.

The column space of $L$ is $X$ times the column space of $P$. A nonzero coefficient on one group costs exactly $D/k$ in support. Thus every nonzero vector of the column space of $P$ needs at least $k=n-k+1$ entries. The row conclusion is identical. For the complement, the column space of $P-I$ equals the kernel of $P$, the orthogonal complement of its row space for the coordinate dot product. A nonzero kernel vector on at most $k$ coordinates would contradict independence of the corresponding columns of a row basis matrix. Thus its minimum support size is at least $k+1$. Transpose for the other side.

Conversely the stated normal form has both required ranks and supports. Its difference consists exactly of the $n$ indicated full rectangles of mass product $DE/k^2$ each. This proves the characterization. $\square$

## 4. Fields and symmetric realization

*Proof of Theorem 2.* Necessity follows from Theorem 1. Conversely take a $k$ by $n$ generator matrix $G$ for the MDS space, with $k=l+1$, $n=2k-1$. Any $k$ columns are independent. Seek an invertible diagonal matrix $\Lambda$ such that $G\Lambda G^{\mathsf T}$ is invertible.

If the field has more than two elements, expand its determinant as a polynomial in the diagonal variables. Each monomial on $k$ distinct variables has coefficient the square of the corresponding minor of $G$, by determinant multilinearity or Cauchy-Binet. Thus the polynomial is nonzero and has degree at most one separately in each variable. It cannot vanish on the product of the nonzero coordinate sets, since each set has at least two members and one may interpolate one variable at a time.

For the finite field restriction, quotient the $k$-dimensional space of generator columns by the span of any $k-2$ columns. The remaining $n-k+2=k+1$ columns represent distinct nonzero directions in dimension two. A field of order $q$ has exactly $q+1$ such directions by sorting on the slope with one vertical direction. Hence $q\ge k$. In the binary case this forces $k=2$. After row operations and permutation the generator columns are the two coordinate vectors and their sum. Then $GG^{\mathsf T}$ is the exchange matrix, so $\Lambda=I$ works as well.

Now set
$$
 L=\Lambda G^{\mathsf T}(G\Lambda G^{\mathsf T})^{-1}G\Lambda,\qquad
 M=L-\Lambda .
$$
These are symmetric. The product $L\Lambda^{-1}$ is an idempotent of rank $k$, so $M$ has rank $n-k=l$. The column space of $L$ is that of $\Lambda G^{\mathsf T}$, preserving the MDS property. With scalar unit sites $D=E=k$ and the distance is $n$, as claimed.

Finally for $q\ge 2l=n-1$, take the evaluation matrix of polynomials of degree at most $k-1$ at $n-1$ distinct points and append the functional taking the leading coefficient in degree $k-1$. Vanishing at any $k$ positions forces the polynomial to be zero by the root bound, including when that last position reduces its degree. This constructs the required MDS space. $\square$

For unit masses, equality for a given pair $D,E$ additionally forces $D/k$ and $E/k$ to be integers by the group characterization. Conversely, whenever these are positive integers and the field condition holds, repeating each scalar row and column that many times realizes equality.
