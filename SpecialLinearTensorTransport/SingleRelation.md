# A single homogeneous relation suffices for special-linear tensor isomorphism

## 1. Result

Fix $k=\mathbb F_q$. Use tensors $A\in X_1\otimes X_2\otimes X_3$ with comparisons $(g_1,g_2,g_3)$ taking $A$ to $B$ in the natural action. Choosing the inverse transpose convention just inverts the corresponding determinant coordinates. For **any** exponents $a_1,a_2,a_3$ modulo $q-1$, we construct a pair of multiplication tensors
$$
 P_A:U\times S^{d-1}U\longrightarrow S^d U/kF_A,\qquad
 (x,y)\longmapsto xy\bmod kF_A
$$
and similarly for $B$. Here $d$ is bounded in terms of $q$ alone. The spaces are unchanged between the two tensors. The following properties hold simultaneously.

1. The set of first determinants for comparisons $P_A\to P_B$ equals the image of the original rational comparisons under
$$
 \chi(g_1,g_2,g_3)=\prod_{j=1}^3(\det g_j)^{a_j}.
$$
If this set contains one, a comparison with all three determinants one exists. In particular **one** special-linear decision on these tensors tests whether the character can be one.
2. The relation $F_A$ has no geometric linear factor. Every nonzero geometric contraction on $U$ is injective. The tensors are concise.
3. Over every extension $K/k$ the comparisons are in bijection with the original $k$-rational comparisons and two arbitrary nonzero scalars of $K$. The stabilizer has only the two scalar infinitesimal directions. In particular all three pair adjoint algebras are scalar, and every order of the projected automorphism derivatives on every mode is scalar.
4. The label dimension is a multiple of $q-1$. Moreover all positive-degree homogeneous invariants of the geometric special-linear group vanish on these tensors.

Consequently over each fixed finite field **the unrestricted reduction of special-linear TI to ordinary TI is equivalent under deterministic polynomial-time Turing reductions to its restriction to this class**. This is a reduction of the problem, not a resolution of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The size bound has a large field-dependent exponent. The argument is informal.

The construction combines the symmetric multiplication principle of [Recovering a tensor subsystem](Subsystem.md) with a representation of ordered slots by different powers of Frobenius. We give the algebra and the determinant accounting explicitly. We assume positive input dimensions, with $\dim X_1\ge3$ after reordering. A zero dimension gives the zero-tensor comparison directly, and if all dimensions are at most two we can enumerate all comparisons in constant time.

## 2. An ordered tensor with few occupied slots in most terms

Take $X_0=k$, with basis $z$ and dual basis $z^*$. For each $j=0,1,2,3$ use one copy of $X_j^*$ and $1+r_j$ copies of $X_j$, called the main copy and the extra copies. All are distinct summands of a vector space $W$. For $j>0$ choose $0\le r_j<q-1$ representing $a_j$. Let
$$
 U=kt\oplus W,
$$
and choose $0\le r_0<q-1$ so $\dim U$ is divisible by $q-1$. This is possible since each extra copy of $X_0$ adds one dimension.

A pairing tensor between a main or extra copy and its dual summand means the sum of corresponding basis tensors $\sum_i e_i\otimes e_i^*$ in the indicated order, reversed when appropriate. For every summand $V$ of $W$, choose a partner $V'$ as follows. A primal copy uses the dual of its type. A dual uses the main primal copy of its type. Thus the partner always exists, and the pairing has full support on both summands. Support of a tensor at an individual slot means the span obtained by contracting all other slots by linear functionals.

Construct an ordered tensor $T_A\in U^{\otimes L}$, with slots numbered from $0$. Slots $1,2,3$ are for the input, and slots $4,5,6$ for a normalization. For each summand $V$ give it two consecutive distinct slots $j,j+1$ among the remaining slots, with these pairs disjoint. Add one final slot to make
$$
 L=8+2\,(\text{number of summands of }W)
$$
even. The final slot is used in the full term below. In specifying a term, put $t$ at every unspecified slot.

* Include $t^{\otimes L}$.
* Put $A$ in slots $1,2,3$ on the main primal copies, and in a separate term put $z,z,z^*$ in slots $4,5,6$ using the main copy and its dual.
* For each $V$ include two terms, its pairing with $V'$ in slots $(0,j)$ and $(0,j+1)$.
* Include a full term $G$ in $W^{\otimes L}$ obtained as a product of pairing tensors on a partition of the slots into pairs. Choose one slot $j_1$ assigned to the main $X_1$ and one $j_2$ assigned to $X_1^*$. Pair $j_1,j_2$ in $G$ with respective summands $X_1^*,X_1$. For all remaining pairs use the main $X_1$ and $X_1^*$ in either order.

We make two observations. The support at $j_1$ is exactly $kt\oplus X_1^*$ and at $j_2$ exactly $kt\oplus X_1$. The inclusions follow from the terms. Contracting other slots against the projection onto $t$ gives $t$, and keeping slot zero in $W$ with every remaining slot in $kt$ isolates the full-rank pairing there. Also the support at slot zero is all of $U$ by the pairing terms with each $V$ and the pure $t$ term.

