# Cancelling a tripartite tensor on arbitrary complex cores

Fix three labelled spaces $A,B,C$ of dimensions $a,b,c>0$ over the complex numbers. Write $G$ for the product of their general linear groups and $H$ for the product of their special linear groups. A product of tensors groups the factors at each party. Let
$$
 P(v)=\sum_{i=1}^n v_i\otimes e_i\otimes e_i
 \quad\text{in }\mathbb C^r\otimes\mathbb C^n\otimes\mathbb C^n,
 \qquad J_v(T)=T\otimes P(v).
$$
Assume $r\ge2$, every $r$ vectors of the list are independent, and
$$
 n>r\min(b,c).
$$
Write $G',H'$ for the groups in format $(ar,bn,cn)$ and $L=\operatorname{lcm}(ar,bn,cn)$.

**Cancellation theorem.** For nonzero tensors $T,U$ of the original format and two such lists,
$$
 J_v(T)\sim_{G'} J_w(U)
 \quad\Longleftrightarrow\quad
 T\sim_G U\quad\text{and}\quad
 \{[v_i]\}\simeq_{\mathrm{PGL}_r}\{[w_i]\}.
$$
If the projective configuration $v$ has trivial symmetry group, then for all $T,U$,
$$
 J_v(T)\sim_{H'}J_v(U)
 \quad\Longleftrightarrow\quad
 T\sim_H \zeta U\quad\text{for some }\zeta^L=1.
$$
A formula below gives the exact additional ambiguity for configurations with symmetries.

In particular, for every format one can fix **two** auxiliary tensors with rational entries, of polynomially bounded dimensions, such that two simultaneous enlarged special-linear comparisons are equivalent to the original special-linear comparison, with no residual scalar ambiguity. There is no assumption of semistability, genericity, or finite stabilizer on the original tensors. The comparison on the enlarged spaces is still special-linear.

This extends the cancellation analysis for bipartite Bell factors and the block recovery for cyclic products of diagonal pencils in [Complex special-linear tensor orbits](../ComplexSpecialLinearTensorOrbits/README.md). Here every auxiliary tensor is genuinely tripartite, with all three flattening ranks at least two. The proof allows symmetry of the auxiliary configuration to act differently on different direct summands of the core.

## Intrinsic pieces of the last two spaces

First assume the cores are concise, meaning that the images of the three flattenings onto individual parties are full. For any such tensor $T$ use the unital finite-dimensional algebra
$$
 D(T)=\{(x,y)\in\operatorname{End}(B)\times\operatorname{End}(C)^{\rm op}: x_B T=y_C T\}.
$$
Subscripts mean action on one factor. Commutativity of actions at different parties proves the multiplication rule, and conciseness makes both projections injective.

Decompose the identity into the primitive idempotents of the center. This unordered decomposition is intrinsic. Indeed the center is a finite-dimensional commutative algebra, and two decompositions into orthogonal primitive idempotents refine each other by taking products. The projections give decompositions $B=\bigoplus_j B_j$ and $C=\bigoplus_j C_j$, with each summand nonzero. The defining equation eliminates the cross terms, so
$$
 T=\sum_j T_j,\qquad T_j\in A_j\otimes B_j\otimes C_j,
$$
where $A_j$ is the first support of this summand. The $A_j$ span $A$ but may overlap. There are at most $\min(b,c)$ pieces.

In the enlarged tensor,
$$
 D(J_v(T))=D(T)^n
$$
in the natural label blocks. Indeed comparison of the two output labels $i,j$ gives an equality between the action of a block on $T$ times $v_j$ and that of the opposite block times $v_i$. For $i\ne j$ the two vectors are independent, so both blocks vanish by conciseness. For equal indices the condition is exactly the original pair equation. Thus the intrinsic pieces in the last two enlarged spaces are indexed by $(j,i)$. Their first supports are
$$
 A_j\otimes\langle v_i\rangle.
$$
An enlarged isomorphism conjugates the pair algebras and permutes these pieces bijectively. Denote its first-party map by $F$. Use primes for the target decomposition.

## Recovering projective maps without a factorization promise

Fix $j$. Among the $n$ images of $(j,i)$, at least $r+1$ have the same target piece index $j'$ apart from the line label. Their line labels are distinct. The first $r$ source and target vectors are bases. Consequently $F$ restricts on $A_j\otimes\mathbb C^r$ to an isomorphism onto $A'_{j'}\otimes\mathbb C^r$, acting in these bases by $r$ invertible block maps. The extra line has every coordinate nonzero on both sides. Applying $F$ to that line tensored with an arbitrary vector of $A_j$ shows that all the block maps are proportional. Hence
$$
 F|_{A_j\otimes\mathbb C^r}=g_j\otimes h_j.
$$
Every remaining image is then forced to have first support $g_j A_j$ tensored with the line of $h_jv_i$. Equality of two nonzero product subspaces determines both factors by taking supports. Thus $h_j$ gives a projective matching of the entire configurations.

Partition the $j$ by the projective class $\lambda=[h_j]$. The spaces $A^{\lambda}=\sum_{j\in\lambda} A_j$ form a **direct** decomposition of $A$. For every endomorphism $M$ of $\mathbb C^r$, the operator
$$
 F^{-1}(I\otimes M)F
$$
acts on each $A_j\otimes\mathbb C^r$ by $I\otimes h_j^{-1}Mh_j$. Apply a linear functional to the matrix factor of this operator to obtain an endomorphism of $A$. It acts by a scalar on each $A^{\lambda}$. Distinct projective classes give different conjugation maps since only scalars commute with every matrix. A generic choice of $M$ and functional therefore gives distinct eigenvalues for all classes, proving directness. This uses only avoidance of finitely many proper polynomial zero sets.

Taking the corresponding sums of $B_j,C_j$ gives a direct sum decomposition of $T$ in all three modes. This also explains why it would be unjustified to assume a single projective matching at the outset.

## Removing the projective maps

Choose one projective matching from $v$ to $w$. It gives an isomorphism of auxiliary tensors. Explicitly if $h v_i=d_i w_{\sigma(i)}$, use
$$
 h,\qquad e_i\mapsto d_i^{-1}e_{\sigma(i)},\qquad e_i\mapsto e_{\sigma(i)}.
$$
Undo this fixed matching on the target, so we may assume $v=w$. For each source summand $T^{\lambda}$ precompose with the inverse of the displayed symmetry on its auxiliary factors, extended by the identity on the other summands. This is a stabilizer of $J_v(T)$. After these changes $F$ restricts on every $A_j\otimes\mathbb C^r$ to a map $g_j'\otimes I$. Since the $A_j$ span, $F=g\otimes I$ globally. For instance it commutes with every $I\otimes M$.

The first supports now show that every label $i$ goes to the same label $i$. The other two maps therefore have diagonal blocks $p_i,q_i$ on these labels. Comparing equal labels gives
$$
 (g,p_i,q_i)T=U\qquad\text{for every }i.
$$
One choice of $i$ proves ordinary cancellation. The converse follows by tensoring the two isomorphisms.

For nonconcise nonzero cores, take their intrinsic supports first. The enlarged supports are the original supports tensored with the full auxiliary spaces by multiplicativity of flattening ranks. Matching them requires equal original support dimensions, to which the proof applies with the same bound on $n$. Extend maps by bases. If any support is proper, ordinary equivalence also implies special-linear equivalence in both formats. Indeed factor each map into a scalar and a determinant-one map, then realize the combined scalar by scaling one proper support and compensating the determinant on a complementary direction. The zero tensor is separate.

## Exact determinant image

In a format $d=(d_1,d_2,d_3)$ put $l_d=\operatorname{lcm}(d_1,d_2,d_3)$ and
$$
 \chi_d(f)=\prod_i\det(f_i)^{l_d/d_i}.
$$
Write $l=\operatorname{lcm}(a,b,c)$ and use $\chi,\chi'$ in the original and enlarged formats. Factoring off scalars shows that a map of character one acts on tensors as a special-linear map. Indeed the possible changes of choices of determinant roots generate $\mu_{l_d}$ as product scalars. More generally $T\sim_H\zeta U$ for some $\zeta\in\mu_L$ exactly when some ordinary map $f:T\to U$ satisfies $\chi(f)^{L/l}=1$, since $l$ divides $L$.

For a concise core let $P=\chi(\operatorname{Stab}_G(T))$. If this group is infinite it is $\mathbb C^*$, as an algebraic group image in a one-dimensional torus. Tensoring its elements with identities gives the full enlarged character image as well. So assume $P$ finite.

For every direct summand of $T$ in all three modes, of dimensions $(a_0,b_0,c_0)$, and every projective symmetry $h v_i=d_i v_{\sigma(i)}$, form the number
$$
 (\det h)^{a_0 L/(ar)}
 \left(\operatorname{sgn}(\sigma)\prod_i d_i^{-1}\right)^{b_0 L/(bn)}
 \operatorname{sgn}(\sigma)^{c_0 L/(cn)}. \tag{1}
$$
Include the whole tensor as an allowed summand. These are exactly the characters of the indicated auxiliary block symmetries. In fact $a_0/a=b_0/b=c_0/c$, by applying finiteness of $P$ to opposite scalar multiplications on two modes of the summand. Thus (1) is independent of the scalar lift of $h$.

Let $Q$ be the subgroup generated by (1). Then
$$
 \chi'(\operatorname{Stab}_{G'}(J_v(T)))=P^{L/l} Q,
$$
where the power denotes the image under powering. More generally, for one ordinary core isomorphism $f:T\to U$ the full set of enlarged transporter characters is
$$
 \chi(f)^{L/l} P^{L/l} Q.
$$
Inclusion of this coset follows by tensoring maps with identities and applying the block symmetries. For the reverse inclusion remove the auxiliary symmetries as above. It remains to compare $(g,p_i,q_i)$ with $(g,p_1,q_1)$. Their ratios fixing $T$ and acting identically on $A$ belong to the subgroup of pairs $(x,y^{-1})$ from the units of $D(T)$. This group is connected since the units are a nonempty Zariski open subset of a vector space. In particular its original character is one. For a ratio $(I,p,q)$ its contribution from just one enlarged label is
$$
 (\det p)^{L/(bn)}(\det q)^{L/(cn)}.
$$
Its $n$th power is the original character raised to $L/l$, hence one. Connectedness forces the contribution itself to be one. Thus all label maps can be replaced by those of the first label without changing the character. The resulting character is the core character raised to $L/l$, as required. With trivial projective symmetry $Q=1$, proving the special-linear assertion.

## Two lifts with no loss

For a deterministic polynomial-time choice in the two cases needed here, choose distinct integers $t_i$ so that no two different four-element subsets have matching cross ratios under any ordering. Proceed greedily. On introducing a new variable $t$, any comparison involving it on just one side is a nonconstant fractional linear function against a constant. When both sides involve it, place it first on both sides by a simultaneous reordering. The two fractional linear functions differ since the preimages of $0,1,\infty$ specify the three other points, whose sets differ. Each comparison therefore excludes at most two new integers. There are polynomially many comparisons. Trying successive positive integers and skipping previous points gives polynomial bit cost.

Use $v_i=(1,t_i)$ or $(1,t_i,t_i^2)$. The Vandermonde minors give the required independence. In the second case any symmetry preserves the conic, since two distinct smooth conics cannot share five points by Bézout. Its restriction acts by a projectivity of the parameter line. In both cases every four-element subset must be fixed setwise, forcing the permutation to be trivial for $n\ge5$. The frame property then forces projective identity.

Choose $r=2$ and $r=3$ with distinct primes $n_2,n_3>3$ sufficiently large for the two bounds, of size $O(1+\min(b,c))$ by Bertrand's postulate. Let $L_2,L_3$ denote the enlarged least common multiples. Then $L_r/l$ divides $r n_r$ and these two upper multiples are coprime. If both enlarged comparisons hold, ordinary cancellation gives a core map $f$ and its character coset in $\mathbb C^*/P$. That coset has order dividing both $L_2/l$ and $L_3/l$, hence is trivial. Some map therefore has character one, proving special-linear equivalence. The reverse implication follows by tensoring. The support and zero cases were covered above. Both lists can be constructed in deterministic polynomial time as above.
