# Weighted box functionals on a sharp triangle equality

Consider the three-site weighted sample comparison of the anonymous project *gln*, with an arbitrary height and a nonarchimedean absolute value. The latter need not be trivial on the prime field. With discrete logarithmic value group we classify all functionals satisfying
$$
 F(E_{13}(2)) F(E_{23}(2))=F(\Delta_2).
 \tag{1}
$$
Here $E_{ij}(d)$ is an identity matrix of size $d$ on sites $i,j$ and a scalar at the other site. The diagonal $\Delta_d$ is shared by all three sites. The left side is always at least the right side, by keeping equal labels at site three.

In particular the answer for (1) works over the integers with a prime-adic absolute value and ordinary height. No asymptotic rank estimates are needed for this equality case.

## 1. Statement

Use $O,K,|\cdot|,h,\mathcal O,\kappa$ and the comparison (3) of [Matrix-space prices](NonarchimedeanSlopes.md). Thus $O$ is a domain with fraction field $K$, $h$ is any ring seminorm on $O$ with $h(1)\le1$, and $\mathcal O$ is the valuation ring in $K$ with residue field $\kappa$. The absolute value has discrete logarithmic value group. The relevant source definitions are [weighted images](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean), [hulls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean).

**Theorem.** Fix $r>0$. All the functionals with $F(\Delta_2)=2^r$ satisfying (1) are indexed without repetition by $\alpha,\beta\ge0$ with $\alpha+\beta=r$. They have
$$
 F(E_{12}(d))=d^r,\qquad F(E_{13}(d))=d^\alpha,\qquad
 F(E_{23}(d))=d^\beta .
 \tag{2}
$$
For $\alpha,\beta>0$ the answer is
$$
 F(T)=G_{\alpha,\beta}(T)
 =\inf\left(\sum_i e^{u_i/\alpha}\right)^\alpha
      \left(\sum_j e^{v_j/\beta}\right)^\beta ,
 \qquad |T'_{ij\ell}|\le e^{u_i+v_j}
 \tag{3}
$$
with real weights and arbitrary changes of bases in $\operatorname{GL}(\mathcal O)$ at the first two sites to obtain $T'$. At $\alpha=0$ use the flattening of $T$ separating site two from the other sites. If its nonzero diagonal entries after integral invertible matrix reduction are $t_i$, the answer is
$$
 F(T)=\left(\sum_i |t_i|^{1/r}\right)^r .
 \tag{4}
$$
At $\beta=0$ use the flattening separating site one. For $F(\Delta_2)=1$ the only functional is the largest absolute value of an entry.

When the absolute value is trivial on the prime field, an additional rectangular rank input gives the same classification under the single equality $F(E_{12}(2))=F(\Delta_2)$. We separate this last step in Section 7.

## 2. Integral maps, normalization and edge values

We record consequences of the comparison to make clear which linear maps are allowed. Recall that a functional is nonnegative, multiplicative, one on the scalar unit and satisfies the charge bound (4) of [Matrix-space prices](NonarchimedeanSlopes.md). For every scalar $s\in O$,
$$
 F(s)=|s|.
$$
Indeed for $s\ne0$ the experiments on powers of a scalar differ from those on the unit by the common factor $s^k$ at power $k$. Comparing in both directions with the charge shifted by $\log|s|$ proves equality. The zero tensor compares at any charge to the unit at charge zero. Thus all functionals extend uniquely to $K$ by clearing denominators, with $F(sT)=|s|F(T)$.

For sitewise linear maps $A,B,C$ over $K$, with norms the maximum absolute values of entries,
$$
 F((A\otimes B\otimes C)T)\le\|A\|\|B\|\|C\|F(T).
 \tag{5}
