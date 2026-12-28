# Binary symmetric trilinear arrays admit generic canonical bases

**Theorem.** For sufficiently large $n$ there is a deterministic polynomial-time invariant test on symmetric trilinear arrays over $\mathbf F_2$ with failure probability $2^{-\Omega(n)}$ for uniform independent unordered entries. On acceptance the array has scalar geometric pair adjoints and admits an equivariant ordered basis. Consequently ordinary independent equivalence to every three-tensor target, canonization on the symmetric class and witness recovery take deterministic polynomial time. The only independent automorphism over the binary field is the identity. The estimate includes singular repeated-input matrices.

## The pencil and the basis

For a symmetric array $T$ let $B(x,y)=T(x,x,y)$. Over the binary field this is bilinear, with matrix entries $T_{iij}$ independent uniform. Conditional on $B$ the variation is a uniform alternating form $\omega$ on triples. Over $K=\mathbf F_2(t)$ set
$$
A=B+tB^{\mathsf T},\quad C=A^{-1}A^{\mathsf T},\quad D_i=C^i A^{-1}.
$$
Decline if $A$ is singular over $K$. Under binary pullback by $g$ these transform as $g^{\mathsf T}Ag,g^{-1}Cg,g^{-1}D_i g^{-\mathsf T}$. For $0\le i<L=\lfloor n/200\rfloor$ use the rows
$$
l_i(x)=\sum_{a,b} T(x,e_a,e_b)(D_i)_{ab},\qquad l_i C^j,\quad 0\le j<n .
$$
Clear denominators by $\det(A)^{L+n+1}$, invariant since every binary invertible matrix has determinant one. Expand in $t$ and retain the first independent coefficient rows in a fixed order. Require rank $n$. These covectors transform by right multiplication by $g$, and their dual basis is equivariant. All degrees are $O(n^2)$ and the linear algebra is polynomial. Also test conciseness and scalar centroid by linear equations.

On this class the pair-adjoint argument and the two linear target symmetrizations in *Generic symmetric comparison over growing fields of characteristic two* apply. Over the binary field proportionality is equality for invertible maps. Thus comparing the arrays in the recovered bases gives the decision and the maps, including for a nonsymmetric target after symmetrization. Any rational independent automorphism must be a common basis-preserving map.

## Regularity of the pencil

For a singular pencil take a shortest nonzero polynomial kernel vector, with coefficients $v_0,\ldots,v_{s-1}$. Then $v_0\ne0$ and
$$
Bv_0=0,\qquad Bv_i=B^{\mathsf T}v_{i-1},\qquad B^{\mathsf T}v_{s-1}=0.
$$
The $Bv_i$ for $1\le i<s$ are independent. A dependence gives a shorter chain by summing the corresponding polynomial tails starting at those indices, since applying the pencil to a tail leaves only $Bv_i$. The earliest tail supplies a nonzero highest term. Thus the $v_i$ too are independent. On their span $B$ vanishes as a pairing: an entry with column index positive can be shifted by transposing and reducing the column index, decreasing the sum of indices to a zero boundary. Hence $s-1\le n-s$. For a fixed ordered independent chain the square block gives $s^2$ conditions, and each complementary coordinate gives $s+1$ independent relations among the two cross blocks by the displayed equations. The cost is $(s+1)n-s$ conditions against at most $2^{ns}$ choices. Summing gives $2^{-\Omega(n)}$.

## Centralizer size

On the regular locus let $J$ be the commuting algebra dimension of $C$ over $K$. We claim $J\le50n$ except with probability $2^{-\Omega(n)}$. By the regular pencil elementary-divisor theorem, there are at most $2^{4n}$ strict rational types: choose the infinity size and partition, then monic invariant factors by a degree composition and their coefficients. Over $K$ the projective eigenvalues are changed by an invertible Möbius transformation, so $J$ is the sum of squares of the geometric Jordan column lengths and also the strict endomorphism dimension.

Fix a type $(M,N)$. For $(XMY,XNY)$ to be a matrix and its transpose put $Z=YX^{-\mathsf T}$. Then $NZ=Z^{\mathsf T}M^{\mathsf T}$. Over $K$, with $U=(M+tN)Z$ and $D=(N+tM)(M+tN)^{-1}$, this gives $U^{\mathsf T}=DU$ and $U=DUD^{\mathsf T}$. The full latter intertwining space has dimension at most $J$ by Jordan-column Cauchy–Schwarz for $D,D^{-\mathsf T}$. In a Jordan basis (changing $U$ by congruence), the former equation determines each off-diagonal block from the reverse block. Their full intertwining dimensions agree by reciprocal eigenvalue matching. Diagonal blocks contribute at most their lengths each. Thus the solution dimension for $Z$ is at most $(J+n)/2$. Extension preserves the rank of the original linear equations.

