# Two equal-size comparisons and iterated amplification

The following sufficient condition uses only the variation of the error between **two** instances. The estimate need not bound the order, have a known scale, or approximate individual orders.

## 1. A cube construction with no additive shear factor

Use trilinear forms on three input spaces over $K=\mathbf F_q$. Covariant tensor actions follow by dualizing. Let $S$ be concise of side $h\ge2$ on $U,V,W$, respectively. Enlarge the three spaces to

$$
U\oplus W^*\oplus K,\qquad V\oplus U^*\oplus K,\qquad W\oplus V^*\oplus K
$$

and set

$$
J(S)((u,\omega,a),(v,\xi,b),(w,\eta,c))
=S(u,v,w)+c\xi(u)+a\eta(v)+b\omega(w).
$$

Then $J$ preserves and reflects equivalence, produces a concise absolutely indecomposable tensor of side $2h+1$ with scalar centroid, and

$$
\operatorname{Aut}J(S)\simeq \operatorname{Aut} S\times(K^\times)^3.
$$

**Proof.** In the first mode the slices of matrix rank at most one are exactly $W^*$. Indeed $a\ne0$ gives an invertible submatrix of size $h$. With $a=0$ and $u\ne0$, restriction to $(V\oplus U^*)\times(W\oplus K)$ has two nonzero diagonal blocks and zero cross blocks. A pure $\omega$ gives a slice of rank one unless zero. This and cycling prove conciseness and identify the three dual summands.

The common left and right radicals of the $W^*$ slices are the kernels of $b$ and of $w$ respectively. Cycling identifies in each mode both the old-plus-dual and scalar-plus-dual subspaces. It is important here to take radicals in the input spaces. Identification of the dual subspaces alone would still allow shears.

Thus in the first mode every equivalence has the form
$$
(u,\omega,a)\longmapsto (P u,L\omega+f(u)+a\omega_0,\alpha a)
$$
and cyclically in the other two. Testing a pure first old vector, second scalar and third old vector forces $f=0$. Testing two scalars in the first two positions and an old vector in the third gives $\omega_0=0$. Cycling removes all shears. Old triples give precisely the core equivalence $(P,R,H)$. The first dual map is $\beta^{-1} H^{-\mathsf T}$ for second scalar multiplier $\beta$, and the others follow by cycling. All three scalar multipliers are free. The formulas respect composition.

For the centroid, work over an algebraic closure. Invertible centroid tuples preserve slice ranks since their action can be moved to an invertible action in another input. They also preserve the common radicals by transferring the action to the dual summand. Thus they have the block forms above. In both shear tests acting in the first position alone gives the term under test while acting in the second alone gives zero. Cycling removes all shears. On each pairing term the scalar on the anchor must equal both endomorphisms on the paired spaces. Finally $S\ne0$ makes the three scalars equal. Any centroid element becomes invertible after adding a generic common scalar over the infinite closure, so the entire centroid is scalar. A nontrivial direct decomposition would supply a nonscalar centroid projector. $\square$

With old determinants $x,y,z$ and third scalar multiplier $\gamma$, the determinant triple is
$$
(\alpha\beta^{-h}x/z,\ \beta\gamma^{-h}y/x,\ \gamma\alpha^{-h}z/y).
$$
The determinant image is contained in the subgroup with product an $(h-1)$-st power. When the core image is full, equality holds by varying $x,y,z$ to obtain any product-one correction. The SL order in that case is $\gcd(h-1,q-1)|\operatorname{Aut} S|$.

## 2. Matched instances

Use one of the following operations $B(X_1,\ldots,X_l)$ on objects of common format. The format includes the field where applicable.

* On graphs use the [prime graph construction](Refinement.md) $P$, for $l\ge3$. The inputs can be arbitrary graphs on at least two vertices.
* On concise indecomposable cubes of side at least two use $J(\bigoplus_i X_i)$.
* On concise indecomposable tensors of any fixed order at least three use [the double enlargement](Higher.md) $E(\bigoplus_i X_i)$. Here one can use either GL or SL orders if each input has full determinant image. Equivalence of these inputs is the same for both groups.

Every output has the restrictions required for the next step. Its size (vertex count or sum of mode dimensions) is at most $Cl$ times the input size for a fixed $C$, and at least $l$ times that size. Its isomorphism type recovers precisely the multiset of input types. Writing $a$ for the chosen order, one has
$$
a(B(X_1,\ldots,X_l))=c_l\prod_i a(X_i)\prod_D r_D!,
$$
where $r_D$ counts copies of each isomorphism type, and $c_l$ depends only on format and arity. This follows from the graph formula or the commuting centroid projector argument and order formulas in [Section 5](Higher.md). With special orders each input ordinary order differs by the same factor $(q-1)^d$, absorbed in $c_l$. The $J$ option uses ordinary orders.

