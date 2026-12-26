# Simultaneous minimum tree bonds over local rings with square-zero radical

Let $R$ be a commutative local Artinian ring with maximal ideal $\mathfrak m$ satisfying $\mathfrak m^2=0$. Put $k=R/\mathfrak m$ and $J=\mathfrak m$ viewed as a $k$-space. No coefficient field in $R$ is required. All slots and all bonds of a tree tensor network are finite free over $R$. Slots have fixed bases, and arbitrary arrays are allowed at the vertices.

**Theorem.** On any prescribed finite tree with labeled physical slots, every tensor admits a single network whose free rank on **every** bond equals the least inner dimension of a matrix factorization of the corresponding flattening over $R$.

The formula below uses a subspace optimization over $k$. In contrast with the principal case, a flattening's image can require more generators than the bond. For instance a row listing a basis of $J$ factors through one free coordinate, whereas its image needs $\dim_k J$ generators. Thus minimizing generators of partial evaluation modules can waste arbitrarily large factors. We give an existence proof and make no time bound.

## 1. The cost of one cut

Treat $T$ as a multilinear form by using dual slot coordinates as arguments. For a set $C$ of slots let $E_C$ denote the tensor product of their free argument spaces, $V_C=E_C/\mathfrak m E_C$, and $\bar C$ the complementary set. Set $V_\emptyset=k$. Write $t$ for the reduction of $T$ modulo $\mathfrak m$. Define
$$
H_C=\ker(t: V_C\longrightarrow V_{\bar C}^*),\qquad
P_C=H_C^\perp\subset V_C^*,\qquad
r_C=\dim P_C=\dim P_{\bar C}.
$$
For $x\in H_C$, $y\in H_{\bar C}$ take arbitrary lifts and form
$$
d_C(x,y)=T(\widetilde x,\widetilde y)\in J.
$$
This is a well-defined $k$-bilinear pairing. Changing a lift adds a radical multiple of a value with zero reduction, hence zero. It is transposed on reversing the cut.

A pair $(U,W)$ with $U\subset H_C$, $W\subset H_{\bar C}$ is admissible if $d_C(U,W)=0$. Then the least free bond rank is
$$
b_C=\min_{(U,W)}\big(\operatorname{codim}_{V_C}U+
\operatorname{codim}_{V_{\bar C}}W-r_C\big). \tag{1}
$$

Indeed write a factorization as $T(x,y)=f(x)\cdot g(y)$ in $R^b$. Take $U,W$ to be the kernels of the reductions of $f,g$. They are admissible. If these reductions have ranks $a,c$, the pairing of their images has rank $r_C\ge a+c-b$ by the dimension formula. This proves the lower bound.

Conversely choose lifted bases on the two sides starting with complements to $H_C,H_{\bar C}$ and ending with bases of $U,W$. The first $r_C$ rows and columns meet in an invertible block. Eliminate it at cost $r_C$ rank-one terms. Both off-diagonal blocks lie in the radical, so the remaining block on the two kernels is unchanged. It vanishes on $U\times W$. Cover its remaining entries by the rows outside $U$ and then the remaining columns outside $W$, all within this block. This costs at most $\dim H_C-\dim U+\dim H_{\bar C}-\dim W$ more terms, proving (1).

## 2. The choice making different cuts compatible

Use all scalar components of $d_C$ in a basis of $J$. For $U\subset H_C$ let $L(U)\subset H_{\bar C}^*$ be the span of the resulting functionals on $H_{\bar C}$ obtained by inserting vectors of $U$. The best partner of $U$ is $L(U)^\perp$. Thus minimize
$$
\dim L(U)-\dim U.
$$
The function is submodular by additivity of $L$ on sums and inclusion on intersections. The minimizers have a unique smallest member $U_C$ by intersection, since dimensions are finite. Set $L_C=L(U_C)$, $W_C=L_C^\perp\subset H_{\bar C}$ and $A_C=U_C^\perp\subset V_C^*$. In particular
$$
b_C=\dim A_C+\dim L_C.
$$
In general $W_C$ need not be the smallest optimizer on the other side.

**Expansion lemma.** Restrict the pairing to $U_C$ and use the second argument modulo $W_C$. Its components give maps $M_i:L_C^*\to U_C^*$. Every nonzero subspace $S\subset L_C^*$ satisfies
$$
\dim\sum_i M_i S>\dim S.
$$
The same holds with all $M_i$ tensored by the identity of an arbitrary finite-dimensional $k$-space.

*Proof.* Shrink $U_C$ to the common annihilator in $U_C$ of the images of $S$. This loses $\dim\sum_i M_i S$ dimensions while $L_C$ loses at least $\dim S$. A nonzero $S$ has some nonzero image since the component functionals span $L_C$. The smaller subspace must be strictly worse by minimality among optimizers. This gives the inequality. For the tensor assertion filter by an ordered basis of the extra space, using the first $j$ basis directions at step $j$. On each successive quotient the image span contains the images of the corresponding slice of $S$ by the original maps. Sum the dimension bounds, strict on every nonzero slice. $\square$


**Disjointness lemma.** Let $C,D$ be disjoint and write $F$ for the remaining slots. Let $U\subset H_D$ be **any** optimizer on side $D$. Then
$$
T(\widetilde U_C,\widetilde U,E_F)=0. \tag{2}
$$
Here and below formulas with lifted subspaces hold for all lifts of their elements.

