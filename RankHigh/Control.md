# Increasing algebraic functions of fractional Haemers bounds

Fix a field $k$ of characteristic different from two. Write $H(G)$ for the fractional Haemers bound over $k$ of a finite nonempty simple graph. Thus $H(G)$ is the infimum of $\operatorname{rank}(M)/m$ over block matrices with diagonal blocks $I_m$ and zero blocks at distinct nonadjacent pairs.

**Theorem.** Let $h_i=H(G_i)$ for finitely many graphs. Suppose a real number $w$ solves $P(h,w)=0$ for a polynomial over the rationals, with $P_w\ne0$ and

$$
-P_{h_i}/P_w>0
$$

at that point for every input. Then some finite graph $J$ has

$$
H(J)=N+w
$$

for an integer $N$. The graph and shift may depend on the field and the branch. In particular all positive rational powers of a fractional Haemers bound occur up to integer translation. The theorem requires neither attainment nor computability of the input values.

We prove a stronger statement about one-sided rank bounds. Two devices in its proof are an extra real root controlling the sign of every propagated error and Bernstein interpolation using only positive differences at the target. Merely bounding the absolute size of the propagated errors would require information about the inputs in both directions.

## Upper endpoints

A system consists of finitely many signs (matrix involutions) and noncommutative polynomial equations over $\mathbb Z[1/2]$, including their word reversals. Write $*$ for formal reversal fixing each sign. An event is $(1+s)/2$ for a sign $s$. For an assignment of actual involutions in dimension $D$, let $\eta$ be the maximum residual rank, with empty maximum zero. An **upper endpoint** $x\in[0,1]$ has a system with a distinguished event $E$ such that

$$
\operatorname{rank}E\le xD+C\eta
$$

for a finite constant independent of the assignment, and assignments exist with $D\to\infty$, $\eta=o(D)$ and $\operatorname{rank}E/D\to x$. No transpose condition is imposed. Conjugation allows the distinguished event to be coordinate in these witnesses. Taking many copies of a good witness and filling a remainder smaller than one copy with identity signs gives witnesses in all sufficiently large dimensions with errors tending to zero relatively, by choosing successive accuracy thresholds.

Every $1/H(G)$ is an upper endpoint. Indeed a factorization $M=(V_i U_j)_{ij}$ through a space of dimension $D$ gives rank $m$ idempotents $J_i=U_iV_i$ with mutual products zero on distinct nonedges. Conversely factor such idempotents with $V_iU_i=I_m$ to obtain a fitting matrix of rank at most $D$. Thus $1/H(G)$ is the supremum of $m/D$ in this model. Impose the product equations on events $J_i$ and require each to be a conjugate of the distinguished event by a product of two signs. With defect $\eta$, each rank differs from the distinguished rank by at most $\eta$. Inside each image intersect with the kernels of all conflicting neighbors, losing at most $\eta$ per neighbor. Retain a common rank by further shrinking and postcompose each idempotent with a projection of its image onto the retained subspace. The resulting idempotents have the required exact zero products. This proves the upper estimate.

For attainment in the limit choose $J_i=g_i E g_i^{-1}$ in an exact equal-rank packing, with $E$ diagonal. Double the packing to $J_i\oplus J_i^\top$. The conjugator from $E\oplus E$ is $g_i\oplus g_i^{-\top}$, similar to $g_i\oplus g_i^{-1}$ since a matrix is similar to its transpose (their polynomial Smith forms coincide). The latter is a product of two involutions by multiplying it on the right by the block swap. This supplies the claimed models, including all reversed equations.

## Encoding inequalities between power ranks

We give details of the finite systems used below. Errors denoted $O(q)$ for matrices refer to rank. For a fixed polynomial, changing each argument by rank at most $q$ changes the result by $O(q)$ by telescoping. Signs with square defect $q$ may be made exact at cost $q$ by keeping them on the invariant kernel of the defect and using identity on a complement.

