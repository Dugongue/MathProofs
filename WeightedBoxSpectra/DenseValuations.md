# A finite-power formula for nonarchimedean matrix-space prices

We remove the discreteness assumption from [Matrix-space prices](NonarchimedeanSlopes.md) and [the triangle classification](TriangleEquality.md). The key is an identity extraction with **polynomial loss at every power**, obtained by optimizing over pairs of types instead of truncating to typical words. This gives an operational formula over arbitrary nonarchimedean fields. The prices are invariant under all valued field extensions.

The comparison of weighted samples considered here is from the anonymous project *gln*, [hulls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). The finite-power formula itself uses no height condition.

## 1. Statement

Let $K$ carry any nonarchimedean absolute value, with valuation ring $\mathcal O$ and residue field $\kappa$. All matrix norms below are entrywise maxima. Take a nonzero tensor $T$ on three legs of dimensions $a,b,c$ over $K$. For $\alpha,\beta>0$, $r=\alpha+\beta$, use
$$
 G(T)=\inf\left(\sum_i e^{u_i/\alpha}\right)^\alpha
          \left(\sum_j e^{v_j/\beta}\right)^\beta,
 \qquad |T'_{ij\ell}|\le e^{u_i+v_j}.
$$
Here the real weights and the changes of row and column bases giving $T'$ by invertible matrices over $\mathcal O$ are variable. Put $G(0)=0$. Write $E_{ij}(d)$ for a size-$d$ identity on legs $i,j$, with scalar at the other leg.

For $k\ge1$ start with
$$
 T^{\boxtimes k}\boxtimes E_{13}(s)\boxtimes E_{23}(t),
 \qquad 1\le s\le b^k,\qquad 1\le t\le a^k.
$$
Apply linear maps $A,B$ on the first two legs and a covector $z$ on the last to obtain the identity $E_{12}(d)$ exactly, for some $d\ge1$. Define $J_k(T)$ to be the supremum, over all these choices, of
$$
 \frac{d^r}{s^\alpha t^\beta\|A\|\|B\|\|z\|}.
 \tag{1}
$$

**Theorem.** There is a polynomial bound $P(k)$ depending only on $a,b,r$ such that
$$
 G(T)^k/P(k)\ \le\ J_k(T)\ \le\ G(T)^k .
 \tag{2}
$$
In particular
$$
 G(T)=\lim_{k\to\infty}J_k(T)^{1/k}.
$$
The function $G$ is multiplicative under grouped products, $G^{1/r}$ is additive under direct sums and $G$ does not change under isometric extension of valued fields. Over an arbitrary domain with fraction field $K$ it obeys the weighted box comparison with every height as in [Matrix-space prices](NonarchimedeanSlopes.md). The triangle equality classification in [Triangle equality](TriangleEquality.md) holds unchanged for arbitrary nonarchimedean absolute values.

## 2. Upper bound and certificates

We recall the elementary facts used here. The elimination proof in Section 2 of [Matrix-space prices](NonarchimedeanSlopes.md) gives monotonicity of $G$ for integral maps and invariance under compression to the minimal row and column spaces. Neither uses discreteness. Factoring out largest entries yields
$$
 G((A\otimes B\otimes C)T)\le\|A\|\|B\|\|C\|G(T).
 \tag{3}
$$
Product bases show submultiplicativity. We have $G(E_{13}(s))\le s^\alpha$, $G(E_{23}(t))\le t^\beta$ and $G(E_{12}(d))=d^r$. For the last lower bound, the transformed identity has determinant of norm one, so $\sum_i u_i+\sum_j v_j\ge0$ by determinant expansion. Apply the arithmetic-geometric mean inequality. This proves the upper bound of (2).

Consider any feasible presentation on the compressed spaces, with cost $C$. Put
$$
 p_i=e^{u_i/\alpha}/\sum_l e^{u_l/\alpha},
 \qquad q_j=e^{v_j/\beta}/\sum_l e^{v_l/\beta}.
