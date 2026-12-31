# A linear threshold inside a single ordinary tensor orbit

Let $K=\mathbf F_q$, $m\ge9$ and $n=m+1$. Put $g=\gcd(n,q-1)$. In format $(n,n,2n)$ there is a single GL orbit containing **at least $g$ distinct SL orbits** with the following properties.

* Their SL stabilizers are pairwise nonconjugate and abstractly isomorphic.
* All their [simultaneous fixed-point counts](Marks.md) through arity $n-2$ agree. Each pair first separates at arity $n-1$.
* All tensors are concise with scalar centroid over every extension field.

The separation is nonvacuous whenever $g>1$, in particular for infinitely many sizes over each fixed field with $q>2$. The number of examples can grow to $n$ when $n\mid q-1$.

## Slice space

Use $E=K e_0\oplus V$ with $\dim V=m$. On the $m$ old indices take the adjacency matrix $A$ of a triangle with pendant paths of lengths $1,2,m-6$ at its three vertices. This graph is connected, noncomplete, nonbipartite and rigid, since the cycle is intrinsic and the three paths are distinguished. Use as third-mode slices a basis of the symmetric matrix space

$$
S=\left\{\begin{pmatrix}a&u^t\\u&D+cA\end{pmatrix}
\ \middle|\ a,c\in K,\quad u\in V,\quad D\text{ diagonal}\right\}.
$$

It has dimension $2n$ and contains every coordinate diagonal matrix. The tensor $T$ is concise. If $XM=MY^t$ on $S$, these diagonals force $X,Y$ equal and diagonal. The individual cross terms joining $0$ to each old index make the diagonal constant. This proves the centroid assertion by conciseness in the third mode.

In the covariant convention a stabilizer has first two components $P,R$ with $PSR^t=S$. Symmetry gives $(R^{-1}P)M=M(R^{-1}P)^t$ for each $M\in S$, hence $R$ is a scalar multiple of $P$. The third component is uniquely the inverse transpose of the induced slice map in the chosen basis.

Precisely the following $P$ preserve $S$ by congruence:

$$
P=\begin{pmatrix}a&\phi\\0&bI_m\end{pmatrix},
\qquad a,b\in K^\times,\quad \phi\in V^*.
$$

Indeed the directions $x$ with $xx^t\in S$ form the union of the planes $\langle e_0,e_i\rangle$. A nonzero coefficient of $A$ would force every old coordinate nonzero by connectedness and then force a complete graph. With that coefficient zero at most one old coordinate can be nonzero. The listed planes are the maximal linear subspaces in the union, since adding vectors with different nonzero old directions leaves the union. Their intersection and their permutation force the stated block shape with a monomial matrix on the quotient. The support of the old off-diagonal part recovers the graph, hence the permutation is trivial. The products of old diagonal factors along all edges must be the same. The triangle and connectedness make all factors equal. Conversely every displayed block matrix preserves the space by inspection. These arguments work also after scalar extension.

## Distinguishing the determinant classes

Let $G=\mathrm{SL}_n(K)\times\mathrm{SL}_n(K)\times\mathrm{SL}_{2n}(K)$ and $H=G_T$. Let $D_c=\operatorname{diag}(c,1,\ldots,1)$ and twist $T$ in just its first mode by $D_c$, for one $c$ from each coset of $(K^\times)^n$ in $K^\times$. By normality its special stabilizer $H_c$ is obtained from $H$ by the same conjugation.

Take $r<m$ elements of $H$. A common nonzero $v\in V$ annihilated by all $r$ rows $\phi$ exists. The transformation scaling $v$ by an arbitrary unit while fixing $e_0$ and a complement in $V$ centralizes every first component. Hence conjugation of the tuple by the twist is achievable in $G$ by first applying such a centralizer of determinant $c^{-1}$. This matches all tuples with multiplicities, proving equality of marks.

Now take $m$ basis rows $\phi_j$ and $U_j=I+e_0\phi_j$, extending rows by zero on $e_0$. The pairs $(U_j,U_j)$ extend to elements of $H$, since the induced slice transformations are unipotent and have determinant one. Twist this tuple by $D_c$. If a $G$-conjugation with first two components $L,B$ carried it into $H_{c'}$, then for $F=D_{c'}^{-1}LD_c$ the matrices

$$
F U_j F^{-1},\qquad B U_j B^{-1}
$$

would be proportional for each $j$. Both are unipotent, so they are equal. Thus $B^{-1}F$ commutes with every $e_0\phi_j$. The common image line must be preserved and comparison on $V$ forces the quotient action to equal the scalar on the line. Its determinant is therefore an $n$-th power. But this determinant is $c/c'$, impossible for different chosen classes. The tuple fixes the identity coset for $H_c$ and no coset for $H_{c'}$. This proves the exact threshold, nonconjugacy and SL inequivalence.

