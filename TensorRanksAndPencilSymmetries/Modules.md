# Two tensor subspaces determine the permutation group on every exterior power of a heart

Let $k$ be any field and $m\ge 7$. In the permutation module $k^m$ put

$$
H=\{x\mid \textstyle\sum_i x_i=0\},\qquad
V=H/(H\cap k\mathbf1),\qquad n=\dim V .
$$

The dot product induces a perfect symmetric pairing $B$ on $V$, since $H^\perp=k\mathbf1$. For an edge $e=ij$ of the complete graph, let $v_e$ be the class of $e_i-e_j$ in $V$, with either orientation. Fix $1\le r<n$ and put $W=\bigwedge^r V$. Write $\rho$ for the action of $S_m$ on $W$.

**Theorem.** There are two explicit subspaces, one in $\operatorname{End}(W)^{\otimes2}$ and one in $\operatorname{End}(W)\otimes W$, whose simultaneous stabilizer in $\mathrm{GL}(W)$ is

$$
\mathbf G_m\times S_m,\qquad (c,\sigma)\longmapsto c\rho(\sigma)
$$

as a group scheme over $k$, with $S_m$ constant. The first subspace has dimension $\binom m2$. Its construction recovers a reduced configuration of exactly $\binom m2$ projective points by quadrics. The second subspace distinguishes the exterior incidence at these points, including in the middle degree $2r=n$.

The tensor degrees are independent of the exterior degree. The statement allows characteristic two, characteristic dividing $m$ or $r$, and reducible exterior powers.

## Construction

Write $E=\operatorname{End}(W)$, with the conjugation action. Set

$$
A_e=1-\rho((ij)),\qquad
U_e=v_e\wedge\bigwedge^{r-1}V\ \subset W.
$$

If $r>n/2$, replace $U_e$ by its orthogonal complement **after** forming it, using the determinant pairing on $W$ induced by $B$. Define

$$
D=\sum_e k(A_e\otimes A_e)\subset E\otimes E,\qquad
T=\sum_e A_e\otimes U_e\subset E\otimes W.
$$

Scalars and permutations preserve both spaces. To prove the converse we use the action on edges, then the action on exterior monomials.

## Rectangle functionals

For $X\in\operatorname{End}(V)$ let $d_r(X)$ act by applying $X$ in each of the $r$ exterior positions and summing. Then

$$
A_e=d_r(X_e),\qquad X_e(x)=B(v_e,x)v_e.
$$

Indeed the transposition on $V$ is $1-X_e$, and all terms with two or more copies of $X_e$ vanish in the exterior expansion. The kernel of $d_r$ consists of scalars $aI$ with $ra=0$. To see this, use the exterior basis. For $i\ne j$ one can choose an $r$-subset containing $j$ and missing $i$. The coefficient for replacing $j$ by $i$ gives the corresponding off-diagonal entry up to sign. Once the matrix is diagonal, comparison of subsets differing by one place shows that all diagonal entries agree.

For four distinct indices $i,a,j,b$ write

$$
R=\{i,a\}\times\{j,b\}
$$

for the four unordered cross edges. There is a linear functional $L_R$ on $E$ taking values $\pm1$ on the $A_e$ for $e\in R$ and zero on the others. On the image of $d_r$ prescribe

$$
L_R(d_r(X))=B(v_{ia},Xv_{jb}).
$$

This vanishes on the scalar ambiguity since the two edges are disjoint. Extend the functional linearly to $E$. Its claimed values follow by multiplying the two dot products.

Given $R$ and distinct $f=ij,g=i'j'$ in $R$, orient them from its first part to its second. Choose three distinct indices $a,b,c$ outside the four vertices of $R$. The rectangles

$$
P=\{i,a\}\times\{j,b\},\qquad
Q=\{i',b\}\times\{j',c\}
$$

meet $R$ just in $f$ and $g$ respectively, and share no edge with each other. Also, for any fixed edge there exist two rectangles meeting precisely in that edge, by using four distinct additional vertices.

## The square equations recover the edges

Applying $L_P\otimes L_Q$ for rectangles meeting precisely in $e$ extracts the coefficient of $A_e\otimes A_e$ up to sign. Thus these tensors are independent, and in particular the $A_e$ are nonzero and pairwise nonproportional.

