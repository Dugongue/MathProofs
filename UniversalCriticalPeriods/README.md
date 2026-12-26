# One integral family attaining the sharp rank period over every field

Fix $h\ge5$, let $t=h+1$ and put $D=t+1$. For a matrix over $k[x,y]/(x,y)^h$ let $\operatorname{irank}$ denote least free factorization size. We study the first positive $l$ for which the average inner rank of the $l$-fold direct sum equals its limit.

**Theorem.** There is a single integer polynomial matrix $M_h$, block diagonal with $O(h^2)$ blocks of size three, such that over **every** field $k$ the first attaining repetition of its reduction modulo $(x,y)^h$ is
$$
2(h+1)(h+2).
$$
In fact all the repeated inner ranks are independent of the field. Each three-by-three block has constant directional Smith orders $3,h-1$ and inner rank three.

This realizes the upper bound in [sharp repetition periods](../CriticalRankPeriods/README.md) simultaneously in all characteristics, including over the two-element field. We replace generic choices of functionals by explicit integral ones and enforce the required inequalities by a list of basis exchanges.

## 1. Functional data and target dimensions

Let $S_j=k[x,y]_j$ and let $\eta_j\in S_{2t}^*$ extract the coefficient of $x^j y^{2t-j}$. Write $f=\eta_t$. An integral combination of these functionals will be used when its middle pairing $(p,q)\mapsto\ell(pq)$ on $S_t$ has determinant $\pm1$ over the integers. In the monomial basis with the second order reversed, $f$ gives the identity of size $t+1$. The other $\eta_j$ give single shifted diagonals at signed distance $j-t$.

We will build two lists of functionals. The first spans a $t$-dimensional space $W$ for which the two contractions give an isomorphism
$$
W\oplus W\longrightarrow S_{2t-1}^*,\qquad (p,q)\longmapsto Xp+Yq,
$$
where $X,Y$ denote precomposition by multiplication by $x,y$. The second list spans the quotient $S_{2t}^*/W$ of dimension $t+1$. Each list, in its indicated space, contains a specified basis. Form a graph joining each nonbasis member to the basis members having nonzero coefficients in its basis expansion. We arrange that this graph is connected over every field, with all the listed coefficients equal to $1$ or $-1$.

## 2. The first list

If $t$ is odd, take $W$ spanned by the odd $\eta_j$. Their contractions give exactly all the coordinate functionals in degree $2t-1$, each once. Take as basis $f$ together with $f+\eta_j$ for all other odd $j$.

If $t$ is even, take $W$ spanned by the even $\eta_j$ with $2\le j\le2t-2$ and the additional functional
$$
w=\eta_0+\eta_{2t}+\eta_{t-1}.
$$
The even interior functionals give by contraction the indices $1$ through $2t-2$ in degree $2t-1$. The two contractions of $w$ supply the two missing endpoints modulo these. The chosen basis is $f$, the $f+\eta_j$ for all other even interior indices, and $w$.

In either case split the indices used in the basis elements $f+\eta_j$ into those below and above $t$. Within each side choose a path through its indices, for instance in increasing order, and for each path edge $i,j$ adjoin the functional $f+\eta_i+\eta_j$. Each side has at least two members since $t\ge6$. Each new element has basis expansion $(f+\eta_i)+(f+\eta_j)-f$, so the graph connects both sides to $f$. In the even case also adjoin $f+w$ to connect $w$.

The middle determinants for $f$ and its modifications on just one side are units by triangularity. For even $t$, write $L$ for the shift one step below the diagonal and $U=L^{\mathsf T}$, transposing the whole calculation if needed. The reversed matrix for $w$ is $L+L^t+U^t$, with superscripts here denoting powers. Its first row forces the last column and the remaining minor is triangular with ones on the diagonal. For $f+w$ the determinant of $I+L+L^t+U^t$ is
$$
1+\big((I+L+L^t)^{-1}\big)_{t+1,1}
=1+(-1)^t-1=1,
$$
by adding the single upper corner to the lower unitriangular matrix. This verifies all required determinant claims.


## 3. The second list

If $t$ is odd use all even indices for a quotient basis. If $t$ is even use all odd indices together with zero. In either case use the lifts $f+\eta_j$. These give a basis modulo $W$ by the explicit description above. Connect indices on each side of $t$ by a path, as before, adjoining $f+\eta_i+\eta_j$ for path edges. Their expansions in the quotient are sums of the respective two basis vectors. Finally join the sides by the edge $0,j$ with $j=2t-2$ for odd $t$ and $j=2t-1$ for even $t$. Adjoin $f+\eta_0+\eta_j$.

Only the last functional needs a new determinant check. Its reversed matrix is $I+L^t+U^d$ with $d=t-2$ or $t-1$ respectively. The extreme lower corner added to $I+U^d$ does not change the determinant since the opposite corner of its inverse vanishes. Indeed $d$ does not divide $t$. The graph is connected and all claims hold integrally.