## 3. Encoding by one polynomial

Set $d=1+q+\cdots+q^{L-1}$. In the fixed basis of $U$, encode a basis word $u_{i_0}\otimes\cdots\otimes u_{i_{L-1}}$ by the monomial
$$
 \prod_{j=0}^{L-1} u_{i_j}^{q^j}.
$$
The resulting linear map $\Phi$ to $S^d U$ is injective even after extension of scalars. The base-$q$ expansion of each exponent records exactly which slots carry that variable. Set $F_A=\Phi(T_A)$. For any linear map $f$ with coefficients over a field extension or a commutative $k$-algebra,
$$
 S^d(f)\Phi(T)=
 \Phi\!\left(\bigotimes_{j=0}^{L-1} f^{[q^j]}\,\cdot T\right), \tag{2}
$$
where brackets mean entrywise powers. The identity uses the Frobenius law and holds for rectangular maps as well, with the corresponding encoding on the target.

**No linear factor.** Suppose a line $Kx$ over the algebraic closure divides $F_A$. The quotient map $\pi:U_K\to U_K/Kx$ then sends the polynomial to zero. By (2) and injectivity, the ordered tensor after applying the corresponding quotient maps in all slots must vanish. If $x$ is proportional to $t$, the surviving full term is nonzero. For the extra final slot the sparse terms all have $t$, so no cancellation with the full term is possible in this case.

For $x$ not proportional to $t$, write $x=a t+w$ with $0\ne w\in W_K$. On further quotienting every slot by the image of $t$, the full term is the only possible survivor. 
In each slot this last quotient restricts on $W$ to a map of kernel dimension one, with the relevant Frobenius twist. Each pairing of $G$ has rank $\dim X_1\ge3$ and loses at most one rank on each side. Thus each paired tensor still has positive rank, and their product is nonzero. This contradiction proves the assertion.

For any nonzero label $x$ the kernel of multiplication by $x$ modulo $F_A$ is now zero. Products span the target, so the multiplication tensor is concise. The dimension bounds for the dense tensor are polynomial for fixed $q$ because $L,d$ are constants for that field. The degrees can be bounded by taking the maximum over the finitely many exponent and padding choices for the field.

## 4. Exact comparisons of the relation lines

Work over any extension $K/k$. Suppose $f\in\mathrm{GL}(U_K)$ carries the relation line to its counterpart. Equation (2) gives
$$
\left(\bigotimes_j f^{[q^j]}\right)T_A=\lambda T_B
$$
for some nonzero $\lambda$. The two distinguished slot supports of Section 2 are defined over $k$. Each is preserved by its own Frobenius twist of $f$ and therefore by $f$, by considering the zero entries in adapted bases. Their intersection gives $f(t)=a t$ for $a\ne0$. Remove the scalar $a$ from $f$, adjusting $\lambda$. Now $f(t)=t$ and on $W$ write $f(w)=P w+\ell(w)t$ with $P$ invertible.

Decompose tensor space according to the subsets of slots occupied by $W$ instead of $kt$. For a term supported on a subset, applying the maps can only remove slots. In the output, each component missing exactly one $W$ slot must vanish. Only $G$ can have contributed, since the remaining terms have at most three occupied slots. For an omitted slot $j$, invertibility of the $P$-parts elsewhere implies that $\ell^{[q^j]}$ annihilates the support of $G$ there. Thus $G$ produces no lower components at all.

Next consider the output supported just on a single partner slot $j$ of a summand $V$. Only its pairing in slots $0,j$ can contribute. Its contribution must vanish, so $\ell$ annihilates $V$ by nondegeneracy and invertibility on the other end. This holds for every $V$. Therefore $\ell=0$. The all-$t$ coefficient now gives $\lambda=1$.

