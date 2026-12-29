# A unique tensor spectral point along each normalized line

Fix an arbitrary field $K$ and an ordered list of $d\ge2$ sites. Tensors have finite dimensions and we write products for grouped tensor products. A spectral point $f$ is a nonnegative function on tensors, monotone under sitewise linear maps, additive on direct sums, multiplicative on products and normalized by $f(0)=0$, $f(1)=1$. It sends the shared diagonal $\Delta_m$ of size $m$ to $m$ and is subadditive on ordinary tensor sums by folding direct sums.

For $i\ne j$ let $E_{ij}(m)$ denote the identity of size $m$ on the two sites with scalar axes elsewhere. Choose
$$
 0=x_1\le x_2\le\cdots\le x_d=1,\qquad
 w_i=x_{i+1}-x_i\quad(1\le i<d).
$$

**Theorem.** There is exactly one spectral point $f_x$ with
$$
 f_x(E_{1d}(2))=2,\qquad f_x(E_{i,i+1}(2))=2^{w_i}\quad(1\le i<d).
 \tag{1}
$$
In particular this point has
$$
 f_x(\Delta_S(m))=m^{\max_{i\in S}x_i-\min_{i\in S}x_i}
 \tag{2}
$$
for the shared diagonal on any nonempty subset $S$ of sites. Every such point is invariant under extension of the field on tensors defined over the original field.

Section 3 gives a finite entropy formula on a minimal tensor train. It uses changes of basis on **internal** spaces. Sections 4–7 prove that a contraction to the endpoint identity with adjacent auxiliary wires attains the same value up to a factor $e^{O(\sqrt n)}$ on $n$ copies. Uniqueness follows by combining those two results.

