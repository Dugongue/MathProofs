# Audit of the proposed NP-hardness proof for complex tensor border rank

**Verdict, December 13, 2026.** I find the central theorem correct as stated for explicitly encoded integer order-three tensors with a variable threshold. I found no mathematical gap in the limiting argument. I also derived a [direct polynomial proof](PolynomialProof.md) of the lower bound. It avoids the use of limits or schemes and lowers the auxiliary degree required for this reduction. This is an internal audit. External validation and priority are separate questions.

**Material examined.** The original [Border.md](Border.md) has SHA-256 `0827175a12cb3e77fd300f15b60b6c276e580d4f6c7ad42bbba1f65ad06dd567`. The included copies of the original proof and its supporting notes match the publication manifest. The primary question here concerns complex border rank. This report does not certify the separate finite-characteristic generalization, circuit lower bound, or every assertion about cactus rank.

## 1. What the reduction must achieve

For each simple graph $G$ on $m\ge1$ explicitly given vertices it must output $T_G,r$ without using a coloring. A yes instance needs a sum of $r$ simple tensors, or a limiting representation. A no instance must exclude **every** complex limit of sums of $r$ terms. Excluding ordinary decompositions alone would be insufficient. The outcome is
$$
 G\text{ is 3-colorable}\quad\Longleftrightarrow\quad
 \underline R_{\mathbb C}(T_G)\le r .
