# Determinant products from the perpendicular filtration

Let $K=\mathbb F_{2^m}$, $M=2^m-1$, in explicit finite-field coordinates. The extension degree may grow. We compare trilinear forms by three independent maps $P_i$, with
$$
 T_1(P_1x,P_2y,P_3z)=T_0(x,y,z).
$$
The extra test is $\prod_i\det P_i=d$ for any given $d\in K^\times$.

**Theorem.** Suppose the inputs are concise and admit symmetric presentations by independent changes of bases. These changes need not be given. In a symmetric presentation $F$ on $V=K^n$ form the partial diagonal
$$
 B(v,w)=F(v,v,w).
$$
For $j\ge1$ let $b_j$ be the multiplicity of nilpotent blocks of length $j$ in the Frobenius pairing $B$, defined intrinsically below. For any fixed positive integer $A$ impose the test
$$
 b_j\le A\log_2(2+N)
 \quad\text{only for those }j\text{ with }\quad
 (-2)^j\not\equiv 1\pmod M,
 \tag{1}
$$
where $N$ is the dense input length. Under this test the determinant product problem reduces deterministically in polynomial time to **one ordinary three-tensor comparison over the same field**. Recognition is deterministic polynomial time. No assumption is made on the centroid. For $\gcd(n,M)=1$ this gives the reduction for three arbitrary individual determinant prescriptions. This includes all prime sides not dividing $M$.