The metric comes from the [identity edges of the anonymous project *gln*](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean#L163-L179). Here the comparison is ordinary linear restriction. The theorem extends the three-site equality case of [matrix-space prices](../WeightedBoxSpectra/TriangleEquality.md). The argument uses the weighted expansion method of [matrix-space slopes](../WeightedBoxSpectra/NonarchimedeanSlopes.md) and joins adjacent expansions by two ordered flags at each internal space. We do not assume any upper bound on asymptotic rank in rectangular formats.

## 1. Existence and elementary consequences

Use the finite identity criterion of [Valued interpolation, Sections 1–3](ValuedInterpolation.md) with trivial absolute value. Prescribe all shared diagonals at their sizes, all endpoint edges at their sizes, and each adjacent edge of size $b$ at $b^{w_i}$. Write $P(A)$ for the product of the prescribed numbers in any word $A$ in these tensors. We must check that for every identity $A=\sum_j M_j B_j$ between a word and a sum of local linear images of words,
$$
 P(A)\le\sum_j P(B_j).
$$

Let $a_i$ be the product of the adjacent sizes on bond $i$ in $A$ and $b$ the product of all its endpoint and shared diagonal sizes. For $d=2$ the endpoint and adjacent prescriptions agree and copies can be tagged either way. Choose a common multiple $m$ of the $a_i$. Append to both sides the adjacent wires
$$
 H=\prod_i E_{i,i+1}(m/a_i).
$$
Then $AH$ maps to $E_{1d}(bm)$ by transmitting a common index along equal adjacent wires and restricting each shared diagonal to the endpoints. This output matrix has rank $bm=P(A)P(H)$. Apply the same maps to the right. Each resulting matrix has rank at most every prefix cut rank of $B_jH$, therefore at most their geometric mean with weights $w_i$, namely $P(B_j)P(H)$. Rank subadditivity and cancellation prove the inequality. Thus a point satisfying (1) exists.

Conversely, for any point satisfying (1), comparing powers of any size with consecutive powers of two shows the same values for all sizes. The diagonal on $S$ is a restriction of a chain of size-$m$ identities from its least to its greatest site by equating successive labels and retaining them only at $S$. Its two extreme sites can in turn retain a single identity from the diagonal. By adding the exterior parts of the chain one can obtain the full endpoint identity. These two bounds give (2). A singleton diagonal is a nonzero vector and has value one.

If $x_i=x_{i+1}$, one can merge these sites. Indeed shifting the entire leg of one site into its neighbor is a restriction after adjoining an identity wire of the dimension of that leg, by equating its original label to the wire label and retaining the copy at the neighbor. The inverse transfer costs the same. The wire has value one by (1). Thus the point is determined by its restriction to tensors with scalar axes at the removed sites, and that restriction is a spectral point on the remaining sites. By (2) the remaining edge prescriptions hold there. It suffices from now on to assume all $w_i>0$.

## 2. The internal spaces

Write $l=d-1$. Take a nonzero tensor $T$. For $1\le i\le l$ let $V_i$ be the span of suffix tensors obtained by contracting the first $i$ sites. Its dimension is the rank of the $i$-th prefix flattening. Contracting the next site gives a matrix space
$$
 \mathcal M_i\subseteq\operatorname{Hom}(V_i,V_{i+1})\qquad(1\le i<l),
$$
with zero common kernel and image span $V_{i+1}$. The initial contractions from the first site fill $V_1$, and last-site covectors restrict onto $V_l^*$. These statements directly give the minimal tensor train of $T$. In bases of the $V_i$, tensor entries are obtained by summing products of the entries of consecutive maps, including the two endpoint maps, over the internal labels. For powers $T^n$ the internal spaces and the matrix spaces are their respective tensor powers, by spanning with product contractions.

We record two facts about this presentation.

* Keeping a subset of labels at each internal space in the sum over labels gives a local linear image of adjacent wires with sizes equal to the respective subset cardinalities. Each site applies its coefficient array to its incident wire labels.
* If we append adjacent wires of sizes $r_i$, the new internal spaces are $V_i\otimes K^{r_i}$ up to identification with the transmitted indices. The matrix spaces become
$$
 \mathcal M_i\otimes\operatorname{Hom}(K^{r_i},K^{r_{i+1}}).
$$
Indeed a contraction at the intervening site may now depend on both extra wire indices. Taking one map at each step and multiplying yields, after contracting the intervening sites, an endpoint matrix of rank equal to the rank of that product. The endpoint maps are onto on the input side and injective on the output side. Thus an endpoint identity of this rank is a restriction.

## 3. A finite formula and the upper bound

Choose bases of the $V_i$. Draw a directed edge from label $a$ at layer $i$ to label $b$ at layer $i+1$ whenever some matrix in $\mathcal M_i$ has a nonzero entry in position $(b,a)$. A path uses one label at each layer and only such edges. Every label occurs on some path, by the two span and kernel properties. For $l=1$ the paths are individual labels.

For a probability distribution $\pi$ on these paths write $\pi_i$ for its marginal at layer $i$, and use entropy $H$ with natural logarithms. Put
$$
 \log Z_x(T)=
 \min_{\text{bases of all }V_i}\ 
 \max_{\pi}\sum_{i=1}^l w_i H(\pi_i).
 \tag{3}
$$
The minimum is attained since there are only finitely many possible patterns of edges. Our formula is
$$
 f_x(T)=Z_x(T).
 \tag{4}
$$

For the upper bound, use minimizing bases and expand $T^n$ in its train, grouping the internal label words by their empirical distributions at all the layers. The number of lists of empirical distributions is polynomial in $n$. A nonzero group requires at least one sequence of $n$ paths giving that list, whose empirical law is a distribution $\pi$ as in (3). At layer $i$ there are at most $\exp(nH(\pi_i))$ words of the specified empirical distribution, since all these words have the same probability $\exp(-nH(\pi_i))$ under independent draws from $\pi_i$. By the first fact in Section 2 this group costs at most $Z_x(T)^n$ under any point satisfying (1). Subadditivity and taking roots prove $f(T)\le Z_x(T)$.

For $l=1$ ordinary matrix rank gives (4) immediately. In the remaining proof let $l\ge2$.

## 4. Two orders at each layer

Fix the minimizing bases and a maximizing law $\pi$. Each marginal $p_i=\pi_i$ is uniquely determined by strict concavity, and all its entries are positive. If a label had zero mass, perturbing toward a path through it would improve entropy by a positive multiple of $-\epsilon\log\epsilon$ against changes of order $O(\epsilon)$ at positive entries.

Put $z_i(a)=w_i\log p_i(a)$. The first variation toward any path gives
$$
 \sum_i z_i(a_i)\ge-\log Z_x(T),
$$
with equality on the support by averaging. Define $L_i(a)$ as the least partial sum of $z$ along any path prefix ending at $a$, including that label, and $Q_i(a)=L_i(a)-z_i(a)$. Then
$$
 Q_1=0,\qquad L_l=-\log Z_x(T),\qquad
 Q_{i+1}(b)\le L_i(a)\quad\text{on every edge }a\to b .
 \tag{5}
$$
The last-layer equality holds at every label because the marginals are positive. Every edge used by $\pi$ has equality, by summing the slacks along each path. Conversely these inequalities with the given endpoint constants guarantee the same upper bound on entropy for any new support satisfying them. Indeed for any path law $\nu$ there,
$$
 \sum_i w_i H(\nu_i)
 \le -\sum_{i,a} \nu_i(a)z_i(a)\le \log Z_x(T),
$$
by nonnegativity of relative entropy, with equality only if all its marginals are $p_i$ and it uses only equality edges.

We use flags ordered by both $L_i$ and $Q_i$. A coordinate flag of a weight function $u$ consists of the spans of labels of weight at most $t$ for all $t$. Reading a subspace $W$ in a specified coordinate order means taking the coordinate functionals on $W$ greedily in that order, retaining each one independent of its predecessors. The selected labels are its pivots. For weight $u$ read in decreasing order, the number selected at level $t$ equals the dimension of the projection to level $t$ of the part of $W$ supported in levels at most $t$. Inside that level a secondary order performs the same procedure on the projected subspace. This follows directly by passing to the kernel of the preceding functionals. For any positive coordinate masses $p$, write $d_p^-(W)$ and $d_p^+(W)$ for the minimum and maximum mass sums of coordinate bases on $W$. They are attained by greedy reading in increasing and decreasing mass order respectively.

Fix an edge of the chain $i\to i+1$ and a real number $t$. By (5) the maps send the flag of $L_i$ into the flag of $Q_{i+1}$ at the same threshold. Write $\mathcal D_t$ for the induced matrix space between the two level-$t$ quotients, in their coordinate bases. On these blocks use the original coordinate masses, without renormalizing.

**Expansion on one level.** For any subspace $W$ in the level-$t$ input,
$$
 d_{p_i}^-(W)\le d_{p_{i+1}}^+(\mathcal D_t W),
 \tag{6}
$$
where the right side uses the full image span.

In fact the input mass is $\exp((t-Q_i)/w_i)$ there, so reading in decreasing $Q_i$ realizes the minimum. The output mass is $\exp((L_{i+1}-t)/w_{i+1})$, so decreasing $L_{i+1}$ realizes the maximum. Make $W$ and its image span coordinate subspaces in new bases at the two blocks, occupying precisely the respective pivot positions in those orders. This is possible by echelon bases with leading entries at the pivots and all other entries later in the order, completing with coordinate vectors at nonpivots.

At layer $i$ this basis change preserves the flag of $Q_i$ and stays inside one $L_i$ level. At layer $i+1$ it preserves the flag of $L_{i+1}$ and stays inside one $Q_{i+1}$ level. Hence (5) still holds for the whole train, with the weights attached to positions. The new maximum in (3) cannot fall below the original minimum over bases. Thus equality holds in the entropy upper bound just proved, giving a path law with marginals $p_i$ at every layer supported on equality edges. All mass at the input pivots must pass to the indicated output pivots because its level-$t$ image is supported there. This proves (6).

## 5. Expansion on powers

We include the tensor product argument for (6), as in [matrix-space slopes, Section 4](../WeightedBoxSpectra/NonarchimedeanSlopes.md). Suppose two spaces satisfy (6) with input and output masses $p,q$ and $s,t$, respectively. For a subspace $U$ in the product input take its image span $V$ by the first space on the first axis, then $W$ by the second space on the other axis. The latter is the product image span.

Read $V$ first by second index in increasing $s$ and then within each by first index in decreasing $q$. Its pivot mass under $q\otimes s$ is at least $d^-_{p\otimes s}(U)$. Indeed eliminate by second index in both spaces in this order. Each resulting projection of $V$ contains the first-space image of the corresponding projection of $U$. Apply (6) on these projections, with maximal $q$ pivots and minimal $p$ pivots, multiply by the respective $s$ masses and sum. The chosen input mass dominates the minimum. Now read $V$ first in decreasing $q$ and then within each in increasing $s$. The mass cannot decrease. With consistent tie orders, each adjacent inversion in this reordering brings a weakly heavier coordinate forward. If it affects the greedy choice, the two coordinate functionals were nonzero and proportional modulo the preceding span. The new choice is then at least as heavy. Finally, eliminating by first index and applying the second-space version of (6) bounds the new mass by $d^+_{q\otimes t}(W)$. This proves tensorization. The property also holds for a block diagonal family, even with correlated choices across blocks, provided each projected matrix space satisfies it. Eliminate by blocks in input and output, using minimal pivots inside the input blocks and maximal ones inside output blocks. The projected image contains the block image of each projected input, and the two extremal bounds follow as before.

For $n$ copies the $L,Q$ weights are now sums over the words, and $p_i$ becomes $p_i^{\otimes n}$. The maps still satisfy (5) with endpoint constants multiplied by $n$. The induced space at each total level $t$ is block diagonal by the list of individual levels. Indeed equality of sums forces equality term by term. Each projected block space is the tensor product of the corresponding single-copy level spaces. Thus (6) holds there by the preceding argument.

We also allow $r_i$ copies of each label at layer $i$, as in Section 2. Keep $L,Q$ unchanged on copies and divide the probability on each label by $r_i$. This still gives (6) since the full rectangular space between the copy indices has (6) with uniform probabilities, and the product rule applies.

For a subspace $W$ at layer $i$ define $\mu_i(W)$ as its pivot mass with these divided probabilities in the lexicographic order **decreasing $L_i$, then decreasing $Q_i$**, breaking remaining ties consistently. For the enlarged matrix space $\mathcal A_i=\mathcal M_i^{\otimes n}\otimes\operatorname{Hom}(K^{r_i},K^{r_{i+1}})$,
$$
 \mu_{i+1}(\mathcal A_i W)\ge\mu_i(W).
 \tag{7}
$$
To see this, eliminate input by $L_i$ and output by $Q_{i+1}$, both decreasing. On each level the output projection contains the image span of the input projection under the induced maps by (5). The secondary orders $Q_i$ and $L_{i+1}$ realize minimum input and maximum output masses there by the exponential formula of Section 4. Applying (6) and summing gives the claim with output ordered first by decreasing $Q_{i+1}$ then decreasing $L_{i+1}$. Reordering to $L_{i+1}$ first cannot decrease the mass, since every adjacent inversion brings forward a coordinate with larger $L_{i+1}$ and smaller $Q_{i+1}$, hence greater probability. This proves (7).

Section 7 explains why (6) and (7) persist over any finite field extension.

## 6. Propagating a large image by single matrices

Work first over an infinite field. The goal is to replace the full image spans of (7) by images of single maps while retaining enough pivot mass.

Put $H_i=H(p_i)$ for the original single-copy entropies and $h=\max_i H_i$. For the single-copy weights write $\ell_i=\mathbb E_{p_i}L_i$, $q_i=\mathbb E_{p_i}Q_i$. Then
$$
 \ell_i=q_{i+1},\qquad
 \ell_i-q_i=-w_i H_i .
 \tag{8}
$$
The first equality follows from the maximizing path law, supported on equality edges. In this section all weights on coordinates of powers are total weights.

Fix a small $\epsilon>0$ such that the recursion $c_1=1$, $c_{i+1}=(c_i-3\epsilon)/2$ gives all $c_i>0$ through the last layer. By Chebyshev's inequality choose $b>0$ so that at every layer the set of coordinates outside
$$
 |L_i-n\ell_i|\le b\sqrt n,\qquad
 |Q_i-nq_i|\le b\sqrt n
$$
has total probability at most $\epsilon$. This uses the two fixed finite distributions and independence between copies. The extra label multiplicities do not change those probabilities. Write $B=\max_i 2b/w_i$ and choose $D>2B+2$. Use the adjacent sizes
$$
 r_i=\left\lceil \exp(n(h-H_i)+(l-i)D\sqrt n)\right\rceil.
$$
Every typical coordinate at layer $i$ has probability at most
$$
 u_i=\exp(-nh-(l-i)D\sqrt n+B\sqrt n).
$$
Every coordinate satisfying just $L_i\ge n\ell_i-b\sqrt n$ and $Q_i\le nq_i+b\sqrt n$ has probability at least
$$
 v_i=\tfrac12\exp(-nh-(l-i)D\sqrt n-B\sqrt n).
$$
These estimates follow by writing its probability as $\exp((L_i-Q_i)/w_i)/r_i$. In particular $v_{i+1}\ge u_i$.

Suppose the subspace $W$ reached at layer $i$ has $\mu_i(W)\ge c_i$. Initially take the entire first space. Restrict $W$ to its intersection $W_0$ with the coordinate space $L_i\le n\ell_i+b\sqrt n$. Since $L_i$ is the primary order, this loses at most $\epsilon$ in pivot mass. All images of $W_0$ under $\mathcal A_i$ are supported where $Q_{i+1}\le nq_{i+1}+b\sqrt n$, by (5) and (8). On the output take the projection $P$ retaining $L_{i+1}\ge n\ell_{i+1}-b\sqrt n$. Such a projection retains the earlier part of the pivot list, losing at most $\epsilon$ in mass.

Take $A\in\mathcal A_i$ maximizing the rank $R$ of $PA|_{W_0}$, and let $J$ be its kernel inside $W_0$. Then
$$
 P\mathcal A_i J\subseteq P A W_0.
$$
Indeed, in rank normal form, each kernel-to-cokernel entry of a competing map is a linear coefficient in a minor of size $R+1$ of the chosen map plus a variable times the competitor. These minors vanish identically by maximality over an infinite field.

For a fixed pivot order, pivots of a subspace are a subset of the pivots of the containing space, since independence after restriction implies independence before restriction. Thus the loss from $W_0$ to $J$ comes from $R$ pivots and is at most $R u_i+\epsilon$. Consequently
$$
 \begin{aligned}
 \mu_{i+1}(AW)
 &\ge \mu_{i+1}(PAW_0)\\
 &\ge\max\big(Rv_{i+1},\ \mu_i(J)-\epsilon\big)\\
 &\ge\max\big(Ru_i,\ c_i-3\epsilon-Ru_i\big)
 \ge c_{i+1}.
 \end{aligned}
$$
The first inequality uses that $P$ retains an initial segment. The second uses the two bounds on the surviving output weights, the inclusion just proved, (7), and the projection loss. In particular the restriction and projection here only serve to choose the map. The actual next image is $AW$, with no projection inserted into the train.

Iterating gives a product of maps with final image of mass at least $c_l$. Its typical pivots have total mass at least $c_l-\epsilon$, taken positive by the initial choice. Thus its rank is at least
$$
 (c_l-\epsilon)/u_l=\exp(nh-O(\sqrt n)).
$$
By Section 2 this is an endpoint identity restriction. Meanwhile
$$
 \prod_i r_i^{w_i}
 =\exp\left(nh-n\sum_i w_i H_i + O(\sqrt n)\right).
$$
The ratio is at least $Z_x(T)^n e^{-O(\sqrt n)}$, as required.

## 7. Finite fields and conclusion

The expansion (6) persists from $K$ to any finite extension of degree $e$. Indeed restrict scalars, using $e$ copies of each coordinate and repeating the masses. For matrices over $K$ acting identically on the copies, (6) holds by the block diagonal argument of Section 5. For a subspace linear over the extension its image span under these matrices is already linear over the extension, so it agrees with the image span under the extended matrix space. In both mass orders read the $e$ copies of each coordinate together. The dimension increments in these groups are $e$ times the original increments over the extension field. Thus both sides of (6) scale by $e$, proving the assertion. The rest of Section 5 now also applies over the extension.

For finite $K$ take an extension of degree $e=O(n+1)$ with size larger than all relevant matrix dimensions plus one. These dimensions are at most exponential in $n$. Section 6 works over this extension, since the minors used for the linear coefficient argument have degree smaller than the field size. The bases defining the train and the weights were chosen over $K$.

Expand each selected intervening map in a $K$-basis of the extension, giving $e$ matrices in the original enlarged matrix space. Their products over all choices number at most $e^{l-1}$. At least one such product has rank at least the obtained rank divided by $e^{l-1}$, by subadditivity of rank over the extension and invariance of matrix rank under scalar extension. This polynomial loss is absorbed in $\exp(O(\sqrt n))$. Thus over every $K$ we have an endpoint restriction of size $R_n$ with
$$
 \frac{R_n}{\prod_i r_i^{w_i}}
 \ge Z_x(T)^n\exp(-O(\sqrt n)).
$$

Any point $f$ satisfying (1) must therefore have $f(T)^n\ge Z_x(T)^n\exp(-O(\sqrt n))$. Taking roots and combining with Section 3 proves (4) and uniqueness. For any field extension the unique point upstairs restricts to one downstairs with the same prescription. This proves field invariance. $\square$

In fact if $R(T;r)$ denotes the maximum rank attainable at the endpoints using the train with adjacent wires of sizes $r_i$, we have shown
$$
 f_x(T)=\lim_{n\to\infty}
 \left(\sup_{r_i\ge1}\frac{R(T^n;r)}{\prod_i r_i^{w_i}}\right)^{1/n}.
$$
The upper bound follows from monotonicity at each $n$. For tied positions the zero-cost transfers of Section 1 let one first merge all tied groups and then perform the same restrictions. All wire sizes here are positive integers.

Thus the ordered list of points along a line determines the **entire** spectral point once the endpoint distance is one. This classifies precisely the points with $f(E_{1d}(2))=2$ and $\prod_i f(E_{i,i+1}(2))=2$, since the adjacent logarithms to base two are nonnegative. It makes no classification claim for distances with branching or a strict four-point violation. All proofs are informal.
