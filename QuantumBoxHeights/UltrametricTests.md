# Ternary product tests for ultrametric weighted boxes

The support argument of [Product tests with three coefficients](TernaryProductTests.md) has a valued counterpart. Its conclusion concerns the infimum of a weighted coefficient bound under integral changes of basis. No assumption on the residue field, value group or attainment of the infimum is needed. We work over a nonarchimedean valued field $L$ with values in $\mathbb R_{\ge0}$. This may be an extension of the field of the data. Write $\mathcal O$ for its valuation ring and $\kappa$ for the residue field.

## 1. A finite lemma

Work with $d$-tensors with fixed coordinates and leg dimensions $n_i$. Take $m$ boxes of vectors. For box $s$ the list on leg $i$ has length at most $a_{is}\ge1$. Its vectors $v_{isj}$ have entries in $\mathcal O$, and each vector individually has at most $2^B$ pairing values in $L$ against binary covectors for some $B\ge1$. Write $U_{is}$ for the $L$-span of the list. Let $D_s\ge0$.

Suppose for every choice of ternary covectors $z_i\in\{0,1,-1\}^{n_i}$,
$$
 |(\bigotimes_i z_i)S|
 \le \max\{D_s : \ z_i|_{U_{is}}\ne0\text{ for every }i\}.\tag{1}
$$
An empty maximum is zero. Thus box $s$ can contribute only when **no** leg has annihilated its list exactly. In particular (1) holds if the right side before estimation consists of a maximum of absolute pairings against tensors expanded in these lists with coefficients of absolute value at most $D_s$. Indeed all list vectors are integral.

**Lemma.** There are changes on all legs in $\operatorname{GL}_{n_i}(\mathcal O)$ with ternary rows, putting $S$ in coordinates with
$$
 |S'_{x_1,\ldots,x_d}|
 \le \max\{D_s : \ x_i\le m B a_{is}\text{ for every }i\}.\tag{2}
$$
Indices start at one.

For a threshold $a$ let $Z_i(a)$ be the span **over $\kappa$** of reductions of ternary covectors that annihilate all lists on leg $i$ with $a_{is}\le a$ **over $L$**. There are at most $m a$ vectors to annihilate. By pigeonholing the exact joint pairing values of the binary covectors, a single fibre contains at least $2^{n_i-mBa}$ members. Subtract a fixed member from all of them. The differences are ternary covectors meeting the exact constraints. The original members remain distinct binary vectors after reduction, also in residue characteristic two. Their reductions lie in an affine translate of $Z_i(a)$. Projection onto suitable coordinates embeds this affine space into a coordinate space of the same dimension. Thus
$$
 \dim_\kappa Z_i(a)\ge n_i-m B a .
$$
Take the distinct thresholds $a_{is}$ on that leg in decreasing order, then zero. The spaces increase to the full dual. At each step extend the current independent family of reductions to a basis of the new space using the indicated ternary generators. Record the original covectors in reverse order of selection. They form the rows of an integral invertible matrix, since its determinant has nonzero residue. The final $\dim Z_i(a)$ rows annihilate all the corresponding lists exactly. Hence a row of index $x_i>mBa_{is}$ annihilates $U_{is}$. Now apply (1) to each tuple of selected rows. This proves (2).

## 2. The weighted cost

Fix $\alpha_i\ge0$, $r=\sum_i\alpha_i>0$ and $\theta_i=\alpha_i/r$. Legs with $\alpha_i>0$ are active. Define
$$
 G_{\alpha,L}(S)=\inf
 \prod_{i\ {\rm active}}\left(\sum_x e^{u_{ix}/\alpha_i}\right)^{\alpha_i},
 \qquad
 |S'_x|\le e^{\sum_{i\ {\rm active}}u_{i x_i}}.
 \tag{3}
$$
The infimum uses arbitrary real weights and arbitrary integral invertible changes of coordinates. Inactive changes can be omitted since they preserve the sup norm on each fibre. This is the matrix-space price when exactly two legs are active and the rest are grouped.

For any bound of the form (2) in integral invertible bases with positive side lengths $c_{is}$ in place of $m B a_{is}$ we have
$$
 G_{\alpha,L}(S)^{1/r}\le
 \sum_s D_s^{1/r}\prod_i c_{is}^{\theta_i}.
 \tag{4}
$$
Indeed write $q_s=D_s^{1/r}\prod_i c_{is}^{\theta_i}$. On each active leg choose $e^{u_{ix}/\alpha_i}$ to be the maximum of $\eta>0$ and the numbers $q_s/c_{is}$ for boxes containing this coordinate on that leg. The product of the exponential bounds on a tuple in box $s$ is at least $D_s$. Each partition sum is at most $n_i\eta+\sum_s q_s$. Let $\eta$ tend to zero. This argument also works with arbitrary coordinate subsets in the boxes.

In particular under (1), for $m>0$,
$$
 G_{\alpha,L}(S)^{1/r}\le
 mB \sum_s D_s^{1/r}\prod_i a_{is}^{\theta_i}.\tag{5}
$$
For $m=0$ the hypothesis forces $S=0$.

## 3. Arbitrarily many competing answers

Fix a finite list of tensors $\mathcal B$ over $L$, a finite set $E\subseteq\mathcal O$ and $b\ge1$. At length $k\ge1$ take any $S$ with dimensions at most $b^k$. Each $W_j$ is a product of $k$ members $Q_{j1},\ldots,Q_{jk}$ of the list, grouping corresponding legs. Let $R_j$ be an image of $W_j$ in the spaces of $S$ by local matrices with entries in $E$. The number of products is arbitrary and finite. Let $\lambda_j\ge0$ be real.

