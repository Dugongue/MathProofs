# Exact distance to lower rank from two support bounds

A matrix over an arbitrary field can have both a row space and a column space in which every nonzero vector has large support. We determine the sharp universal lower bound for changing such a matrix to smaller rank, measured by total mass of changed blocks. As a consequence we obtain the exact global corruption threshold for identification of the rank itself, allowing arbitrary errors incident with two hidden sets of sites.

## 1. Distance theorem

Rows and columns are grouped in sites of arbitrary finite dimension. Give each row site a positive mass and each column site a positive mass. Support counts the total mass of sites on which a vector is nonzero. The weight $w(N)$ of a matrix is the sum over its nonzero blocks of the product of the two endpoint masses. Unit masses give the number of nonzero blocks.

**Theorem 1.** Let $L$ have rank $k$ and assume every nonzero column combination of $L$ has support at least $D>0$ and every nonzero row combination has support at least $E>0$. For every matrix $M$ of rank at most $l<k$,
$$
 \boxed{w(L-M)\ \ge\ DE\,\frac{2l+1}{(l+1)^2}.}
$$
The constant is attained for every $l\ge0$ with $k=l+1$ by scalar matrices over the rationals. No support condition on the competitor is used. The extremizers can be symmetric.

In particular a rank-$k$ matrix with these supports needs weight at least $(2k-1)DE/k^2$ of changes to lose rank. The essential issue is that a difference of two low-rank matrices need not inherit either support bound on its whole space. We first solve the problem for large subspaces of both spaces of the difference.

## 2. Two subspaces of prescribed codimensions

For integers $a,b\ge0$ define
$$
 F(a,b)=\frac{a+b+1}{(a+1)(b+1)}
       =1-\frac{a}{a+1}\frac{b}{b+1}.
$$

**Theorem 2.** Let $N$ have rank $t>a+b$. Suppose the column space of $N$ contains a nonzero subspace of codimension at most $a$ **within the column space**, with minimum support at least $D$. Suppose the row space contains a nonzero subspace of codimension at most $b$ within the row space, with minimum support at least $E$. Then
$$
 w(N)\ge DE\, F(a,b).
$$
This is sharp for every pair $a,b$.

*Proof.* Induct on $a+b$. At least $E$ mass of column sites and $D$ mass of row sites are active, by the two nonzero subspaces. When $a=0$, every active column site sees at least $D$ row mass, since one scalar column in it is nonzero. This gives $w(N)\ge DE$. The same holds for $b=0$ by transposition.

For $a,b\ge1$, let $xE$ be the least mass of neighbors of an active row site in the nonzero block pattern. Let $yD$ be the analogous minimum for active column sites. If $x\ge1$ or $y\ge1$ the activity bounds again give $w(N)\ge DE$, so suppose both are below one.

Delete all column sites neighboring a row achieving $xE$. Their total contribution to $w(N)$ is at least $xyDE$. The rank decreases by some $h\ge1$, since the row restriction kills a formerly nonzero scalar row. The distinguished row subspace restricts injectively, since the lost support is less than $E$. Its minimum support is now at least $(1-x)E$ and its codimension in the new row space is at most $b-h$. Thus $h\le b$.

The new column space is a subspace of the old one. Its intersection with the distinguished column subspace has codimension at most $a$, and is nonzero since the new rank satisfies $t-h>a+(b-h)$. By induction and monotonicity of $F$ in its two arguments,
$$
 \frac{w(N)}{DE}\ge xy+(1-x)F(a,b-1).
$$
Deleting the row sites neighboring a minimum column site instead gives
$$
 \frac{w(N)}{DE}\ge xy+(1-y)F(a-1,b).
$$

Put $A=F(a,b-1)$, $B=F(a-1,b)$ and $z=\max\{A(1-x),B(1-y)\}$. We show $xy+z\ge F(a,b)$. If $z\ge\min(A,B)$ this follows from monotonicity. Otherwise
$$
 xy+z\ \ge\ (1-z/A)(1-z/B)+z
 = F(a,b)+\frac{(z-z_*)^2}{AB},
 \qquad z_*=\frac{a+b}{(a+1)(b+1)}.
$$
For the last identity the quadratic has vertex $(A+B-AB)/2=z_*$, and at the vertex its two product factors are $1/(b+1)$ and $1/(a+1)$. This proves the inequality.

For sharpness take the identity of order $a+b+1$ with unit masses. In its column space use evaluations at distinct rational points of polynomials of degree at most $b$, and in its row space use degree at most $a$. By the polynomial root bound these spaces have the stated codimensions and minimum weights $a+1$ and $b+1$ respectively. Thus equality holds. $\square$

The rank condition is important. The identity of order two with the all-ones lines in both spaces has $a=b=1$, $D=E=2$ and weight two, below the putative bound three at $t=a+b$.

## 3. Why a drop in rank supplies both subspaces

*Proof of Theorem 1.* Write $N=L-M$, $t=\operatorname{rank}N$, and $l'=\operatorname{rank}M$. Denote column and row spaces by $\mathcal C,\mathcal R$. Use
$$
 U=\mathcal C(N)\cap\mathcal C(L),\qquad
 V=\mathcal R(N)\cap\mathcal R(L).