$$
Thus $e^{u_i+v_j}=Cp_i^\alpha q_j^\beta$. An entry with equality in its bound is called tight. Write $\Gamma=\log|K^\times|$. Give a row the class $u_i\bmod\Gamma$ and a column the class $-v_j\bmod\Gamma$. For each class choose a real representative $w$. Scale rows and columns within that class by dividing by scalars with log absolute values $u_i-w$ and $v_j+w$ respectively. On matching classes reduce the resulting entries to $\kappa$, setting all pairs of different classes to zero. The resulting tensor $D$ records precisely the tight entries.

Call the presentation expanding if every row and column has a tight entry and for the space $\mathcal D$ of third-leg contractions of $D$,
$$
 d_p^+(\mathcal D U)\ge d_q^-(U)
 \tag{4}
$$
for every column subspace $U$. Here $\mathcal D U$ is the span of all images of $U$. The symbols $d^\pm$ denote maximum and minimum total weight of a coordinate basis on the subspace, respectively.

Sections 3–4 of [Matrix-space prices](NonarchimedeanSlopes.md) prove two facts valid for any value group. Any attaining presentation is expanding. The product of expanding presentations is expanding, with residue tensor the product of the two residue tensors for suitable choices of scalars. Only the assertion of attainment in that earlier note needs discreteness.

## 3. A pair of types supplies a large minor

Suppose we have an expanding presentation of cost $C$ on the minimal spaces. The compression maps cost at most one, and the bounds on $s,t$ use the original dimensions. For every power $k$ we prove the lower bound of (2) with $C$ in place of $G(T)$.

Partition the rows of $D^{\boxtimes k}$ by ordinary letter counts, and likewise the columns. Let $I,J$ denote row and column types, $n_I,m_J$ their respective cardinalities, and $p_I,q_J$ the respective **single word** probabilities. In particular $n_I p_I,m_J q_J\le1$. Write $\mathcal D_{IJ}$ for the contraction space restricted to the indicated block.

For this section allow a finite extension $L/\kappa$ with more than $(ab)^k$ elements and degree $e=O_{a,b}(k+1)$, using $\kappa$ itself if infinite. Inequality (4) for the product survives this extension. Indeed view an $L$-subspace over $\kappa$ by repeating each coordinate $e$ times and divide its weight by $e$. The action over $\kappa$ uses the product space tensored with the size-$e$ identity, which satisfies expansion for uniform probabilities. The image span is the extended image since the input is closed under $L$-scalars. Reading the $e$ copies together in greedy order multiplies each rank increment by $e$, leaving the two weight extrema unchanged.

For each pair of types define
$$
 h_{IJ}=\min_{U\subseteq L^{m_J}}
 \left(p_I\dim(\mathcal D_{IJ}U)+q_J\operatorname{codim}U\right),
$$
where the minimum runs over subspaces and contraction spaces are extended to $L$.

**Claim.** $\sum_{I,J} h_{IJ}\ge1$.

Choose minimizers $U_{IJ}$. In (4) on the product take the direct sum over $J$ of $\bigcap_I U_{IJ}$. Its minimum coordinate weight is at least
$$
 1-\sum_{I,J}q_J\operatorname{codim} U_{IJ}.
$$
Indeed weights are constant on a type and the codimension of an intersection is at most the sum of codimensions. The image is contained in the direct sum over $I$ of $\sum_J\mathcal D_{IJ}U_{IJ}$. Its maximum weight is therefore at most $\sum_{I,J}p_I\dim(\mathcal D_{IJ}U_{IJ})$. This proves the claim.

Fix a pair with $h=h_{IJ}\ge (k+1)^{-a-b}$. Write $n=n_I,m=m_J$. Taking the whole space and zero in the minimum shows
$$
 n p_I\ge h,\qquad m q_J\ge h.
 \tag{5}
$$
In particular the block is nonzero. A nonzero entry has matching valuation classes at each position of its two words. Thus the multisets of classes agree for the two types.

