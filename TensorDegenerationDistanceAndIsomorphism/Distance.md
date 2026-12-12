# Rank distance one and tensor restriction with one invertible mode

We study the distance to a tensor orbit and tensor restriction with one invertible mode. We use the symmetric matrix encoding of quadratic equations in *Tensor Restriction Decidability Ladder*, §3. The main steps here are the exact distance formula in §1 and the construction of a rank-one basis of the homogeneous kernel in §4.

Let $R$ be a field or $\mathbb Z$. All tensor ranks count sums of simple tensors over $R$. Ordinary matrix ranks are taken over the fraction field. Write

$$
 D(T,S)=\min_{P,Q,C\ {\rm invertible}}\operatorname{trk}_R(T-(P,Q,C)S).
$$

Over $\mathbb Z$, invertibility means unimodularity. The matrices $P,Q$ act on each slice by $X\mapsto PXQ^t$, and $C$ mixes the list of slices by rows.

| Problem | Result |
|---|---|
| $D\le k$, each fixed $k\ge1$ | Equivalent to polynomial feasibility over $R$. Hardness holds for $D=k$ versus $D\ge 2k$, with concise tensors and symmetric slices. |
| Integral distance with every witness entry bounded by $N$ | NP-complete for every fixed $N,k\ge1$, with the same gap. |
| Is a matrix space spanned by its rank-one elements? | Over every field, equivalent to polynomial feasibility. The input can include a rank-one basis of a hyperplane. |
| Tensor restriction with two arbitrary maps and one invertible map | Equivalent to polynomial feasibility over $R$. The unit source suffices over fields. For integers §5 gives a direct proof with repeated factors and §7 proves the fixed unit-source case using an arithmetic input. |

Equivalences are polynomial-time many-one reductions with the same coefficient model on both sides. Integer constants suffice for the lower bounds from the existential theory in the ring language. Over fields, inequations $a\ne0$ can be replaced by $ab=1$. Boolean combinations of equations admit polynomial-size systems by assigning truth bits to the formula gates and enforcing both implications for atomic tests.

## 1. An exact formula for the distance

Take any $d\times d$ matrices $A,L_1,\ldots,L_s$ over $R$. Put $m=2d+1$. Give $T,S$ the same first $s$ slices $\operatorname{diag}(L_i,0_m)$, and give them last slices

$$
 T_*=\operatorname{diag}(A,I_m),\qquad S_*=\operatorname{diag}(0_d,I_m).
$$

Then

$$
 \boxed{D(T,S)=\min_{b\in R^s}\operatorname{rank}\big(A-\textstyle\sum_i b_i L_i\big).}
$$

For the upper bound add the indicated combination of the common slices to the last slice of $S$. The only error is in one slice. A rank-$r$ integer matrix is a sum of $r$ integral outer products, by choosing a basis of its column lattice. This proves the upper bound also for integers.

For the converse take a minimizing triple, with error tensor of rank $h\le d$. Every contraction of the error in mode three has matrix rank at most $h$. If a common output position uses a nonzero coefficient of $S_*$, its transformed $S$-slice has rank at least $m$, since its lower diagonal block before $P,Q$ is a nonzero scalar times $I_m$. The corresponding $T$-slice has rank at most $d$, contradicting $m>d+h$. Consequently

$$
 C=\begin{pmatrix}B&0\\ c&u\end{pmatrix}
$$

where $B$ is invertible and $u$ is a unit, by the determinant identity. Subtract $b=cB^{-1}$ times the first $s$ output positions from the last. On the transformed $S$ side this leaves $uPS_*Q^t$ of rank $m$. On the $T$ side the rank is

$$
 m+\operatorname{rank}\big(A-\textstyle\sum_i b_i L_i\big).
$$

The difference has rank at most $h$, proving the identity. In particular $b$ is integral when the transformation is integral. The upper bound used only a shear of determinant one. Thus the formula remains true with all three changes special linear, and for symmetric slices it also remains true with $P=Q$.

