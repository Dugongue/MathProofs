# A Pfaffian test with separate image information

Work over $F=\mathbb F_3$. The following combines [one-sided flags](../TernaryTensorOrientationTests/Flags.md) with [odd symmetric substitutions](../TernaryTensorOrientationTests/Blowups.md). The goal is to test a prescribed determinant on an even-dimensional role $U$ in an ordinary named tensor system. The extra data can also be recovered from raw tensors when their stated transport properties hold.

## 1. Images modulo earlier terms

Let $Q_1,\ldots,Q_k$ be independent alternating matrices on $U$. A comparison with map $g$ on $U$ carries a form to $g_*Q=g^{-t}Qg^{-1}$. Assume:

1. Every source automorphism sends $Q_i$ to itself plus a linear combination of $Q_j$ for $j<i$. Thus for a comparable pair the spaces $W_i=g_*\langle Q_1,\ldots,Q_i\rangle$ are independent of $g$, and the image at step $i$ is well-defined modulo $W_{i-1}$.
2. At each step there are polynomially many target candidates $y$ with ordinary comparison tests. At least one passes on comparable pairs, and every passing $y$ is congruent to $g_*Q_i$ modulo $W_{i-1}$. Tests need not jointly choose a map. The spaces $W_i$ themselves need not be given.

The immediate implementation is a list per form covering its possible images, with a test pinning the form to each candidate. There is a weaker concrete implementation. Give a source subspace $E_i\subseteq\langle Q_1,\ldots,Q_{i-1}\rangle$ and list target pairs consisting of a subspace and a coset representative covering all $(g_* E_i,g_*Q_i\bmod g_*E_i)$. Test each pair by transporting the indicated subspace and marking one vector in its quotient. This is ordinary tensor comparison: name the space of alternating forms with its evaluation map, the subspace inclusion and the quotient projection. The marked quotient vector forces the desired congruence. A single passing coset may contain exponentially many images.

Use the [permitted-variable construction](../TernaryTensorOrientationTests/Labels.md) for homogeneous linear relations whose variables are set to zero unless specified ordinary instances are positive. Always conjoin ordinary comparison of the original pair. Over an extension $K$ of polynomial degree let $B_r$ be the nested rank-preserving matrices of the flags proof applied to the ambient space of alternating matrices. The span of all passing candidates from the first $i$ steps equals $W_i$ by induction. On scalar input $\alpha$ set
$$
 u=\sum_{y} a_y y,\quad \sum_y a_y=\alpha,\qquad
 w\in (W_{i-1})_K,\quad B_{i-1}w=B_{i-1}u .
$$
Each $a_y$ is permitted by its test. Membership of $w$ is an independent permitted linear combination of earlier candidates. On a comparable pair $u-w$ is forced, equal to $\alpha\widehat Q_i$ for some fixed $\widehat Q_i$. The difference $\widehat Q_i-g_*Q_i$ lies in $(W_{i-1})_K$. Thus every entry of each corrected form is available as a scalar multiplier in a linear system. No simultaneous list of tuples is used.

## 2. A sufficient leading coefficient

In the given source coordinates assign nonnegative integer weights $l_a$ to the coordinates of $U$, and nondecreasing weights $w_i$ to the forms. Require that earlier corrections use only strictly lower weights. For example take strictly increasing $w_i$. Equal weights are also allowed if the ambiguity and the correction procedure in Section 1 both use only the span of the strictly earlier weight groups. In that case process each group at once, using the number of preceding forms as the row count of $B$ throughout that group.

Assume
$$
       Q_i(a,b)\ne0\ \Longrightarrow\ l_a+l_b\le w_i .
$$
Let $Q_i^0$ retain the entries with equality, zeroing the rest. Suppose symmetric matrices $S_i$ of a common **odd** size $d$ give an invertible alternating matrix
$$
                     \sum_i S_i\otimes Q_i^0 .
$$
All weights and $d$ should be polynomial in input length as numerical values. The data can be supplied, or one may use the odd-substitution construction on the leading matrices. The support and invertibility checks are direct.