Now take $s=m,t=n$. The assisted contraction space on this block over $L$ is
$$
 \mathcal V=\mathcal D_{IJ}\otimes\operatorname{Mat}_{m,n}(L).
$$
For any subspace $W\subseteq L^m\otimes L^n$, let $U\subseteq L^m$ span all projections to the $n$ coordinates of the second factor. Then $W\subseteq U\otimes L^n$, and $\mathcal V W=(\mathcal D_{IJ}U)\otimes L^m$ by the matrix units. Hence
$$
 \dim(\mathcal V W)+\operatorname{codim}W
 \ge m\dim(\mathcal D_{IJ}U)+n\operatorname{codim}U
 \ge nm h,
$$
using $p_I\le1/n$ and $q_J\le1/m$.

For a matrix $M$ of maximum rank in $\mathcal V$ one has $\mathcal V\ker M\subseteq\operatorname{im}M$. In rank normal form the entries from kernel to cokernel of any $N\in\mathcal V$ are linear coefficients of minors of $M+zN$ of order $\operatorname{rank}M+1$. These minors vanish identically by the choice of $L$, and for invertible $M$ the inclusion is automatic. Taking $W=\ker M$ shows $\operatorname{rank}M\ge nm h/2$. Decomposing $M$ in a $\kappa$-basis of $L$ gives $e$ matrices of the original contraction space over $\kappa$, one having rank
$$
 d\ge nm h/(2e).
$$

Return to $K$. After applying the chosen integral basis changes to $T^{\boxtimes k}$, keep just this pair of types. Divide rows and columns by the products of the scalars in Section 2. Their product has constant absolute value
$$
 C^k p_I^\alpha q_J^\beta
$$
on the entire block, as the representatives $w$ have matching multiplicities. The result is integral and its reduction is exactly the block of $D^{\boxtimes k}$. Indeed every nontight factor gives strict inequality, and products of tight entries reduce as prescribed.

Lift the contraction yielding rank $d$ on the assisted block by any integral coefficients. Select a square minor of size $d$ with nonzero residue determinant and apply its integral inverse. Together these maps produce the required identity. The product of their norms, including the basis changes, projections and divisions, is at most $(C^k p_I^\alpha q_J^\beta)^{-1}$. Thus (1) gives
$$
 J_k(T)\ge C^k(n p_I)^\alpha(m q_J)^\beta(h/(2e))^r
 \ge C^k h^{2r}/(2e)^r .
 \tag{6}
$$
This is the required polynomial estimate for every expanding presentation. It also certifies that such a presentation realizes the infimum, by the upper bound of (2).

## 4. Attainment in a valued extension and descent of the maps

Fix a nonprincipal ultrafilter on the positive integers. Write $\lim_\omega$ for the ultralimit of bounded real sequences. Let $K_*$ be the ring of bounded sequences in $K$, modulo the ideal of those with $\lim_\omega |x_l|=0$. The formula $|[x_l]|=\lim_\omega|x_l|$ gives an extension of the absolute value, using constant sequences for $K$. This is a field. For a nonzero class take inverses where $|x_l|$ exceeds half the positive limit and zero elsewhere.

For a tensor over $K$ one has
$$
 G_{K_*}(T)=G_K(T).
 \tag{7}
$$
A presentation over $K$ is also one over $K_*$. Thus we need only show $G_K(T)\le G_{K_*}(T)$. Given a presentation over $K_*$, represent its two basis matrices by sequences of matrices over $K$. Their determinants have absolute values tending along the ultrafilter to one. On a set in the ultrafilter the matrices are invertible, and the norms of their inverses tend to one by the adjugate formula. The finitely many entry bounds hold there up to any fixed common factor $1+\epsilon$, on shrinking this set. Pay this factor by increasing all row weights by $\log(1+\epsilon)$. Applying (3) to the inverse maps gives the asserted inequality as $\epsilon$ tends to zero.