A partial map from an event $P$ to an event $Q$ is written $W=uvP$ for fresh signs $u,v$, with equations

$$
W=QWP,\quad W^*W=P,\quad WW^*=Q .
$$

Include reversals here and throughout. A coordinate bijection implements this map since every finite permutation is a product of two involutions (factor each cycle as two reflections). A partial matching missing $q$ positions on either side costs $O(q)$ by extending the matched pairs to a permutation.

A variable sequence consists of an event $E$, a partial map $T$ between subevents of $E$ with final event $Q$, and equations $ET=TE=T$. Its values are

$$
a_0=\operatorname{rank}E,\qquad a_h=\operatorname{rank}T^h\quad(h\ge1).
$$

Different sequences may overlap freely. Write $(E,T)$ for this pair. The pair $(Q,TQ)$ represents the shifted sequence $a_{h+1}$ up to $O((h+1)\eta)$. Indeed $QT=T+O(\eta)$, so the positive powers agree with $T^h Q$ to this accuracy, and $Q=TT^*+O(\eta)$ and $QT=T+O(\eta)$ give both rank comparisons to $T^{h+1}$, including $h=0$.

Any equality between sums of such supported pairs means equality of their rank sums at every $h$, to $O((h+1)\eta)$. To implement it take the two block direct sums $(P,A),(Q,B)$ and require a rectangular block matrix $W$ satisfying

$$
W=QWP,\quad W^*W=P,\quad WW^*=Q,\quad BW=WA .
$$

Here reversal transposes block indices. Each block is a product of two signs times a fresh event. Block equations are finitely many ordinary polynomial equations. At zero the rank comparison follows from the two products. At positive $h$ telescope the intertwining and multiply by $W^*$ on either side, using the supports, to recover both rank bounds. Rational linear equalities are handled by clearing denominators and moving negative terms across. Scalar rank comparisons alone use zero operators.

For an upper endpoint $x$ one can add a sequence term bounded above by $x a_h+O((h+1)\eta)$. Use a fresh copy of its system, with readout $B$, and make each generator commute with $E,T$. Use the supported pair $(BE,BT)$, idempotent and supported to $O(\eta)$. Its positive powers equal $BT^h$ to $O((h+1)\eta)$ by commutation and $B^2=B$. The image of $T^h$ is invariant under each generator up to leakage of rank $h\eta$ by telescoping, and at zero use the image of $E$. Set each leaking block to zero in an adapted basis. On the image the restricted equations, including sign squares, cost $O((h+1)\eta)$, so repairing the signs there and applying the upper estimate proves the claim. A zero image is harmless. This argument applies to nonsymmetric matrices.

Here is the precise feasibility rule needed for these encodings. Suppose the desired sequences have values proportional to $v\rho^{-h}$, $\rho>1$, with individual amplitudes $0\le v\le1$, at least one equal to one. A shift divides the amplitude by $\rho$, and an endpoint multiplier replaces $v$ by $xv$. If all the proposed equalities hold for these amplitudes, they have simultaneous approximate models with the indicated normalized initial ranks. For scalar comparisons include any desired rational constant by multiples of the full event.

Indeed for cutoff $L$ put $\lfloor m v\rho^{L-t}\rfloor$ disjoint shift chains of length $t$ in the event for $v$, for $1\le t\le L$. A shift sends each position to the next and the last to zero. Use ambient size $D$ equal to the number of positions for $v=1$, taking its event to be identity. For fixed $L$ as $m$ grows the event fraction tends to $v$. A shifted pair removes the first position on each chain. For endpoint multiplication place approximate models on the multiplicity spaces for each length tensored with identity on chain positions, filling the complement independently. Take the readout coordinate on multiplicities. This selects the prescribed proportion of whole chains up to $o(m)$ for fixed $L$, with residuals $o(m)$. The reversed commutations hold since every generator commutes also with the transpose shift.

