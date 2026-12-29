# Which determinant obstructions survive a common catalyst?

All statements here concern independent maps on labelled legs. Write $\boxtimes$ for tensor product grouped leg by leg and $X^{[s]}$ for its $s$th power. Work in positive dimensions. The classification below asks if **some** positive power works, with the catalyst held fixed. It does not identify this question with comparison at power one.

## A determinant character

For a format $n=(n_1,\ldots,n_d)$ set $L_n=\operatorname{lcm}_i n_i$ and
$$
 \chi_n(g)=\prod_i(\det g_i)^{L_n/n_i}.
$$
Call a tensor $X$ **balanced for this character** if $\chi_n$ has finite image on its geometric stabilizer. Throughout, geometric groups are taken over an algebraic closure with reduced structure. This condition concerns the stabilizer alone. It does not require a closed orbit or semistability.

The reason only one character occurs here is that the stabilizer contains the scalars $(a_i I)$ with $\prod a_i=1$. Their determinant image has codimension one in the determinant torus. The connected determinant image is therefore either that subtorus or the full torus.

**Product law.** For two nonzero tensors $X,C$ of the same order, the product is balanced for the character exactly when both factors are, under either hypothesis below.

1. The field has characteristic zero.
2. In arbitrary characteristic, the geometric stabilizer of one factor contains a torus acting with distinct weights within each leg of that factor.

The law holds without a conciseness assumption. A leg with unused directions immediately permits arbitrary determinant in that leg.

*Proof.* A nontrivial character on a connected stabilizer stays nontrivial on extending its action by identities on the other factor, by the Kronecker determinant formula. We prove the converse. We use the standard facts that maximal tori of a connected linear algebraic group over an algebraically closed field are conjugate and a character trivial on a maximal torus is trivial on the connected group. The latter also follows by Jordan decomposition since unipotents have trivial character and semisimple elements belong to tori.

In characteristic zero the criterion is equivalent to
$$
 \sum_i \frac{\operatorname{tr} A_i}{n_i}=0
 \quad\text{whenever}\quad
 \sum_i A_i^{(i)}X=0 .
$$
Here the superscript denotes action on just one leg. Stabilizers are smooth in characteristic zero and a nontrivial character on a torus has nonzero differential. Equivalently, a single linear functional $p$ on the ambient tensor space satisfies
$$
 p(A^{(i)}X)=\operatorname{tr}(A)/n_i
$$
for every $i,A$. Indeed the trace sum factors through the linear map to the infinitesimal action image, then extends from that image. If $p,q$ work for the factors then $p\otimes q$ works for their product. On one grouped leg it gives the product of normalized traces on simple endomorphisms, and these span all endomorphisms. This proves the first assertion.

For the second, suppose $X$ has the specified torus. Use its weight bases, with support $S$. Then balance of $X$ is equivalent to solvability over the **rationals** of
$$
 \sum_{e\in S\,\mid\, e_i=j} w_e=1/n_i\qquad (i,j).
 \tag{1}
$$
Negative weights are allowed. Indeed a maximal stabilizer torus containing the given torus acts diagonally since it commutes with that torus. Diagonal cocharacters are precisely integer lists $a_{ij}$ satisfying $\sum_i a_{i,e_i}=0$ on each support edge. Vanishing of $\sum_{i,j}a_{ij}/n_i$ on all such lists is exactly (1) by rational linear duality. This test does not reduce the incidence matrix modulo the characteristic.

Extend the separating torus by identities on $C$, of format $m$. A maximal torus of the product stabilizer containing it preserves the individual blocks $e_{ij}\otimes k^{m_i}$, using geometric scalars. For a cocharacter write $B_{ij}(t)$ for its block maps and $b_{ij}$ for their determinant exponents. For each $e\in S$ the maps $(B_{i,e_i}(t))_i$ stabilize $C$, by comparing the coefficient indexed by $e$. Hence $\sum_i b_{i,e_i}/m_i=0$. Weighting these equations by (1) gives
$$
 \sum_{i,j} b_{ij}/(n_i m_i)=0.
$$
This proves balance of the product. The second hypothesis persists on powers of $X$ by taking independent copies of its torus. $\square$

For comparison with earlier work, the characteristic-zero infinitesimal criterion appears in [Arithmetic charge of connected tensor stabilisers](../ArithmeticChargeOfConnectedTensorStabilisers/README.md). The product argument uses a tensor product of its linear functionals.

## Passing from a character to actual special-linear maps

Suppose $Y=gX$ over the ground field $k$, and put $D=\chi_n(g)$. Consider
$$
 X^{[s]}\boxtimes C\ \simeq_{\mathrm{SL}}\ Y^{[s]}\boxtimes C .
 \tag{2}
$$

**If $X,C$ are balanced and the product law applies to all the products in (2), then (2) holds for some $s\ge1$ exactly when $D$ is a root of unity.** For example this applies in characteristic zero, or if $X$ has a separating torus as in the second hypothesis. In the latter case use the product torus on its powers.

Indeed put $N_i=n_i^s m_i$. The natural transporter in (2) has determinants $d_i^{s n_i^{s-1}m_i}$ where $d_i=\det g_i$. Its character is
$$
 D^{\,s L_N/L_n}.
