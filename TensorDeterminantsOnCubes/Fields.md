# Three determinants from a partial diagonal in characteristic two

Let $K=\mathbb F_{2^m}$ in explicit coordinates, with $m$ allowed to grow. Use trilinear forms and substitution on arguments. A tensor is **symmetrizable** here if three independent basis changes turn it into a symmetric form. These basis changes need not be given.

**Theorem 1.** Consider concise symmetrizable three-tensors. For a symmetric presentation $F$ on an $n$-space $V$ put
$$
B(v,w)=F(v,v,w)=v^{[2]t} M w
$$
where brackets mean entrywise powering. Put $r=\dim\ker M$. Let $C$ be the centroid acting on $V$, and $D=\det(C^\times)\le K^\times$.

Suppose $r=O(\log N)$ in input length $N$ and $3\nmid[K^\times:D]$. Then special-linear comparison reduces deterministically in polynomial time to **one ordinary tensor comparison over the same field**. This works for three arbitrary prescribed nonzero determinants. Both conditions and symmetrizability can be tested in polynomial time. There is no bound on the dimensions of the nonsingular parts, the centroid or its radical.

* In odd extension degree $m$ the arithmetic condition is automatic. In even degree it suffices that just one geometric local centroid summand of $V$ have dimension prime to three.
* When $r=0$, ordinary comparison on the original pair and explicit scalar tests suffice. In particular, for symmetric inputs themselves over odd-degree fields with $M$ nonsingular, determinant-one comparison is equivalent to ordinary comparison together with $\det M_0=\det M_1$.

Theorem 2 below treats a residual case in even degree by a reduction to a fixed four-element field. The target of that second reduction retains one determinant test. The results concern the reverse direction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). They do not settle that direction for arbitrary tensors.