For each equality match whole chains of equal length between its two block sums. At lengths below $L$ the count discrepancy is $o(m)$ by the amplitude equality. At length $L$ it is $O(m)$ with constant independent of $L$. Each block of the matching is a coordinate partial bijection of the stipulated form. The intertwining holds on the matched chains and their complements, and the missing positions cost $O(Lm)+o(m)$ in rank. All supported pairs used in these matchings reverse to their transposes in the models, even if the internal endpoint generators are nonsymmetric, because only their coordinate readout enters the pairs. Scalar rank comparisons use ordinary position matchings. Since $D\ge m\rho^{L-1}-1$, taking $m$ sufficiently large for each $L$ and then increasing $L$ proves feasibility.

## An implicit function lemma

Let $x_i$ be upper endpoints and let $F(x,y)=0$ with rational polynomial $F$, $F_y>0$ and every $F_{x_i}<0$ at the specified point. We prove that any rational affine transform of $y$ of positive slope lying strictly between zero and one is an upper endpoint. Constant inputs can be omitted by substitution.

Choose a rational $b$ just below $y$ and put $z=y-b\in(0,1)$. Choose rationals $z<r<c$ with $c$ small. Write

$$
H(X,Z)=(1-Z/c)F(X,b+Z)=\sum_{j=0}^{d} H_j(X) Z^j .
$$

Here $d$ is the formal degree in $Z$. We can require $H_0(x)<0$, and for the other roots $\zeta$ of $F(x,b+Z)$ apart from $z$, counted with multiplicity, require $\sum_\zeta c/|\zeta|<1$. This follows since the chosen root is simple and the other roots stay away from zero as $b\to y$.

Use $d$ sequences indexed from zero, with column of power ranks $a(h)$ and $a_0(0)=D$. The desired amplitudes are $v=(1,z,\ldots,z^{d-1})^\top$ and $\rho=r/z$. Impose

$$
a_j(h)=r a_{j-1}(h+1)\quad(1\le j<d)
$$

by the sum comparisons. The one inequality required, throughout with error $O((h+1)\eta)$, is

$$
G(x;a(h),a(h+1))\ge0,\qquad
G(X;u,w)=-H_0(X)u_0/r-\sum_{j=0}^{d-1}H_{j+1}(X)w_j .
$$

At the target $(u,w)=(v,v/\rho)$ this is $-H(X,z)/r$, zero at $x$ and strictly increasing there in every input.

To implement it choose a small rational box $\prod_i[l_i,t_i]$ containing $x$ in its interior. Express $G$ in the tensor Bernstein basis on this box, of fixed degrees $n_i\ge1$ at least its individual degrees. The coefficients are rational linear forms in $(u,w)$. At the target they increase strictly between consecutive grid indices along every axis if the box is small enough. Indeed, in the scaled variables $p_i=(X_i-l_i)/(t_i-l_i)$ the Bernstein coefficients of a monomial $p_i^j$ at index $k$ are $\binom{k}{j}/\binom{n_i}{j}$ by binomial expansion. Taylor expansion at the lower corner shows that each consecutive coefficient difference divided by the side length tends to the corresponding derivative at $x$ divided by $n_i$. Terms independent of that axis cancel and every higher contributing term has an extra vanishing side length.

Add $K u_0$ to every coefficient for a positive integer $K$ large enough to make all target amplitudes positive. Divide by a common positive integer $M$ so they are below one. Encode the resulting leaf forms by sequence equalities. Evaluate the Bernstein polynomial by a binary tree taking $n_i$ successive trials of type $i$, with leaves indexed by the counts of right turns. At a node of type $i$ with children $L,R$ and value $U$ impose, pointwise on sequences,

$$
B=R-L,\qquad (t_i-l_i)(U-L)=C-l_i B,
$$