$$
Write $c=\dim(\mathcal C(L)+\mathcal C(M))$ and $d=\dim(\mathcal R(L)+\mathcal R(M))$. Adding the spaces of $N$ and $L$ gives the same sums. Thus $U,V$ have codimensions $a=c-k$ and $b=d-k$ in the spaces of $N$, each at most $l'$.

Take full rank factorizations $L=P Q^{\mathsf T}$ and $M=S T^{\mathsf T}$. Since
$$
 N=[P\ \ -S]\,[Q\ \ T]^{\mathsf T},
$$
the second map has image of dimension $d$ and the first has kernel of dimension $k+l'-c$. Hence
$$
 t\ge c+d-k-l'=a+b+k-l'>a+b.
$$
Both intersections are therefore nonzero and inherit the required supports from $L$. Theorem 2 applies and $F(a,b)\ge F(l,l)$, proving the lower bound.

To attain it let $k=l+1$, $n=2k-1$ and let $V_0$ be a $k$ by $n$ Vandermonde matrix at distinct rational arguments. Take
$$
 L=V_0^{\mathsf T}(V_0V_0^{\mathsf T})^{-1}V_0,\qquad M=L-I_n .
$$
The Gram matrix is invertible over the rationals since the rows are independent and the ordinary rational dot product is positive definite. The projection $L$ has rank $k$, and $M$ has rank $k-1$. The column and row spaces of $L$ have minimum weight $k$ by polynomial interpolation. Those of $M$ when nonzero have minimum weight at least $k+1$ since any $k$ columns of $V_0$ are independent. Their difference has weight $2k-1$. Unit masses give equality for $D=E=k$, and assigning row mass $D/k$ and column mass $E/k$ at every site gives equality at any scales. $\square$

## 4. Exact global threshold for rank identification

Suppose an observed array has two explanations of ranks at most $r\ge1$. The respective ideals obey the support bounds $D,E$. For explanation $i$, allow arbitrary errors touching exceptional row and column sets of masses at most $p_i,q_i$, and in addition global error weight at most $m_i$ away from those sets. Assume
$$
 D'=D-p_1-p_2>0,\qquad E'=E-q_1-q_2>0.
$$

**Theorem 3.** If the ranks differ and the smaller one is $l$, then
$$
 m_1+m_2\ \ge\ D'E'\frac{2l+1}{(l+1)^2}.
$$
In particular for common budgets $p,q,m$ with $D>2p$, $E>2q$, all explanations necessarily have the same rank when
$$
 \boxed{2m< (D-2p)(E-2q)\frac{2r-1}{r^2}.}
$$
At equality this universal guarantee fails already for rational scalar arrays with rational masses. In the symmetric case use $D=E$, $p=q$ and count ordered entries. The examples can be made symmetric with common exceptional row and column sets in each explanation.

*Proof.* On the common trusted rectangle both restrictions have full original rank. Indeed each of the two restrictions on its own is injective on the corresponding original space by the support bound. The resulting support bounds are at least $D',E'$. The difference of the two ideals on that rectangle has weight at most $m_1+m_2$. Apply Theorem 1 to the higher-rank restriction and use $l\le r-1$ for the common-budget assertion.

For sharpness at common budgets start with the projection pair in Section 3 with $k=r$ and masses $(D-2p)/r$ and $(E-2q)/r$ on its row and column groups. Add two extra families of rows of mass $p$ each and two extra families of columns of mass $q$ each, divided into sites no heavier than an original group on their side. Omit any zero-mass families. Extend each ideal in full rank factor coordinates by choosing the new site vectors one at a time so that any set of at most the rank many distinct group vectors on the respective side remains independent. For the projection this holds initially by the Vandermonde property. For the complementary projection of positive rank $r-1$, a dependence of at most $r-1$ coordinate evaluations on its space would give a nonzero vector of the Vandermonde space supported on at most $r-1$ sites, impossible. Each extension avoids a finite union of proper rational subspaces, possible over an infinite field. For example multiply nonzero linear forms vanishing on those subspaces and use that a nonzero polynomial cannot vanish on every rational tuple. The rank-zero ideal stays zero. For symmetric data use a common factor with nonsingular symmetric pairing and make the same extension on both sides.

Every nonzero functional on either factor now vanishes on at most $r-1$ distinct groups, losing mass at most $(r-1)(D-2p)/r$ on the row side and analogously on the column side. The resulting supports are at least $D,E$. Retain these group coordinates while splitting each original group into two equal copies. This preserves ranks and weights.

For the first explanation trust the original groups and the first extra family on each side. For the second use the second extra families. Their common trusted rectangle is the original array with split sites. Off it, observe the assigned ideal on each singly trusted position and fill the rest arbitrarily, respecting symmetry if required. On the common rectangle the two ideals differ only on the diagonal group blocks. In each such block observe the first ideal on equal copy indices and the second on unequal copy indices. Both explanations incur half the distance in Theorem 1 at scales $D-2p,E-2q$. This gives precisely the asserted equality. $\square$

This last result concerns information about the rank. It does not assert uniqueness of the ideals or an efficient procedure for finding the rank at the exact threshold. For example two spread ideals of the same rank may differ on a single row. In contrast, changing the rank incurs the full two-sided cost proved above.