**Theorem.** Under the preceding hypotheses the prescribed determinant test reduces in deterministic polynomial time to a single ordinary tensor comparison.

Indeed form the Pfaffian polynomial
$$
 P(t)=\operatorname{Pf}\left(\sum_i t^{w_i}S_i\otimes Q_i\right).
$$
Each term pairs every coordinate in the $d$ copies exactly once. Its exponent is at least $L=d\sum_a l_a$. The coefficient of $t^L$ is precisely $c=\operatorname{Pf}(\sum_i S_i\otimes Q_i^0)\ne0$. Adding arbitrary lower-weight forms to each $Q_i$ leaves this coefficient unchanged, because the added entries satisfy the strict inequality. This holds after scalar extension.

Replace the $Q_i$ by the corrected $\widehat Q_i$ in the polynomial. Pull back by one actual comparison. The corrections become lower-weight source forms, so by Pfaffian congruence the coefficient on the target is $c(\det g)^{-d}=c(\det g)^{-1}$. In particular all actual comparisons have the same sign. It suffices to impose that one coefficient with the desired sign.

### Linear implementation of the Pfaffian test

For a $2s$ by $2s$ alternating $M(t)$ whose entries are available by the linear systems above, choose the direct sum $J$ of standard alternating planes of Pfaffian one. Write $f(z)=\operatorname{Pf}(J+zM(t))$. It has constant term one and top coefficient $[z^s]f=\operatorname{Pf}(M(t))$. Take the least power $b$ of three greater than $s$. In $K[t,z]/(z^{s+1})$,
$$
 \det(J+zM(t))^{(b+1)/2}=f(z)^{b+1}=f(z),
$$
since $f(z)^b=1$ there by Frobenius. A determinant is a polynomial-size acyclic path sum by the trailing-matrix identity in the [flags proof](../TernaryTensorOrientationTests/Flags.md). Concatenate $(b+1)/2$ copies and track both exponents up to $(L,s)$. This costs polynomial size because degrees never decrease. Each weighted edge multiplies by a known scalar or by an entry realized with forced output as above. Use fresh work variables for each occurrence, add incoming values and pin the final coefficient for unit input. These are linear constraints with permissions, so the construction uses one ordinary comparison. For related division-free Pfaffian algorithms see [arXiv:2302.12081](https://arxiv.org/abs/2302.12081).

## 3. Two concrete consequences

If each individual form has a unique transported image with polynomially many candidates, one can put all weights equal to zero and use any odd invertible symmetric substitution. This replaces a bound on the product of the list lengths by a bound on their sum.

For a nontrivial ambiguity example, take $U^*$ with ordered covectors $p_1,\ldots,p_h,q_1,\ldots,q_h$ and allow independent changes
$$
 p_i\longmapsto p_i,\qquad q_i\longmapsto q_i+\sum_j c_{ij}p_j.
$$
These are ordinary constraints by pinning the $p_i$ and the classes of the $q_i$ modulo their span. Include first the independent forms $p_i\wedge p_j$ for $i<j$ with weight zero, then $p_i\wedge q_i$ with weight one. Give $p$-coordinates weight zero and $q$-coordinates weight one. For the second group use the quotient by the first group. One candidate per coset suffices, while each $p_i\wedge q_i$ has $3^{h-1}$ exact images on the self-pair. Taking $d=1$, coefficients one on the second group and zero on the first gives a nonsingular leading form. Additional tensor data can couple the allowed maps arbitrarily. The example demonstrates the difference between exact image lists and coset data. It already has a simple flag argument of its own.

There is a corresponding direct improvement for the [one-sided vector flag theorem](../TernaryTensorOrientationTests/Flags.md). For a unitriangular source basis the same coset tests can replace exact vector lists at every position. The argument of Section 1 gives corrected columns differing from actual ones by earlier columns. Their determinant therefore equals the actual determinant in the source basis. This uses no weights, alternating matrices or substitutions. It still requires a way to cover the quotient images.
