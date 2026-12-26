# Exact Hankel ranks for free tree realizations with square-zero radical

Let $R$ be a commutative Artinian local ring with $\mathfrak m^2=0$ for its maximal ideal. Set $J=\mathfrak m$ and $k=R/J$. We allow mixed characteristic and arbitrary $\dim_k J$.

Fix a finite sorted signature of operations, including constants, and a finite list of scalar observation labels on specified sorts. A behavior assigns a value in $R$ to every observed finite ground term. A free realization assigns a finite free state module to every sort, a multilinear transition to each operation, and a linear functional to each observation, reproducing the behavior by ordinary evaluation. Arguments at different occurrences are independent.

For sort $s$, the Hankel matrix $H_s$ has rows indexed by ground terms of that sort and columns by observed contexts with one hole of that sort. An entry is the answer after substitution. Let $b_s$ be the supremum over **finite** submatrices of their inner ranks, where inner rank is the least $d$ allowing a factorization through $R^d$.

**Theorem 1.** A free realization exists exactly when every $b_s$ is finite. In this case one realization has state rank $b_s$ simultaneously at every sort. These ranks are individually minimum even if all other ranks are left unrestricted.

**Theorem 2.** If transitions are additionally required to use prescribed tree networks, the same simultaneous minimum statement holds for all state ranks and every internal transition bond, using partial-operation Hankel matrices defined in Section 5.

The difficulty is recursion. Even if optimal factorizations exist separately, their auxiliary coordinates need not be evaluations of contexts. Choosing arbitrary lifts for those coordinates before designing the transitions can impose incompatible equations. We prescribe them only modulo $J$ and show that every required exact response can be synthesized uniformly in **all** lifts satisfying those prescriptions.