The pairing $B$ is Frobenius linear in its first argument and linear in its second. See also [Cheng on $q$-bic forms](https://arxiv.org/abs/2301.09929). The full trilinear tensor is retained throughout. The pairing alone need not determine it.

## Recovering a symmetric presentation

For a concise symmetric $F$, write $C$ for the endomorphisms movable across all three arguments. They form a commutative algebra. Indeed two successive operators on one argument can be moved to the two other arguments and brought back in either order. Conciseness gives commutation and the product is again movable. An operator movable between just two arguments is movable between all by symmetry. More generally the relation
$$
F(Px,y,z)=F(x,Qy,z)
$$
implies $P=Q\in C$. Indeed by symmetry the operator $P$ in either other argument can be moved as $Q$ to the remaining one, so $Q$ is movable between any two arguments. Apply conciseness.

For an input $T$ on three equally sized spaces $X,Y,Z$, solve the linear system for $u:X\to Y$ given by
$$
T(x,u x',z)=T(x',u x,z).
$$
This solution space is a module by right composition over the centroid of $T$, computed as triples of operators whose applications to the three slots give the same tensor. Each projection of the centroid is faithful by conciseness. In a symmetrizable instance this solution module in symmetric coordinates is exactly $C$ by the preceding paragraph. Thus find an isomorphism from the regular centroid module to the solution module and take the image of the unit. It is invertible on a symmetrizable instance because a generator of the regular module is a unit. Do the same for $v:X\to Z$. Test invertibility and symmetry of $F(x,y,z)=T(x,uy,vz)$, rejecting failed tests for the purpose of recognition. If both changes exist they give the two generating transpositions for symmetry. This is deterministic polynomial time by [Brooksbank and Luks, Testing isomorphism of modules](https://www.sciencedirect.com/science/article/pii/S0021869308003748).

For a comparison from side 0 to side 1 write $P_1,P_2,P_3$ for its maps in symmetric presentations, so $F_0(x,y,z)=F_1(P_1x,P_2y,P_3z)$. Bring the three desired determinants into these coordinates by the known basis changes, obtaining targets $d_1,d_2,d_3$. Every comparison has
$$
 P_1=h,\qquad P_2=ha,\qquad P_3=hb,\qquad
 a,b\in C_0^\times,\qquad h C_0h^{-1}=C_1.
$$
Indeed applying all three maps conjugates the two triple centroids. The images of the identity maps in the two linear systems just used are $P_2P_1^{-1},P_3P_1^{-1}\in C_1^\times$. In particular the map
$$
 J=P_2P_1^{-1}P_3=hab
$$
satisfies
$$
 B_0(v,w)=B_1(hv,Jw),\qquad
 \det P_1\det P_2\det P_3=(\det h)^2\det J .
 \tag{1}
$$
This proves invariance of the corank and of $D$ under changes of symmetric presentation.

## The scalar tests

For each local summand $C_i$ of $C$ let $E_i$ be its residue field and let $m_i=\dim_K(V_i)/[E_i:K]$ for the corresponding module summand. A composition series has $m_i$ factors isomorphic to $E_i$. Hence a unit acts there with determinant the $m_i$-th power of the field norm of its residue. Residues lift and norms are onto. Thus
$$
 D=(K^\times)^g,\qquad g=\gcd(2^m-1,m_1,m_2,\ldots).
$$
The geometric local summands have exactly these dimensions $m_i$ since $E_i/K$ is separable. To obtain $C_i$, decompose the regular module into indecomposables and use the corresponding idempotents. Over a finite commutative local algebra the nonunits are precisely the nilpotents, found as the kernel of a sufficiently high power of Frobenius, linear after untwisting coefficients. It suffices to use a power of two at least $\dim C$. The deterministic decomposition bound is polynomial at fixed characteristic by [Chistov, Ivanyos and Karpinski, Theorem 5](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=7). Test membership in $D$ by raising to $(2^m-1)/g$.

Necessarily $d_2/d_1,d_3/d_1\in D$. Check these ratios. For any comparison its three determinants coincide modulo $D$. If their product is $d_1d_2d_3$, their common class has the same cube as the class of $d_1$. When $3\nmid g$, the classes are equal. Correct the first two determinants by precomposing with units of $C_0$ and the third by the inverse of their product. Moving operators across arguments proves that the comparison is preserved and the product condition gives the third determinant. Thus it remains to impose just the product.

## Imposing the product in an ordinary comparison

The maps $h$ and $J$ in (1) carry the left and right kernels $L_0,R_0$ of $B_0$ to $L_1,R_1$ respectively. Use ordered bases on each side adapted separately to each kernel, kernel first, with each full basis of determinant one. Denote by $M'_i$ the nonsingular quotient matrices in the two resulting bases. Equation (1) gives
$$
 \det P_1\det P_2\det P_3=
 \frac{\det M'_0}{\det M'_1}\,(\det(h|_{L_0}))^2 \det(J|_{R_0}).
$$
All determinants between subspaces are relative to the chosen bases. The quotient formula follows by taking determinants of the twisted pairing equation on the quotients. An empty determinant is one.

To impose this equality with the desired product, it is important to realize $J$ on the very same comparison. Name the solution space $U$ of the first linear system as a subspace of $\operatorname{Hom}(X,Y)$ on each side. Its induced map is $u\mapsto P_2uP_1^{-1}$. Name another copy of $V$ with a bilinear arrow from $U$ and the third mode given in symmetric coordinates by $(u,z)\mapsto uz$. This is surjective since $U=C$ contains the identity. Its induced map must be $J$, by taking $u=1$. Conversely it is compatible for every $u$ since $u,b$ commute. Thus no extra condition has been imposed.

Name the kernels and their inclusion arrows in the first mode and the new copy, respectively. Form the exterior powers of these two $r$-spaces using the successive wedge products. Products span and force the induced maps, also in characteristic two. The top lines carry the two restricted determinants. On the tensor product of two copies of the first top line and one of the second, prescribe the scalar
$$
 d_1d_2d_3\,\det M'_1/\det M'_0
$$
by two nonzero marked vectors in the indicated bases. This imposes precisely the product test. At $r=0$ simply check the scalar directly. The spaces and arrows cost polynomial size since $2^r$ is polynomial. The [named tensor construction, Theorem 1(2) with zero weights](../DeterminantCharacterReductions/Markers-v2.md) converts the whole system to one ordinary tensor pair over $K$. This proves Theorem 1.

## Descent without a norm power

The following observation applies to diagrams with arbitrary extra restrictions. Suppose $K/k$ is a finite extension of finite fields of degree $e$, $\sigma$ generates its Galois group and $S$ is an invertible $\sigma$-semilinear map on $V=K^n$. It need not satisfy $S^e=1$. Set
$$
 D_S=\{u\in\operatorname{End}_K(V):uS=Su\},
$$
a $k$-algebra. There exists a $D_S$-submodule $W\subset\operatorname{Res}_{K/k} V$ of $k$-dimension $n$ with
$$
 \det_k(u|_W)=\det_K u \qquad (u\in D_S).
 \tag{2}
$$
It can be found in deterministic polynomial time for fixed characteristic given the fields and automorphism in explicit coordinates. Just taking the entire restriction of scalars would instead give the $e$-th power, since $\det_K u$ belongs to $k$.

**Proof.** Let $A=S^e$ and $R=k[A]$. Its minimal polynomial over $K$ has coefficients in $k$ by semilinear conjugation, so $K[A]=K\otimes_k R$ with conjugation by $S$ acting on coefficients by $\sigma$. There is a unit $c\in K[A]$ with $\prod_{j=0}^{e-1}\sigma^j(c)=A^{-1}$. Indeed the norm on units is onto for this scalar extension of any finite commutative $k$-algebra. Modulo the radical it is onto by finite-field norms, since each residue field extends to a product of finite fields and the norm is the product of the field norms. On consecutive radical layers the norm on principal units induces the trace on coefficients by expanding the product. The trace is onto by separability, so lift successively.

Thus $(cS)^e=1$, and each $u\in D_S$ commutes with $cS$. The fixed vectors $W_*$ of $cS$ give a $k$-form of $V$ by Galois descent. Explicitly, sums $\sum_{j=0}^{e-1}(cS)^j(av)$ are fixed for $a\in K,v\in V$. If a $K$-linear functional kills all such sums, independence of the distinct field automorphisms forces it to kill every $v$. A $K$-basis of fixed vectors therefore exists and fixed vectors have $k$-coefficients in it. This proves (2) for $W_*$.

No norm equation needs to be solved in the algorithm. As a $D_S$-module, restriction of scalars of $V$ is the direct sum of $e$ copies of $W_*$. Compute $D_S$ by linear equations over $k$. Decompose the restricted module over this algebra and group its indecomposables by isomorphism using the two module algorithms above. Take one $e$-th of each multiplicity. Krull–Schmidt makes this possible and gives a submodule $W$ isomorphic to $W_*$, proving (2).

In particular if a comparison $h$ must intertwine two such operators, first find any invertible $K$-linear intertwiner $h_*$ by module isomorphism over $k$, marking multiplication by a basis of $K$ and the operator. Reject if none exists. In the restricted diagram over $k$, mark $W$ and $h_* W$ with the bases related by $h_*$. These subspaces are automatically matched since $h_*^{-1}h\in D_S$. Their map has determinant $\det_K h/\det_K h_*$ by (2). All other $K$-linear and multilinear constraints persist simply by expanding in $k$-coordinates and retaining the scalar multiplications. This preserves the individual determinant on a common comparison even if $e$ is divisible by $|k^\times|$.

## A fixed target for even extension degree

**Theorem 2.** For concise symmetrizable tensors drop the arithmetic condition of Theorem 1 and assume $M$ nonsingular and $C=K$ on both sides. Over **every** $\mathbb F_{4^e}$ the three prescribed determinants reduce to a disjunction of at most three comparisons over $\mathbb F_4$, each with a single prescribed determinant on one named space. Equivalently the targets can be taken to be special-linear three-tensor comparisons over $\mathbb F_4$. No ordinary comparison or symmetric presentation is supplied.

**Proof.** In symmetric coordinates we need $(h,ha,hb)$ with scalars $a,b$ satisfying
$$
 a^n=d_2/d_1,\qquad b^n=d_3/d_1,\qquad
 (\gamma F_1)(hx,hy,hz)=F_0(x,y,z),
 \qquad\det h=d_1,\quad \gamma=ab .
$$
Find all choices for the first two equations by polynomial factorization in characteristic two. For example the algebra of a squarefree polynomial splits into its field factors by decomposing its regular module as above. For roots one can first take the gcd with $X^{|K|}-X$ by modular powering. Reject if either list is empty. The possible products form a coset of the $n$-th roots of unity in $K$. Products differing by a cube in that subgroup are equivalent by rescaling $h$ by an $n$-th root of unity. The subgroup is cyclic, so retain at most three representatives.

For a chosen product write $B_0,B_1$ now for the two **matrices** $M_0,\gamma M_1$. Every allowed $h$ satisfies
$$
 B_0=h^{[2]t} B_1 h .
$$
Apply the twisted transpose to get $B_0^{[2]t}=h^{[2]t}B_1^{[2]t}h^{[4]}$. Consequently $h$ intertwines the two invertible fourth-power semilinear operators
$$
 S_i(v)=B_i^{-1}B_i^{[2]t}v^{[4]} .
$$
Use (2) for $k=\mathbb F_4$, retaining the full trilinear comparison. The sole remaining determinant test over $k$ prescribes $d_1/\det_K h_*$ on $W$. If the target is outside $k^\times$ discard this product. A nonzero constant in $k$ can be included in the determinant character by prescribing a map on a marked line. Thus the [same named tensor construction](../DeterminantCharacterReductions/Markers-v2.md) with weight one on $W$ and an inverse constant on a line yields one special-linear comparison per product. Indeed its attainable determinant triples are exactly those with product in the resulting character image. This proves the claim.

The fixed target in Theorem 2 carries a genuine orientation condition. Descent alone gives no removal of that condition. For related fixed-field results see [special unitary comparison over four elements](../SpecialUnitaryTensorDescent/Balanced.md).

## Arbitrary centroid with perfect partial diagonal

**Theorem 3.** Let $K=\mathbb F_{4^e}$ and take any concise symmetrizable inputs with $r=0$. Allow an arbitrary centroid. Polynomially many **nonadaptive** queries of the kind in Theorem 2 suffice. Moreover, nonadaptive **ordinary** tensor comparisons over the **original** $K$ suffice under either of the following sufficient conditions.

* $3\mid |D|$, equivalently some geometric local centroid summand has dimension not divisible by the full three-part of $|K^\times|$.
* Every residue field degree of the source centroid is divisible by three.

In particular when $C=K$, three ordinary queries suffice if $v_3(n)<v_3(|K^\times|)$, even when both valuations are positive. For general $C$ a bound of $9n^2$ queries suffices in the four-element target and $3n^2$ in the ordinary cases. All constructions are deterministic polynomial time in the dense input length including the field description.

**Proof.** First check the two ratios and the product in Theorem 1. Use the source determinant subgroup $D$. What remains is existence of an ordinary comparison whose first determinant has class $d_1D$. Indeed the other two determinants then have the correct classes and the correction by centroid units from Theorem 1 applies without any coprimality.

The centroid has no nonzero element $c$ of square zero, since $B(cv,w)=B(v,c^2w)$ and $B$ is nonsingular. Hence it is a product of finite fields. Its primitive idempotents give a direct sum of tensors, since moving an idempotent between two different summands gives zero on mixed triples. The centroid on each block is exactly its field factor, as operators on a block extend by zero. Every comparison sends blocks bijectively to blocks through the common induced centroid isomorphism. Fix bases of the blocks, concatenate in a fixed order and convert the target determinants to these frames. Block permutations contribute no signs in characteristic two.

Consider possible corresponding blocks with centroid fields of degree $f$ and equal module rank $b$. Otherwise the blocks cannot match. Take each of the $f$ field identifications over $K$ in turn, using a common field $E$ of degree $f$. They can be listed by factoring a primitive element polynomial and taking the Frobenius conjugates. A primitive field generator is obtained by finding an element of full degree in each maximal prime-power subfield of $E/K$ and adding them. For degree $\ell^a$ choose outside the subfield of degree $\ell^{a-1}$ by linear equations for Frobenius fixed spaces. If a Galois subgroup fixing the sum is nontrivial, it contains a subgroup of prime order $\ell$ which acts only on the corresponding summand and moves it, a contradiction. The degree-one case is immediate.

In these coordinates the block form is the trace of a unique $E$-trilinear symmetric form $\Phi$. Define it by
$$
 \operatorname{Tr}_{E/K}\big(t\Phi(x,y,z)\big)=F(tx,y,z)\qquad(t\in E).
$$
The trace pairing is perfect and the operators in $E$ move between slots, proving the assertion. Its partial diagonal over $E$ is nonsingular since a left radical vector would also be one over $K$. For the chosen field identification the maps of any comparison are $E$-linear, and the comparisons are exactly
$$
 (h,ha,hb'),\qquad
 \Phi_0=(\gamma\Phi_1)\circ(h,h,h),\qquad
 a,b'\in E^\times,\quad ab'=\gamma .
$$
Indeed apply the calculation $P_2=ha,P_3=hb'$ on the underlying $K$-space with centroid $E$, and use the trace equation for all $t$. In the converse direction choose $a=\gamma,b'=1$.

Only the first determinant modulo $D$ is needed. Scaling $h$ by any $t\in E^\times$ changes it by $\operatorname{N}_{E/K}(t)^b\in D$ and replaces $\gamma$ by $\gamma/t^3$. Thus retain just three representatives of $E^\times/(E^\times)^3$. These can be obtained without finding a multiplicative generator. Start with a primitive cube root of unity and repeatedly take a cube root while possible. Factoring cubics suffices and the order triples at each step. The final element is a noncube, so one, this element and its square suffice.

For each choice of $\gamma$, apply the semilinear intertwining step of Theorem 2 over $E$ to the matrices of $\Phi_0,\gamma\Phi_1$. If the necessary intertwiner $h_*$ exists, the possible determinants over $E$ have the form
$$
 \det_E h_* \cdot z,\qquad z\in\mathbb F_4^\times.
$$
The three tests on $W$ over $\mathbb F_4$ determine exactly which occur. In the original $K$-bases of the blocks this gives first determinant
$$
 \det_K h_* \cdot z^f.
$$
Indeed the quotient $h_*^{-1}h$ acts $E$-linearly on the source, and restriction of scalars takes its determinant to the field norm. Since $z\in K$, this contributes $z^f$. Here $\det_K h_*$ is computed from its actual $K$-matrix and incorporates the chosen identification and all frame changes.

If $3\mid |D|$ or $3\mid f$, the contribution $z^f$ is always in $D$. Then one only asks if an $E$-linear simultaneous comparison between the two displayed forms exists. This is an ordinary named comparison over $K$ by restricting scalars, pinning multiplication by a basis of $E$ and marking each $K$-coordinate of the $E$-valued form. The named tensor construction gives one ordinary query. No special-linear query is needed in these cases.

For each source-target block pair retain its set of classes in $K^\times/D$. These sets are computed without knowing any matching. Choose any perfect matching of pairs with nonempty sets, rejecting if none exists. Multiply the sets along this matching, retaining all possible class products. This gives every attainable class even for comparisons following different matchings. Indeed any permutation of isomorphic source blocks lifts to an automorphism with first determinant one. For a transposition take an arbitrary comparison in one direction and its inverse in the other. Compose these to realize the permutation. Precomposition then puts any comparison onto the chosen matching without changing the first determinant. Conversely block comparisons on that matching are independent.

The quotient has at most $n$ classes, and equality is tested by membership of ratios in $D$. Thus multiplication of sets is polynomial and uses no logarithm oracle. Summing $f$ over candidate block pairs gives at most $n^2$, since the sum of source field degrees is at most $n$ and there are at most $n$ target blocks. Each identification has three choices of $\gamma$ and at most three tests per choice. This proves all the bounds.


## One ordinary instance in the ordinary cases of Theorem 3

**Corollary.** Under either sufficient condition for ordinary TI queries in Theorem 3, a deterministic polynomial-time **many-one** reduction to ordinary TI over $K$ suffices. In particular the extra queries combining isomorphic summands can be eliminated even when their field degrees and multiplicities are unbounded.

We give the details since it would be insufficient just to conjoin the possible block comparisons. We adapt the [weighted matching argument for algebra products](../OrdinaryAndSpecialLinearTensorComparison/Determinant.md#a-one-instance-construction).

Use the prechecks of Theorem 3 and include as an independent constraint the ordinary comparison of the whole tensor pair. Also check that the source and target have the same centroid multiplicities and determinant subgroup $D$, rejecting mismatches in the multisets of pairs $(f,b)$. Write the cyclic quotient $K^\times/D$ additively as $\mathbb Z/g$. For $g=1$ the ordinary comparison suffices. Otherwise use $x\mapsto x^{(|K|-1)/g}$ to identify the quotient with the $g$-th roots of unity. List those roots by factoring in characteristic two and find a generator by trying the list. All of this costs polynomial time since $g\le n$.

For each candidate block comparison of Theorem 3 giving an ordinary query, record a separate edge $e$ from its source block $i$ to target block $j$. Its label $z_e\in\mathbb Z/g$ is the computed class of $\det_K h_*$ in the chosen block frames. If the preliminary intertwiner does not exist omit that edge. An edge is called feasible if the ordinary query is positive. By Theorem 3 the labels of feasible edges on a fixed pair are exactly the possible first determinant classes. No answer is needed in constructing the edges. Let $t$ be the required first determinant class in the concatenated frames.

Use variables $u_e\in\mathbb Z/g$ and impose
$$
\sum_{e\text{ from }i} u_e=1,\qquad
\sum_{e\text{ to }j} u_e=1,\qquad
\sum_e z_e u_e=t,
\qquad
u_e\ne 0\ \Longrightarrow\ e\text{ feasible}.
$$

Given a comparison, use ones on the matching it gives and zero elsewhere. Conversely the independent ordinary constraint guarantees equal multiplicities within every ordinary block isomorphism type. In one type choose a model and comparisons from it to the source and target copies. Call their first determinant classes $x_i,y_j$. If $H$ is the image in the cyclic quotient of the first determinants of model automorphisms, the feasible labels are exactly $y_j-x_i+H$. Hence the sum in this type equals $\sum_j y_j-\sum_i x_i$ modulo $H$ by the row and column equations. Every value in that coset can be obtained on any matching in this type, by adjusting one comparison. This proves sufficiency by Theorem 3, including the absence of permutation signs in characteristic two.

To implement the variables, take one copy of the based coordinate algebra $K^{\mathbb Z/g}$ with its cyclic shift marked per variable. Algebra maps preserving the shift act by translations on primitive idempotents. Mark a triple tensor supported on $(r,s,r+s)$ to force addition of the translation amounts, using one variable for each argument, and specify constants by marking idempotents on source and target. This implements the linear system using intermediate sums.

For each implication, take the ordinary tensor pair for the edge test, denoted $X,Y$. On **both** sides place $X$ at position zero of the variable and $Y$ elsewhere, with direct sums of spaces in each slot and the coordinate algebra acting by projection. Mark their block sum as a trilinear form. The action forces translation on the summands. A zero translation is always possible, and a nonzero one is possible precisely when $X$ and $Y$ compare. This gives each implication with its own auxiliary spaces. Use the named-system construction once on all the data. The number of edges and the sizes of the cyclic systems are polynomial. This proves the corollary.


## A graph family inside the single-query case

Over every finite field of characteristic two there is a linear-side reduction of graph isomorphism to the domain of Theorem 1 even with $M=I$, scalar centroid and $3\nmid n$. The same output works for ordinary comparison and for determinant-one comparison.

For a nonempty simple graph adjoin a new universal vertex. This gives a connected graph with at least two vertices, and two such graphs are isomorphic exactly when the originals are. Indeed one may exchange any two universal vertices before deleting the added one. Use a label coordinate $a_i$ per vertex of the enlarged graph and one more label $a_*$, denoting the corresponding basis vectors by the same symbols. Each label has an auxiliary space of dimension eight, except $a_*$ which has dimension ten. Split each auxiliary basis into pairs. Set all diagonal coefficients $F_{iii}=1$ over the entire space. In addition put one on all permutations of the triples
$$
 (a_i,x,y)\quad\text{for each auxiliary pair of label }i\text{ including }*,\qquad
 (a_*,a_i,a_j)\quad\text{for each edge }\{i,j\}.
$$
All other entries are zero. Then $M=I$ by cancellation, and the side is nine times the enlarged vertex count plus eleven. Unequal graph sizes or empty graphs can be handled directly with fixed examples.

The centroid is scalar over every extension. For a movable $P$, each contraction matrix $A$ satisfies $P^tA=AP$, so its column space is $P^t$-invariant. For an auxiliary basis vector the column space is exactly the span of its coordinate covector, its partner's and its label's. Intersecting for all pairs of a label shows that the label covector spans an invariant line. Thus $P$ preserves the auxiliary sum and induces diagonal action on the quotient. On the auxiliary sum it is diagonal by movability on the diagonal tensor. For each auxiliary basis vector $x$ and each label $a$, testing $F(Pa,x,x)=F(a,Px,x)=0$ kills any auxiliary part of $Pa$. The nonzero triples equate the diagonal entries, and connectivity makes them all equal.

Every ordinary comparison is therefore a simultaneous similitude up to separate slot scalars. Each auxiliary basis vector has contraction rank three. A nonzero label coefficient gives rank at least four on its auxiliary space alone, since each auxiliary pair gives a two-by-two diagonal block with nonzero off-diagonal entries. Thus the auxiliary sum is the span of all rank-at-most-three contraction vectors. The label space is recovered as its right orthogonal space under the partial diagonal. On that space the auxiliary restrictions of contractions have rank eight or ten on the individual label axes and at least sixteen on their nontrivial mixtures. Hence the label axes are permuted, with $a_*$ distinguished. The edge triples recover the enlarged graph. Conversely a graph isomorphism extends to a permutation matching all auxiliary pairs, of determinant one in characteristic two. This proves the reduction.