where $B$ is a fresh sequence and $C$ is its endpoint multiplier for $x_i$. These equations imply

$$
U\le (1-p_i)L+p_i R+O((h+1)\eta)
$$

at the true inputs. At the target each right child strictly exceeds the left by the coefficient ordering and identical future trial weights. Thus all differences and node values have feasible amplitudes. The root is required to equal $K u_0/M$. The upper estimate propagates through the finite tree with nonnegative weights, proving the desired inequality. All equalities hold on the target amplitudes, including the root by $F(x,y)=0$.

It remains to check how the one-sided errors propagate in the infinite recurrence. Define $A$ with first row $-r(H_1,\ldots,H_d)/H_0$ evaluated at $x$, subdiagonal $r$, and other entries zero. Then

$$
a(h)=A a(h+1)+e_0 q_h+O((h+1)\eta),\qquad q_h\ge0 ,
$$

where $e_i$ are coordinate columns. The sign uses $H_0(x)<0$. We have $Av=\rho v$ and $\det(I-sA)=H(x,sr)/H_0(x)$ by expansion. Every eigenvalue other than the simple $\rho$ has modulus below one, including possible zeros. For $\ell=e_1^\top-z e_0^\top$, $\ell v=0$, so $\ell A^h$ decays exponentially by Jordan form. Moreover solving the first column of the resolvent gives

$$
\ell(I-sA)^{-1}e_0
=\frac{(sr-z)H_0(x)}{H(x,sr)}
=\frac{-z}{(1-sr/c)\prod_\zeta(1-sr/\zeta)} .
$$

Every coefficient is nonpositive. The logarithm of the reciprocal product after removing $-z$ has coefficient $(r/c)^j(1+\sum_\zeta(c/\zeta)^j)/j$ at each positive degree $j$, real and positive by the root bound. Exponentiation preserves coefficient nonnegativity. Consequently every contribution from $q_h$ is nonpositive after applying $\ell$ at time zero. Iterating to finite depth and passing to the limit gives $\ell a(0)\le O(\eta)$ since $\sum_h(h+1)\|\ell A^h\|$ converges and the final term is bounded by $dD\|\ell A^h\|$ for fixed $D$.

This proves the upper bound for $z$. Feasibility follows from the chain models. For any desired affine output use a scalar rank equality to an event with the prescribed affine fraction in $z$, clearing denominators. Rounding costs $o(D)$ in the models. This proves the lemma.

For the theorem use $x_i=1/h_i$ and the output $-w$. Substitution of reciprocals and negation, clearing denominators and choosing the overall sign, gives exactly the derivative signs in the lemma. Choose a positive integer $m$ and integer $a$ with $0<(a-w)/m<1$. The lemma supplies this endpoint. The graph construction below with readout weight $m$ gives the result.

## From an upper endpoint to a graph

For completeness we give the algebraic conversion. For any upper endpoint $x$ and positive integer $m$ it gives a graph of value $N_0-mx$. All arguments take place over the single field $k$.

**Partitions.** Use finite lists of idempotents summing to identity and pairwise annihilating within each list. Additional conflicts require both products of a pair to vanish. A binary partition represents a sign by the difference of its parts. Commuting signs with restrictions on their joint assignments can be imposed by a partition indexed by allowed assignments, conflicting each part with inconsistent binary parts. Summing shows that the binary parts are the corresponding sums of assignment parts. Conversely use products of the commuting parts. This also names unions of assignments by binary signs. Constants use the singleton partition and a conflicting zero part. Make every part belong to a partition.

We first allow conjugacies $iji=k'$ between signs. Expand each equation as a sum of signed words after clearing powers of two, double it, and pad with cancelling pairs to a common number $p=2^a$ of terms. Within an equation pad words by identity to equal length. Introduce sign pairs $(Z_j,F_j)$ for $1\le j\le a$ commuting across pairs and with all original signs, with $F_j Z_j F_j=-Z_j$. Let $E_s$ be the joint $Z$ parts indexed by binary strings and $Q$ the all-positive $F$ part. Products of flips permute the sectors transitively and fix $Q$ on both sides. Therefore $QE_sQ=Q/p$. Also $E_sQE_s=E_s/p$ by expanding $Q$ as the average of all flip products, since every nonidentity flip pattern changes the sector.