## 2. Fixed positive distance

Represent a polynomial system by a circuit using free inputs, constants, copies, sums, differences and products. Require designated outputs to be zero. Introduce an index $i>0$ for each wire and form a symmetric matrix $H$ with $H_{00}=1$. Set $z_i=H_{0i}$. For constants, copies, sums and differences impose the indicated affine equations on $z_i$. For each product take **fresh distinct copies** $a,b$ of its operands and impose $H_{ab}=z_{\rm out}$. For each required zero output take fresh copies of the output and of one and set their off-diagonal entry to zero. Every equality uses the same value in the transposed position.

This is a nonempty affine space $A_0+\sum R L_i^0$ even for an inconsistent polynomial system. Its free coordinates are the input and product-output wire values and the unused entries in the strictly positive index square, one per symmetric pair including diagonals. Propagate the affine wire definitions in circuit order, then fill the prescribed product positions. Taking the free coordinates zero gives $A_0$, and the coefficient matrices give a basis of directions over $R$. Coefficient bit lengths are polynomial since each addition increases the maximum bit length by at most one. A rank-one member must satisfy $H_{ij}=H_{i0}H_{0j}$ by its minors, and therefore gives a solution in $R$. Conversely any solution gives $H=(1,z)(1,z)^t$. This works also in characteristic two.

To ensure full support, include an extra free wire with no constraints. The direction matrices include every $E_{ii}$ for $i>0$ and the extra free wire gives a direction with nonzero first row. Their column and row spans are full. Take the block diagonal sum of $k$ **independent** copies of this affine space and apply §1, so $d$ is $k$ times the side length of $H$. Both resulting tensors have full flattening ranks in all three modes, by full support, the identity block and slice independence. The minimum in §1 is $k$ times the single-block minimum. A yes instance has distance $k$, and a no instance has distance at least $2k$. In fact the same proof works for any positive $k$ of polynomial magnitude.

The reverse reduction writes the three inverse equations and equates the residual tensor to a sum of $k$ outer products. This proves the fixed-threshold equivalence. It gives NP-completeness over every fixed finite field, via Boolean circuits with $x^2=x$, AND and NOT. It gives the usual existential theory classes over $\mathbb R,\mathbb C$, and the respective Hilbert tenth problems over $\mathbb Q,\mathbb Z$. No reduction through unrestricted tensor rank is needed.

## 3. Bounded witnesses and the two distinct promises

For integral inputs bound every entry of $P,Q,C$ and the three vectors of each error term by $N\ge1$. Start with a Boolean circuit as above, requiring its output to be one by testing the negation for zero. Use only products, copies, constants zero and one, and $1-x$. For the Boolean input tests $x^2=x$, impose the product-position equation directly with two fresh copies and right side $x$. For a satisfying assignment every entry of $H$ is a bit, so every free coordinate in §2 is a bit. The shear in §1 has entries in $\{0,1,-1\}$, as does its inverse. The $k$ errors have bit factors, one supported on each block, with third factor the last coordinate vector. On a no instance the lower bound $2k$ holds even without any box. Membership in NP follows by checking the matrices, determinants and products. This also handles binary input $N$ with fixed $k$. For input $k$ and fixed $N$ in the usual unary or polynomially bounded rank budget the same verification applies.

Even for **binary** $k,N$, bounded integral membership is in NP. Write the residual as a sum of at most $k$ box products with the smallest number $s$ of distinct summands, storing multiplicities. Append a coordinate one to every distinct summand to record its cost. The $2^s$ subset sums of these augmented vectors are distinct. Otherwise cancel the common part of two equal sums and replace as many copies of one side by the other as possible. This removes a summand type without changing the total cost. If the tensor has $D_0$ entries, then

$$
 2^s\le (2sN^3+1)^{D_0+1}.
$$

Taking logarithms gives $s=O((D_0+1)\log((D_0+2)(N+1)))$, so binary multiplicities and representatives give a polynomial certificate.