$$
For the proof, factor out a largest entry of each nonzero map and clear a common denominator on the input and output tensors. We need the comparison only for integral maps, meaning entries in $\mathcal O$. Use the monomial expansion in Section 2 of [Integral box spectra](IntegralBoxSpectra.md). A product of fixed maps at power $k$, followed by subset selections in any experiment, expands into polynomially many zero-one maps with integral scalar coefficients. Indeed group by formal monomial and use the binary digits of multiplicities to produce masks across all questions. The integer powers of two also have absolute value at most one. After merging sites there are still boundedly many nonempty groups. Every pairing with the resulting answer has absolute value at most the maximum for this list of tested answers on the input. This proves comparison at equal charge independently of the height, giving (5).

It follows by comparing powers with powers of two that $F(\Delta_d)=d^r$ for $r\ge0$, with analogous exponents $\gamma,\alpha,\beta\in[0,r]$ for $E_{12},E_{13},E_{23}$. Indeed selecting labels gives monotonicity in $d$, and each identity follows from the shared diagonal by folding one leg. Entry selection gives $F(T)\ge\|T\|$, and a decomposition over all entries gives $F(T)\le m^r\|T\|$ for $m$ entries by (5). At $r=0$ this proves the assertion. Conversely the entry maximum obeys the comparison by applying a coordinate experiment with a single unit test to a largest entry at $k=N$. Every box sum of a product is at most its product of entry maxima. Let the allowed error tend to zero.

For $r>0$ put $f=F^{1/r}$. This function is additive for direct sums and subadditive for ordinary sums. Here are details. As in [the weighted sums argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Sums.lean), a sum of $m$ tensors $T_i$ satisfies
$$
 F(\textstyle\sum_i T_i)\le m^r\max_i F(T_i).
$$
After common denominator clearing, take the menu $T_i\boxtimes\Delta_m$ with common charge the logarithm of the right side if positive. At power $k$ group words by counts of letters. Each such group is one answer from that menu by indexing its words by shared diagonal labels, permuting the factors accordingly in the selections and suppressing unused labels. Polynomially many answers suffice by the ultrametric inequality. For the direct sum of two tensors, its $k$th power has $k+1$ groups of summands, whose $f$-values are the binomial terms in $(f(T)+f(S))^k$. The largest term bounds $f(T\oplus S)^k$ below by selection, and $k+1$ times the largest bounds it above by this sum inequality. Taking roots proves additivity. Folding a direct sum gives subadditivity by (5).

## 3. The third edge is forced

In fact
$$
 \alpha+\beta+\gamma\ge 2r .
 \tag{6}
$$
We give a coefficient-free restriction. On three vertex labels $x,y,z$ in $\{1,\ldots,d\}$, the edge product of three size-$d$ identities has local labels $(x,y),(y,z),(x,z)$ after renaming indices. Keep the pair labels for which $y-x,z-y,(z-x)/2$, respectively, lie in a common set $A\subset[1,d/4]$ of integers without nonconstant three-term arithmetic progressions. Only triples with $y-x=z-y$ remain. Each retained pair in a surviving triple determines the entire triple. Thus after omission of unused labels we have a diagonal of size at least $\lfloor d/2\rfloor |A|$.

For an unbounded sequence of $d$ we can take $|A|=d^{1-o(1)}$ by the elementary sphere construction. Use $m$ digits $0,\ldots,m-1$ in base $2m$ and sort the digit vectors by squared Euclidean norm. Some sphere contains at least $m^m/(1+m^3)$ of them. No carries occur in comparing a sum with a double, and a midpoint on the same sphere forces equality. Add one to every encoded integer and take $d=4(2m)^m$. This proves (6). Under (1), $\alpha+\beta=r$, hence $\gamma=r$.

## 4. Upper bound

Suppose $\alpha,\beta>0$. A tensor $B$ on $a$ rows and $b$ columns with $\|B\|\le1$ is an integral image of $E_{13}(a)\boxtimes E_{23}(b)$. Just send the third basis vector indexed by $(i,j)$ to $(B_{ij\ell})_\ell$. Thus $F(B)\le a^\alpha b^\beta$.

For any feasible presentation in (3), pass to power $k$ in these bases and group the row words by their counts of letters. Within a group of size $a$ the weight sum $U$ of a word is constant. Likewise use column groups of sizes $b$ and sums $V$. The tensor supported on such a pair of groups has value at most
$$
 a^\alpha b^\beta e^{U+V}\le
 \left(\sum_i e^{u_i/\alpha}\right)^{k\alpha}
 \left(\sum_j e^{v_j/\beta}\right)^{k\beta}.