Consider the projective equations on $[Z]\in\mathbf P(E)$ given by $Z\otimes Z\in D$. Work over any local $k$-algebra, with $Z$ having a unit coordinate. In

$$
Z\otimes Z=\sum_e c_e A_e\otimes A_e
$$

some $c_e$ is a unit, by reduction modulo the maximal ideal. Extracting it as above shows that some $L_R(Z)$ is a unit. Contracting the first factor by $L_R$ gives $Z=\sum_{f\in R} z_f A_f$. For distinct $f,g\in R$, apply $L_P\otimes L_Q$ with the disjoint rectangles constructed above. The right side vanishes and the left side is $\pm z_f z_g$. Some $z_f$ is a unit, hence all others are zero. This proves that the projective scheme is precisely the disjoint union of the reduced points $[A_e]$. Indeed this description on local rings glues, since the points stay distinct over every residue field.

An element stabilizing $D$ therefore permutes the edge lines locally. The relation $[A_e,A_f]=0$ for distinct edges is exactly disjointness. For disjoint edges this follows from commutation. For adjacent edges the commutator is

$$
d_r\!\left(B(v_e,v_f)
\big(v_e B(v_f,-)-v_f B(v_e,-)\big)\right).
$$

The identity follows by expanding the two derivations, whose different-position terms cancel. The endomorphism inside has rank two, since $B(v_e,v_f)=\pm1$, the two vectors are independent even modulo constants, and $B$ is perfect. It cannot belong to the scalar kernel.

Consequently the permutation of lines comes from a unique permutation of vertices. Indeed the stars are exactly the pairwise incident families of size $m-1$. A pairwise incident family containing $ij,ik$ either lies in a star or is contained in the triangle on $i,j,k$. Intersecting stars recovers every edge. Composing with the inverse vertex permutation leaves an element $h$ preserving every line $k A_e$ by conjugation, locally over the base.

## Exterior incidence removes the remaining freedom

Put $s=\min(r,n-r)$. We may identify $W$ with $\bigwedge^s V$ so that all the chosen $U_e$ become $v_e\wedge\bigwedge^{s-1}V$. For $r>n/2$, use the determinant pairing to identify $W$ with its dual, then the perfect exterior product pairing with a chosen volume form to identify this dual with $\bigwedge^{n-r}V$. The annihilator of the original wedge space consists exactly of the wedges divisible by $v_e$, as is seen in a basis starting with $v_e$.

For each edge $e$ we claim

$$
\{w:A_e\otimes w\in T\}=U_e.
$$

The inclusion from right to left holds by definition. For the other direction apply $L_R$ in the first factor for every rectangle containing $e$. This forces $w\in\sum_{f\in R}U_f$. Write $e=ij$ and choose $n$ of the differences $e_t-e_j$, $t\ne j$, including $e_i-e_j$, as a basis of $V$. They form a basis before quotienting if $n=m-1$, and otherwise the unique relation among all $m-1$ differences is their sum, so any one can be omitted.

For two other basis indices $a,b$, take $R=\{i,a\}\times\{j,b\}$. Its four vectors span the three basis directions indexed by $i,a,b$, by taking differences. Hence $w$ is a combination of exterior monomials meeting $\{i,a,b\}$. Any degree-$s$ monomial missing $i$ misses at least two further indices, since $n\ge5$ and $s\le n/2$. Choosing those as $a,b$ excludes that monomial. This proves the claim, also over local algebras.

Since $h$ preserves $T$ and every edge line, it preserves each $U_e$. In the basis just chosen this makes $h$ diagonal on exterior monomials. Indeed each monomial line is the intersection of the $s$ corresponding coordinate wedge spaces. For distinct basis indices $a,b$ and an $(s-1)$-subset $J$ avoiding them, write the basis vectors as $u_t$ and the exterior monomial as $u_J$. Preservation of the space divisible by $u_a-u_b$ forces the diagonal entries on $u_a\wedge u_J$ and $u_b\wedge u_J$ to agree. This follows by reducing $h((u_a-u_b)\wedge u_J)$ modulo $u_a-u_b$. Any two $s$-subsets are joined by single exchanges, so $h$ is scalar.

This proves the asserted factorization over every local $k$-algebra. It is unique by the action on stars. The local factorizations glue, proving the group scheme statement. In particular the tangent space of the simultaneous stabilizer at the identity consists only of scalars.
