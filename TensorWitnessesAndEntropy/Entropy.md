# Noninteractive tests for stabilizer indices and comparison

Use base-two entropy. We use Goldreich, Sahai and Vadhan, [Can Statistical Zero Knowledge Be Made Non-Interactive?](https://eccc.weizmann.ac.il//eccc-reports/1999/TR99-013/), specifically the inclusion of Entropy Approximation in NISZK with the high entropy case positive. Every gap below is inverse polynomial with a specified lower bound. Independent repetition, adding entropies, allows a unit margin on each side of a rounded integer threshold.

## 1. Total languages over arbitrary explicit finite fields

Use a dense three-tensor $X$ in named spaces over $k=\mathbb F_q$ with either independent general linear or independent special linear changes. Write $G$ for the acting group and $H_X$ for the actual stabilizer.

On concise inputs first use the ordinary group $H_X^+$ and let $K_i$ be its kernel on site $i$. Put
$$
             D_X=(K_1K_2K_3)\cap G,\qquad
             b_X=[H_X:D_X].
$$
On nonconcise inputs take the action on the minimal supports, allowing unrestricted determinants on the sites with positive slack. Define $D_X$ to be the preimage in the actual stabilizer of the corresponding subgroup there. Set $b_X=1$ for the zero tensor. This uses the same quotient as the [three-adjoint ambiguity bound](../TensorAmbiguityAndWidths/Dimension.md).

**Theorem.** For any fixed polynomial cap on an input integer $B\ge1$ the following are NISZK languages, for either action.
$$
           b_X\le B,\qquad
           b_X b_Y\, 2^{[X\simeq Y]}\le B .
$$
In the second test the inputs have the same field and format. Reject invalid encodings or out-of-range thresholds. There is no promise of small stabilizers, small index, smoothness or known order. A threshold with an inverse-polynomial relative gap also works at exponential scale.

### Computing the normalizing factors

Compute $d_X=|D_X|$ in randomized polynomial time with arbitrarily small failure probability. On concise inputs, $K_i$ is the unit group of the opposite pair adjoint algebra. Use the three oriented pairs cyclically. Their product map has kernel given by the centroid units. Indeed the two induced actions at each vertex have to be mutual inverses. Equating the outgoing operator with the incoming partner leaves one operator on each vertex, all three insertions giving the same tensor. Conversely any such invertible triple cancels at every vertex. The kernel size is the centroid unit count. These algebras are given by linear equations. For any of them with radical $J$ and semisimple quotient $\prod M_a(\mathbb F_{q^d})$ the unit count is
$$
                    q^{\dim J}\prod |\mathrm{GL}_a(q^d)|.
$$
Use the finite algebra algorithms in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), with independent restarts and a polynomial clock.

Divide the ordinary product order by the size of its image on the required determinant coordinates. The radical units act unipotently. On the successive radical layers of each module, a simple matrix factor contributes its determinant norm raised to its natural module multiplicity, with the inverse on the partner. Norms are onto $k^\times$. Thus the size of the image is the size of an integer matrix image modulo $q-1$, obtained by Smith reduction without finding a field generator. For a support of dimension $a$ and slack $s>0$ the number of full extensions per site is $q^{as}|\mathrm{GL}_s(q)|$ in the ordinary case and this divided by $q-1$ in the special-linear case. Apply this also to the normalizing subgroup. This proves the claimed computation. The quotient index need never be computed.

### Entropy proof

For one tensor output an independent uniform translate of $X$ and a uniform integer in $[d_X]$. Its entropy is
$$
                         \log |G|-\log b_X .
$$
For two tensors take independent uniform translates, apply a fair swap **without recording the swap**, and append independent uniforms in $[d_X]$ and $[d_Y]$ in fixed order. If the tensors are inequivalent the two possible product supports are disjoint. Otherwise the two distributions are identical. The entropy is exactly
$$
               \log(2|G|^2)-\log\left(b_X b_Y 2^{[X\simeq Y]}\right).
$$
The gap between thresholds $B$ and $B+1$ is $\log(1+1/B)$. Use the midpoint between the two entropy levels. Thus in particular **nonisomorphism together with $b_X=b_Y=1$** is an unconditional NISZK language.