For the classical field setting see [Minimisation of Multiplicity Tree Automata](https://arxiv.org/abs/1410.5352). The cut argument here extends the [square-zero tree bond construction](../SquareZeroTreeRanks/README.md). We include the proof for the infinite recursive setting.

## 1. From finite restrictions to one pairing

Any free realization factors $H_s$ through its state module, since an observed context acts linearly on the hole. This proves the lower bounds.

Suppose every $b_s$ is finite. The row module of $H_s$ has length at most $b_s\ell(R)$, where $\ell$ denotes composition length. Indeed any finitely generated submodule of rows has finite length and is faithfully seen on some finite set of columns. To see this, intersect coordinate kernels until they become zero, choosing a coordinate strictly decreasing the current intersection whenever it is nonzero. The selected row combinations use finitely many rows, so the bound follows from the finite submatrix factorization. A chain adjoining rows strictly can therefore have at most $b_s\ell(R)$ steps. Thus the entire row module is finitely generated. The same holds for columns.

Write $X_s$ and $Y_s$ for the free modules on terms and contexts, allowing only finite sums, and $H_s$ also for the resulting pairing. Select finite sets of rows and columns generating both modules of values. Expressing each remaining row or column in those generators factors the pairing through this finite submatrix by two split surjections on the argument modules, identity on the selected basis elements. In particular the finite submatrix has inner rank $b_s$ and the full matrix factors through $R^{b_s}$.

## 2. The two kernels and their optimal subspaces

Temporarily suppress the sort. Denote reduction modulo $J$ by a bar. Write $K_X\subset\bar X$, $K_Y\subset\bar Y$ for the left and right kernels of $\bar H$, of common finite codimension $r$. For $x\in K_X$, $y\in K_Y$ define
$$
d(x,y)=H(\widetilde x,\widetilde y)\in J
$$
using arbitrary lifts. This is well defined and $k$-bilinear because changes of lifts pair to radical multiples of elements of $J$. Fix a basis of $J$ and write $d_i$ for the scalar components.

Call $U\subset K_X$, $W\subset K_Y$ admissible if $d(U,W)=0$, considering only finite codimensions. Then
$$
b=\min\bigl\{\operatorname{codim}_{\bar X}U+
\operatorname{codim}_{\bar Y}W-r\bigr\}. \tag{1}
$$
Indeed a factorization through $R^b$ gives such a pair by the kernels of the reductions of its two maps into free coordinates. If their reduced ranks are $a,c$, the pairing of the images has rank $r\ge a+c-b$. Conversely restrict any admissible pair to the finite generating submatrix from Section 1. The kernel conditions still hold, the codimensions can only decrease and the reduced rank remains $r$. On this submatrix choose lifted bases starting with complements of the reduced kernels and ending with bases of the restricted pair. Eliminate the leading invertible $r$-block at cost $r$ rank-one terms. Both off-diagonal blocks lie in $J$, hence the residual kernel block is unchanged. It vanishes on the restricted pair. Cover the rest by rows and columns outside the pair in that block at the remaining cost in (1).

For $U\subset K_X$ put
$$
L(U)=\operatorname{span}_k\{d_i(x,-):x\in U,\ \text{all }i\}\subset K_Y^*.
$$
These spaces are finite-dimensional by the finite factorization. The best partner is $W=L(U)^\perp$ in $K_Y$. Minimize $\operatorname{codim}_{\bar X}U+\dim L(U)$. The optimal subspaces are closed under intersection and sum by the dimension formula, since $L$ preserves sums and sends intersections into intersections. There is a unique smallest optimizer $U_s$ obtained by choosing an optimizer of largest codimension, which is bounded by $b_s$. Denote its partner by $W_s$ and put
$$
A_s=U_s^\perp\subset\bar X_s^*,\quad P_s=K_{X_s}^\perp,\quad L_s=L(U_s).
$$
Thus $\dim P_s=r_s$, $b_s=\dim A_s+\dim L_s$. The partner $W_s$ is optimal on the context side by symmetry.

**Strict expansion.** The component maps $M_i:L_s^*\to U_s^*$ obtained from $d_i$ using $K_{Y_s}/W_s=L_s^*$ satisfy
$$
\dim\sum_i M_i S>\dim S
$$
for every nonzero subspace $S\subset L_s^*$. Indeed shrinking $U_s$ by imposing the common kernel of these functionals increases codimension by the left side and drops $\dim L_s$ by at least the right side. Some functional is nonzero by the definition of $L_s$, so minimality among optimizers proves strictness.


## 3. A compatibility lemma for substitutions

Fix a term side $X_s$ and another side $D$, which may be a term side or a context side of any sort. Write $D'$ for its opposite and $H_D$ for the pairing with $D$ first. Suppose linear maps $j:D\to Y_s$, $i:X_s\to D'$ satisfy
$$
H_s(x,j(y))=H_D(y,i(x))\qquad(x\in X_s,\ y\in D).
$$
If $U$ is any optimal subspace on side $D$, then
$$
H_s(\widetilde U_s,j(\widetilde U))=0. \tag{2}
$$

Indeed $\bar j(U)\subset K_{Y_s}$ and $\bar i(U_s)\subset K_{D'}$ by the identity. Let $\phi:U\to L_s^*$ be induced by $\bar j$ modulo $W_s$. Restricting the functionals of $L(U)$ along $\bar i$ on $U_s$ gives exactly $\sum_i M_i\phi(U)$, by the same identity on lifted arguments. These restrictions vanish after replacing $U$ by $\ker\phi$. If $\phi(U)\ne0$, strict expansion implies a loss in $\dim L(U)$ greater than the codimension increase. This contradicts optimality. Hence $\phi=0$, proving (2).

Apply this to a binary operation $m$ with children $s,t$ and parent $u$, extended bilinearly on the free spans of terms.

* Fix an observed context $c$ of the parent. The maps filling the opposite child and leaving a hole give the two maps of (2), since both substitutions yield the same observed term. Hence
$$
H_u(m(\widetilde U_s,\widetilde U_t),c)=0. \tag{3}
$$
* Fix a term of the second child and take $D=Y_u$, $U=W_u$. Now $i$ inserts the first child into the operation, and $j$ extends a parent context with this operation and fixed sibling. Thus the reduction of $m(U_s,\bar X_t)$ lies in $K_{X_u}$ and pairs trivially under $d_u$ with $W_u$. It must lie in $U_u$, since otherwise enlarging $U_u$ would improve (1). Exchanging children gives the other inclusion.

Consequently the pullback of every functional of $A_u$ by the reduced operation belongs to $A_s\otimes A_t$. Indeed it descends to the two finite-dimensional quotients by $U_s,U_t$. The same inclusion with one input follows for unary operations by omitting the sibling.

## 4. Closing the recursive equations

First work with constants, unary and binary operations. At each sort choose $b_s$ coordinates of the following three kinds.

1. Choose $r_s$ actual responses $H_s(-,y)$ reducing to a basis of $P_s$, using linear combinations of contexts as needed.
2. Complete those reductions to a basis of $A_s$. For these additional coordinates prescribe **only** the reduction.
3. Choose $\dim L_s$ actual responses from lifts of a basis of $K_{Y_s}/W_s$. They are radical-valued.

Call arbitrary lifts of the second kind auxiliary forms. Every actual response is a fixed linear combination of these coordinates valid for every choice of auxiliary lifts. First subtract responses of the first kind to bring the complementary argument into $K_{Y_s}$ modulo $J$. Then subtract responses of the third kind to bring it into $W_s$ modulo $J$. The remainder is radical-valued and vanishes on $U_s$, hence belongs to $J\otimes A_s$. It is a sum of radical multiples of the first two kinds of coordinates independent of the lifts.

We claim that for every context $c$ on the output of a binary operation, the form
$$
F(x,y)=H_u(m(x,y),c)
$$
is a fixed linear combination of products of child coordinates, valid for all auxiliary lifts. Its reduction belongs to $P_s\otimes P_t$ since each slice is a response. Subtract a combination of products of first-kind forms lifting this reduction. The remainder $Q$ is a $J$-valued bilinear form on $\bar X_s,\bar X_t$, zero on $U_s\times U_t$ by (3) and $J^2=0$. Every slice is a difference of responses, hence available uniformly by the preceding paragraph.

Choose a finite-dimensional complement to $U_t$ and expand the part of $Q$ evaluated there by its basis and dual coordinate functions extended by zero on $U_t$. Each resulting slice on $s$ is radical-valued, so multiplying it by any lift of such a dual function gives the desired product. Those lifts are supplied by the first two kinds on $t$. The remainder now vanishes on $U_s\times\bar X_t$ and still has uniformly available slices on $t$, since the subtracted slices there are radical multiples of the first two kinds. Expand on a complement to $U_s$ in the same manner. This proves the claim. The unary case follows directly from the response representation.

Use the resulting coefficients as transition rows for all actual response coordinates. For the auxiliary coordinates lift any coefficients of the reduced pullbacks in $A_s\otimes A_t$, as guaranteed in Section 3, or the corresponding unary span. For constants take the prescribed exact values and any lifts of the prescribed reductions. Observations use the uniform response expressions.

Induct on terms. If the children have their exact response coordinates and prescribed auxiliary reductions, the selected rows reproduce the exact responses and correct reductions at the parent. Indeed arbitrary auxiliary values on basis terms with these reductions can be extended to auxiliary forms by freeness. This also works for repeated uses of one sort, taking the same values on identical terms. Thus the inductively generated states realize the behavior. The procedure requires no choice of lifts consistent around a cycle in advance.

## 5. Prescribed transition trees

Resolve each operation into a fixed rooted binary tree, introducing a fresh sort for each internal bond and a separate operation label for every local vertex of that operation. Orient the tree toward its output. Original argument occurrences serve as the leaves, with unary maps if required. Auxiliary sorts are used only at the prescribed locations. All observed terms in the expanded signature therefore correspond bijectively to original observed terms by contracting the inserted trees. The same holds for one-hole contexts of original sorts. The partial-operation Hankel matrix of a bond is the ordinary Hankel matrix of its fresh sort in this expanded signature.

For Theorem 1 with higher arities, finiteness for the original sorts implies finiteness on the inserted sorts. Indeed each original sort has a finitely generated row module by Section 1. Choose finite generating term lists there. In a partial operation replace each complete argument term by its row combination from its list. This preserves every completed observed response by linearity in each occurrence of the formal term span, since fixing the rest makes that position an original one-hole context. Hence finitely many partial tuples generate the rows. The inner ranks are bounded by their number. Applying Section 4 and contracting the added bonds proves Theorem 1.

For Theorem 2 keep the inserted bonds. Each prescribed free network yields a realization of the expanded signature, and conversely its transitions are exactly local vertex arrays. Theorem 1 for binary signatures therefore gives every claimed minimum simultaneously. Extra vertices of higher degree may be resolved and then contracted back. External free arguments can be treated as ordered basis labels at leaves, extending by multilinearity. $\square$

The theorems concern existence and optimal ranks. They use neither uniqueness of minimum free realizations nor a splitting of the reachable module into free summands.