**Theorem.** If every product $z$ of ternary covectors satisfies
$$
 |z S|\le\max_j \lambda_j |z R_j|,
 \tag{6}
$$
then for a polynomial $P$ depending only on $\mathcal B,E,b,d$,
$$
 G_{\alpha,L}(S)^{1/r}\le
 P(k)\sum_j\left(\lambda_j\prod_{t=1}^k G_{\alpha,L}(Q_{jt})\right)^{1/r}.
 \tag{7}
$$
The polynomial is uniform in $\alpha$ and in the prices $\lambda_j$. No multiplicativity assertion for (3) is required here.

Discard zero products and zero prices. Choose a feasible presentation of each nonzero $Q$ with cost $C(Q)$ in (3), using the same presentation at every occurrence. Group the basis expansion of each $W_j$ by the counts of each pair $(Q,x)$ of a tensor and an entry position. A pattern $s$ determines the number $k_Q$ of occurrences of each $Q$ and the marginal letter counts on every leg among those occurrences. There are at most $M(k)=(k+1)^u$ such patterns across all products, with $u$ the sum of the sizes of the coordinate arrays in the fixed list.

For one occurrence of a pattern, the leg lists consist of all basis words with those marginal counts, transformed back by the inverse integral basis maps and then through the given answer maps. The list lengths $c_{is}$ are independent of the order of factors. All coefficients of this piece are bounded in absolute value by $D_s^0=\exp(\sum_i U_{is})$, where $U_{is}$ is the sum of the active leg weights along such a word, and zero for inactive legs. On each active leg, $c_{is}e^{U_{is}/\alpha_i}$ is at most the product of its partition sums in the $k$ presentations, by retaining just those words. Consequently
$$
 (D_s^0)^{1/r}\prod_i c_{is}^{\theta_i}
 \le \prod_Q C(Q)^{k_Q/r}.\tag{8}
$$

Put $\mu_j=(\lambda_j\prod_t C(Q_{jt}))^{1/r}$ and $A=\max_j\mu_j$. We may assume the remaining list nonempty. All terms with $\mu_j<A b^{-k}$ are covered together by a single box with lists the standard bases on every output leg and bound $(A b^{-k})^r$. Indeed the absolute value of a pairing with any ternary product is at most the entry sup norm, and every integral local map is nonexpanding for that norm. Also $C(Q)$ bounds the sup norm of $Q$ by (3). This box contributes at most $A$ to the sum in (5) before its prefactor.

Group the remaining indices by the integer $\lfloor\log_2(A/\mu_j)\rfloor$. There are at most $1+\lfloor k\log_2 b\rfloor$ groups. Within one group and pattern $s$ concatenate the transported lists on each leg over all $l$ indices using that pattern. Take the bound $D_s^0\max_j\lambda_j$ for this merged box with maximum over these $l$ indices. The lengths are $l c_{is}$ and the contribution before the prefactor in (5) is at most $l\max_j\mu_j$ by (8), hence at most twice the sum of those $\mu_j$.

These boxes satisfy (1) by (6) and the ultrametric inequality applied to the expansions. For the bound $B$, pairing any transported word with a binary covector gives a sum of at most exponentially many monomials of degree $k+1$ in the inverse basis entries and the alphabet $E$. There are polynomially many formal commutative monomials and each multiplicity takes $O(k)$ binary digits. The alphabet size is bounded just by the fixed dimensions and $|E|$. Thus $B$ may be a fixed polynomial in $k$, uniformly even when the presentations vary with $k$ or with $\alpha$.

The number of boxes is at most $1+M(k)(1+k\log_2 b)$ and each index occurs in at most $M(k)$ patterns. Formula (5) now gives (7) with the chosen costs in place of the infima, with polynomial factor at most
$$
 B\,(1+M(k)(1+k\log_2 b))(1+2M(k)).
$$
Taking the infima proves (7). $\square$

## 4. From multiplicativity to weighted box comparisons

Use the weighted box model of the anonymous project *gln* as in [the preceding note](TernaryProductTests.md#4-arbitrary-characteristic-weighted-box-comparisons), now with $O$ any domain in $L$, the restricted absolute value for detection and a ring seminorm $h$ on $O$ with $h(1)\le1$ for height. The source [hull](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean) uses a free threshold, so the absolute value on the target pairing is at most the maximum of the tested competitor absolute values with weights as below.

Suppose (3) is multiplicative on tensors over $O$. Then it satisfies the [functional comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). Indeed take a charged comparison of $(T,x)$ to a collection with $G_{\alpha,L}(Q)\le e^y$ at charge $y$. Restrict to the finite witnessing subcollection and the coordinate experiment at power $k$ of $T$. If $v$ is the positive size of the coordinate array of $T$, take $N=Ck$ for a fixed integer $C\ge\max(1,\log v)$. Then all ternary product tests are allowed since their height is at most $v^k$. Grouping sites into the chosen legs preserves the zero-one form of the local answer matrices.

The [asymptotic comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean) therefore gives (6) with $S=T^{\boxtimes k}$, $\lambda_j=e^{kx+\epsilon N-y_j}$, $y_j$ the total charge of $W_j$, and at most $e^{\epsilon N}$ competitors, for every $\epsilon>0$ and all sufficiently large $k$. Thus
$$
 G_{\alpha,L}(T)^{k/r}\le P(k)e^{\epsilon N+(kx+\epsilon N)/r}.
$$
Taking $k$th roots and then letting $\epsilon$ go to zero gives $G_{\alpha,L}(T)\le e^x$. Monotonicity for exact box simulation follows as in the preceding note, and the scalar unit has cost one by (3).

This deduction needs only multiplicativity on the target powers and the separate costs of the menu members. The theorem on ternary tests itself makes no assumption of multiplicativity. These proofs are informal.