All these are ordinary polynomial-size Boolean sampling circuits. Keep the random tape of the preliminary order algorithm as a separate output header of fixed length. Its entropy is known. Conditional on correct calculations the above formulas hold. If the remaining output length is $m$, error probability $\epsilon$ on these calculations changes conditional entropy by at most $\epsilon m$, using fixed-length outputs even on timeout. This uses no assumption that an FUP computation can be sampled. Use a polynomial clock first for the individual Las Vegas procedures, then repeat a polynomial number of times. Orbit sampling uses uniform independent ordered bases, selecting each successive vector outside the span via echelon completion. For a special linear group divide one column by the determinant, giving equal fibers. For a range of size $R$, reducing $\lceil\log R\rceil+l$ bits modulo $R$ incurs variation at most $2^{-l}$. Choose $l$ polynomial so that the sum of variation errors $\rho$ satisfies $\rho m+H_2(\rho)$ below one tenth of the gap. This entropy bound follows by a coupling and its mismatch bit. Integer thresholds can be placed by comparing powers of integers after repetition. The reduction is deterministic.

### A list version and an ordinary certificate for the other side

For a list of $m$ tensors on one format, shuffle by a uniform element of a generated permutation group $P\le S_m$ after taking independent translates. Let $K\le P$ preserve the unknown isomorphism colors. Using the appended uniforms as before gives entropy
$$
             m\log|G|+\log|P|-\log\left(|K|\prod_i b_{X_i}\right).
$$
Indeed the distinct cosets give disjoint product supports of equal size. This is the [permuted list argument](../OrbitIndicesAndBoundedAmbiguity/Index.md) with an explicitly normalized residual statistic. Thus the total predicate $|K|\prod b_{X_i}\le B$ is in NISZK for polynomial $B$. This includes both preceding languages.

It is also in coNP. For the opposite test guess a polynomial number of permutations in $K$, checking membership in $P$ by a permutation group algorithm and color preservation with actual tensor comparisons, and compute the order of their generated subgroup by permutation group algorithms. A generating set of $K$ of size at most $\log_2|P|$ exists by successive strict enlargement. For each $i$ guess at most $B+1$ actual stabilizer matrices in distinct cosets of $D_{X_i}$. Verify distinctness by the following membership test on their quotients. Require that the product of three pair units give the specified maps on the supports. The record in [the three-adjoint verifier](../TensorAmbiguityAndWidths/Dimension.md) can identify more maps than a single coset, so use a direct test.

Write the outgoing operator at vertex $i$ as $a_i$ and its transferred incoming partner at vertex $i+1$ as $b_{i+1}$. For the specified maps $g_i$ solve the linear equations for transfer and $a_i=g_i b_i$. The solution space $W$ is a right module over the centroid $Z$, by composing with the vertexwise centroid maps. Indeed for a transferred pair of a solution, moving the additional centroid map across first gives the same result as applying it on the partner side, since all centroid operators commute with the pair algebra. If $(a,b)$ is invertible and $(a',b')$ any solution, then $z_i=a_i^{-1}a'_i=b_i^{-1}b'_i$ lies in both incident algebras. It commutes with $b_i$ since the two algebras commute, so also $z_i=b'_i b_i^{-1}$. This last order is the one required by the reversed multiplication on the partner. Hence the $z_i$ form a centroid element, and the invertible tuple identifies $W$ with $Z$. Conversely if $W$ is freely generated over $Z$ by one tuple, check that generator for invertibility. All generators differ by a unit, so this test is exact. To find one, use commutativity of the centroid for concise tensors, obtained by moving two insertions independently to the other two slots. Decompose $Z$ modulo its radical into fields and require $\dim_k W=\dim_k Z$ and one-dimensional top on each field. Lift the sum of generators of these tops. Nakayama and equality of dimensions give freeness. The algebra and field coordinates have polynomially verified arithmetic transcripts as in the same reference. Check the determinant constraints separately on $g$. For slack sites use the induced maps on supports.

Finally multiply the subgroup order and the certified coset list lengths, accepting if the result exceeds $B$. These are all lower bounds. Conversely full generating sets and lists truncated at $B+1$ suffice. Thus on polynomial thresholds the two simultaneous upper bounds are $\mathsf{NISZK}\cap\mathsf{coNP}$.

## 2. Random marks can remove all index data

Choose a polynomial-length random tape $R$ and construct two marked structures $X_R,Y_R$ under the same efficiently sampled group, keeping $R$ as an entropy header. Marked equivalence must imply unmarked equivalence. On unmarked yes inputs require
$$
                  \Pr_R[X_R\simeq Y_R]\ge\delta