For the words $w_s$ use at each letter position a sign commuting with the $Z$ signs and equal within sector $s$ to the indicated signed letter. This is imposed by conflicts between its joint sector parts and the inconsistent letter parts. Multiplying the partition sums on both sides by the sector gives the claimed equality there. The product of these signs is $W=\sum_s E_s w_s$. Successive conjugacies form the sign $2WQW^{-1}-I$. Conflict its positive part with $Q$, giving $QWQ=QW^{-1}Q=0$. The first compression is $(\sum_s w_s)Q/p$. Sandwiching by each $E_t$ and summing yields the equation. The second gives the reversed equation. Conversely duplicate a solution on $p$ copies, taking the usual diagonal sector signs and coordinate flips and choosing the indicated letters blockwise. Both compressions vanish precisely as required.

To remove conjugacies we use the doubling construction of [Slofstra, Section 4](https://arxiv.org/abs/1703.08618). Write $D(u,v)$ for the block diagonal and $J(u,v)$ for the off-diagonal matrix with upper right $u$ and lower left $v$. Require commuting products

$$
x=y_x z_x=f w_x,\quad [y_x,z_{x'}]=0,\quad f y_x f=z_x
$$

for the old signs, using a shared $f$. Replace $aba=c$ by $w_a y_b w_a=z_c$. Conjugating by $f$ and multiplying the two equations gives $w_a b w_a=c$, hence $aba=c$. The extension duplicates old signs and takes $y_x=D(x,I)$, $z_x=D(I,x)$, $f=J(I,I)$, $w_x=J(x,x)$. Every remaining conjugacy $iji=k'$ has $j$ commuting with $k'$. Impose six commuting triples of product identity

$$
(i,u_1,u_2),\ (j,u_2,u_3),\ (u_3,u_4,u_5),\
(i,u_5,u_6),\ (k',u_6,u_7),\ (u_1,u_4,u_7).
$$

Indeed $iji=u_1u_2u_2u_3u_5u_6=u_1u_4u_6=u_7u_6=k'$. A second doubling duplicates old signs and assigns in order

$$
J(i,i),\ J(I,I),\ J(j,j),\ J(ji,ij),\ D(jij,i),\ D(jk',I),\ D(j,k').
$$

Each squares to identity and multiplying the first two entries of each triple gives the third, by $iji=k'$ and $jk'=k'j$. Thus all are assignment constraints. The readout has been repeated diagonally at each enlargement.

**Finite penalty.** In the conflict graph include the within-partition edges. An algebraic packing assigns idempotents mutually annihilating along edges, without requiring full partition sums. Let $\Delta$ be the sum over partitions of their rank deficits from $D$. Each missing sum has rank at most $\Delta$ because the sum of annihilating idempotents is idempotent. All algebraic deductions above remain valid up to rank $O(\Delta)$: each uses a fixed finite number of additions and multiplications of equations over $\mathbb Z[1/2]$, which preserve such bounds. Equivalently these identities hold in the free algebra modulo the two-sided ideal of the relations. Use twice each positive binary event minus identity as its sign, so all signs are actual involutions. Consequently the readout rank is at most $xD+C'\Delta$.

Conversely take upper endpoint witnesses. In the algebra of matrix sequences modulo sequences of rank $o(D)$ the relations hold exactly, since the discarded sequences form a two-sided ideal. Apply the explicit extensions there. Fixed block enlargement preserves relative rank errors tending to zero. For representatives of the resulting events first repair idempotence on the invariant kernel of each square-minus-self defect, setting zero on a complement. Products along edges now have rank $o(D)$. Intersect each image with neighboring kernels and postcompose as in the input packing argument. This gives exact packings with $\Delta=o(D)$ and readout fraction tending to $x$. Symmetry is unnecessary.

Give each vertex weight $K$ times its partition multiplicity and add $m$ at the readout, where $K$ is an integer greater than $mC'$. With $b'$ partitions the supremum of the weighted rank sum divided by dimension is $Kb'+mx$ by the two estimates. Replace a vertex of weight $w'$ by $w'$ independent twins, joining all corresponding pairs across old edges. The unweighted supremum is the same by duplicating idempotents in one direction and taking a maximum-rank twin in the other. Write $B$ for the resulting graph, $n$ for its order, $s$ for this supremum.

**Equal ranks.** Form a graph with $n$ clique anchors and $n$ layers each inducing $B$. Vertex $(i,l)$ conflicts with all anchors except $l$, and across layers exactly with vertices of different first index. Its complement has fractional Haemers bound $2n-s$. Indeed a packing in dimension $d$ with ranks $r_i$ yields equal ranks $d$ by taking one ambient copy per anchor and a private summand of dimension $d-r_i$ per index $i$. At $(i,l)$ use the old idempotent on copy $l$ and identity on its private summand. This gives the upper bound.

Conversely for equal ranks $d$ the anchor images split off with a common remainder of dimension $f$. Factor each layer idempotent as $U_aV_a$ with $V_aU_a=I_d$ for $a=(i,l)$. Images and tests use only the corresponding anchor and the remainder. The block matrix of pairings through the remainder alone has rank at most $f$ and zero blocks whenever both indices differ.

Restrict the block inputs and row tests to kill this matrix at total codimension at most $nf$. While its row space contains a nonzero vector supported on a single first index, restrict each of that index's input blocks to the kernel of its component. This costs at most $n$ dimensions per rank drop. At remaining rank $r'$ deletion of any one first index is injective on the row space. For fixed first index the row groups indexed by layers have disjoint supports after that deletion, so the sum of their individual ranks is at most $r'$. Restricting the row tests to kill all remaining rows therefore costs at most $nr'$, proving the budget.

At position $a$ with total input and test loss $d_a$, the retained pairing through the anchor has rank at least $d-d_a$, since before restriction the full pairing was identity. Choose dual subpairs there of the retained rank. They give idempotents inside the anchor, with all within-layer conflicts preserved because the remainder pairings vanished. Some layer has total loss at most $f$, giving $s\ge n-f/d$. Thus the equal-rank ratio $n+f/d$ is at least $2n-s$, as claimed. This yields $N_0=2n-Kb'$ and finishes the proof.

## Scope

**Corollary.** For any transcendental input $h=H(G)$ there are graph values $b_j=N_j+\sqrt{h+j}$ for all positive integers $j$. Any $n$ distinct such values generate an extension of degree $2^n$ over $\mathbb Q(h)$ and are linearly independent together with $1$ over that field. If $h$ is noncomputable then each $b_j$ is noncomputable of the same Turing degree.

Indeed the theorem applies separately to each square root. The classes of $h+j$ modulo squares are independent by the valuations of the distinct linear factors in the rational function field. To see the degree claim inductively, the preceding radicals have their square-free products as a basis and admit all individual sign flips. A square root of the next radicand in that field would have to be a simultaneous eigenvector for all those flips, hence a scalar multiple of one basis product by distinctness of the characters. Squaring contradicts independence modulo squares. The degree therefore doubles, and all old flips extend by fixing the new root while the new root admits its own flip. This proves the induction and also linear independence. For each fixed $j$ both the forward square-root operation and the inverse $h=(b_j-N_j)^2-j$ are computable with the fixed integers as constants.

The construction does not supply a noncomputable initial example or assert that all right-computably enumerable reals occur.
