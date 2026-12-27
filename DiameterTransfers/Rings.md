# From the residue field to every finite local ring

Let $R$ be a finite commutative local ring with maximal ideal $\mathfrak m$, residue field $k$, length $L=\log_{|k|}|R|$ and least $\ell\ge1$ with $\mathfrak m^\ell=0$. Put
$$
\varphi=(1+\sqrt5)/2,\qquad \alpha=\log_\varphi 2,\qquad \beta=(\alpha-1)/2.
$$

**Theorem.** For $n\ge3$ and any generating set $S$ of $\mathrm{SL}_n(R)$, let $D$ be the undirected diameter for its image in $\mathrm{PSL}_n(k)$. With absolute implied constants,
$$
\operatorname{diam}_S\mathrm{SL}_n(R)
\ll nD L^{1+\beta}\ell^\beta
\le nD L^\alpha .
$$
For bounded $\ell$ one also has $O_\ell(nDL)$. No diameter conjecture is assumed.

For context see [Dinai](https://arxiv.org/abs/1201.4686) and [Bradford](https://arxiv.org/abs/1410.3007). We use the Fibonacci word idea of [Elkasapy](https://arxiv.org/abs/1610.09725). Compare [Kuperberg](https://arxiv.org/abs/2306.13158) for the related exponent in compact Lie groups. The point here is to correct many independent coefficients with shared commutators.

## Reduction and individual symbols

Reduction onto $\mathrm{SL}_n(k)$ is surjective by elementary matrices. Its diameter is at most $9D$. Indeed every determinant-one diagonal is a product of two determinant-one diagonals supported respectively on the first $n-1$ and last two entries, balancing at the overlap. Each is a commutator of a cyclic shift and a diagonal on that block, since cyclic ratios realize any list with product one. Adjust both determinants on a spare coordinate outside the block. Lifting the two entries of each commutator only projectively leaves the commutator unchanged. This corrects any scalar after the first projective lift.

Write $K_j$ for the kernel modulo $\mathfrak m^j$, $j\ge1$. Its symbol space $K_j/K_{j+1}$ is
$\mathfrak{sl}_n(k)\otimes_k\mathfrak m^j/\mathfrak m^{j+1}$.
The determinant gives trace zero, and elementary matrices and diagonal pairs of inverse units give surjectivity. Conjugation acts through the residue group. With $[a,b]=aba^{-1}b^{-1}$, commutators of depths $i,j$ have depth at least $i+j$ and symbol the matrix bracket with multiplied coefficients. This follows by writing $[a,b]-1=(ab-ba)a^{-1}b^{-1}$.

Choose residue representatives of length at most $9D$, taking identity at identity. Schreier generators for $K_1$ have length at most $18D+1$. Their $(1,2)$ symbol entries span $\mathfrak m/\mathfrak m^2$, so choose a basis among them. For any symbol $A$ let $\Delta_{ij}=\operatorname{Ad}(1+E_{ij})-1$. Each application costs at most twice the previous length plus $18D$ by a commutator. Direct multiplication gives
$$
\Delta_{31}\Delta_{21}A=-A_{12}E_{31}-A_{13}E_{21},\qquad
\Delta_{23}\Delta_{31}\Delta_{21}A=-A_{12}E_{21}.
$$
Every nonzero rank-one nilpotent is conjugate to this matrix unit up to the coefficient, since a change of basis can adjust determinant on a spare dimension. Thus any such direction times a chosen variable costs $O(D)$. Every traceless matrix is a sum of at most $2n-1$ rank-one nilpotents. Subtract its first $n-1$ diagonal entries times the respective matrices $(e_i+e_n)(e_i^*-e_n^*)$, then split the zero-diagonal remainder by rows.

**Powers.** For a basis variable $u$, obtain $u^r E_{ij}$ for $i\ne j$ in degree $r$ at cost $O(Dr^\alpha)$. Start with words $x,y$ for $u(E_{12}-E_{21})$ and $u(E_{23}-E_{32})$. Set $a_0=x,b_0=x^{-1}y$ and
$$
a_{j+1}=a_j b_j,\qquad b_{j+1}=a_j^{-1} b_j^{-1}.
$$
Then $a_1=y$ and $a_{j+2}=[a_j,b_j]=a_j^{-1}[a_j,a_{j+1}]a_j$. This last conjugation preserves the symbol since $a_j\in K_1$. The three skew directions on indices $1,2,3$ bracket in pairs to the third up to sign, also in characteristic two. Thus $a_j$ gives the corresponding skew direction times $u^{F_{j+1}}$ with $F_1=F_2=1$, at length $O(2^jD)$. Permute indices with signs and apply the extraction above. This proves the bound at Fibonacci degrees. Otherwise take the largest Fibonacci number $f<r$, bracket two matrix units through a third index at degrees $f,r-f$, and recurse on $r-f\le r/2$. The resulting geometric series converges since $\alpha>1$.

Order the monomials in the variables by a graded multiplicative order. In each degree retain those independent of earlier monomials in the associated graded ring. These form a basis because the ring is generated in degree one over $k$. They are divisor closed since multiplying any earlier dependence preserves its order. There are $L$ retained monomials including $1$.

A retained monomial $Q$ of positive degree at most $h$ with $s$ distinct variables has largest exponent $e\le\min(h,L/2^{s-1})$ by counting divisors. Combine its individual powers by a balanced binary tree of matrix-unit brackets, choosing intermediate indices recursively. Each leaf occurs at most $2s$ times. Hence for any traceless matrix the symbol with coefficient $Q$ costs
$$
O(nD s^2 e^\alpha)=O(nD L^\beta h^{\alpha-\beta}),
$$
using $s^2 2^{-\beta(s-1)}=O(1)$. The same argument gives $O_h(nD)$ for bounded degree. Spelling each layer separately proves the bounded $\ell$ assertion.

## Simultaneous correction

Three fixed traceless directions suffice:
$$
X=\sum_{i<n}E_{i,i+1},\qquad Y=E_{n1},\qquad Z=E_{12}.
$$
The map $(A,B,C)\mapsto[X,A]+[Y,B]+[Z,C]$ from three copies of $\mathfrak{sl}_n(k)$ onto one is surjective. In the full matrix trace pairing an annihilator $H$ has brackets with all three directions scalar. For $Y,Z$ their ranks are at most two, hence the brackets vanish. Commuting with $Z$ gives $H_{21}=0$, so $[H,X]_{11}=0$ and this bracket vanishes too. But $X^a Y X^b$ for $0\le a,b<n$ give all matrix units, forcing $H$ scalar. This proves surjectivity by dimension even when the characteristic divides $n$. Fix a linear right inverse.

Spell each retained monomial with its variables in increasing order, allowing repetition. This gives a rooted tree with the empty word as root. Consider any prefix-closed tree of such retained words of depth at most $h\ge1$ with $N$ nonroot nodes. We claim there is a family of words with one freely chosen traceless matrix per nonroot node, lying in $K_1$, of length at most
$$
C nD N L^\beta h^\beta.
$$
Changing a single matrix at a node of degree $j$ changes the group value by an element of $K_j$ with symbol that monomial times the matrix difference. Higher terms are unrestricted. For bounded $h$ use the individual words in a fixed order. Products preserve this variation property because conjugation by $K_1$ is trivial on each symbol space.

Fix a large absolute integer $B$ with $6(2/B)^\beta<1/2$. Use the bounded case through $h=B$. For $h>B$ put $b=\lceil h/B\rceil$. Choose $p_0\in\{1,\ldots,b\}$ so that at most $N/b$ nodes have depths congruent to $p_0$ modulo $b$. Take the initial tree through depth $p_0$. At each selected node $Q$ take a separate tree of suffixes of its descendants one through $b$ levels below it. These suffixes are retained by divisor closure. The nonroot counts of all pieces sum to $N$ since a cut node itself belongs to the preceding piece.

Use the initial tree word recursively. For each other piece prepare three fixed words $g_i$ with symbols $Q$ times $X,Y,Z$ respectively. For every matrix parameter of this piece split it into three by the fixed right inverse. Apply recursion to the three resulting suffix parameter lists to give words $v_i$. Multiply the initial word by the products of $[g_i,v_i]$ over all pieces. Indeed a change of $v_i$ by a right factor $w$ of depth $j$ contributes the conjugate by $v_i$ of $[g_i,w]$ after the old commutator. Its symbol in degree $\deg Q+j$ is exactly the required bracket. Adding the three contributions proves the variation claim.

The recursive length is at most $6C nD N L^\beta b^\beta$, at most half the budget. The fixed words including inverses cost at most
$$
C_0 nD (N/b)L^\beta h^{\alpha-\beta}
\le C_0 B nD N L^\beta h^\beta
$$
since $\alpha-\beta=1+\beta$. Enlarge $C$ once to finish the induction.

Apply this family to the full tree with $N=L-1$ and $h=\ell$. Starting with any parameter values, correct a target in $K_1$ degree by degree. The variation formula and basis property give all corrections without changing previous degrees. Only the final word is charged. Adding the residue lift proves the theorem.

## Sharpness at square zero

For $R=k\oplus k^d$ with square-zero ideal and basis $u_j$, take all constant determinant-one matrices and $1+u_j E_{12}$ as generators. They generate by the rank-one decomposition and conjugation above, and $D=1$. Moving constants to the right shows that the $j$-th radical coefficient of a word with trivial reduction has rank at most the number of occurrences of the $j$-th extra letter or inverse. For a cyclic shift matrix $P$ of size $n$, the element $1+\sum_j u_j P$ has determinant one since $P$ has trace zero. It needs at least $nd$ letters. Thus the bounded-depth estimate has optimal order here in both $n$ and $d$.
