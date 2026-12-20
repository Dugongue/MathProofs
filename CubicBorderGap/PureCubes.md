# Removing all scalar weights from split cubic degenerations

For an infinite field $K$ of characteristic zero consider split formal degenerations over $K((e))$ in the sense of [the field formula](CubicFields.md). Here we require each summand to be **literally a cube of a linear form**, with no scalar coefficient. Write $P_K$ for this minimum length. Only the total sum must be regular at $e=0$. Over a number field an arbitrary scalar need not be a cube, and one cannot simply take cube roots of a weighted decomposition.

**Theorem.** For every fixed number field $K$, testing $P_K$ on symmetric binary cubics is at least as hard under polynomial-time many-one reductions as $\operatorname{H10}(K)$. The reduction lands in a family on which the unweighted and weighted split lengths and the ordinary split length are all equal. Whenever $\mathbb Z$ is Diophantine in $K$, there is also a fixed rational cubic $T$ and a variable $u$ such that testing $P_K(T+n^2u^3)$ at a fixed threshold on a specified elementary sequence of positive integers $n$ is recursively enumerable complete. On this sequence **all three lengths** take exactly the same two consecutive values.

For the external arithmetic inputs giving undecidability, including [Bhargava and Burungale for $\mathbb Q$](https://arxiv.org/pdf/2611.16130#page=1), see [the arithmetic reduction, Section 7](CubicArithmetic.md). The fixed family uses weighted input coefficients. The summands remain unweighted.

## 1. A jet with unit signs

Suppose $q$ is a quadratic form of rank $b$ over $K$ with a representation
$$
 q=\sum_{i=1}^{b+1} a_i v_i^2,\qquad
 \sum_i a_i v_i=0,\qquad
 a_i\in\{1,-1\},\qquad
 \sum_i a_i=A^3\ne0
$$
for linear forms $v_i$. Then
$$
 3z q+3z^2L+c z^3
$$
is the constant term of a sum of $b+2$ actual cubes. Indeed take $\delta=e^3$ and use
$$
 \delta^{-2}\sum_i a_i
  \left(z+\delta v_i+\delta^2 L/A^3\right)^3
 + (c-A^3\delta^{-2})z^3 .
$$
Expansion gives the assertion on constant terms and cancellation of all negative powers. Each initial coefficient is $(a_i e^{-2})^3$. The last coefficient is also a cube by the formal binomial series starting with $-A e^{-2}$. With Laurent-dependent data over $K(e)$, first perform the expansion using an independent $\delta$. Taking $\delta=e^{3N}$ for sufficiently large $N$ makes all positive powers vanish after specialization, clearing the finitely many poles of their coefficients. Also $c\delta^2$ then has positive valuation so the last cube root is still defined. In this version the prescribed residual is matched modulo terms of positive valuation, allowing the residual itself to have polar terms cancelled by other summands.

Such a representation exists for every hyperbolic form of even rank $b$. Here a hyperbolic form is a sum of planes congruent to $\operatorname{diag}(1,-1)$, with a possible radical. Take $b/2$ positive and $b/2$ negative signs in pairs and one more positive sign. The all-ones vector in this diagonal space has norm one. Its orthogonal complement is hyperbolic, since the all-ones vector can be carried to the last coordinate vector by an isometry. For two vectors of equal nonzero norm reflect in their difference if nonisotropic, or in their sum and then the target to correct the sign otherwise. An isometry identifying the nonsingular part of $q$ with the complement gives the required forms as coordinate functions, with $A=1$.

We also need odd ranks. Let $E$ be the fixed seven-dimensional rational form obtained by restricting the sum of eight squares to the hyperplane where the coordinate sum vanishes. For any orthogonal sum of $E$ and hyperbolic planes use eight positive signs and one positive-negative pair per plane. The all-ones vector has norm $8=2^3$. It can be carried by an isometry to the vector equal to one on the first eight positions and zero elsewhere. The same argument gives the desired representation with $A=2$.

## 2. Independent edges as a choice of quadratic form

Let $Q$ have size $m$ and put $b=b_K(Q)$. Adjoin $p\ge b+7$ independent edges, so the new matrix is
$$
 Q'=Q\oplus\bigoplus_{j=1}^p
 \begin{pmatrix}0&1\\1&0\end{pmatrix}
$$
and has size $m'=m+2p$. For any $c_i\in K^\times$ that are cubes in $K$, consider
$$
 F=\sum_{i=1}^{m'} c_i x_i^3+3z\,x^\top Q'x+3z^2w.
$$
Then
$$
 P_K(F)=m'+2+b+p,
 \tag{1}
$$
and this equals both weighted and ordinary split lengths.

Each edge has deletion cost one. By additivity of the matrix invariant and the weighted Fermat formula in [the arithmetic reduction, Section 10](CubicArithmetic.md), the right side is a lower bound even for ordinary split length. For the reverse bound use the Schur perturbation of [the field proof](CubicFields.md) to realize the optimum on $Q$ by a matrix of rank $b$ over $K(e)$, with off-diagonal entries specializing to the given ones. Diagonalize its nonsingular part to entries $d_1,\ldots,d_b$.

Each new edge can be completed to rank one with **any** chosen nonzero nonsingular coefficient $a$ by using
$$
 \begin{pmatrix}a&1\\1&1/a\end{pmatrix}.
$$
This is congruent to $\operatorname{diag}(a,0)$. Use $-d_j$ on the first $b$ edges. The forms with coefficients $(d_j,-d_j)$ are hyperbolic, since after the invertible change to sum and difference variables they are nonzero multiples of the product of two variables. If $p-b$ is even, use positive-negative pairs on the remaining edges. If it is odd, use seven edges to realize a rational diagonalization of $E$ and use positive-negative pairs on the rest. This makes the rank-$b+p$ quadratic remainder one of the two forms handled in Section 1.

In detail, write the diagonally altered matrix as $\widetilde Q'-D$, where $\widetilde Q'$ specializes to $Q'$. Subtract the $m'$ terms $c_i(x_i+D_{ii}z/c_i)^3$ from the polynomial with matrix $\widetilde Q'$. Each is an actual cube. The residual has precisely the shape of Section 1 with quadratic matrix $\widetilde Q'-D$. Applying the jet over $K(e)$ as there gives the required number of actual cubes with total sum specializing to $F$. This proves (1).


## 3. The binary and fixed-parameter consequences

Use $p=m+7$ and all $c_i=1$ in (1). This works for every graph adjacency matrix $Q$ without knowing its optimum. It preserves binary symmetric entries and expands the dimension only linearly. By [the arithmetic equivalence](CubicArithmetic.md), the unweighted split question on this specified family with the last $2p$ coordinates reserved for the added edges is polynomial-time equivalent to $\operatorname{H10}(K)$. This claim about the reverse reduction is limited to the family. The local margin of Section 8 there also persists, after decreasing the constant, since the same formula holds over all extensions of $K$ and the padding increases the threshold by only a linear term.

Now assume $\mathbb Z$ Diophantine in $K$. Choose a recursively enumerable complete set $S$ of positive integers and apply Section 10 of [the arithmetic reduction](CubicArithmetic.md) to the set $S'=\{4j^3:j\in S\}$. Restrict the resulting parameter to $n=4j^3$ for positive integers $j$. In the two-variable change of that section, the Fermat coefficients become $n^2/2=(2j^2)^3$. They are therefore cubes. The size $m$ of the quadratic matrix after this fixed-size change is constant. Add $p=m+7$ edges with unit Fermat coefficients, independently of $j$. In the original coordinates this adds a fixed polynomial, preserving the form $T+n^2 u^3$.

Apply (1) after the invertible change of variables, which preserves the property of being an actual cube. The three lengths increase from the weighted length in the original construction by exactly $3p$. They therefore agree at a fixed value on $j\in S$ and at one more on $j\notin S$. Equivalently one can use the family $T+j^6(16u^3)$ with every positive integer $j$. This proves the theorem.


## 4. Exact tensor equations over two fixed truncated rings

The same reductions can be made with finite polynomial equations of particularly small truncation order. Define $R_j(K)=K[e]/(e^j)$. Over such a ring count summands $a\otimes b\otimes c$ with coordinates in the ring for ordinary length, scalar multiples of cubes for weighted symmetric length, and literal cubes for unweighted length. Factors need not be unimodular.

**Theorem.** For a fixed number field $K$, all the following decision problems with a given threshold are polynomial-time equivalent to $\operatorname{H10}(K)$.

* Ordinary or weighted symmetric length of $e^2 G_A$ over $R_3(K)$, for simple graphs $A$.
* Unweighted length of $e^3 G_A$ over $R_4(K)$, for simple graphs $A$.

This is exact equality of tensors over the indicated rings. Expanded in the basis of powers of $e$, the given arrays use only zeros and ones. The reverse reductions just equate coefficient arrays for the proposed summands. Thresholds may be bounded polynomially for these inputs. Indeed $e^2 G_A$ and $e^3 G_A$ are sums of polynomially many terms of the required types by polarization on each monomial. For unweighted terms one may also use $6x=(x+1)^3+(x-1)^3-2x^3$ with $x$ a field scalar, so every scalar is a sum of four cubes by substituting $x/6$. Equivalently use the inclusion-exclusion identity expressing $6l_1l_2l_3$ as an alternating sum of seven cubes with $l_i$ linear, absorbing any coefficient into $l_1$. The single-polynomial conversion is given in [the arithmetic reduction, Section 6](CubicArithmetic.md).

A solution over $R_j(K)$ for the array $e^{j-1}F$ gives an ordinary split formal degeneration of $F$ by lifting its factors to polynomials and dividing the sum by $e^{j-1}$. Thus every ordinary split lower bound applies. In the unweighted case $j=4$ one can even divide each linear form by $e$ before cubing.

Use the graph reduction in [the arithmetic proof, Section 5](CubicArithmetic.md), with matrix size $m$ and threshold $r$. In affirmative instances an ordinary diagonal completion without deletions has rank at most $r$. In negative instances even the deletion invariant exceeds $r$. For $R_3(K)$ subtract the shifted Fermat cubes as in the field formula and multiply by $e^2$. For the residual of quadratic rank $b\le r$, take weights and forms with $\sum a_i=1$, $\sum a_i v_i=0$, $\sum a_i v_i^2=q$ as in [the field calculation](CubicFields.md). Then
$$
 \sum_{i=1}^{b+1}a_i(z+e v_i+e^2L)^3+(c e^2-1)z^3
 = e^2(3zq+3z^2L+c z^3)\pmod{e^3}.
$$
Threshold $m+2+r$ therefore works simultaneously for ordinary and weighted symmetric lengths.

For the unweighted reduction we use the exact lower floor $r$ in affirmative instances. Before the triangle conversion, replicate the anchor lists as in the table construction. If fewer than four terminals were deleted the surviving cross identity forces a further four units of rank beyond the private costs. If four or more were deleted their costs already supply these four units. This gives the lower floor in all instances, preserved with the exact shift under triangle conversion. Consequently the stated affirmative completion has rank exactly $r$.

Append $r$ independent edges. Their rank-one completions from Section 2 make the residual quadratic hyperbolic of rank $2r$, so write $q=2\sum_{i=1}^r f_i g_i$. Set $f_{r+1}=0$, $g_{r+1}=-\sum_{i=1}^r g_i$, and choose $L_i$ with $\sum_i L_i=L+(c/3)z$. The paired differences
$$
 \sum_{i=1}^{r+1}
 \left[(z+e f_i+e^2 g_i+e^3 L_i)^3-(z+e f_i)^3\right]
 = e^3(3zq+3z^2L+c z^3)\pmod{e^4}
$$
use exactly $2r+2$ actual cubes, since a negative cube is the cube of the negative. To verify the identity, the order-two term vanishes by $\sum_i g_i=0$ and the order-three term is $3z^2\sum_i L_i+6z\sum_i f_i g_i$. Multiply each shifted Fermat linear form by $e$ before cubing. With the enlarged order $m'=m+2r$, the threshold is $m'+2+2r$. The negative lower bound follows by lifting and additivity of the deletion cost. This completes the proof.

For the fixed-dimensional example of Section 3 the same truncated tests are recursively enumerable complete under the same arithmetic hypothesis, using the affirmative matrix threshold for the number of added edges in the unweighted test. To verify the no-deletion property needed here, the fixed table has an affirmative ordinary diagonal completion at its floor. The two-index construction in [the arithmetic reduction, Section 10](CubicArithmetic.md) lifts this completion with no deletions. In the weighted Fermat coordinates the coefficients are cubes on our sequence, so the preceding arguments apply and the invertible linear change back preserves exact equations over both truncated rings. This last conclusion concerns the decision threshold. It does not require an upper bound at the next length for negative truncated-ring instances.