## The same threshold for cubes over every field with more than two elements

**Theorem.** Put $N=2n$. For arbitrarily large even sides over each fixed $q>2$, there are concise scalar-centroid cubes in one GL orbit with distinct SL stabilizers first distinguished at **$N/2-1$**. More precisely, take
$$
s=\begin{cases}
1&-1\text{ is nonsquare in }K,\\
2&-1\text{ is square in }K.
\end{cases}
$$
The construction gives $g/\gcd(g,s)$ pairwise separated classes, nontrivial for instance when $q-1\mid n$ and $q>2$. For $q=3$ the nonsquare case is essential.

**Proof.** Write $C=D+cA$ for the old lower block of $M\in S$. Let $J(M)=M+C_{11}E_{00}$. Use the $2n$ slices
$$
\operatorname{diag}(M,J(M))
$$
as $M$ runs through the previous basis. Concision follows from the independent slices and full row and column supports in each block.

First identify the blocks intrinsically. For these slices $L$, the pairs satisfying $XL=LY$ are exactly
$$
X=Y=\operatorname{diag}(aI_n,bI_n).
$$
The diagonal blocks follow from the earlier argument since $J$ maps $S$ onto itself. For a cross block the equations are $X_0 M=J(M)Y_0$ or the reverse. Testing $E_{00}$ and each $E_{0i}+E_{i0}$ forces
$$
X_0=\lambda I+e_0\phi,\qquad Y_0=X_0^t
$$
where $\phi(e_0)=0$. Indeed the first column and corresponding row are fixed up to $\lambda$, and the edge equations give all remaining columns and rows. Testing the old diagonal units now gives $\phi=0$ from cross entries and then $\lambda=0$ from $E_{11}$. This proves the assertion. For the centroid the two scalars must agree since action in the third mode preserves the coupled slice space. The argument works over extensions.

An equivalence $L\mapsto P L R^t$ preserving this space conjugates the displayed algebra via $X\mapsto PXP^{-1}, Y\mapsto R^{-t}YR^t$. Thus both matrices have the same permutation of the two blocks. Each nonzero block pair induces an ordinary slice-space automorphism of $S$. By the rectangular proof it has the form
$$
f(M)=d\,P(z,\psi) M P(z,\psi)^t,\qquad
P(z,\psi)=\begin{pmatrix}z&\psi\\0&I_m\end{pmatrix},
\quad d,z\ne0,
$$
and both matrices of this pair are scalar multiples of $P(z,\psi)$.

In fact $d,z,\psi$ are common to the two block pairs. Write $f_1,f_2$ in destination order. Without interchange the coupling equation is $f_2 J=J f_1$. With interchange it is $f_2=J f_1 J$. On the lower and cross blocks each $f_i$ sends
$$
(C,u)\longmapsto (d C,\ d(zu+C\psi^t)).
$$
These entries detect all parameters since $C$ can be the identity, and $J$ leaves them unchanged. Hence $f_1=f_2=f$. The interchange equation further requires $d(z^2+1)C_{11}=0$ identically by comparing top entries. In particular interchange is impossible for nonsquare $-1$. The simultaneous shears $P(1,\psi)$ on both blocks in both modes always act, as congruence by a shear commutes with $J$. Their third components are unipotent as before.

Twist the first mode by a matrix of determinant $c$ from each class of $(K^\times)^s$ modulo intersection with $(K^\times)^n$. For any list of fewer than $m$ original stabilizer elements choose a common old direction killed by all rows $\psi$. Scaling that direction in the first block alone centralizes all their first components when interchange is impossible. Scaling it identically in both blocks always works. Thus centralizer determinants include all $s$-th powers, giving equality of marks through arity $m-1$.

At $m$ use the duplicated basis shears $U_j\oplus U_j$ in both modes. Each differs from identity by rank two. After undoing a target twist, a simultaneous conjugation into the original group cannot use block interchange in any tuple entry since a block interchange differs from identity by rank at least $n$. Every component in the first two modes must be unipotent. This forces each block multiplier of $P(z,\psi)$ to be one and $z=1$. Thus the two components again agree. As in the rectangular argument their conjugators differ by a matrix centralizing all duplicated shears. In block form each of its four blocks must commute with all $U_j$, hence has scalar diagonal and only a possible extra first row. In the basis grouping corresponding coordinates together the full matrix is block upper triangular with the same two-by-two diagonal block repeated $n$ times. Its determinant is an $n$-th power. This contradicts the chosen determinant classes and proves the threshold. $\square$
