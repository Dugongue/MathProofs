# A linear-size symmetric cube with scalar centroid and recoverable stabilizer

**Theorem.** Over every field, ordinary isomorphism of three-tensors of side $n$ reduces by entry copies and constants to comparison of symmetric trilinear forms of side $12n+33$. Each output is concise with scalar centroid over every field extension, hence absolutely indecomposable. The following comparisons of the outputs are equivalent to the input comparison, over every extension simultaneously.

* Three independent general linear changes.
* Three independent special linear changes.
* A single general or special linear change in all three slots.
* A single invertible change up to an overall nonzero scalar.

This is a reduction **from ordinary** tensor isomorphism. It does not identify arbitrary special-linear input orbits with ordinary ones. For concise inputs we also recover the full input stabilizer as a split quotient of the simultaneous stabilizer and compute the exact factor between their orders over finite fields.

For earlier reductions see [Grochow and Qiao on TI-completeness](https://arxiv.org/abs/1907.00309) and [linear-length reductions](https://arxiv.org/abs/2306.16317). We give the construction and the stabilizer calculation in full. The use of symmetric multilinear maps avoids passing through polarization.

## Construction

Let $T$ be a trilinear form on three ordered spaces $U_i$ of dimension $n\ge1$. Let

$$
W_i=U_i\oplus U_i^*\oplus D_i,\qquad
m_i=\dim W_i=4n+6+2i,\qquad i=1,2,3 .
$$

On $W_i$ take the nonsingular symmetric form $B_i$ pairing the first two summands by evaluation in both orders, with the orthogonal summand $D_i$ a sum of hyperbolic planes with off-diagonal entries one and diagonal entries zero. Put $W=\bigoplus_i W_i$ and $V=W\oplus\langle a_1,a_2,a_3\rangle$. Define a symmetric trilinear form $F_T$ on $V$ by

$$
F_T(u_1,u_2,u_3)=T(u_1,u_2,u_3),\qquad
F_T(a_i,w_i,w_i')=B_i(w_i,w_i'),\qquad
F_T(a_1,a_2,a_3)=1 .
$$

Use these values in each permuted order and zero on all other patterns of summands. There is no sum over permutations in an entry. We use $B_i$ also on $W$ by projection to $W_i$. Every input equivalence lifts by its three maps on $U_i$, their inverse transposes on the duals and identities elsewhere. The resulting map has determinant one.

## Scalar endomorphisms

Write $F=F_T$. If contraction by a vector vanishes, evaluating against $W_i,W_i$ kills its $a_i$ coefficient, and evaluating against $a_i,W_i$ kills its $W_i$ component. Thus $F$ is concise.

Suppose $F(Px,y,z)=F(x,Py,z)$ identically. Symmetry permits moving $P$ among all three slots. The map $P$ preserves each radical

$$
\operatorname{rad} F(a_i,-,-)=\langle a_i\rangle\oplus\bigoplus_{j\ne i}W_j.
$$

Intersecting two of them shows that $P$ preserves each $W_i$. For $j\ne i$ and $y\in W_j$ we have $F(a_j,Pa_i,y)=F(a_j,a_i,Py)=0$. Together with the radical condition this gives $Pa_i=\lambda_i a_i$. Applying the identity to the three anchors gives a common $\lambda$, and the nonsingular pairings give $P|_{W_i}=\lambda I$.

If $F(Bx,Cy,Dz)$ is symmetric for invertible $B,C,D$, swapping the first two arguments gives this identity for $P=BC^{-1}$. Swapping the other slots shows that all three maps are proportional. Thus independent equivalence implies simultaneous equivalence up to a scalar.

For clarity, a centroid triple $(P,Q,R)$ satisfies $F(Px,y,z)=F(x,Qy,z)=F(x,y,Rz)$. Interchanging the first two arguments in the equality with the third shows $F(Px,y,z)=F(x,Py,z)$. Hence $P$ is scalar and conciseness forces $Q,R$ to be the same scalar. Direct sums would give nontrivial centroid projections. These arguments hold over arbitrary extensions.

## Recovering the ordered input

For $w\in W$, contraction by $w$ has rank at most $3n+6$. Its restriction to $W$ factors through the three $U_i$, and the remaining three rows and columns add at most six. A vector with a nonzero $a_i$ coefficient gives on $W_i\times W_i$ a nonzero multiple of $B_i$, of rank greater than $3n+6$. This recovers $W$ intrinsically.

For each nonzero class in $V/W$ take the minimum rank on $W\times W$ among contractions by its lifts. On the $i$-th coordinate line this is $m_i$, attained at a multiple of $a_i$. With two or more nonzero coordinates, choose two of them $i,j$. The rank is at least $m_i+m_j-2n$ by restricting to $W_i\oplus W_j$. The two off-diagonal blocks each have rank at most $n$. This lower bound exceeds every $m_i$. Hence the three lines, in their specified order, are intrinsic. The use of a minimum is only for invariance, since the values were just proved directly.

Write $K_i$ for the kernel of $T$ in its $i$-th argument. The radical $R$ of $F|_{W^3}$ and a subspace $J$ of it are

$$
R=\bigoplus_i(K_i\oplus U_i^*\oplus D_i),\qquad
J=\{x\in R:F(x,R,V)=0\}=\bigoplus_i K_i^\perp ,
$$

where $K_i^\perp\subseteq U_i^*$ is the annihilator. The first equality follows by testing against the other two slots separately. The second follows by orthogonality to $R$ under all three $B_i$.

For the $i$-th recovered line choose a nonzero representative $v_i$ modulo $W$. The pairing $F(v_i,J,W)$ descends in its last variable to $W/R$, and changing the lift has no effect. Its right kernel is the sum of the two summands other than $U_i/K_i$ in $W/R=\bigoplus_i U_i/K_i$. This follows directly from evaluation against $K_i^\perp$. Intersecting two right kernels therefore recovers the remaining summand, including when it is zero. Restricting the induced form to these three ordered spaces recovers the concise quotient of $T$.

A simultaneous equivalence up to scalar now supplies three maps on the recovered quotients, preserving the input up to the same scalar. Absorb it in one argument. Extend the quotient maps by arbitrary isomorphisms of the equal-dimensional kernels using chosen complements. This proves the theorem, including the zero input.

## Exact stabilizer transfer

Assume $T$ is concise. Write $A$ for its stabilizer under independent general linear changes and $H$ for the group preserving $F$ by one simultaneous substitution. The action on $W/R$ just proved gives a homomorphism $H\to A$. The determinant-one lift is a homomorphic section, also for the restriction to $H\cap\mathrm{SL}(V)$.

Write $h|_W=Q$ and $ha_i=c_i a_i+w_i$ for $h\in H$, with $c_i\ne0$ and $w_i\in W$. First $Q$ preserves each $U_i^*$ individually. Indeed $J=\bigoplus U_i^*$, and the radical in $J$ of $F(a_j,J,W)$ is the sum of all the dual spaces except the $j$-th. Intersect two such radicals.

Evaluate $F(ha_i,ha_j,Qx)=0$ with $i\ne j$ and $x\in U_i^*$. It gives $c_i B_i(w_j,Qx)=0$, so $w_j$ has no $U_i$ coordinate. Next for $x,y\in W$ we have

$$
c_i B_i(Qx,Qy)+F(w_i,Qx,Qy)=B_i(x,y).
$$

If $x\in W_i$, the second term is zero since both $w_i$ and $Qx$ are supported modulo $R$ in $U_i$. Thus the projection of $Q|_{W_i}$ to $W_i$ is bijective by nonsingularity. Taking $y$ in another block now gives zero $W_i$ projection of $Qy$. Consequently $Q$ is block diagonal. Taking $x,y$ in the other two blocks then shows $w_i\in R$ by conciseness. The equation becomes the similitude identity with multiplier $\mu_i=c_i^{-1}$ on each block.

For $i\ne j$ take $x\in W_i$ in $F(ha_i,ha_j,Qx)=0$ again. We obtain $w_j\in W_j$ after excluding the other two blocks. Repeating the same anchor twice gives $2B_i(w_i,Qx)=0$ for all $x\in W_i$. Thus $w_i=0$ in odd characteristic and in characteristic zero. In characteristic two each $w_i\in R\cap W_i$ is allowed, since $B_i$ is alternating there. Evaluating on the three distinct anchors requires $c_1 c_2 c_3=1$. These conditions also suffice. In particular triples with two equal anchors and one different anchor give zero by the separate blocks, and three equal anchors give zero by the condition on $w_i$.

Over $\mathbb F_q$ put $d_i=\dim D_i=m_i-2n$, let $I_i$ be the isometry group of the hyperbolic pairing on $D_i$, and set $\epsilon=1$ for even $q$ and $0$ otherwise. We obtain

$$
|H|=|A|(q-1)^2\prod_{i=1}^3
\left(|I_i|\,q^{n d_i+\binom n2+\epsilon n+\epsilon(n+d_i)}\right),
\qquad
|H\cap\mathrm{SL}(V)|=|H|/(q-1).
$$

To count the kernel take identity maps on the $U_i$ quotients. For one block write $U=U_i$, $D=D_i$, $\mu=\mu_i$ and use coordinates $U,D,U^*$. The general map has the form

$$
(u,z,\phi)\longmapsto
(u,Lu+Mz,Pu+Nz+\mu\phi).
$$

Indeed the flag $U^*\subset D\oplus U^*$ is preserved and the action on the last summand is forced by the pairing. For the Gram matrix $B$ on $D$, the equations are

$$
M^{\mathsf T}BM=\mu B,\qquad
N=-L^{\mathsf T}BM,\qquad
P+P^{\mathsf T}=-L^{\mathsf T}BL .
$$

There are $|I_i|$ choices of $M$, by scaling one side of each hyperbolic pair by $\mu$. The map $L$ is free. The last equation always has solutions, since the diagonal on the right is zero in characteristic two. There are $\binom n2+\epsilon n$ free entries in $P$. The translations $w_i$ give the final exponent. The determinant map on the kernel is onto. Use the indicated scaling on $D_i$ with $L=P=0$, and scale the anchors by $\mu_i^{-1}$. The determinant is $\prod_i\mu_i^{m_i/2}$ with $\prod_i\mu_i=1$. The consecutive exponents allow every value.

For explicit evaluation of $|I_i|$ write $d_i=2s$. With initial order one in dimension zero, the successive order ratios from dimension $2s-2$ to $2s$ are

$$
(q^{2s}-1)q^{2s-1}\quad(q\text{ even}),\qquad
(q^s-1)(q^{s-1}+1)q^{2s-2}\quad(q\text{ odd}).
$$

Count an ordered first hyperbolic pair. In even characteristic every nonzero vector is isotropic, with $q^{2s-1}$ partners of pairing one. In odd characteristic the nonzero isotropic vectors are the nonzero pairs $(x,y)$ with $x\cdot y=0$. Separating $x=0$ from $x\ne0$ gives the first factor. Among all partners with pairing one, each line parallel to the first vector has one isotropic representative, giving the second factor. In either case the perpendicular complement of the pair is split. Indeed the standard totally isotropic $s$-space intersected with the orthogonal of the first vector has image of dimension $s-1$ modulo that vector, identifying this quotient of the orthogonal with the complement. A half-dimensional totally isotropic space gives a hyperbolic basis by iteratively pairing a basis vector with a partner, adjusting the partner to be isotropic and projecting the remaining vectors orthogonally. This proves the recursion.

For independent general linear changes the stabilizer order is $(q-1)^2|H|$. Indeed any triple has the unique form $(g,\alpha g,\beta g)$ and $g$ must scale $F$ by $(\alpha\beta)^{-1}$. Every nonzero multiplier $t$ occurs. Scale $U_1$ by $t$ and $a_1$ by $t$, and take identity on $U_2,U_3,a_2,a_3$. Extend the three maps on $U_i$ to $W_i$ with multipliers $1,t,t$ respectively by using the appropriately scaled inverse transpose on the dual and scaling half of each hyperbolic pair of $D_i$. Thus each pair of scalars allows $|H|$ choices.

For completeness, the independent special linear order can also be read off. If $b=12n+33$, both $\alpha$ and $\beta$ must be $b$-th roots of unity because $\det g=1$. For every such pair the determinant of an initial choice of $g$ can be corrected using $H$. Hence the order is $\gcd(b,q-1)^2 |H|/(q-1)$. These are ordinary finite point counts.

## Consequences

* In the [field-extension theorem](Spectra.md), one can require **scalar centroid** instead of just indecomposability. Apply this construction to the two trace forms without the local lift, or to an always-negative pair for the empty list. It also gives a reduction with linear side length on arbitrary ordinary inputs with no computation of the field spectrum.
* Over fixed finite fields, the [shallow-circuit bounds](Finite.md) at order three apply to all the output comparisons above and to their complements, even on the promised image of the construction. A verifier or graph reduction on that image composes with the entry copies and constants without increasing its depth by more than a constant. Thus along sides $b=12n+33$ the necessary number of witness bits or graph vertices is at least $b^2/(\log b)^C$ for some constant $C$. This uses no assumption about how the graph witnesses are chosen.
* On concise inputs the four stabilizer orders determine the original order by known factors. The same factors transfer the numbers of isomorphisms of two concise inputs, since every nonempty transporter is a coset. This does not supply an algorithm for computing an unknown stabilizer order from the tensor alone.


## Removing the conciseness restriction for counting

The construction also takes ordered rectangular inputs of positive dimensions $r_i\le n$. Keep $m_i$ as before and take $\dim D_i=m_i-2r_i$. The contraction bounds use only $r_i\le n$, so the equivalence proof applies without change. In the product formula for concise rectangular inputs use $r_i$ in place of $n$ in the individual block exponents. The determinant argument still uses $m_i/2$.

For an arbitrary nonzero input with side lengths $N_i$, take $r_i$ to be the dimensions of its radical quotients. Pass to their concise form using bases from linear algebra. The independent general linear stabilizer order of the original input is the order on the quotient times

$$
\prod_i |\mathrm{GL}_{N_i-r_i}(q)| q^{r_i(N_i-r_i)}.
$$

Indeed each lift preserves the radical, acts on it arbitrarily and has one free rectangular block from a complement into the radical. The zero tensor has the full group as stabilizer. The same count applies to transporters for pairs of the same format and equal radical dimensions, with count zero for unequal dimensions. General linear orders follow by counting ordered bases, including order one in dimension zero.

Thus over explicit finite fields an unrestricted ordinary stabilizer count reduces by **one evaluation** and polynomial-time rational arithmetic to any of the four stabilizer counts on symmetric cubes with scalar centroid. The same holds for transporter counts. These are reductions to numerical problems, with the evaluation left as an input to the reduction.

## Three estimates at the same side length

The following sufficient condition concerns ordinary three-tensor isomorphism over explicit finite fields. It refines direct-sum amplification by keeping every queried object absolutely indecomposable. It does not require the absolute scale of the estimates to be correct.

Choose any one of the four groups in the theorem and write $h(Z)$ for its stabilizer order. Suppose a polynomial-time unambiguous function, with one accepting computation on the indicated inputs, produces positive binary rationals $E(Z)$ on the outputs of the cube construction. Suppose there are fixed constants $C>0$, $0<\delta\le1$ and $c\ge0$ such that for outputs $Z,Z'$ of the **same** side $b$ over the same field,

$$
\left|\log_2\frac{E(Z)}{h(Z)}-\log_2\frac{E(Z')}{h(Z')}\right|
\le C b^{1-\delta}(1+\log_2 q)^c .
$$

Then ordinary tensor isomorphism belongs to $\mathrm{UP}\cap\mathrm{coUP}$ on the stated field domain. The condition need only hold on the specific triples below. The analogous deterministic hypothesis implies polynomial-time decision. In particular these implications apply to fixed finite fields. No construction of such estimates is assumed in the preceding unconditional results.

**Proof.** Pad a pair of equal-format tensors to side $n$ equal to the maximum original side. This preserves and reflects ordinary equivalence by taking radical quotients and extending by identities or by isomorphisms of the radicals. Write $X,Y$ for the two resulting symmetric outputs of side $s=12n+33$. Their ordinary equivalence is exactly the original question. Each is concise with scalar centroid.

For a positive integer $r$, form three ordinary direct sums of equal side $2rs$,

$$
X^{\oplus 2r},\qquad X^{\oplus r}\oplus Y^{\oplus r},\qquad Y^{\oplus 2r}.
$$

In a sum of these concise cubes every centroid triple is block diagonal. Indeed evaluate the centroid identity with the first argument in one block and the other two in a different block. Moving the operator from the first to the second argument shows that the projection of the first operator from the first block to the second is zero by conciseness. Do this for all slots. Thus the centroid is a product of scalar algebras, and its primitive idempotents are exactly the block projections. Every automorphism permutes them by conjugation, so it permutes the blocks by isomorphism type, with arbitrary independent block isomorphisms. All such maps work.

Apply the construction once more to the three sums to obtain $Z_1,Z_2,Z_3$ of common side $b=24rs+33$. Each sum is concise. By the order formulas all three stabilizer orders are the corresponding ordinary orders of the sums times a common factor. The block counts just proved give the exact identity

$$
\frac{h(Z_1)h(Z_3)}{h(Z_2)^2}=
\begin{cases}
1 & X\simeq Y,\\
\binom{2r}{r}^{2} & X\not\simeq Y .
\end{cases}
$$

Indeed in the second case the permutation factors are $(2r)!$, $(r!)^2$ and $(2r)!$, and all individual block orders cancel. The logarithm of the second ratio is at least $2r$ since $\binom{2r}{r}=\prod_{j=1}^r(1+r/j)\ge2^r$.

The logarithm of the estimated ratio differs from the true one by at most twice the displayed error bound, by pairing each outside term with the middle term. Choose $r$ polynomial in $s$ and $1+\lceil\log_2 q\rceil$ so that this error is strictly less than $r$. This is possible since $b\le57rs$ and the exponent on $r$ in the bound is $1-\delta$. For instance take a sufficiently large integer power of $2+s+\lceil\log_2 q\rceil$ with exponent depending only on the fixed constants. Compare the rational ratio to $2^r$ by integer arithmetic. It is smaller precisely in the isomorphic case.

The three function evaluations have a unique joint accepting computation because their inputs are determined beforehand and each computation is unambiguous and total there. Testing the final inequality or its opposite therefore gives the two unambiguous decision procedures. Unequal formats and malformed inputs under ordinary decidable encodings can be handled separately. This completes the implication.

The identity explains why the condition permits an arbitrary common factor depending on side and field. It applies even if every estimate individually is badly scaled. The argument does not give an unambiguous procedure for producing those estimates, or decide special-linear equivalence of arbitrary input pairs.

