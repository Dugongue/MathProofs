# Which stabilizer powers can become equivalent with a catalyst?

Fix finitely many labeled parties of prescribed finite local dimensions. Consider pure finite abelian Pauli stabilizer states $A,B$. Their alphabet groups can differ. At party $i$ write $V_i$ for the local group of phase-free Pauli labels, and write $M\le\prod_i V_i$ for the subgroup stabilizing the state up to phase. Use primes for the corresponding data of $B$.

For $J$ a set of parties let $M[J]$ consist of the labels supported inside $J$. Call $J$ minimal if $M[J]\ne0$ and every proper subset gives zero. We assume only the following condition on $A$.
$$
 V_i=\sum_{\substack{J\text{ minimal}\\|J|\ge3,\ i\in J}}
          \pi_i M[J]\qquad\text{for every }i.
 \tag{1}
$$
This is a local spanning condition. We do not require that the displayed subgroups generate the entire global label group before projection.

**Theorem.** The following are equivalent. Powers and products group corresponding parties.

1. There are group isomorphisms $V_i\to V'_i$ carrying $M$ onto $M'$ jointly. They need not preserve the commutation pairings.
2. For some positive $r$ there is a finite-dimensional auxiliary density matrix $D$, possibly mixed, such that local unitary conjugation takes $A^r\otimes D$ to $B^r\otimes D$. We identify pure states with their density matrices when forming these products.
3. The state $B$ has maximally mixed one-party marginals and, for some positive $r$ and some fixed $D$ as above, a sequence of partywise filters with nonzero outputs on $A^r\otimes D$ converges after normalization to $B^r\otimes D$.
4. For $r=2$, a pure finite abelian stabilizer catalyst gives the equivalence in item 2. If all local dimensions are powers of two, $r=1$ suffices instead. If all are odd, $r=2$ works without a catalyst.
5. A pure catalyst gives the local unitary equivalence in item 2 already for $r=1$.

The catalyst in item 5 need not be a stabilizer state. The four-party example in *Failure of local unitary cancellation at four parties* exhibits a distinction already at a single matched power. Condition (1) includes all absolutely maximally entangled stabilizer states of $2k\ge4$ parties of equal local dimension. Indeed all reductions through $k$ parties are maximally mixed. Each $(k+1)$-party supported label group has order the square of the local dimension by complementary purity, and projects injectively, hence bijectively, to each of its parties. The dimension-one case is immediate.