$$
Yes instances in fact have ordinary rational rank exactly $r$. This is a polynomial many-one reduction from [graph 3-colorability](https://doi.org/10.1016/0304-3975(76)90059-1) in the classical bit model.

## 2. Attempts to break the construction

| Possible defect | Audit finding |
|---|---|
| A dummy lets an uncolorable graph through | A full clique contains one selector. Its adjacency rule excludes every dummy in the chosen copy. The genuine-color exclusions then enforce precisely the edges of $G$. |
| A single coloring gives too few independent witnesses | With each choice of selector, color the active copy and vary one inactive dummy at a time. These give $6m$ independent difference directions. The two baselines are independent modulo these directions by their two selector entries. Thus the quotient dimension is exactly $6m+2$, regardless of the number of colorings. |
| The construction silently requires solving the graph | All output slices use individual edges, within-part coordinate differences, and one reference vector. A coloring is used only in the proof of completeness. |
| The scalar equation removes an unintended dimension | For arbitrary $v$ and $q$ with equal part sums, one recovers $u$ and uniquely $c=\sum v+(k+1)\sum q/(2k)$. There is no other restriction. The reference vector of common sum two keeps the basis integral. |
| Ordered edges introduce a factor-of-two error | Expanding $2ke-(k+1)\sum q_i$ gives $2kc-(k+1)\sum u_i+2\sum v_{ij}$ with the last sum over unordered edges. On a normalized clique of size $s$ the result is $(s-2)(s-k)$. |
| A complex point at infinity evades the Boolean chart | A symmetric rank-one matrix is a scalar multiple of $zz^{\mathsf t}$, with transpose and no conjugation. The diagonal relations imply $z_i^2=z_0z_i$. At $z_0=0$ every coordinate vanishes, impossible projectively. At $z_0=1$ all entries are bits. |
| An affine solution at a different support size survives | Nonedges force clique support. Since $k=2m+1\ge3$, the two allowed sizes $2,k$ are distinct. Every edge and every full clique satisfies the part constraints. |
| The rank-one squares span too little of the slice space | Edge squares form a basis of $\ker q$. Each full clique maps to its indicator times the nonzero scalar $2-k$. The preceding quotient basis proves spanning over $\mathbb Q$. |
| Input size is understated | With $b$ original edges the compatibility graph has $32m^2-2m-6b$ edges. Hence $N=8m+3$ and $r=32m^2+4m+2-6b$. The dense array has $O(m^4)$ entries of $O(\log(m+1))$ bits. An ordinary explicit vertex list or adjacency matrix suffices. |

The count of compatibility edges follows from $2(16\binom m2-3b)$ within the two copies, $16m^2$ across them and $14m$ incident to the selectors. A cubic input convention is covered by zero padding and projection, both of which act separately on the three factors. Padding does not establish a claim for concise cubic tensors.

## 3. The hardest point of the original proof

**Why the third dimension matters.** Suppose $T_l\to T_G$ through ordinary ranks at most $r$. The matrix whose columns are the vectorized slices has an invertible $r$-row submatrix at the limit. That submatrix stays invertible nearby. Consequently each large $l$ has $r$ independent slices. In any decomposition with at most $r$ terms the first two factors supply at most $r$ rank-one matrices spanning a space containing all these slices. Equality of dimensions forces exactly $r$ such matrices and equality of spaces. In particular the matrices themselves belong to the nearby slice space. This is the step that would fail with slack in the threshold.

**Why diverging coefficients are harmless.** Let $F_l$ denote the matrix of vectorized slices and $P$ select the fixed pivot rows. Each $X_l$ in the slice span obeys
$$
 X_l=F_l(PF_l)^{-1}P X_l
$$
in vectorized coordinates. Every convergent sequence of such vectors therefore has its limit in the target span. This includes normalized differences, regardless of the size of the original factors or the cancellation in their sum. Projectivize and extract a simultaneous convergent subsequence of the finite list of rank-one matrices. The rank-one matrix variety is closed in projective space by its minors.

**Why even high-order collisions are impossible.** If two limits agree, normalize both sequences at their nonzero $(0,0)$ entry. Write $H_l$ for their nonzero difference divided by its Frobenius norm. A subsequence tends to a unit vector $H$ in the target space, with $H_{00}=0$. The identity for quadratic minors in the original proof gives $df_M(H)=0$ at the common limit $M$. The normalization uses a positive real scalar and is legitimate over the complex vector space.

There is a direct coordinate check. Write $M_{i0}=M_{0i}=b_i\in\{0,1\}$ for $i>0$. Differentiate $M_{00}M_{ii}-M_{i0}M_{0i}=0$. Since $H$ itself lies in the target linear space,
$$
 0=H_{ii}-b_i(H_{i0}+H_{0i})=(1-2b_i)H_{i0}.
$$
Thus all first-row and first-column components vanish. Differentiating $M_{00}M_{ij}-M_{i0}M_{0j}=0$ now forces $H_{ij}=0$ throughout. This contradicts the unit norm. Only the limit and the limiting difference obey the target symmetry relations. The nearby decomposition matrices may be entirely nonsymmetric. There is no assumption that a first derivative of either individual path is nonzero.

**Why the count suffices.** The limits can become linearly dependent. The proof only needs $r$ *distinct* projective points. On a no instance there are exactly $r-(6m+2)$, so the contradiction holds. The standard slice-space interpretation appears in [Landsberg, Proposition 5.1.2.1](https://people.tamu.edu/~jml/simonsclass.pdf#page=119). For the usual complex closure comparison the original argument uses [Chevalley’s theorem](https://stacks.math.columbia.edu/tag/054K) and Euclidean density of a nonempty Zariski open in an irreducible complex variety. The second proof works directly for both closures.

### Falsification control

A line through $E_{00}$ in the direction $E_{01}+E_{10}$ has only one projective rank-one point. The determinant in coordinates $s,t$ on this pencil is $-t^2$. Nevertheless the tensor with these two slices has border rank two. Indeed the first slice and
$$
 \frac{(e_0+\epsilon e_1)(e_0+\epsilon e_1)^{\mathsf t}-E_{00}}{\epsilon}
$$
belong to a space spanned by two rank-one matrices for $\epsilon\ne0$, and the second slice tends to the required direction. This is a counterexample to the argument if one deletes the tangent check. The Boolean derivative in the actual construction excludes exactly this behavior.

## 4. Second proof and its independence

The [second proof](PolynomialProof.md) uses the same graph and the same output slices. It independently tests the implication from border rank to a condition on those slices. It develops the idea in [Cactus.md](Cactus.md) directly for ordinary complex border rank.

Form $X_T(t)=\sum t_i T_i$. The dimension $h_T(d)$ of the degree-$d$ quotient by its two-by-two minors is at least $r$ on the entire border-rank-at-most-$r$ locus. This follows by evaluations dual to independent third factors, perturbation for dependent factors, and closed matrix rank conditions. On a no instance a descending calculation on clique supports gives $h_T(m+1)=|E|<r$. The calculation is in the original graded quotient, so nilpotent structure cannot be lost by taking a set of zeros. The proof uses no smoothness or compactness. Its test matrix may be enormous. The polynomial-time claim concerns production of the tensor alone.

## 5. Numerical and decoding checks

The main theorem requires no approximation estimate. I also checked the constants used in [Robust.md](Robust.md) because a claimed uniform gap provides another way to challenge degenerations.

* In the specified basis the coefficient of each edge is its entry, the within-part coefficients are nonreference $q_i$, and the final coefficient is half the sum on the two selector coordinates. This gives the inverse bound $\|\alpha\|_\infty\le N\|T\alpha\|_\infty$.
* For $\delta=1/(10^5N^6)$ a perturbation of size $\delta$ costs at most $N^3\delta$ times the original matrix norm. Entry-equality errors are at most $4N^3\delta\le\eta=1/(1000N^3)$ times the new matrix norm.
* Picking a maximum coordinate of each factor and using approximate symmetry gives pivot magnitude at least $1-3\eta$. After normalizing the pivot, Boolean rounding gives errors $12\eta$ and $14\eta$ in the factors. The matrix is within $40\eta$ of the target space. An integral residual with coefficient norm at most $4N^3$ then has magnitude at most $0.16$, hence vanishes.
* If two points round to the same bits, the diagonal difference after pivot normalization has coefficient within $26\eta$ of $1$ or $-1$. The full matrix difference of maximum norm $D$ satisfies $D\le26\eta D$, forcing equality of the two points. This step uses the homogeneous error bound on **differences**.
* The norm bound $\|T\|_F\le N^3$ gives a relative distance gap of at least $1/(10^5N^9)$. This is a distance guarantee. It does not imply a constant-factor inapproximability result for the integer-valued rank.
* The decoding argument in [Decoding.md](Decoding.md) follows from distinct rounding and the edge shortfall. One must be given the summands, with small residual in their sum. A yes/no answer alone gives no factors. The stated bit complexity applies to explicitly encoded rational complex parts.

I found no defect in these auxiliary estimates.

## 6. Reproducible attempts at falsification

Run `python -B Audit.py` from the extracted directory with Python 3.10 or newer and assertions enabled. The script checks the hash of the original slice generator before importing it. Its independent routines reconstruct the forbidden pairs, check colorability via independent sets, perform modular elimination, build raw polynomial tests and audit tangent dimensions. The [recorded output](Log.txt) is included.

| Test | Result |
|---|---|
| All labelled simple graphs on one through five vertices | 1,099 tested. The independent-set test and active-copy test agreed on 1,032 yes and 67 no cases. |
| Actual tensors for $K_4$ and $K_4$ with one edge deleted | All 1,171,875 partial transversals per graph enumerated, including the empty choice. Both tensors have independent slices. |
| $K_4$ | Format $35\times35\times494$. Exactly 468 projective rank-one points, a deficit of 26. All 468 normalized full Segre tangent spaces intersect the slice span trivially. |
| $K_4$ with an edge deleted | Format $35\times35\times500$. The 474 edge points and 1,128 full-clique points span all 500 dimensions. Ten full-clique tangent spaces checked here. |
| Raw polynomial test | 1,032 smaller matrix sections with singleton parts, covering all graphs on three and five labels. All quotient dimensions matched the predicted edge count plus one for a full clique. The actual one-vertex selector example gave $h(2)=54$ modulo the test prime, above $r=38$. |
| Tangent-line control | The pencil with one double point gave $h(d)=2$ for every tested $2\le d\le9$. It was correctly allowed by the test. |

For the tangent computation the script appends to the published slice basis all $2(N-1)$ natural infinitesimal changes of the left and right factors, fixing their zeroth coordinates. It verifies full combined rank modulo $1{,}000{,}003$. A nonzero modular minor is nonzero over the rationals and the complex numbers. This implication is one-way. A modular rank defect alone would not certify a complex rank defect.

For the $K_4$ degree-five calculation the unreduced coefficient matrix would have 250,160,254,344 columns. The check uses the proof's support reduction and enumerates all 136,800 clique supports, verifying the diagonal coefficient on each by direct substitution. Only 468 survive. This is a compressed check of the argument, not a raw matrix computation at that scale. Neither this example nor the smaller tests replace the all-graph proof.

## 7. Literature and scope

[Bläser, Ikenmeyer, Lysikov, Pandey and Schreyer, Section 1](https://arxiv.org/pdf/1911.02534#page=2) distinguish the complexity of border rank from their hardness results for other orbit closures. [Bläser's 2023 Simons presentation, page 23](https://simons.berkeley.edu/sites/default/files/2023-05/meta-complexity-23.pdf#page=23) explicitly identifies the missing hardness result. [Ikenmeyer's IPAM presentation, page 21](https://helper.ipam.ucla.edu/publications/tmws4/tmws4_16687.pdf#page=21) asks about polynomial-time decidability. NP-hardness implies a polynomial-time decision procedure would give $\mathrm P=\mathrm{NP}$. It does not settle that class separation.

I checked for nearby or equivalent results using tensor border rank, unit-tensor orbit closure, decision complexity, NP-hardness, approximation and matrix completion as search terms, including searches aimed at arXiv, ECCC and Hexagon. [Bläser, Ikenmeyer, Jindal and Lysikov](https://eccc.weizmann.ac.il/report/2018/064/) prove hardness for border **completion** rank of matrices of linear forms. General tensor orbit closure hardness also does not by itself give hardness for the special unit-tensor family. I found no earlier proof of this exact decision theorem in those searches. Index coverage and different terminology limit that finding.

The audited claim concerns decision with a variable threshold, arbitrary complex decompositions, and three tensor factors. It does not establish NP membership, NP-completeness, a constant relative gap in rank, or hardness for each fixed threshold. Symmetric slices do not impose three-way symmetry. The proof requires neither a recent unverified preprint nor a complexity separation hypothesis.

**Recommendation.** Use the direct polynomial argument as a self-contained second proof in any submission. Retain the geometric argument to explain the role of reducedness. State priority cautiously and seek independent review of the exact reduction and the graded quotient argument.