$$
If an SL transporter exists, these two transporters differ by a stabilizer element, so this value has finite order. Conversely take $s=L_n\operatorname{ord}(D)$. Multiply the natural maps by the scalars $d_i^{-s/n_i}$. Their product is one and they make each determinant one. This construction already works without $C$. The condition on $D$ is independent of the chosen transporter by balance of $X$.

**If either factor has a ground-field stabilizer cocharacter of nonzero character exponent, (2) always holds for some $s$.** Here are the actual corrections. If the cocharacter belongs to $C$, let its leg determinants be $t^{b_i}$, put $M=L_m$ and $B=\sum_i b_i M/m_i\ne0$. Choose
$$
 s=L_n|B|,\qquad v=D^{-\operatorname{sgn}(B)} .
$$
Apply the cocharacter at $v^M$ on the catalyst along with the natural transporter. Multiply its grouped maps by $d_i^{-s/n_i}v^{-b_iM/m_i}$. The scalars multiply to $D^{-s/L_n}v^{-B}=1$ and the determinant in each leg becomes one. For a cocharacter of $X$ instead, put $M=L_n$, $B=\sum_i b_i M/n_i$ and use it on one source copy before transport. Use the same choices of $s,v$ and scalars $d_i^{-s/n_i}v^{-b_iM/n_i}$. The same two identities hold.

Over an algebraically closed field an unbalanced factor always has such a cocharacter. This also holds over a perfect field. Indeed the reduced identity component is then a smooth connected linear group defined over the field. On a maximal torus defined over the field the character is nontrivial geometrically. Sum a cocharacter of nonzero pairing over the Galois group of a finite splitting field. The pairing is multiplied by the extension degree as an integer, and the sum descends. This uses the standard rational maximal torus theorem for connected linear groups.

## Exact consequence for duplicated matrices

Let $A,B$ be $r$ by $c$ matrices over $k$, and put
$$
 T(A)=\sum_{i,j} A_{ij}\,e_i\otimes e_i\otimes f_j\otimes f_j .
$$
For each row scale its two copies reciprocally and do the same independently for each column. This gives a separating split torus. Criterion (1) is precisely
$$
 \frac{\#\text{rows in }H}{r}=\frac{\#\text{columns in }H}{c}
 \quad\text{for every support component }H,
 \tag{3}
$$
including isolated vertices. Necessity follows by summing either side of the edge equations. For sufficiency assign zero to non-tree edges in each component, then successively assign a leaf's remaining demand to its unique tree edge and subtract that amount at the neighbor. The last equation holds by (3). If (3) fails there is a split cocharacter of nonzero pairing, by scaling the first row leg on the offending component and the first column leg there inversely.

**Classification.** Fix any nonzero four-leg catalyst $C$. Assume $k$ perfect, or more generally that $C$ is balanced or has the ground-field cocharacter above. Then
$$
 T(A)^{[s]}\boxtimes C\simeq_{\mathrm{SL}}T(B)^{[s]}\boxtimes C
 \quad\text{for some }s\ge1
$$
if and only if the following tests pass.

1. $A,B$ are monomially equivalent.
2. If (3) holds and $C$ is balanced, write $B_{\sigma i,\tau j}=a_i b_j A_{ij}$ and $L=\operatorname{lcm}(r,c)$. Require
$$
 \left(\prod_i a_i\right)^{L/r}
 \left(\prod_j b_j\right)^{L/c}
$$
to be a root of unity. Otherwise there is no second condition.

For necessity of the first test use the [ordinary cancellation theorem for all duplicated matrices](../AnchoredTensorCancellation/AllMatrices.md). This is the only cancellation input. For the remaining assertions apply the preceding results to the ordinary transporter permuting both copies and scaling one on each side. The two permutation signs on each side cancel in its character. For a zero matrix the first test already settles comparison. In particular the balanced-catalyst assertion holds over every field.

The same proof works for duplicated higher arrays whenever ordinary cancellation is known, using (1) on the original hyperedges in place of (3). For example the [mixed ratio theorem](../MixedRatioCancellation/Proof.md) supplies this input for full arrays with separating mixed ratios. Uniform edge weights on a full array solve (1).

## What powering loses

Over a finite field the second test is automatic. Over the complex numbers take $A=(1)$, $B=(2)$. With the one-dimensional catalyst no power works, since $2$ has infinite order. With a catalyst admitting arbitrary determinant in an unused direction, some power works.

Even a concise catalyst can remove the obstruction. In four binary legs let $C$ be the sum of the four basis terms having exactly one index equal to one, with the other indices zero. The maps $\operatorname{diag}(1,t)$ on all legs, with the first map also multiplied by $t^{-1}$, stabilize $C$. Their determinant product is $t^2$. The tensor is concise by its two independent slices in each mode.

Finally, with the one-dimensional catalyst take $A=(1)$ and $B=(\zeta)$ for any nonidentity root of unity. The original one-dimensional tensors are SL-inequivalent, and at the order of $\zeta$ their powers agree literally. Thus unique roots for ordinary matrix classes cannot justify recovery of the original SL decision from a powered decision.