By contrast the promise $D=0$ versus $D\ge\epsilon n>0$ over fixed finite fields is a restriction of exact tensor isomorphism, hence in [NP and coAM](https://simons.berkeley.edu/talks/youming-qiao-university-technology-sydney-2025-11-20). The usual nonisomorphism protocol asks the prover to identify which of two tensors was randomly transformed. Distinct orbits are disjoint, and equal orbits give the same uniform distribution. The positive threshold result above concerns a different promise.

### 3.1. Hardness for every constant approximation factor

For every fixed integer $g\ge2$, distinguishing distance $k$ from distance at least $gk$ is NP-hard over **every** field and over the integers, including the bounded-witness version. This uses a different choice of affine matrix space in §1.

Take Boolean circuit equations $f_i(x)=0$ of degree at most two, including $x_j^2-x_j=0$ for every wire. Set $D=2g+1$. Introduce free moments $y_\alpha$ of degrees up to $2D$, with $y_0=1$. Write $\ell(x^\alpha)=y_\alpha$, extended linearly. Form an affine block diagonal matrix with blocks

$$
 H=(\ell(pq))_{\deg p,\deg q\le D},\qquad
 \ell(uf_i)I_g\quad(\deg u\le 2D-2,\ \text{all }i)
$$

where $p,q,u$ range over monomials. An assignment gives a rank-one matrix by evaluation, with bit moments. Conversely rank below $g$ forces every displayed scalar to vanish. Work over the fraction field. Let $V$ be the space of polynomials of degree at most $D$ modulo the radical of the pairing $(a,b)\mapsto\ell(ab)$, and $V_j$ the image of degrees at most $j$. This quotient has dimension less than $g$, carries a nondegenerate symmetric pairing, and contains the nonzero class of one. Among $V_0,V_2,\ldots,V_{2g}$ there must be an equality $V_t=V_{t+2}$ with $t\le2g-2$.

The restriction of the pairing to $V_t$ need not be nondegenerate. Instead take the quotient $U$ of $V_t$ by the radical of that restriction. The class of one still survives. For $a$ of degree at most $t$, define $M_j[a]$ by representing $x_ja$ in $V_t$ using the equality above, then passing to $U$. This is well-defined. If $[a]=0$ in $U$, then $\ell(x_jab)=\ell(a(x_jb))=0$ for every $b$ of degree at most $t$, because $x_jb$ also has a representative in $V_t$. The operators are self-adjoint, and

$$
 \langle M_iM_j[a],[b]\rangle=\langle M_j[a],M_i[b]\rangle=\ell(x_ix_jab).
$$

Consequently they commute and satisfy every equation $f_i(M)=0$ by nondegeneracy on $U$ and the vanishing of the scalar blocks. In particular they are commuting idempotents. Splitting successively into kernel and image gives a common eigenvector with eigenvalues zero or one, hence a satisfying assignment. This argument does not use positivity or algebraic closure.

Use $k$ independent copies as before. The construction is polynomial for fixed $g$. Every moment occurs in $H$, so the coefficient directions are independent. To ensure full row and column support one may append a free symmetric last row and column to each block matrix as a whole, taking them zero on a satisfying assignment. A principal submatrix gives the same lower bound. The yes shear and all error factors still have entries in $\{0,\pm1\}$. The construction has size $n^{O(g)}$ for circuit size $n$, so this proof alone does not establish polynomial-time hardness for a factor growing with $n$.

## 4. A rank-one basis for the entire kernel at infinity

Write the polynomial system as bilinear equations $B_j(X,Y)=0$ on the chart $X_0Y_0\ne0$. Explicitly introduce a left and right copy of each wire, impose $X_iY_0=X_0Y_i$, and use $X_aY_b=X_cY_0$ for a product. Homogenize the linear equations with $Y_0$ and replace constants by multiples of $X_0Y_0$. This has the required meaning over fields after normalization, and over $\mathbb Z$ whenever $X_0Y_0=\pm1$.

For each $j$ introduce private rows $u_j,p_j$ and private columns $v_j,q_j$. Define a linear matrix space $W$ by the following constraints on entries, writing $ab$ for the entry in row $a$, column $b$, and evaluating $B_j$ linearly on the old rectangle.

$$
 B_j+u_jv_j+p_jq_j=0,\qquad u_jY_0=0,\qquad X_0q_j=0.
$$

Let $t=X_0Y_0$ denote the distinguished entry, and $W_0=\ker(t|_W)$. In an outer product with $t\ne0$, all $u_j$ row factors and $q_j$ column factors vanish. Both correction terms disappear, giving the original equations. Conversely a solution gives a rank-one member with $t=1$ by adjoining zero private factors.

**Basis lemma.** $W_0$ has an explicit basis of outer products over $R$. For each basis member one can specify a factor with zeroth coordinate zero and another coordinate equal to one.

*Proof.* Call every cell outside the old rectangle and outside the four displayed private positions per equation a free exterior cell. Include all their matrix units. For each old cell $(i,l)\ne(0,0)$ put $b_j=B_j(E_{il})$. Include the outer product with old factors $e_i,e_l$ and private factors given by

* if $l\ne0$, set $u_j=1,\ v_j=-b_j,\ p_j=q_j=0$ for all $j$,
* if $l=0$, so $i\ne0$, set $p_j=-b_j,\ q_j=1,\ u_j=v_j=0$ for all $j$.

Here the letters denote factor coordinates. These products satisfy every constraint. Finally for each $j$ include $(e_{u_j}+e_{p_j})(e_{v_j}-e_{q_j})^t$. To expand any member of $W_0$, first clear its old rectangle using the old-cell products. Then the two remaining paired entries for each $j$ sum to zero, so the last products clear them. Only free exterior cells remain. Every coefficient is forced, with no division. The specified factor exists in each case by inspection. $\square$

The map $t:W\to R$ is onto. For example lift $E_{00}$ by putting $-B_j(E_{00})$ into $u_jv_j$ and all other exterior entries zero. Call the lift $H_*$. Thus the basis in the lemma together with $H_*$ gives a basis of $W$.

Over a field, $W$ is spanned by rank-one matrices exactly when some such matrix has $t\ne0$, exactly when the system is soluble. If insoluble, the span has codimension exactly one. This proves hardness of SPAN-R1 even with a rank-one basis of a hyperplane supplied. Its upper bound asks for an invertible matrix recombining a given basis into outer products.

Equivalently, with $r=\dim W$, take a tensor whose $r$ slices are this basis. Its tensor rank is $r$ exactly in the soluble case, since a decomposition of length $r$ must furnish a rank-one basis by the third flattening. This is also restriction from the unit tensor $\sum_{i=1}^r e_i^{\otimes3}$ using arbitrary maps in the first two modes and an invertible third map. Permuting modes yields GMM.

## 5. Integral GMM without a denominator assumption

Over $\mathbb Z$ several nonunit marker values can generate the unit ideal together. We force all but one source slice to have zero marker. Write the size of $W$, including private coordinates, as $a\times b$, and take $h=1+\max(a,b)$. One may include an unused wire to ensure $a,b\ge2$.

Assign each basis product of $W_0$ to the left or right according to the factor specified by the basis lemma. Adjoin $h$ new columns per left assignment and $h$ new rows per right assignment, all disjoint. Keep $W$ in the upper left. In the upper right permit all entries except those on row zero, and in the lower left all except those on column zero. Set the lower right block to zero. Call the resulting lattice $\widetilde W$. The target slices are a basis consisting of the old basis and the allowed new units.

Specify the source by groups of outer products. A left group uses a common left basis vector and a different right basis vector for each member. A right group is transposed. Distinct groups have disjoint source coordinates, and there is one additional isolated product with fresh factors. Under arbitrary first and second maps, the factors of each group can be chosen freely subject to the indicated repetitions.

For one left assignment $xy^t$, complete $x$ to a basis of the rank-$(a-1)$ lattice of old vectors with zero zeroth coordinate, using the unit coordinate of $x$. Introduce one left group of size $h+1$ and $a-2$ left groups of size $h$. The intended images in the first group are $xy^t$ and the $h$ products of $x$ with that assignment's auxiliary column units. Each other group pairs one remaining basis vector with the same $h$ column units. Make the transposed construction for a right assignment, with $b-2$ additional groups. The total number of products including the isolated one equals the rank of $\widetilde W$.

If the original system has an integral solution, these images plus its marker-one product on the isolated slice form a lattice basis of $\widetilde W$. A unimodular third map takes it to the target basis.

Conversely, before the third map all the product images must already be a lattice basis. For a left group, if its common left factor had nonzero coordinate zero, every right factor would vanish on **all** auxiliary columns by the row-zero constraint. The group would span dimension at most $b<h$, contradicting independence. Thus all left groups have marker zero. The column-zero constraint proves the same for right groups. The isolated product must consequently have marker $\pm1$ since the lattice maps onto $\mathbb Z$. Its old rectangle gives an integral solution by §4. The number of groups and every dimension are polynomial in the initial system size.

This proves integral GMM hardness, and the reverse reduction just writes down the transformation and its third inverse equations. The proof leaves the integral **unit-source** version separate.

## 6. Arithmetic consequences and scope

The [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) supplies a fixed polynomial with a parameter ranging over a complete computably enumerable set, using four squares to express natural numbers over the integers. Thus the integral problems in §§2 and 5 are $\Sigma^0_1$-complete. For the rational conclusions invoke the Diophantine definition of the integers in the [Bhargava–Burungale preprint](https://arxiv.org/abs/2611.16130v2). With that theorem the rational problems in §§2 and 4 are also $\Sigma^0_1$-complete. The reductions to and from polynomial feasibility stand independently of this arithmetic input.

These undecidability conclusions hold in fixed formats. Treat the parameter as a wire and impose equality to the input integer via a private pair of fresh copies of the wire and one, requiring the corresponding matrix entry to equal the parameter in §2. Thus only the constant matrix $A$ varies, and $S$ is fixed. In §§4–5 the parameter can likewise be confined to the coefficient of $X_0Y_0$ in a single equation. The kernel basis and the sources are fixed, and only $H_*$ varies. All arguments here use ordinary rank and actual maps. For rational curve degeneration with a different source see [the separate proof](Degeneration.md).

## 7. Closing the integral unit-source case

**Theorem.** Over $\mathbb Z$, even with a fixed unit source, restriction with one invertible mode is $\Sigma^0_1$-complete in some fixed format. So are the existence of a rank-one lattice basis, generation as a lattice by rank-one elements, and tensor rank at most the third flattening rank. In these reductions the lattice is saturated and comes with an explicit rank-one basis of a direct summand of codimension one. These conclusions use the arithmetic inputs specified below. They resolve the separate question left by the direct argument in §5.

The trick is to arrange a stronger promise **before** using §4. For the polynomial system fed to that section require

$$
 \text{yes}\ \Longrightarrow\ \text{an integral solution},\qquad
 \text{no}\ \Longrightarrow\ \text{no rational solution}.
$$

The intermediate possibility of several nonunit markers is then irrelevant. Here are two routes to that promise.

**Projective route.** Start with a polynomial system over $\mathbb Q$, written with a variable for each arithmetic gate. For each variable replace its value by a point $[a:b]$ on a separate projective line and homogenize the gate relations separately in the participating pairs, using fresh copies for repeated operands if needed. For example multiplication gives $a_i a_j b_k=b_i b_j a_k$. Impose membership of each pair in the image of a projective witness by including the equations for the graph of the fixed morphism in [Poonen, Proposition 7.2](https://math.mit.edu/~poonen/papers/chatelet.pdf#page=8). This morphism from a projective variety to the projective line has image on rational points exactly the affine line. Choose the affine chart $b\ne0$. The graph is closed in a product of projective spaces and has fixed multihomogeneous equations. Clear all coefficient denominators.

For **each** projective coordinate tuple $z$, add affine variables $d_i$ and the equation $\sum d_i z_i=1$. Every rational projective solution can be represented by primitive integral tuples independently, and Bézout then gives integral $d_i$. Conversely every rational solution of this affine system has nonzero tuples, hence yields a point of each graph, and all the denominators $b$ are nonzero. The original rational system follows. This construction is polynomial in circuit size since each gate and each graph has bounded size. It is a reduction from rational feasibility to the promise independent of any undecidability theorem.

**Direct arithmetic route.** Alternatively start with integer feasibility. For each variable impose the fixed polynomial defining the integers simultaneously in $\mathbb Z$ and $\mathbb Q$ from the [Burungale–Bhargava preprint, with $K=\mathbb Q$](https://arxiv.org/abs/2612.08971). True integer values admit integral auxiliary witnesses and rational solutions force every original variable to be integral. This gives the same promise. The projective route instead needs just rational undecidability in the form used in §6.

**Application to the basis problem.** Apply §4 to the promised system. On yes instances a marker-one product completes the given kernel basis. On no instances every rational rank-one member has zero marker. The lattice is saturated since it is the kernel of integer linear equations. In particular the two cases are separated even by rational spanning, while on yes instances there is an actual integral basis. This proves the unit-source and generation statements. For the latter, membership in the computably enumerable sets follows by listing finite generating families and their integer expressions for the given basis.

If the basis slices form a tensor of third flattening rank $r$, a decomposition with at most $r$ integral terms uses exactly $r$, whose first two factors yield rank-one matrices spanning the same rational space. They lie in the saturated lattice and their integer span contains the basis slices. Thus they already form an integral basis. Conversely such a basis gives the required decomposition. This proves the rank statement as well.

Use a fixed universal integer polynomial as in §6. Its parameter may be introduced by a separate wire equated to the input constant **after** forming the promised system, leaving the only varying coefficient on the marker. All spaces have fixed dimensions, and only the lift $H_*$ must vary. Its entries vary affinely with the integer parameter. Thus the conclusions hold on a single affine line of tensors, with one fixed unit source. They also imply that on yes instances of this family there is no computable uniform bound in the input length for the size of the least integral basis or full restriction witness. Such a bound would allow finite decision by enumeration.

## 8. One family for every subring of a fixed totally real field

Fix a totally real number field $K$. Apply the direct arithmetic route of §7 with the polynomial for $K$ in [Burungale–Bhargava](https://arxiv.org/abs/2612.08971). The resulting integer systems have integral solutions on yes inputs and no solution even over $K$ on no inputs. This gives the following simultaneous conclusions for **every** unital subring $R\subseteq K$, using exactly the same integer input tensors for all such $R$.

* For the unit-source problem and the basis and generation problems, the integral basis on yes inputs works over $R$ by the division-free elimination in §4. On no inputs even a spanning family over $K$ is impossible. A decomposition with as many simple terms as the flattening rank would give such a family over $K$.
* For fixed positive rank distance the yes construction in §2 is integral. The lower bound on no instances holds over $K$ and therefore over every $R$, by extending scalars. This argument avoids any need for a matrix-rank factorization theorem over $R$.
* The corresponding fixed families for the two problems can each be chosen affine in a single parameter. In §2 impose the parameter value on a fresh product position as in §6. Its coefficients of variation then affect only the constant matrix. In §4 impose it on the marker.

Thus integer inputs alone give undecidability simultaneously for these rings. Completeness in the computably enumerable sets on general inputs requires an effective presentation with enumerable witnesses and decidable arithmetic, as holds for number rings and fixed finite localizations. No computability assumption on the subring is needed for the hardness assertion.