$$
The inequality retains just the corresponding terms in each power. Subadditivity of $f$ pays only a polynomial factor for the group pairs. Taking roots and the infimum gives $F\le G_{\alpha,\beta}$.

## 5. Large identities from weighted expansion

We prove the reverse inequality. Compress nonzero $T$ to its minimal row and column spaces, choose a minimizing presentation and write its cost as $C$. We use Sections 2–5 of [Matrix-space prices](NonarchimedeanSlopes.md). Recall the associated probability lists $p,q$ with $e^{u_i+v_j}=C p_i^\alpha q_j^\beta$ and the residue tensor $D$ of tight coefficients. Its third-leg contraction space $\mathcal D$ satisfies
$$
 d_p^+(\mathcal D U)\ge d_q^-(U)
 \tag{7}
$$
for every column subspace $U$, where $d^\pm$ takes the maximum or minimum total coordinate weight of a coordinate basis on the subspace. The inequality persists on grouped powers with product probability lists.

Fix $\delta>0$, and write $P=H(p),Q=H(q)$ for the two entropies. At power $k$ choose a matching type of the valuation classes as in Section 5 of the cited note. Its row and column masses coincide and are at least $(k+1)^{-m}$ with $m$ fixed. Keep its rows and columns satisfying, respectively,
$$
 |\log p_I+kP|\le k\delta,\qquad
 |\log q_J+kQ|\le k\delta.
$$
Only exponentially small mass within that type is discarded. After restriction divide the rows and columns by the product scalars $a_I,b_J$ from that note. They satisfy $|a_I b_J|=C^k p_I^\alpha q_J^\beta$ for every retained pair. The result $B$ has integral entries reducing to the retained part of $D^{\boxtimes k}$. In particular (5) gives
$$
 F(B)\le C^{-k} e^{k(\alpha P+\beta Q+r\delta)} F(T)^k .
 \tag{8}
$$

Put $s=\lceil e^{kQ}\rceil$ and $t=\lceil e^{kP}\rceil$. Consider
$$
 B'=B\boxtimes E_{13}(s)\boxtimes E_{23}(t).
$$
On reduction we have repeated rows $s$ times and columns $t$ times. The contraction space before retaining coordinates is $\mathcal D^{\otimes k}\otimes\operatorname{Mat}_{s,t}(\kappa)$. It satisfies (7) with row weights $p_I/s$ and column weights $q_J/t$ on the repetitions. Indeed the full matrix space satisfies (7) for uniform weights, and (7) tensorizes by Section 4 of the cited note.

**Claim.** The contraction space of the reduction of $B'$ contains a matrix of rank at least
$$
 \exp\big(k(P+Q-\delta)-O(\log(k+1))\big).
 \tag{9}
$$

We first permit a finite extension $L/\kappa$. Inequality (7) on the entire space remains true over $L$. For degree $e$, regard an $L$-subspace as a $\kappa$-subspace by choosing a basis of $L$ and repeating each coordinate $e$ times. The action of the original matrices is tensored with the identity of size $e$, which preserves (7) with repeated weights divided by $e$. The image span is the full extended image because the input is $L$-linear. The extrema of coordinate weights are unchanged. In greedy order read each coordinate's $e$ copies together. The dimension increments are $e$ times the increments over $L$.

Choose $L$ of degree $O(k+1)$ with more elements than both dimensions of the matrices under consideration, using the original field if infinite. Let $M$ be a matrix of largest rank $d$ in the retained contraction space over $L$. Every matrix of that space sends $\ker M$ into $\operatorname{im}M$. Indeed put $M$ in rank normal form and consider the minors of size $d+1$ of $M+zN$. They vanish identically by the field size, so their linear coefficients give zero for the block of $N$ from kernel to cokernel. The assertion is immediate if either is zero.