In particular all lengths divisible by $2m$ have unrestricted multiplicity. The corank can grow linearly with the side, even at prime sides. This extends the [logarithmic corank result](../TensorDeterminantsOnCubes/Fields.md). The restriction to symmetrizable tensors is substantive. The theorem leaves the unrestricted [special-linear reduction question](https://arxiv.org/pdf/2306.03135#page=10) open.

## The filtration and its pairings

The form $B$ is linear on the right and square-semilinear on the left, meaning that the left coordinates enter through their squares. Use the perpendicular filtration of [Cheng, $q$-bic forms, Sections 3–4](https://arxiv.org/pdf/2301.09929#page=10), here for squaring over a finite field. We give the details required for the determinant formula. Let
$$
 U_{-1}=0,\qquad U_0=V,\qquad
 U_{i+1}=\{v:B(v,U_i)=0\}\quad(i\ge0),\qquad
 R=\{w:B(V,w)=0\}.
$$
The odd terms increase and the even terms decrease, with every odd term contained in every even term. This follows by alternating inclusions under the order-reversing operation. Their stable values $U_-,U_+$ satisfy $U_-\subseteq U_+$ and the induced pairing on $Q=U_+/U_-$ is nonsingular. Indeed it is well defined and has zero left radical by the recurrence. Define
$$
 (A_j,D_j)=
 \begin{cases}
 (U_j,U_{j-2})& j\text{ odd},\\
 (U_{j-2},U_j)& j\text{ even},
 \end{cases}
 \quad X_j=A_j/D_j,\quad
 E_j=((A_j\cap R)+D_j)/D_j,\quad b_j=\dim E_j.
$$

These definitions are additive on orthogonal sums. On a block of length $l$ with ones on the superdiagonal and zero elsewhere, each successive difference $X_j$ for $j\le l$ is one-dimensional, represented by the $(l+1-j)$-th basis vector. The right kernel is the first line, so the only nonzero $E_j$ is $E_l$. A nonsingular summand contributes only to $Q$. This explains the terminology, and the proof uses no classification algorithm.

For every $j\ge1$ the pairing induces a perfect pairing
$$
 B_j:X_{j+1}\times (X_j/E_j)\longrightarrow K .
 \tag{2}
$$
Indeed $A_{j+1}$ is the left perpendicular of $D_j$ and $D_{j+1}$ that of $A_j$. The right perpendicular of $A_{j+1}$ is $D_j+R$ by ordinary double annihilation after untwisting the left coordinates. This proves (2) and the assertion on kernels. All spaces are found by linear algebra and inverse Frobenius. Only linearly many terms are needed since the $X_j$ and $Q$ are successive quotients of a single flag, and (2) shows that the $X_j$ have nonincreasing dimensions.

## Three independent maps

We use the [symmetric presentation and centroid argument](../TensorDeterminantsOnCubes/Fields.md#recovering-a-symmetric-presentation). In brief, the centroid of a concise tensor consists of triples of endomorphisms whose applications to the separate arguments give the same form. It is a commutative algebra and in symmetric coordinates it acts by the same map on all three slots. Write $C$ for this algebra. An operator movable between two slots is movable between any two by symmetry. To recognize symmetric presentations, solve
$$
 T(x,u y,z)=T(y,u x,z)
$$
for maps from the first space to the second, and similarly to the third. In hidden symmetric coordinates each solution space is the regular centroid module, so a module isomorphism from the regular module supplies an invertible solution by taking the image of one. Check both maps and the resulting symmetry. Compute in symmetric coordinates henceforth, adjusting $d$ by the known changes of bases.

Every comparison in these coordinates has the form
$$
 P_1=h,\qquad P_2=ha,\qquad P_3=hb,\qquad
 a,b\in C_0^\times,\qquad h C_0h^{-1}=C_1 .
$$
Indeed conjugation carries the triple centroids to one another, and $P_i P_1^{-1}$ for $i=2,3$ belongs to the target solution space just computed, by transporting the identity map. Put $c=ab$, $J=hc$. By moving operators we have
$$
 B_0(v,w)=B_1(hv,Jw),\qquad
 B_0(cv,w)=B_0(v,c^2w).
 \tag{3}
$$
All $U_j$ are $C$-stable by the second identity for each centroid element. The first gives $hU_j=U'_j$ and $JU_j=U'_j$ by induction, with primes denoting the target. It also gives $JR=R'$. In particular $b_j$ is intrinsic.

The right kernel need not be assumed stable under the entire centroid. We may **require** $hR=R'$ as well without changing any attainable product. Precompose the slots with $c,c^{-1},1$ respectively. This keeps the product and the comparison and replaces $h$ by $J$ and $c$ by $c^{-2}$. In particular the new $c$ is a square, and centroid squares preserve $R$ by (3). We now impose this extra subspace constraint. All induced maps on the subquotients in (2) are then defined, for both $h$ and $J$.

Use named linear and bilinear arrows as in the [ordinary packing construction](../DeterminantCharacterReductions/Markers-v2.md). We can include $J$ in this system. Name the first symmetry solution space as a subspace of maps, giving $u\mapsto P_2uP_1^{-1}$. Evaluate it on the third slot by $(u,z)\mapsto uz$ into a new copy of $V$ in symmetric coordinates. This forces $J$ there by taking $u=1$, and is compatible for all $u$ by commutativity. Subquotient maps are forced by inclusions and quotient arrows. Thus all constraints here can be added to one ordinary system.

## The product formula

Choose bases for the flag quotients $Q,X_j$ on each side and within $X_j$ use bases adapted to $E_j$. Write $P(Y)$ for the product
$$
 P(Y)=(\det h_Y)^2\det J_Y=(\det h_Y)^3\det c_Y
$$
on any of the indicated subquotients. Let $\rho_j$ be the source determinant of the matrix of (2) divided by the corresponding target determinant, and $\rho_Q$ the analogous ratio for $Q$. Empty determinants are one. Thus $P(Q)=\rho_Q$. By (3) on (2), writing $Z=X_j/E_j$,
$$
 \rho_j=(\det h_{X_{j+1}})^2\det J_Z,\qquad
 (\det c_{X_{j+1}})^2=(\det c_Z)^2 .
$$
Squaring is injective, so
$$
 P(X_j)=\rho_j^3\,P(E_j)\,P(X_{j+1})^{-2}.
$$
Set
$$
 s_j=1-2+4-\cdots+(-2)^{j-1}=\frac{1-(-2)^j}{3}.
$$
The desired product, in the original symmetric frames, equals
$$
 \prod_{i=1}^3\det P_i
 =\kappa\prod_j P(E_j)^{s_j},
 \qquad
 \kappa=\left(\frac{\det H_1}{\det H_0}\right)^3
         \rho_Q\prod_j\rho_j^{3s_j}.
 \tag{4}
$$
Here $H_0,H_1$ are full adapted frames obtained by lifting the chosen quotient bases in flag order. Indeed block triangular determinants give the frame correction and $P(Q)\prod_jP(X_j)$. Substitute the recurrence above, using $s_j+2s_{j-1}=1$ with $s_0=0$. The constant $\kappa$ is computed as a ratio of a fixed quantity on each side. It multiplies under composition with the intermediate bases fixed.

For the indices in (1), call them active, we can read $P(E_j)$ directly. Include all exterior powers of $E_j$ separately for the $h$ and $J$ actions and mark successive wedge products. This costs polynomial size because $2^{b_j}$ is polynomial. Their top lines force the determinants. Products, inverses, powers with binary exponents and known constants on lines are imposed by multiplication maps, a fixed unit and marked vectors. For all other indices, $M\mid 3s_j$ and
$$
 P(E_j)^{s_j}=(\det c_{E_j})^{s_j}\in \mu_3(K).
 \tag{5}
$$
If $m$ is odd this contribution is one. For even $m$ we next handle these possible cube roots without restricting the number of centroid factors.

## Components meeting an active index

Decompose $C$ into its local algebras $C_i$ with residue fields $K_i$, writing $f_i=[K_i:K]$. This and the field arithmetic below are deterministic polynomial time in characteristic two by [Chistov, Ivanyos and Karpinski, Corollary 3 and Theorem 5](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=7), applied to regular modules for decomposition. The radical consists of nilpotents and is the kernel of any sufficiently high power of Frobenius, for example a power at least $\dim C$. Factoring a squarefree polynomial uses the decomposition of its quotient algebra.

The primitive idempotents give simultaneous direct summands of $F$. Moving an idempotent between slots proves vanishing on mixed triples, and the local summand has centroid $C_i$ by extension by zero. Every comparison matches these summands. The spaces defining $E_j$ respect this decomposition since idempotents are squares. Write $E_{ji}$ for the part on summand $i$. Its dimension is a multiple of $f_i$. Indeed the image of a sufficiently high iterate of Frobenius in $C_i$ is a coefficient field mapping isomorphically onto $K_i$, and acts on $E_{ji}$ since its elements are squares. For any $c$ preserving the right kernel,
$$
 \det c_{E_{ji}}=
 \operatorname{N}_{K_i/K}(\bar c_i)^{\dim E_{ji}/f_i},
 \tag{6}
$$
because dividing by the lift of the residue leaves a unipotent operator.

Separate summands for which some active $E_{ji}$ is nonzero. Partition them by the first such $j$, and refine by the full list $(\dim E_{li}/f_i)_l$. Every comparison respects this partition. Within each part $I$, $\sum_{i\in I} f_i\le b_j$ is logarithmic. We explain how to read
$$
 \prod_{i\in I}\operatorname{N}_{K_i/K}(\bar c_i)
$$
as a multiplier on a line.

Include the centroid as named endomorphisms on the first slot, with induced comparison $\varphi(u)=huh^{-1}$. The two symmetry solution spaces have induced maps $u\mapsto\varphi(au)$ and $u\mapsto\varphi(bu)$. Each map matches the radicals and the chosen parts in the corresponding quotients, since multiplying by a unit preserves each such subspace. Mark these structures in the named system. On the quotient part $\prod_{i\in I} K_i$, use identical coordinate bases for the three occurrences on each side. The product of the last two determinants divided by the square of the first gives exactly the displayed norm product. This uses only exterior powers of logarithmic dimensional spaces. By (6), the refinement ensures that the needed powers are common across the part, so all the factors (5) on these summands can now be imposed. Formula (4) supplies a single ordinary comparison for any prescribed product on this entire collection of summands.

## Components meeting no active index

For each possible source-target pair of remaining summands, discard mismatched dimensions and filtration sizes. Enumerate three candidates $\gamma$ representing $C_i^\times/(C_i^\times)^3$. Indeed the subgroup of principal units is a finite two-group, so cubing there is bijective. In the residue field start with a primitive cube root of unity and repeatedly extract cube roots while possible. Each extraction triples the order. This takes polynomially many cubic factorizations, and the final element is a noncube. Use one, this element and its square lifted to the coefficient field.

By precomposing slots with $t,t^{-1},1$ for a source centroid unit $t$, we change $c$ to $ct^{-3}$ without changing the product. Thus it suffices to test each $c=\gamma$. These are ordinary simultaneous comparisons
$$
 F_1(hx,hy,h\gamma z)=F_0(x,y,z).
$$
The forward assertion follows by moving the centroid elements together, and a solution gives the independent maps $h,h,h\gamma$. Since $\gamma$ is a square, (4) applies. The product on such an edge is exactly $\kappa z_e$ with
$$
 z_e=\prod_j(\det \gamma_{E_j})^{s_j}\in\mu_3(K),
$$
known before the ordinary comparison is decided. Use one edge $e$ per candidate, called feasible if its ordinary test holds.

Work in concatenated block frames with corresponding determinant corrections. A matching of all summands contributes no permutation sign in characteristic two. The product of the constants $\kappa$ is independent of the matching by the ratio formula. Thus we need to impose a total edge label in $\mu_3(K)$ on a matching of feasible edges. Here we recall the [cyclic matching construction](../TensorDeterminantsOnCubes/Fields.md#one-ordinary-instance-in-the-ordinary-cases-of-theorem-3) to handle this by a single ordinary decision.

First include the ordinary comparison of these direct sums as an independent constraint, so a matching exists. Identify $\mu_3(K)$ additively with $\mathbb Z/3$. Introduce variables $u_e$ in this group with
$$
 \sum_{e\text{ from }i}u_e=1,\qquad
 \sum_{e\text{ to }l}u_e=1,\qquad
 \sum_e z_e u_e=\text{requested total},\qquad
 u_e\ne0\ \Longrightarrow\ e\text{ feasible}.
$$
A matching gives such variables. For the converse, within an ordinary isomorphism type the label of a comparison is its determinant product divided by $\kappa$. Labels compose by (4), since the constants compose. Choose comparisons from a model to each source and target block, of labels $x_i,y_l$. The feasible labels on that pair are exactly $y_l-x_i+H$ where $H$ is the subgroup of automorphism labels of the model. The displayed equations give the total within this type as $\sum_l y_l-\sum_i x_i$ modulo $H$. Every value in that coset is realized on any matching of this nonempty type by adjusting one edge. Thus the equations suffice.

For each variable use the coordinate algebra on $\mathbb Z/3$ with the cyclic shift marked. Its permitted maps translate primitive idempotents. Addition is forced by the triple relation $(r,s,r+s)$ and constants by marking corresponding idempotents. For an implication pack its ordinary edge test into a tensor pair $X,Y$. Attach to the variable on each side a direct sum with $X$ at zero and $Y$ at the two other positions. Mark the projection actions of the coordinate algebra on all slots. A nonzero translation then extends exactly when the test succeeds, and the zero translation always extends.

## Assembly

For even $m$ try the three possible totals for the collection meeting no active index. For each, impose its matching system and the complementary product on the other collection. Empty collections contribute one. A disjunction of ordinary systems is again a single ordinary comparison by the same cyclic construction. Use one translation variable for each alternative with sum one, requiring a nonzero translation to pass that alternative. Conjunctions use disjoint names. All systems are packed by [Theorem 1(2) with zero weights](../DeterminantCharacterReductions/Markers-v2.md). The number of stages of packing is constant. All dimensions, numbers of terms and bit lengths of exponents are polynomial. For odd $m$ the direct use of (4) already suffices.

Finally if $\gcd(n,M)=1$, slot scalings with product one correct any determinant triple to any other of the same product. Indeed the $n$-th power map is an automorphism of $K^\times$, so the unique $n$-th roots of the three required ratios multiply to one. This proves the theorem.

## A variant for fields of polynomial cardinality

If $|K|\le N^B$ for a fixed $B$, condition (1) may instead be tested separately on each local centroid summand, always using the original length $N$. Indeed the proof up to this point provides an ordinary comparison for each candidate pair of summands and each prescribed determinant product. Use these tests as edges labeled by the product itself, now in $K^\times$. All elements and their exponents relative to a generator may be listed by exhaustive field arithmetic in the polynomial bound. Apply the matching construction above with $\mathbb Z/M$ in place of $\mathbb Z/3$, without the normalization by $\kappa$. The proof uses only composition of labels, addition and the independent ordinary constraint, and works unchanged for composite $M>1$. For $M=1$ ordinary comparison already suffices. Thus this variant still uses just one ordinary comparison over the given field.

## Prime sides with linear corank

For every fixed binary field there is a linear-side reduction of graph isomorphism to this domain, with prime side coprime to $M$, scalar centroid over every extension and corank proportional to the side. This refines the [nonsingular graph construction](../TensorDeterminantsOnCubes/Fields.md#a-graph-family-inside-the-single-query-case).

For equal positive vertex counts, make the graph connected and of even order by adding one universal vertex for odd original order and two for even original order. Isomorphism is preserved and reflected since universal vertices may be interchanged. Give every vertex one label coordinate and add a label for a distinguished symbol $*$. Thus the enlarged graph is connected, has at least two vertices and each vertex is incident with an edge. Write $a_i$ for the label basis vectors.

Put $l=2m$ and $d_0=6l$. For each label give it an auxiliary space $W_i$ with six chains of length $l$, in three pairs. At $*$ add an even positive number of singleton coordinates in pairs. Take the least such padding giving an odd prime total dimension larger than $M$. Bertrand's postulate gives linear side for fixed field, and trial division suffices. Pair partner chains coordinatewise and pair the singleton coordinates as indicated, obtaining a symplectic form $\omega_i$ on $W_i$.

Use a symmetric tensor with the following entries and their permutations, zero elsewhere.

* Put one on the diagonal of each label and each singleton. On each chain $v_1,\ldots,v_l$ put one at $(v_j,v_j,v_{j+1})$ for $1\le j<l$.
* Put $F(a_i,x,y)=\omega_i(x,y)$ for $x,y\in W_i$.
* Put one at $(a_*,a_i,a_j)$ on every edge $\{i,j\}$.

The partial diagonal is the direct sum of identity blocks and the indicated nilpotent blocks of length $l$, so (1) holds and every chain contributes one to the corank. The tensor is concise. A zero contraction tested on corresponding positions of partner chains forces every label coefficient zero. Then testing against $a_i,W_i$ kills the component in $W_i$.

To see that every movable operator $P$ is scalar, take $x\in W_i$ and $k\ne i$. Testing $Px$ against $a_k,W_k$ and moving $P$ to the last slot shows that $Px$ has no $W_k$ component. Testing against $W_k,W_k$ then rules out an $a_k$ component. To rule out the $a_i$ component take $x$ a basis vector, and test against paired basis vectors $y,z$ from a different pair of chains of $W_i$. The only contribution to $F(Px,y,z)$ is that label coefficient, whereas $F(x,Py,z)=0$. This works also for $x$ a singleton. Thus $P$ preserves every $W_i$. Testing $F(Pa_i,a_k,W_k)$ for every $k$ kills all auxiliary parts of $Pa_i$. Testing against two copies of $W_k$ now makes $Pa_i$ a multiple of $a_i$ and forces that same scalar on $W_i$. Edge triples force a common scalar.

Independent comparisons thus give simultaneous similitudes. Every auxiliary basis vector has contraction rank at most five, with at most three coming from its own chain and two from its pairing with the label. A nonzero label coefficient gives rank at least $3l\ge6$ by restricting rows and columns to opposite halves of its three chain pairs. Thus $W=\bigoplus_i W_i$ is recovered as the span of the vectors of contraction rank at most five. The label space is the intersection of the left and right perpendiculars of $W$ under the partial diagonal, since a chain of length at least two has disjoint left and right kernels. For label combinations the contraction restricted to $W$ has rank the sum of the dimensions of the indicated $W_i$. The minimum positive rank recovers the individual vertex axes. Their contractions have common radical $W_*$ inside $W$. To recover the remaining label axis, minimize rank among label combinations outside the vertex span. Exactly the nonzero multiples of $a_*$ attain this minimum, regardless of the padding. Edge triples now recover the enlarged graph. Conversely graph isomorphisms extend by permutations, of determinant one in characteristic two. Unequal sizes and empty graphs can be handled with fixed yes and no examples.