## 4. Choosing multiplicities by exchanges

For either list let $p$ be its rank in the indicated space and take the collection of bases consisting of the specified basis and, for every graph edge, the basis obtained by exchanging the indicated members. These are bases in every characteristic. Write $B$ for the number of bases in this collection.

For any nonempty proper sublist $I$, of rank $r_I$, each basis contains at most $r_I$ members of $I$, and some basis contains fewer. Otherwise along every graph edge the two endpoints would have identical membership in $I$, contradicting connectivity. This applies even if the rank of a sublist happens to depend on the field.

Repeat the collection $c$ times and count one copy of every member of each basis. Add one further copy of a fixed list member. This assigns positive multiplicities with total $M=pcB+1$ and, in every characteristic,
$$
m(I)\le \frac{M}{p}r_I
$$
on each sublist. Indeed for a proper nonempty sublist the demand is at most $c(Br_I-1)+1$, and the other cases are immediate.

For the second list take $c=1$, giving a total $M_2=(t+1)B_2+1$. For the first list repeat its collection enough times that $M_1=t c B_1+1$ satisfies $M_1/t\ge M_2/(t+1)$. A bounded number of repetitions suffices since both graphs have linearly many edges and the first has at least $t-1$ edges. In particular $M_1+M_2=O(t^2)$.

## 5. Integral matrices realizing the data

We recall how to implement these functional choices without changing the matrices from field to field. For a functional $\ell$ the middle pairing is unimodular. Its pairing map from integer forms of degree $D$ to the dual of forms of degree $D-2$ is split surjective. Indeed restrict the first argument to $x S_{D-1}$, which uses the middle pairing against $xS_{D-2}$, a direct summand of the integral monomial space. Hence its kernel admits an integral basis $P,Q$ which remains a basis after reduction over any field. These two forms are relatively prime there. A common linear factor over an algebraic closure would, after division, give two independent middle forms annihilating that factor times $S_{D-2}$, a space of codimension one.

Write $P=x^3 B_{12}-y^3 B_{11}$ and $Q=x^3 B_{22}-y^3 B_{21}$ over the integers by assigning monomials to either divisible term. Each $B_{ij}$ has degree $h-1$. The corresponding block is
$$
\begin{pmatrix}
x^3&y^3&x^2 y^2\\
B_{11}&B_{12}&0\\
B_{21}&B_{22}&0
\end{pmatrix}.
$$
By [the binary-form construction](../HeterogeneousSmithRanks/README.md) it has directional orders $3,h-1$, inner rank three and the stated functional up to scalar. Use these blocks with the multiplicities in Section 4. This specifies a single integral matrix $M_h$.

## 6. The attaining denominator

For a nonempty sublist $I$, let $f_I(x)$ at an integer $x$ denote the dimension of its functional span contracted by all forms of degree $2t+1-x$, yielding functionals on $S_{x-1}$. Interpolate linearly. By [the sharp period formula](../CriticalRankPeriods/README.md), the excess $\gamma$ of the asymptotic rank over $2(M_1+M_2)$ is the least mass $q$ for which a point $x\in[t+1,2t+1]$ satisfies $q f_I(x)\ge m(I)$ for every nonempty $I$. Further, the excess for $l$ repetitions is $\lceil l\gamma\rceil$.

Put $m=M_1+M_2$. The first collection has dimensions $2t,t$ at $2t,2t+1$ respectively. Its piecewise linear dimension function is concave and bounded above by the last segment line $2t(t+1)-tx$. The full list requires $qx\ge m$ by ambient dimension. Consequently
$$
\gamma\ge q_0=\frac{(t+1)M_1+t M_2}{2t(t+1)}.
$$
Define $\theta$ by $q_0\theta=M_2/(t+1)$. Then $0<\theta\le1$ by the choice of multiplicities, and $q_0(2-\theta)=M_1/t$.

For a sublist let $r_1$ be its first-part rank in $W$ and $r_2$ its second-part rank modulo $W$. Its height at $2t$ is at least $2r_1$ by the contraction isomorphism. At $2t+1$ its height is at least $r_1+r_2$ by projection. The capacity at $x=2t+\theta$ is therefore at least
$$
q_0(2-\theta)r_1+q_0\theta r_2
=\frac{M_1}{t}r_1+\frac{M_2}{t+1}r_2.
$$
Section 4 guarantees this is enough. Thus $\gamma=q_0$ over every field.

The numerator of $q_0$ is one modulo $t$ and minus one modulo $t+1$. These coprimalities also imply oddness because one of $t,t+1$ is even. The reduced denominator is therefore $2t(t+1)$. The ceiling law proves the theorem. $\square$