Use $\ker M$ extended by zeros as the input in (7) on the entire space. Its minimum weight is at least the matching type mass minus the discarded column mass and minus
$$
 d\, e^{-k(P+Q-\delta)}.
$$
This follows because its codimension in the retained columns is $d$ and the maximum retained coordinate weight is at most the displayed exponential factor. The image is confined to the matching row type and its projection to the retained rows has dimension at most $d$. Thus its maximum coordinate weight is bounded by the discarded row mass plus the same expression. Inequality (7) proves (9) over $L$. Expanding $M$ in a $\kappa$-basis of $L$ gives at most $O(k+1)$ matrices of the original contraction space over $\kappa$. One has rank at least $d/[L : \kappa]$, proving the claim.

Lift the coefficients of that contraction to $\mathcal O$ and take a square minor of the asserted rank with nonzero residue determinant. Its inverse has entries in $\mathcal O$. Thus there is an exact integral restriction from $B'$ to an identity on the first two sites of size given by (9). Since $\gamma=r$, (8) yields
$$
 e^{kr(P+Q-\delta)-O(\log(k+1))}
 \le F(B')=s^\alpha t^\beta F(B)
 \le s^\alpha t^\beta C^{-k} e^{k(\alpha P+\beta Q+r\delta)} F(T)^k.
$$
Here $\alpha Q+\beta P+\alpha P+\beta Q=r(P+Q)$. Taking roots, then $\delta\downarrow0$, proves $F(T)\ge C$.

Existence of (3) as a functional is the theorem of [Matrix-space prices](NonarchimedeanSlopes.md). On $E_{13}(d)$ its value is $d^\alpha$. One can take all weights zero, since the residue contraction space is the full $d$ by one matrix space and satisfies (7). Such presentations attain the infimum by Section 6 of that note. The analogous computation gives $d^\beta$ on $E_{23}(d)$.

## 6. Endpoints

For $\alpha=0$ one can perform arbitrary integral maps grouped on sites one and three at no cost. Indeed any such map is a finite sum of integral product maps, by expansion in matrix units. Supply an extra $E_{13}(d)$ indexing those terms and apply the maps conditioned on that label. This implements the sum by (5) at cost $d^\alpha=1$.

Apply integral invertible matrix reduction to the flattening in (4). A weighted shared diagonal with entries $t_i$ is interconvertible with $T$ by these grouped maps and maps at site two. Indeed on the grouped side one may send the surviving basis vectors to the pairs $(i,i)$ and recover them by projection. Additivity of $f$ on direct sums of scalars proves (4).

For existence, keep $r$ fixed and decrease $\alpha>0$ to zero with $\beta=r-\alpha$. The preceding two transformations for each fixed $T$ still work, with costs $d^\alpha$ for fixed, possibly different integers $d$. Thus the known functionals converge pointwise to (4). A pointwise limit retains the functional property. For a comparison take a finite witnessing menu and increase its charges and the target charge by the same arbitrarily small positive amount. This preserves the comparison and ensures the menu bounds for all sufficiently close functionals in the sequence. Pass to the limit, then remove the increase. Multiplicativity and normalization pass directly. The case $\beta=0$ follows by symmetry.

## 7. When the absolute value is trivial on the prime field

Suppose $r>0$ and $\gamma=r$. If the absolute value is trivial on the prime field, $f$ restricted to tensors over that field is an ordinary tensor spectral point by (5) and Section 2. In this paragraph we assume the rectangular asymptotic rank bound of Alman, Conner, Michałek and Vassilevska Williams, [The sharp universal exponent for asymptotic tensor rank](https://hexagonmath.org/2612.05793v1), in the form used in [Theorem 9 on the full edge](../TensorSpectralGeometry/Filtration.md). That theorem gives $\alpha+\beta=r$ on the prime field. Since all three identity edges and the shared diagonal are defined over the prime field, (1) holds and the classification applies over $K$.

These are informal proofs. Only Section 7 depends on the rectangular input. When the absolute value is nontrivial on the prime field, the argument of Section 7 does not apply. Sections 1–6 still classify the equality (1) in that case.