All pairing terms must now be preserved individually by their distinct slot supports. Taking the support at slot zero shows that $P$ preserves every summand $V$. Write $P_V$ for its matrix. The two pairing equations give
$$
 P_V (P_{V'}^{[q^j]})^{\mathsf T}
 =I=
 P_V (P_{V'}^{[q^{j+1}]})^{\mathsf T}.
$$
Hence $P_{V'}$ is rational over $k$ by injectivity of Frobenius, and so is $P_V$. All copies of a given primal type act by one matrix $g_i$, their dual by $g_i^{-\mathsf T}$. The triple $z,z,z^*$ forces $g_0=1$. The term at $1,2,3$ gives exactly the original rational comparison of $A$ with $B$.

Conversely these rational maps and the identity on $t$ preserve every required term, including $G$, and give the comparison on the data term. Multiplying by any common nonzero scalar $a$ is allowed on the relation line. This proves the asserted description of label maps, including the zero input tensor case. A normalized map sends $F_A$ to $F_B$ with multiplier one.

## 5. Comparison and determinant accounting on the multiplication tensors

Here are details of the multiplication principle. Since $kF_A$ has no linear syzygies, meaning $U\otimes kF_A\to S^{d+1}U$ is injective, [the reconstruction lemma](Subsystem.md) applies. Alternatively, for a label map $f$ and second map $g$, write $g'=(S^{d-1}f)^{-1}g$. For any variables $x_i,x_j$ and monomial $m$ of degree $d-2$ the expression
$$
 x_i g'(x_jm)-x_jg'(x_im)
$$
is in $S^d(f)^{-1}kF_B$ by comparing two factorizations of a product. The cyclic sum after multiplying by a third distinct variable vanishes. The injectivity just noted, also for the transformed line, forces every difference to vanish. Thus $g'(x_i m)$ is divisible by $x_i$ and the quotient is independent of $i$. Induct on degree by equating the two expressions on $x_i x_j m'$. This proves $g'$ is scalar. It follows by surjectivity of multiplication that $f$ matches the relation lines, and the comparison has form
$$
 (f,\ cS^{d-1} f,\ c\,\overline{S^d f}),\qquad c\in K^\times .
$$
Here the bar is the induced quotient map. This argument works over dual numbers too since the line multiplication injection persists by scalar extension.

Over $k$, the determinant of the label map is
$$
 a^{\dim U}\prod_{i=1}^3 (\det g_i)^{r_i}=\chi(g_1,g_2,g_3).
$$
The dual copy cancels the main copy, and $q-1$ divides the label dimension. Conversely for an original witness with $\chi=1$, choose $a=c=1$. Both symmetric powers have determinant one. Indeed for a diagonal matrix the determinant of any symmetric power is a power of the original determinant by symmetry of the monomials. Elementary additions act unipotently and together with the diagonals generate the general linear group. Use the same ordered monomial bases on both sides. For the quotients omit the first monomial $t^d$. Replacing it by the relation in the full space has determinant one on both sides since the coefficient of $t^d$ is one. Thus the quotient has determinant one as well since the relation multiplier is one. The separate bases used in Section 6 only exhibit a destabilizing subgroup. This proves the special-linear comparison criterion.

For an infinitesimal self comparison $f=1+\epsilon M$, $\epsilon^2=0$, equation (2) leaves only the variation of slot zero. Thus
$$
 (M\otimes 1\otimes\cdots\otimes1)T_A=\lambda' T_A .
$$
Full support at that slot forces $M=\lambda' I$. By the multiplication principle the other derivatives are also scalar. These and only these scalar directions occur through every jet order. Moving a pair adjoint between two slots gives an infinitesimal symmetry with opposite signs in trilinear coordinates, proving the pair-adjoint assertion. In particular, even over an algebraic closure the reduced group of components comes from the original rational symmetry group. Smoothness follows as the two-dimensional scalar torus already accounts for the tangent dimension.

## 6. Vanishing of positive-degree geometric invariants

Assign weights on $U$ summing to zero as follows. Give all basis vectors of the main $X_1$ and $X_1^*$ weight one, give $t$ weight $M>0$, and choose the main vector $z$ of $X_0$ to have weight $-M-2\dim X_1$. All other weights are zero. Every monomial from the full term has positive weight. Every other term uses $t$ in the final slot and has weight at least
$$
 M q^{L-1}-(M+2\dim X_1)\sum_{j=0}^{L-2}q^j>0
$$
for sufficiently large integer $M$, since $q\ge2$.

Give the second input the corresponding monomial weights on $S^{d-1}U$. Their sum is zero by symmetry, as is the sum in $S^dU$. Choose a monomial of least weight $w>0$ occurring in $F_A$ as pivot. Take the other monomials for the quotient basis. Add $w/\dim(S^dU/kF_A)$ to all their weights so the output sum is zero too. Clear denominators by a common positive multiple. For each nonzero multiplication coefficient the output weight strictly exceeds the sum of the input weights. This holds directly when the product is a nonpivot monomial. When it is the pivot, substitution of its relation uses only terms of weight at least $w$ before the positive shift. Thus a determinant-one one-parameter subgroup drives the multiplication tensor to zero, proving the claimed vanishing.

## 7. Assembly over the fixed field

The set of simultaneous determinant triples of the original comparisons is empty or a coset $vH$ in $(k^\times)^3$. In the nonempty case fix any one comparison for the proof only and compose with source automorphisms. The identity belongs to the coset if and only if every character $\chi$ above takes the value one somewhere on it. Indeed, if $v\notin H$, its nonidentity class in $(k^\times)^3/H$ has a nonidentity projection onto a cyclic factor by the structure theorem of finite abelian groups. That factor has order dividing $q-1$ and hence embeds into $k^\times$. The resulting character is trivial on $H$ and nontrivial on $v$. Every character into $k^\times$ is a product of powers since $k^\times$ is cyclic. The empty case gives negative answers even for the trivial character.

Test the special-linear question on the constructed pair for every one of the $(q-1)^3$ characters and take the conjunction. Different character tests may use different witnesses, and the coset argument is what justifies this step. It would generally be insufficient to test just the three individual coordinates. The number of calls is constant for the fixed field. The converse restriction is immediate.

The conclusion isolates a family on which an ordinary TI reduction would suffice. The calculation does not provide that reduction for arbitrary single relations. In particular the relation constructed here has degree congruent to one modulo $p$, so the power-relation test in [Subsystem](Subsystem.md) is not a solution for these instances.