$$
for a specified inverse-polynomial $\delta$. Suppose available positive integers $d_{i,R}$ are at most the corresponding marked stabilizer orders $h_{i,R}$. On unmarked no inputs assume
$$
     \tfrac12\,\mathbb E_R\left[\log(h_{0,R}/d_{0,R})+
                          \log(h_{1,R}/d_{1,R})\right]\le\delta/4 .
$$
The integers may be computed by the same bounded-error convention as above. Then unmarked comparison on this promise belongs to **coNISZK**.

Indeed conditional on the tape, sample a fair mixture of the two uniform marked orbits without revealing the chosen side. Independently output a fair bit $i$ and a uniform integer in $[d_{i,R}]$. The conditional entropy is
$$
        2+\log|G|-\tfrac12\sum_i\log(h_{i,R}/d_{i,R})
                    -[X_R\simeq Y_R].
$$
Average over the header. On negatives the loss is at most $\delta/4$. On positives it is at least $\delta$. Two-sided log errors at most $\delta/8$ in the estimates are harmless. This is a single entropy comparison, without an oracle for the marked decisions.

For example let a transported set of marks have size $m$, and let a normal subgroup of the stabilizer of computable order $d$ fix the marks. Let $P$ be the quotient. Sample two marks independently and uniformly. If $P$ acts freely with at most $1/\delta$ orbits, each marked order is $d$ and two marks on comparable objects match with probability at least $\delta$. The number of orbits is not needed. Even if the action is not free, it suffices on both sides that
$$
 \frac{|P|}{m}\ge 2\delta,\qquad
 \sum_{1\ne u\in P}\frac{|\operatorname{Fix}(u)|}{m}\le\delta/4,\qquad
 0<\delta\le1/2 .
$$
The sum equals the expected excess of the point stabilizer order over one, hence bounds its expected binary logarithm. At least $1-\delta/4$ of the marks are free points, each with orbit fraction at least $2\delta$. This proves both requirements. Marks may have exponential cardinality provided that encoding, transport, sampling and the entropy calculations are efficient.

### A concrete tensor family

For concise tensors with an injective first pencil take as marks all nonzero vectors on its label space of dimension $r$. For $d$ use the order of the kernel on that space, a single pair algebra unit count with the same determinant correction. Then $P$ is the actual projected linear group. This proves coNISZK whenever it acts freely off zero with polynomially many orbits, over arbitrary finite fields. The near-free criterion also applies with $|\operatorname{Fix}(u)|=q^{\dim\ker(u-I)}-1$. The proof does not need an embedded field structure or generators of $P$.

There is also a graph application with exponentially many marks. Take colored graphs with distinguished two- or three-element cells and arbitrary additional vertices. Suppose fixing every point of those cells kills the automorphism group. Mark an ordering on each cell. The action on markings is free, and if the number of marking orbits is polynomial the test applies with marked order one. Colors can be removed by attaching to every original vertex three pendant paths of lengths $1,2,3+i$ for nonnegative color number $i$. The original vertices are exactly those of degree at least three and all paths are rigid from their initial vertex. The [incidence construction](../TensorWitnessOrbits/Incidence.md) then gives the same upper bound for the resulting tensor comparison pairs over a fixed field, in the model frames with both determinant lifts. One may simply sample the recovered graphs on this image. The numerical condition permits exponential symmetry, for example many twin pairs with only logarithmically many cells individually distinguished by attachments. An extra rigid component of a separate color is allowed.

## 3. Using the connected group

[Connected orders](Connected.md) gives a second normalizing factor with an explicit local hypothesis. One may use $d_X=|H_X^\circ(k)|$ for the reduced connected geometric stabilizer, replacing $b_X$ by the rational component index. Thus the same NISZK thresholds apply on that domain. They include the case of a single rationally fixed component and arbitrarily many moving geometric components. In the marker construction one may use the connected orders of the **marked** objects. In particular it suffices that the marked stabilizers are smooth with one rationally fixed component and that a noticeable fraction of the markings match on equivalent inputs.

The threshold with $B=1$ in Section 1 accepts a conjunction. Dropping the two index conditions from this language would require an additional argument. Nothing here supplies a general noninteractive proof for nonisomorphism at unknown, unrestricted indices.