The strict automorphism order is at least $2^{J-2n}$ by the elementary-divisor description: each semisimple matrix factor loses at most a factor four in unit proportion and there are at most $n$ factors. Divide the choices of $X,Z$ by this common fiber size and by $2^{n^2}$ possible binary matrices. The probability for this type is at most $2^{-J/2+5n/2}$. Summing proves the claim. In particular the largest geometric eigenspace has dimension $g\le\sqrt{50n}$ and the minimal polynomial degree $\mu$ is at least $n/50$, by Cauchy–Schwarz on the columns.

## Spanning estimate

Since $C^{\mathsf T}=A C^{-1}A^{-1}$ one has $D_i^{\mathsf T}=C^{-i-1}A^{-1}$. Every nonzero linear combination over $K$ of the $D_i+D_i^{\mathsf T}$ has rank at least
$$
\mu-(2L-1)\ge n/100.
$$
Indeed multiply on the right by $A$ and on the left by $C^L$ to get a nonzero polynomial in $C$ of degree at most $2L-1$, using disjoint ranges of powers. On a cyclic summand of degree $\mu$ the nullity is at most that polynomial degree.

Identify these alternating matrices with bivectors $\beta_i$ using the entries above the diagonal. The variable part of $l_i(x)$ pairs $\omega$ against $x\wedge\beta_i$. For $r\le300$ independent $x_j$ over $K$ the $rL$ trivectors $x_j\wedge\beta_i$ are independent for sufficiently large $n$. Project a relation onto the part with exactly one factor in the span of the $x_j$ and two in a chosen complement. Each corresponding combination of bivectors vanishes on projection to the quotient, giving matrix rank at most $2r$, impossible unless all coefficients vanish. Independence over $K$ implies at least that many binary constraints on the entries of $\omega$, by a nonsingular column minor.

Failure of the coefficient rows to span gives a nonzero binary $v$ killed by every $l_i C^j$. If its cyclic dimension over $K$ is at least 300, use the first 300 iterates to bound the probability by $2^{-300L}$ for that vector. Summing over $2^n$ choices is exponentially small. Otherwise the vector lies in the kernel of a polynomial of degree at most 300 with roots among the geometric eigenvalues, by its cyclic minimal polynomial. There are at most $(n+1)^{300}$ possible kernels over the splitting field, each of dimension at most $300g$ by the Jordan blocks. Their intersections with binary vectors therefore contain at most $(n+1)^{300}2^{300g}$ vectors in total. The one-vector estimate $2^{-L}$ suffices for these. This completes the basis estimate.

## Scalar centroid with high probability

A nonzero radical vector of the form would force a zero slice, costing $\binom{n+1}2$ independent conditions per fixed vector. On concise forms the centroid is a finite commutative algebra by sliding actions into different slots. Any nonzero nonunit $P$ in it has image $I$ and kernel $H$ satisfying $T(I,H,V)=0$. Both are nonzero. Put $r=\min(\dim I,\dim H)$. Choose an $r$-space inside the smaller and a disjoint space of dimension at least $\lfloor n/4\rfloor$ in the larger when $r\le n/4$. For $r>n/4$ choose disjoint subspaces of dimension $\lfloor n/8\rfloor$ in each, possible even when nested. In adapted coordinates vanishing on two disjoint spaces of dimensions $a,b$ forces at least $abn/6$ independent symmetric entries by counting ordered triples with at most six permutations. There are at most $2^{2nr}$ possible pairs of original image and kernel up to a constant factor, by the Grassmannian product bound. The union costs $2^{-\Omega(n^2)}$.

If the centroid is a field larger than the scalars, it contains an operator generating an extension of degree $d\ge2$ dividing $n$. Over the closure this gives $d$ eigenspaces of dimension $n/d$, and sliding the operator forces all mixed entries to vanish. The solution dimension for a fixed operator is at most $d\binom{n/d+2}3$, a cubic loss against at most $2^{n^2}$ operators. Thus the extra tests cost exponentially small probability. Scalarity of the linear centroid equations persists geometrically.