Graph inputs can be used directly. For unrestricted ordinary tensor comparison first compare the flattening ranks and compress to the minimal supports, extending any support equivalence freely on complements. Handle zero separately and use $E$ to impose all restrictions for the last option. For the cube option with rectangular three-mode cores use the [multiplication cube](../TensorIsomorphismOneCoefficient/Cubes.md) of the tagged triangle. For already concise cubes of side at least two one application of $J$ suffices.

Given the resulting $X,Y$ put
$$
A=B(X,X,X,X),\quad D=B(Y,Y,Y,Y),\quad M=B(X,X,Y,Y),
$$
$$
L_0=B(A,A,D,D),\qquad R_0=B(M,M,M,M).
$$
These have equal format. When $X\simeq Y$ the two outputs are isomorphic. Otherwise $A,D,M$ have distinct types, and the inner ratio $a(A)a(D)/a(M)^2$ equals $6^2$. The outer multiplicity quotient is $1/6$. Thus
$$
\frac{a(L_0)}{a(R_0)}=
\begin{cases}1&X\simeq Y,\\216& X\not\simeq Y.\end{cases}
$$
In particular there are no unmatched unknown order factors.

**Refinement consequence.** For two nonisomorphic graphs of the same $k$-WL type the resulting $L_0,R_0$ have identical $T_k$ and identical $U_k$, despite this order ratio. Indeed the three inner graphs are still equivalent by the block strategies in [the mixed formulas](Refinement.md), and their tower products obey the same calculation with every permutation factor $4!$. At each further homogeneous repetition both equalities persist while the order ratio is raised to the repetition count.

## 3. Two estimates with common bias

At step $j$ replace both previous objects separately by $B$ applied to $m_j\ge3$ identical copies. Let $P_j=\prod_{i=1}^j m_i$, $P_0=1$. Their true ratio at step $j$ is either one or $216^{P_j}$. Take a positive rational statistic $U$ and write
$$
e(X)=\log_2(U(X)/a(X)),\qquad
z_j=e(L_j)-e(R_j).
$$

**Theorem.** Suppose that on these paths
$$
|z_0|\le B_0,\qquad
|z_j|\le m_j\rho_j |z_{j-1}|+b_j
$$
with nonnegative parameters. If
$$
B_0\prod_{j=1}^r\rho_j+
\sum_{i=1}^r\frac{b_i}{P_i}\prod_{j=i+1}^r\rho_j
<\tfrac12\log_2 216,
\tag{1}
$$
then two nonadaptive values of $U$ decide the original comparison. If the schedule is polynomial-time constructible, the final size is polynomial in the input length, and $U$ has a total unambiguous polynomial-time computation on the queried instances, the original comparison is in $\mathsf{UP}\cap\mathsf{coUP}$.

**Proof.** Divide the recurrence by $P_j$ and iterate. The result bounds $|z_r|/P_r$ by the left side of (1). Test whether
$$
U(L_r)^2>216^{P_r} U(R_r)^2.
$$
The answer is yes exactly for inequivalence. Only integer comparisons after clearing denominators are needed. Simulating the two unique successful transcripts gives a single successful output path, which can be filtered for either answer. With a larger time budget the same argument costs the construction and arithmetic time plus the two evaluation times. $\square$

The statistic can be multiplied by an arbitrary format-dependent factor without changing the test or hypothesis. For a one-sided bound $U\ge a$ with
$$
e(B(X,\ldots,X))\le m\rho\, e(X)
$$
one can apply the proof with $\max(e(L_j),e(R_j))$ in place of $|z_j|$ since the errors are nonnegative. This avoids assuming that individual shrinkage implies contraction of differences. It suffices to know a polynomial bound on the initial errors, such as that supplied by the ambient group orders for estimates capped at those orders. A fixed $m$ and $\rho<1$ then suffice in $O(\log n)$ rounds for input length $n$. Even a fixed additive error $b_j\le b$ at each such step is harmless since $\sum_{i=1}^r b m^{-i}\rho^{r-i}$ decays exponentially up to a factor $r$.

**Growing arity.** For the homogeneous worst-case guarantee with $b_j=0$, $B_0=n^{\Theta(1)}$, repeat the same $3\le m=m(n)\le n^{O(1)}$ at all levels with $0<\rho=\rho(n)<1$. The maps must satisfy the estimate at the intermediate sizes too. Writing $c=\tfrac12\log_2 216$, the least positive integer meeting (1) for $B_0\ge c$ is
$$
r=1+\left\lfloor\frac{\ln(B_0/c)}{-\ln\rho}\right\rfloor.
$$
For a given schedule the final size lies between $N_0m^r$ and $N_0(Cm)^r$, where $N_0$ is the seed size. Thus polynomial growth for this numerical guarantee is equivalent to
$$
-\ln\rho=\Omega(\ln m).
$$
Indeed the cost in log size above the seed is $\Theta(\ln m\, (1+\ln n/(-\ln\rho)))$. This is a threshold for this guarantee, without a necessity assertion about decision algorithms. To use it algorithmically choose an effective schedule, for instance via a known fixed exponent in $\rho\le m^{-\eta}$.