*Proof.* For $y\in U$ the map $z\mapsto y\otimes z$ sends $V_F$ into $H_{\bar C}$, since $y$ kills $t$ in its entire complement. Composing with the quotient by $W_C$ defines a linear map
$$
\phi: U\longrightarrow L_C^*\otimes V_F^*.
$$
The restrictions of $L(U)\subset H_{\bar D}^*$ to $U_C\otimes V_F\subset H_{\bar D}$ span exactly
$$
\sum_i (M_i\otimes I)\phi(U).
$$
Both descriptions take the same scalar components of $T$ with the two kernel arguments lifted. On replacing $U$ by $\ker\phi$, all these restrictions vanish. If $\phi(U)\ne0$, the expansion lemma shows that the loss in $\dim L(U)$ strictly exceeds the loss in $\dim U$, contradicting optimality. Thus $\phi=0$, proving (2). $\square$

**Nesting.** For $C\subset B$ we have $U_C\otimes V_{B\setminus C}\subset U_B$. Indeed $W_B$ is an optimizer on the $\bar B$ side by (1). Apply (2) with $D=\bar B$, $U=W_B$. The proposed enlargement of $U_B$ still kills $t$ and remains admissible with $W_B$. Optimality forbids any strict enlargement. In particular if $B=C\sqcup D$,
$$
A_B\subset A_C\otimes A_D. \tag{3}
$$

## 3. Building the network

Root a binary tree and orient every proper subtree $C$ toward the root. We construct $b_C$ outgoing forms in $E_C^*$ with the following properties.

* Their reductions span $A_C$.
* Their $R$-span contains every response $T(-,y)$ with $y\in E_{\bar C}$.

At a leaf all forms are available. At a binary node with children $C,D$, the available forms on $B=C\sqcup D$ are the $R$-span of pairwise products of outgoing forms. We show that all responses on $B$ are available, and that the reductions of available forms contain $A_B$. The latter follows from (3). The response assertion also applies at the root, with $E_{\bar B}=R$.

Fix $z\in E_{\bar B}$. In each child choose responses $f_i$ on $C$ and $g_j$ on $D$ reducing to bases of $P_C$ and $P_D$. These exist by definition of $t$. The reduction of $T(-,-,z)$ belongs to $P_C\otimes P_D$. Subtract a linear combination of $f_i g_j$ lifting that reduction. Denote the radical-valued remainder by $Q$, a $J$-valued form on $V_C\times V_D$.

For $x\in U_C$, $y\in U_D$ the original term vanishes by (2) and the subtracted products vanish by $\mathfrak m^2=0$. Hence $Q(U_C,U_D)=0$. Also for fixed $y\in V_D$ the slice $Q(-,y)$ is an available child form on $C$, since it is a difference of responses and their linear combinations. Likewise $Q(x,-)$ is available on $D$.

Choose complements to $U_C,U_D$. Using a basis $y_j$ of the complement on $D$ and its coordinate functions extended by zero on $U_D$, form the part of $Q$ evaluated on that complement. It is available as a sum of products of $Q(-,y_j)$ with lifts of those coordinate functions, since they lie in $A_D$ and radical-valued factors ignore the choice of lifts. The remainder vanishes on this complement and on $U_C\times V_D$. Its slices for fixed $x$ are still available on $D$. Indeed the subtracted slices are radical multiples of available forms. Expand using the complement on $C$ in the same way. This proves availability of $Q$ and of the original response.

### Selecting exactly the required messages

On any proper subtree $B$ with these availability properties, put $a=\dim A_B$, $r=r_B$, $l=\dim L_B$. Choose $r$ available responses lifting a basis of $P_B$. Complete their reductions to a basis of $A_B$ with $a-r$ additional available forms. Finally take $l$ responses using lifts of a basis of $H_{\bar B}/W_B$ as complementary arguments. These are radical-valued. There are $a+l=b_B$ forms in all.

Every response is in their span. First subtract a combination of the initial $r$ responses so the remaining complementary argument reduces into $H_{\bar B}$. Then use the last $l$ responses to reduce it into $W_B$. The remainder is radical-valued and vanishes on $U_B$, so it lies in $J\otimes A_B$. Every such form is a sum of radical multiples of the first $a$ chosen forms. This proves both inductive properties.

At the root take the full tensor as the available response. Each selection of linear combinations of child products is an ordinary local array. This proves simultaneous attainment. For general trees resolve vertices into binary trees and contract the added edges afterward. Physical slots at internal vertices may be treated as extra leaves and their new edges contracted as well. Trivial one-slot and zero cases follow directly. $\square$

## Scope

The argument uses the interaction of optimal subspaces at many cuts. Minimizing a single cut by itself gives no prescription for sharing the corresponding factorization with adjacent cuts. The strict expansion lemma is what permits one coherent choice over the entire tree. The proof covers local rings of arbitrary radical dimension and mixed characteristic subject to $\mathfrak m^2=0$. For a different argument over principal prime-power residue rings of arbitrary length see [minimum free realizations](../ResidueRingTreeRealizations/README.md).


The optimization of $\dim L(U)-\dim U$ is the familiar shrunk-subspace problem for matrix spaces. For background on its smallest optimizer and connection with noncommutative rank see Franks, Soma and Goemans, [Shrunk subspaces via operator Sinkhorn iteration](https://arxiv.org/abs/2207.08311). All compatibility and lifting arguments used here are given above.