The argument builds on [Diao's stabilizer identities](https://hexagonmath.org/pdf/2612.10865v2), and specifically on the retained blocks and binary relation tests in [Diao, *Four-Party Stabilizer States: Unique Factorization and a Filtering Gap*, Section 10](https://hexagonmath.org/pdf/2612.03826v1). We use all minimal supports together, reconstruct a copy of the full global relation even beyond their sum, and count homomorphisms of finite abelian groups with a distinguished relation. This avoids any requirement of a classification by elementary divisors.

## 1. Reductions

For a finite abelian alphabet $G_i$, the label group $V_i=G_i\oplus\widehat G_i$ indexes a basis $W_v$ of the matrix algebra, consisting of a translation times a phase character. Products add labels up to scalar, and these operators are orthogonal in the Hilbert–Schmidt inner product. The zero label gives the identity. For a subgroup $U$ of a sum of label groups, write $\mathcal P(U)$ for the complex span of the corresponding product basis elements. Then
$$
 \dim\mathcal P(U)=|U|,\quad
 \mathcal P(U)\cap\mathcal P(W)=\mathcal P(U\cap W),\quad
 \operatorname{span}\mathcal P(U)\mathcal P(W)=\mathcal P(U+W).
 \tag{2}
$$

A stabilizer state has the Weyl expansion
$$
 \rho=\frac{1}{\prod_i d_i}\sum_{m\in M}\xi_m W_m,\qquad
 |\xi_m|=1,
$$
where $d_i=|G_i|$. This follows by averaging the stabilizing operators with their eigenphases removed. In the marginal $\rho_J$ only the labels from $M[J]$ survive, with the prefactor replaced by $1/\prod_{i\in J}d_i$. Consequently
$$
 \operatorname{Tr}(\rho_J^2)=|M[J]|/\prod_{i\in J}d_i .
 \tag{3}
$$
By (1), all one-party marginals of $A$ are maximally mixed. Indeed a singleton support would preclude any larger minimal support through that party.

First suppose item 2 holds. Then (3) and multiplicativity of purity give $|M[J]|=|M'[J]|$ for every $J$, since the auxiliary marginal purity is strictly positive. Thus the lists of minimal sets coincide. Taking powers replaces the label subgroups by direct powers, preserving these lists and (1).

Item 2 implies item 3 since $B$ must then have the same one-party purities as $A$. For the converse, purify $D$ by adding a new party. A converging sequence of normalized filtered density matrices as in item 3 gives, along a subsequence, convergence of the corresponding unit purifications by compactness. The limiting purification can be aligned with the specified one by a unitary at the new party. Thus there is a pure tensor degeneration after adjoining the pure auxiliary tensor, with dimensions one at the new party for both original states. Singular filters are allowed because invertible maps are dense. Both original powers are balanced. The graded auxiliary argument of Section 4 of *Cancellation with an arbitrary third-order tensor*, which works for every number of parties up to its final cancellation step, gives exact local unitary equivalence after adjoining a common nonzero pure auxiliary, possibly different from the given one. Tracing the new party out gives item 2.

Item 4 implies item 5 by the direct-sum argument of *Cancellation with an arbitrary third-order tensor*. Indeed if $A^2\otimes C\simeq_{\rm LU}B^2\otimes C$, the normalized vector proportional to $(A\oplus B)\otimes C$ works as a catalyst for one copy. Distribute the product over the orthogonal local sums, match the two equivalent squares and swap the local registers in the cross terms. The local unitaries on the two blocks combine by direct sum. Item 5 implies item 2 immediately. Sections 2–4 extract item 1 from item 2. Sections 5–6 prove that item 1 implies item 4. Section 7 gives a prescribed catalyst at four copies. For comparison, the uniform code states on isomorphic label subgroups agree up to local coordinate permutations, so [Diao, Theorem 5](https://hexagonmath.org/pdf/2612.10865v2) already gives the analogous sufficiency statement with eight copies.

## 2. A simultaneous choice of auxiliary blocks

For the next two sections use $M,V_i$ for the labels of the **powered** state, suppressing the power $r$ in the notation, and $\rho$ for its density matrix. Put $Z=\rho\otimes D$. Let $\mathcal J$ be the common list of minimal supports of size at least three, and let $\mathcal I$ consist of the sets $I=J\setminus\{j\}$ for $J\in\mathcal J$, $j\in J$. For every $I\in\mathcal I$ the reduction $\rho_I$ is scalar. Define the unital star algebra on total party $i$ by
$$
 \mathcal D_i(Z)=\{X:[X^{[i]},Z_I]=0
                      \ \text{for all }I\in\mathcal I\text{ containing }i\},
$$
where $X^{[i]}$ acts on party $i$ with identities elsewhere in $I$. Then
$$
 \mathcal D_i(Z)=\operatorname{End}(\mathcal H_i)\otimes\mathcal D_i(D)
$$
by expanding in the matrix units of the powered state's local space $\mathcal H_i$.

Choose minimal central projections $e_i$ in all these algebras, retaining precisely the tuples with $\operatorname{Tr}(Z\bigotimes_i e_i)>0$. Such tuples exist and correspond exactly to the retained tuples for $D$, by $e_i=I\otimes e'_i$. Work in the block algebras $\mathcal B_i=e_i\mathcal D_i(Z)$ and write $\Pi_I$ for orthogonal projection onto $\bigotimes_{i\in I}\mathcal B_i$. For $I\in\mathcal I$, $\Pi_I(Z_I)$ is a strictly positive scalar multiple of the block identity. Indeed $Z_I$ commutes with the product of the block unitaries, extended by identities outside each block. Orthogonal projection is equivariant for this action. The projected element lies in the center, which is scalar since each block algebra is simple. The trace against the block identity is positive by the retained condition. The same assertion holds for the corresponding auxiliary blocks alone.

For $J\in\mathcal J$ and $I=J\setminus\{j\}$, take all contractions of $Z_J$ by arbitrary linear functionals at $j$, then apply $\Pi_I$. The resulting subspace is
$$
 \mathcal P(\pi_I M[J])\otimes U_{I,j},
 \tag{4}
$$
where $U_{I,j}$ depends only on the auxiliary blocks and contains their identity. Indeed the contractions split across the two tensor factors, and the label at $j$ determines the full supported label by minimality. Thus contraction on the original factor exposes every individual term in the Weyl expansion. On the auxiliary factor contract with the trace and use the preceding paragraph.

## 3. Recovering the relation, including labels outside the minimal supports

Use arbitrarily many formal copies of the block algebras for the same retained tuple. Besides (4) the full block algebras and their scalar lines represent the unrestricted and zero label groups, respectively. By (2) we can form intersections, sums of label subgroups, products on distinct coordinates and reorderings of coordinates. On the auxiliary spaces these operations are intersections, spans of matrix products, tensor products and reorderings. They preserve the presence of the block identity. For intersections one uses
$$
 (P\otimes U)\cap(Q\otimes W)=(P\cap Q)\otimes(U\cap W)
$$
inside a common tensor product, by imposing the individual subspace restrictions on each factor. To eliminate a label coordinate, add the subgroup free there and zero elsewhere, then intersect with the condition that the coordinate is zero. Retain eliminated slots as zero coordinates, padding any further constructions with scalar lines as required. One may instead remove such a slot by taking all linear contractions on it. On the auxiliary factor the identity survives by contracting with a normalized trace.

Fix $J\in\mathcal J$, $i\in J$. Choose $j,k$ distinct from one another and from $i$ in $J$. From (4) eliminate all coordinates except $i,k$. This gives a relation $R$ between their label groups which is the graph of an isomorphism between $\pi_i M[J]$ and $\pi_k M[J]$. Indeed either individual coordinate determines a label in $M[J]$. Impose $R(x,z)$ and $R(y,z)$ on two copies of $i$ and one of $k$, then eliminate $z$. This gives the diagonal on $\pi_i M[J]$. Sum these diagonals over $J$ to get the diagonal of the subgroup in (1).

At every step the resulting invariant space is a product of a Pauli span and a common auxiliary space containing the identity. Sum its complex dimension over retained tuples. The result is the size of the constructed label subgroup times a strictly positive number depending only on the expression and $D$. All operations were natural under local unitaries, which may permute the retained tuples but preserve this sum. Thus item 2 gives equality of the constructed subgroup sizes for the two powered states. In particular the diagonals just obtained are the **full** diagonals on both sides, since (1) holds on the first side and local dimensions agree.

Let $\Delta$ be the tensor product over parties of these diagonal operator spaces, on two formal copies of each party. It has the form
$$
 \Delta=\operatorname{span}\{W_v\otimes W_v:v\in\prod_i V_i\}
               \otimes U_\Delta ,
$$
with $U_\Delta$ containing the auxiliary identity. Orthogonally project the space
$$
 \operatorname{span}\{\Pi_{\rm all}(Z)\}\otimes\bigotimes_i\mathcal B_i
$$
onto $\Delta$. On the Pauli side this takes $\rho\otimes W_v$ to a nonzero multiple of $W_v\otimes W_v$ exactly for $v\in M$, giving the full diagonal copy of $M$. This uses the nonzero coefficient of every supported label in the Weyl expansion. On the auxiliary side the input space contains an element of nonzero trace, by the retained condition and the identity in the second register. The orthogonal projection preserves trace since its range contains the identity. Contracting the second register by all functionals, with the trace among them, now gives
$$
 \mathcal P(M)\otimes U_M
$$
where $U_M$ is common to both constructions and contains an element of nonzero trace. We do not need $U_M$ to contain the identity.

## 4. Counting finite diagrams

A test consists of finite abelian groups $E_i$ and a subgroup $F\le\prod_i E_i$. A homomorphism to the label data is a tuple of homomorphisms $\varphi_i:E_i\to V_i$ taking $F$ into $M$. We claim that the number of these homomorphisms is the same on both sides of item 2, still with the powered labels.

Take one formal variable $x_{i,e}\in V_i$ for each $e\in E_i$ and impose all relations
$$
 x_{i,0}=0,\qquad x_{i,e+f}=x_{i,e}+x_{i,f}.
$$
For each tuple $u\in F$ use a fresh copy $y_u$ of the full relation $M$ and require $y_{u,i}=x_{i,u_i}$ at each party. The number of solutions is exactly the required count. The equations apart from membership in $M$ can be constructed with identity-containing auxiliary spaces. In particular the addition graph is the sum of the subgroups $(x,0,x)$ and $(0,y,y)$ from the equality relations. Repeated variables can be represented by equal copies.

Take the tensor product of the unrestricted variable spaces and the copies of $\mathcal P(M)\otimes U_M$. It has a common auxiliary space containing an element of nonzero trace. **Project** it orthogonally onto the space of all the remaining equations built by intersections. On the Pauli side this gives the intersection because both spans use subsets of the same orthogonal basis. On the auxiliary side the projection preserves trace by the identity in its range, so the output has positive dimension. As before, summing dimensions over retained block tuples and canceling this common positive factor proves the count assertion.

Now restore the original notation for unpowered labels. The number of homomorphisms of any test to the powered labels is the $r$-th power of its count to the original ones. Hence the counts agree already for the unpowered labels. The numbers of homomorphisms injective at every party also agree. Indeed group maps by their kernel tuple $K_i\le E_i$ and induct on $\prod_i |E_i|$, testing the quotient groups with the image of $F$. Applying this to the original data as a test gives a coordinatewise injection to the primed data. Local orders agree, and $M,M'$ have equal order by (3), so these injections yield exactly the isomorphisms in item 1. This proves the necessary implication.

## 5. An auxiliary space for a nilpotent difference

Take finite abelian groups $V_i$ with perfect alternating pairings $\omega_i$ into $\mathbf Q/\mathbf Z$, and a subgroup $M$ equal to its annihilator in the sum pairing. We call such a subgroup Lagrangian. These data represent a pure stabilizer state. Indeed every finite abelian group with perfect alternating pairing is a phase group $G\oplus\widehat G$ up to isometry. Take an element of maximal order $n$ and pair it with an element giving value $1/n$ by perfection. Together they split off a nondegenerate pair of cyclic factors of order $n$ and one continues on the orthogonal complement. The commuting Weyl operators of $M$ have one-dimensional joint eigenspaces since their span has dimension $|M|=\prod_i\sqrt{|V_i|}$ by trace orthogonality.

Coordinatewise isometries carrying one Lagrangian onto another lift to local unitary equivalences, as in [Diao, Theorem 8](https://hexagonmath.org/pdf/2612.10865v2). For clarity, choose Weyl images of cyclic translation and character generators and rescale each to satisfy its order relation. The commutators then give all relations of the full matrix algebra because ordered monomials in these generators are a basis. The resulting star isomorphisms are implemented by local unitaries. Any discrepancy in eigenphases on the common stabilizing subgroup is a character, corrected by a Weyl operator by perfection of the ambient pairing and extension of subgroup characters. Tensor products of states correspond to orthogonal sums of the local pairings and direct sums of the label subgroups.

Assume item 1 and identify both label subgroups with $M$ in the same product of groups, using the given coordinatewise maps. Let $\omega_i,\omega'_i$ be the original and transported perfect alternating commutation pairings. There is a unique automorphism $T_i$ such that
$$
 \omega'_i(x,y)=\omega_i(x,T_i y).
$$
It is self-adjoint for $\omega_i$ by alternation. The tuple $T$ preserves $M$, since for $x,y\in M$ we have $\sum_i\omega_i(x_i,T_i y_i)=0$ and $M$ is Lagrangian for the first tuple. Write $\omega T$ for the second tuple of pairings.

**Lemma.** If $D=T-I$ is nilpotent, the states represented by $(M,\omega)$ and $(M,\omega T)$ become locally unitarily equivalent after tensoring with one and the same pure finite abelian stabilizer state.

**Proof.** Use induction on the least $s\ge1$ with $D^s=0$. The case $s=1$ is immediate. At each party, suppress the subscript and let $f:V\to E=V/\ker D$ be the quotient map. Put
$$
 \delta(fx,fy)=\omega(x,Dy).
$$
This is well-defined and perfect by self-adjointness and the kernel quotient. It is alternating as the difference of the two original alternating pairings. The adjoint $f^\dagger:E\to V$ satisfying $\delta(fx,e)=\omega(x,f^\dagger e)$ is given by $f^\dagger(fy)=Dy$. Thus
$$
 f^\dagger f=D,\qquad D'=ff^\dagger,\qquad (D')^{s-1}=0,
$$
the last identity because $D^{s-1}V\subseteq\ker D$.

Across all parties the subgroup $fM$ is isotropic, since $DM\subseteq M$. Enlarge it to a Lagrangian $N$ in the auxiliary groups with the pairings $\delta$. This is always possible by successively adjoining a member of the current annihilator outside the subgroup, using alternation. Then $f^\dagger N\subseteq M$, since $N$ annihilates $fM$ and $M$ is Lagrangian. Hence $D'N\subseteq N$.

The partywise operator
$$
 (v,e)\longmapsto (v-f^\dagger e,\ fv+e)
 \tag{5}
$$
pulls back $\omega\oplus\delta$ to
$$
 (\omega T)\oplus\big(\delta(I+D')\big).
$$
Indeed the cross terms cancel by adjointness and the two diagonal corrections are $\omega D$ and $\delta D'$. Both new pairings are perfect since the two differences are nilpotent. In particular the operator is invertible and the second new pairing is alternating. The operator takes $M\oplus N$ into itself, hence onto itself. Thus $N$ is also Lagrangian for the corrected auxiliary pairings.

Let $C_0,C_1$ be the states from $N$ with the original and corrected auxiliary pairings respectively. We have proved
$$
 A\otimes C_0\simeq_{\rm LU} B\otimes C_1 .
$$
Induction supplies $F$ with $C_0\otimes F\simeq_{\rm LU} C_1\otimes F$. Therefore $C_0\otimes F$ is a common catalyst for $A,B$, completing the induction. $\square$

## 6. Two powers suffice

We can work separately on the primary parts. The groups, pairings and label subgroups split, since different primary parts pair trivially and every finite abelian subgroup is closed under taking primary components. Fix one prime. Let $R=\mathbf Z[T]$ be the finite commutative ring acting on the product of the local label groups. The trivial group case can be dropped. Its element $T$ is a unit since it has finite order. Every element acts separately at each party, takes $M$ into itself and is self-adjoint for $\omega_i$ at each party. Thus an invertible matrix over $R$ acts by local automorphisms on copies of the labels, taking the corresponding power of $M$ onto itself, with transpose as adjoint. Use the decomposition of a finite commutative ring into local rings with nilpotent maximal ideals and finite residue fields.

At the prime two, take a unit $u\in R$ with $u^2 T$ equal to one in every residue field. This is possible by perfection of finite fields of characteristic two. Pulling back $\omega T$ by $u$ preserves the label subgroup and replaces $T$ by $u^2T$. Its difference from the identity is nilpotent. The lemma therefore gives a catalyst already for one copy.

At any odd prime $T$ is a sum of two squares in $R$. Indeed in each residue field the sets of squares and $T$ minus squares intersect by cardinality. At least one resulting coordinate is a unit and the equation lifts by successive correction modulo powers of the maximal ideal, since the derivative in this coordinate is a unit. For $T=a^2+b^2$ the matrix
$$
 \begin{pmatrix} a&-b\\ b&a\end{pmatrix}
$$
has determinant $T$ and transpose times itself $T I_2$. Thus the two-copy pairings are isometric compatibly with the squared label subgroup. No catalyst is required for this part.

Combining the parts proves item 4. The sufficient construction uses no minimal support condition.

## 7. Four powers with a prescribed catalyst

The auxiliary state in Section 5 depends on the label comparison. A higher power permits a fixed choice. Under item 1, four copies suffice with just the catalyst $A\otimes B$.

**Lemma.** For a finite commutative unital ring $R$ and a unit $t$, the two six-dimensional symmetric matrices
$$
 \operatorname{diag}(I_5,t),\qquad \operatorname{diag}(t I_5,1)
 \tag{6}
$$
are congruent over $R$.

**Proof.** By the decomposition of a finite commutative ring into local rings it suffices to work locally, with nilpotent maximal ideal $\mathfrak m$ and finite residue field. In odd residue characteristic, $t$ is a sum of two squares. Modulo $\mathfrak m$ the sets of squares and $t$ minus squares intersect by cardinality. At least one of the resulting coordinates is a unit and the equation lifts by successive correction modulo powers of $\mathfrak m$, since its derivative there is a unit. For $t=a^2+b^2$ the columns $(a,b)^t,(-b,a)^t$ give a congruence from $I_2$ to $t I_2$. Apply this to four coordinates and reorder the remaining ones.

Suppose the residue characteristic is two. After multiplying $t$ by a square unit we may suppose $t\equiv1\pmod{\mathfrak m}$ by perfection of the finite residue field. This does not affect the congruence question. Split $I_5$ along the constant vector, of norm $5$, and its orthogonal complement, the sum-zero submodule. In the basis of differences with the fifth coordinate the latter has Gram matrix $G=I_4+\mathbf 1\mathbf 1^t$. This is the polar matrix of the integral quadratic polynomial
$$
 q(x)=\sum_i x_i^2+\sum_{i<j}x_i x_j ,
$$
and $\det G=5$ is a unit. Now $q$ and $tq$ are isometric over $R$. They agree modulo $\mathfrak m$. Given agreement through a linear substitution modulo $\mathfrak m^k$, correct the substitution on the right by $I+E$ with entries of $E$ in $\mathfrak m^k$. The change in the substituted quadratic polynomial modulo $\mathfrak m^{k+1}$ is $x^t G E x$, starting with identity modulo $\mathfrak m$. This realizes every required correction by taking $GE$ upper triangular with the desired coefficients. Continuing until the ideal power vanishes and polarizing gives $G$ congruent to $tG$.

It remains to compare $\operatorname{diag}(5,t)$ with $\operatorname{diag}(1,5t)$. Choose $z$ solving
$$
 z+z^2=-(1+t)/5,
$$
starting from zero in the residue field. The derivative is a unit so the same lifting argument applies. Then $x=1+2z$ satisfies $5x^2+4t=1$. The columns $(x,2)^t,(-2t,5x)^t$ have determinant one and give the required congruence. This proves the lemma. $\square$

Apply (6) in the finite ring $\mathbf Z[T]$ for all primary parts together, with $t=T$. By the transpose argument in Section 6 this gives local commutation-preserving isomorphisms of the label data for $A^5\otimes B$ and $B^5\otimes A$. They lift to local unitaries by Section 5. This proves the prescribed-catalyst assertion.