In particular $\rho=m^{-\eta}$ with $m=\lceil\log n\rceil$ takes $\Theta(\log n/\log\log n)$ rounds, despite polynomial final size. Constant rounds under this power law suffice for $m\ge n^\alpha$ with fixed $\alpha>0$. With $m$ of order $n^\alpha$ and $\rho=1-c'/\ln m$ for fixed $c'>0$, the number of rounds is $\Theta((\ln n)^2)$ and the resulting size is $\exp(\Theta((\ln n)^3))$. With varying fan-outs and zero additive terms the corresponding two budgets are $\sum_j\ln m_j=O(\ln n)$ and $\sum_j-\ln\rho_j>\ln(B_0/c)$. No logarithms need to be evaluated on the actual unknown orders.

## 4. Recovering numerical orders under individual shrinkage

Assume the individual one-sided hypothesis with fixed $m,\rho<1$ and polynomial initial log-error. Iterate from one admissible object $X$. Its final order is $F a(X)^{m^r}$ with $F$ obtained by $F_0=1,\ F_j=c_m m! F_{j-1}^m$ using the current format. The rational constants have polynomial bit length, as do these products at polynomial output size. Hence $(U(X_r)/F)^{1/m^r}$ lies between $a(X)$ and $2^{\rho^r e(X)}a(X)$. For any inverse-polynomial relative precision take $O(\log n)$ rounds and round upward by rational bisection with half the error budget. This gives an unambiguous relative approximation. Known factors can then be divided out for objects obtained by $J$ or $E$, including retrieval of the unrestricted ordinary tensor order from special-linear estimates. For nonconcise inputs the extra factors come from independent free upper blocks and invertible complementary blocks in support-adapted bases. For arbitrary graphs start with $P(X,X,X)$, divide out $3!$ and take a cube root. The relative-error hypothesis here concerns individual estimates, as a common unknown scale would prevent this last numerical conclusion.

## 5. A signed comparison and a single witness predicate

One can arrange opposite strict inequalities, so that a verifier for **one direction** of a promised comparison suffices. Construct a control pair $L_*,R_*$ using two known inequivalent inputs in place of $X,Y$. For graphs take the empty and complete graphs on the same number of vertices as $X$. For tensors the control blocks can have a different common shape from the experimental blocks. For example start in shape $(2,\ldots,2)$ with the binary diagonal tensor and the sum of all basis tensors having a single one among zero indices. Both are concise. The second has a nonzero nilpotent centroid element sending the one basis vector to the zero-index basis vector and killing the latter, in every mode. The first has only diagonal centroid elements with matching entries across modes, by inspection. Thus they are inequivalent. Apply $E$ or, for the cube option, $J$ to enter the required class.

Now take
$$
L'=B(L_0,L_0,R_*,R_*),\qquad
R'=B(R_0,R_0,L_*,L_*).
$$
The tensor construction here takes a direct sum of the indicated blocks before applying its outer map. Both sums have the same format, so the order constants still cancel. Before the last permutation factors the ratio is $216^{-1}$ on equivalent inputs and $216$ otherwise. Each last factor is either $2!2!$ or $4!$. Thus the ratio is at most $1/36$ or at least $36$, respectively, even when a control block happens to match another block. Further homogeneous repetitions raise both bounds to $P_r$.

In particular suppose strict larger order on the constructed family admits a promise-UP test for pairs whose absolute log gap is greater than $C_0 N^{1-\epsilon}(1+\log_2 q)^c$, with fixed $0<\epsilon\le1$, $c\ge0$, omitting the field factor for graphs. Here $N$ is the final vertex count or total dimension. Take a single homogeneous repetition of polynomial arity $m$ so $m\log_2 36$ exceeds this bound, possible since $N=O(m N')$ with $N'$ the preceding size. Both orientations meet the promise. Applying the same verifier in the appropriate order gives unambiguous certificates of either answer. This conclusion holds on the 3-connected modularly prime graphs, the scalar-centroid cubes with ordinary orders, or the full-determinant tensors with either order, for the respective original comparisons.

## 6. What the classical tensor bounds do on pure powers

On a concise indecomposable tensor, the ambient product of general linear orders and the product of orders preserving the mode flags from the powers of the centroid radical both grow by at least $m!$ times the $m$-th power on $m$ identical direct summands. Indeed the centroid of the sum is the direct product by commutation with the summand projectors. The radical and flags are obtained componentwise. Independent old flag preservers and simultaneous summand permutations therefore form a wreath product inside the new bound. The same argument works with no flags. Grouping primitive summands by mode dimensions and centroid dimension and charging each type its multiplicity factorial times the product of its ambient orders gives exactly that wreath growth on the same powers.

These bounds can all be loose on a single block over every field. For instance take the base tensor of [the rectangular shear construction](Shears.md) before repetition. Its centroid is scalar, so the flag bound is ambient, and the old first-mode group must preserve a line. The ambient order is strictly larger than the true order. The resulting exponential defect under direct repetition is consistent with Section 3, which concerns an operation returning to indecomposables. The computation of primitive blocks used here is the unambiguous one in [Higher tensors](Higher.md).