For $T$ compressed to its minimal spaces, this common value is attained over $K_*$. Take a sequence of presentations over $K$ with costs tending to the infimum. Normalize $\max_i u_i=0$ by opposite shifts of the weight lists. All weights are bounded, by the argument in Section 2 of [Matrix-space prices](NonarchimedeanSlopes.md) before discreteness is used. Explicitly the cost bound controls every $v_j$ from above, and injectivity of contraction in each minimal leg gives a positive lower bound for the norm of every row and column in every integral invertible basis via a fixed left inverse. The entry constraints now give lower bounds on the weights. Taking ultralimits of the weights and classes of the integral basis matrices and their inverses gives a presentation attaining (7). Extension preserves minimality by matrix rank.

For fixed $k$ we also have
$$
 J_{k,K_*}(T)=J_{k,K}(T).
$$
Indeed any triple of maps in (1) over $K_*$ has representatives over $K$. Their output matrices tend along the ultrafilter to the identity entry by entry because the output equals the identity in $K_*$. On a set in the ultrafilter the norm of the difference from the identity is less than one. Such matrices have integral inverses by determinant expansion. Postcomposing the first map with this inverse corrects the output exactly without increasing its norm. The three original norms tend along the ultrafilter to their values over $K_*$. Thus the supremum over $K$ is at least every value over $K_*$. The converse uses constant sequences.

Applying Sections 2–3 to the attaining presentation over $K_*$ proves (2) over $K$. The exponent in the polynomial bound can be rounded up to an integer.

## 5. Products, extensions and box comparisons

The formulas for $G$ are now direct. Taking products of the maps in (1) at the same $k$ shows
$$
 J_k(T\boxtimes S)\ge J_k(T)J_k(S).
$$
The bounds on $s,t$ multiply in the correct dimensions. By (2) this gives supermultiplicativity of $G$ and hence equality. For a valued extension $K\subset L$, the prices $G$ can only decrease, while every $J_k$ can only increase. Formula (2) forces equality of the prices.

For direct sums one can use $K_*$ where the compressed summands have attaining presentations. Shift the two weight lists on each summand of cost $C_i$ by opposite constants so both partition sums there equal $C_i^{1/r}$. The combined cost is $(\sum_i C_i^{1/r})^r$. This presentation is expanding by the block argument of Section 6 of [Matrix-space prices](NonarchimedeanSlopes.md), since row and column probabilities on each block are multiplied by the same factor $C_i^{1/r}/\sum_j C_j^{1/r}$. By (6) the cost is minimal. Return to $K$ by (7). Zero summands are immaterial.

The weighted box property is now the implication in Section 4 of [Ternary tests for ultrametric boxes](../QuantumBoxHeights/UltrametricTests.md), for active weights $(\alpha,\beta)$ and inactive third leg. That implication uses multiplicativity and the estimate for products of ternary covectors. Thus no height constraint beyond a ring seminorm with $h(1)\le1$ is required. It also works after grouping the sites into three nonempty sets. Normalization on the scalar unit follows directly.

Finally consider any weighted box functional $F$ with $F(\Delta_2)=2^r$ and $F(E_{13}(2)) F(E_{23}(2))=2^r$, $r>0$. Write $F(E_{13}(2))=2^\alpha,F(E_{23}(2))=2^\beta$. Sections 2–4 of [Triangle equality](TriangleEquality.md) use no discreteness. They give $F(E_{12}(d))=d^r$ and, for positive $\alpha,\beta$, $F(T)\le G(T)$. The linear map inequality there gives $F(T)^k\ge J_k(T)$ by (1), forcing equality of $F$ and $G$. Conversely $G$ gives these edge values by the expanding presentations with all weights zero on the identity edges. Section 6 of that note now gives the two endpoints by limits. Its Section 7 also applies when the absolute value is trivial on the prime field, with the additional rectangular input stated there.

These are informal proofs. Attainment over the original field is not needed or asserted for dense value groups.
