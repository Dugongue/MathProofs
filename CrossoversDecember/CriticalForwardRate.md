# The exact order of local error for critical forward rules

Consider a finite set $A$ with at least two states, a full-support distribution $p$, and a deterministic rule $F:A^d\to A$, $d\ge1$. Assume that applying $F$ to independent samples from $p$ preserves $p$. For each input position $i$ fix the other inputs independently with law $p$ to obtain a random unary map $f_i:A\to A$. On functions of unordered distinct pairs, extended by zero on the diagonal, put

$$
(Lh)(a,b)=\sum_i\mathbb E\,h(f_i(a),f_i(b)).
$$

Suppose the spectral radius of $L$ is at most one.

Give the Cayley tree of the free group on $s_1,\ldots,s_d$ independent uniform labels in $[0,1]$. Use the same translated function of the ball of radius $R$ at each vertex to produce states $X_g$ with marginal exactly $p$. Let $e_R$ be the infimum probability that $X_e\ne F(X_{s_1},\ldots,X_{s_d})$.

**Theorem.** For constants $c,C>0$ depending only on the finite data,

$$
\frac c{R+1}\le e_R\le\frac C{R+1}.
$$

The upper construction uses only the forward cone. The lower bound allows the entire ball. In addition there are a nonconstant binary function $u$ on $A$ and a fixed positive word $w$ such that every exact configuration satisfies $u(X_g)=u(X_{gw})$ for all $g$.

The upper bound allows nontrivial Jordan blocks at eigenvalue one. For example with uniform binary pairs, the rule $F((a,b),(c,d))=(a,a\oplus d)$ propagates a change of the first bit into both bits, and propagates changes of the second bit alone into that bit. More explicitly, on functions of the bitwise difference the nonzero differences $10,11,01$ map under the pair evolution to $11$, to the sum of $11$ and $01$, and to $01$, respectively. Thus the powers grow linearly. On all pairs there is at most one surviving first-bit discrepancy per generation and each such discrepancy adds at most one second-bit-only discrepancy, so the spectral radius is one.

## A binary observable on a cycle

Index columns by all nonconstant binary functions $u$ on $A$. The column of a nonnegative matrix $K$ gives the expected counts of nonconstant functions $u\circ f_i$, summed over $i$. Send each basis vector to the cut distance $|u(a)-u(b)|$ by a linear map $B$. Then $BK=LB$. Since $B$ kills no nonzero nonnegative vector, the Perron eigenvector shows $\rho(K)\le1$.

Write $v_u=\operatorname{Var}_p u>0$. We have $v^\top K\ge v^\top$. Indeed for $u(F)$ on independent inputs the sum of expected variances over one input with all others fixed dominates the total variance. To see this, expand in a product orthonormal basis consisting in each variable of the constant one and centered functions. The squared coefficient of each nonconstant term is counted once for every variable it uses. Equality holds only for an additive function. Therefore $\rho(K)=1$ by iteration. On the support of a nonnegative right eigenvector of eigenvalue one each variance inequality is equality, and all nonconstant transitions stay within that support.

A nonconstant binary additive function depends on just one coordinate, since two nonconstant summands already yield at least three distinct sums on a full product. Thus on this support each $u(F)$ equals a nonconstant binary test of one child. Following these transitions in a finite set gives a cycle of length $\ell$ and the asserted word $w$ of length $\ell$. For $k=\lfloor 2R/\ell\rfloor+1$, the tests at $e$ and $w^k$ are independent. Their disagreement has probability $2v_u$, and requires a rule error at one of the $k\ell$ steps. This proves the lower bound.

## A metric within the fibres of a quotient

Call an equivalence relation compatible if every unary map obtained by fixing the other arguments preserves it. Then $F$ descends to the quotient by changing one coordinate at a time. Take a minimal compatible relation strictly above equality, possibly the universal relation. Let $\pi:A\to A'$ denote its quotient. The quotient rule preserves the pushforward law $p'$, and its pair operator has radius at most one since pullback embeds that operator as a restriction of $L$.

On distinct pairs in the same fibre the operator $L_0$ uses only such pairs or coincidences, hence also has radius at most one. There is a function $h$ which is a genuine metric on each fibre and satisfies $L_0 h\le h$. Indeed for $b>1$ take

$$
h_b=\sum_{j\ge0} b^{-j}L_0^j\mathbf 1
$$

starting from discrete distance. These metrics satisfy $L_0h_b\le b h_b$ by the series, and the triangle inequalities follow by pullback. Normalize by the maximum and pass to a subsequential limit as $b$ decreases to one. The limit has maximum one. Its zero pairs within fibres form a compatible relation since every fixing of other inputs has positive probability and $L_0h\le h$. Minimality makes this relation equality. Rescale so $1\le h\le H$ on distinct pairs within fibres.

If independent input pairs have both marginals $p$ and agree after applying $\pi$, the expected distance after applying $F$ on both sides is at most the expected input distance, provided all pairs have the same law. Indeed switch one argument at a time, staying in one output fibre. Each switch sees independent fillers of law $p$, so the sum of the expected costs is the input expectation of $L_0h$.

## Lifting through a finite random environment

Induct on the alphabet size. For each $n\ge1$ we construct a forward factor of radius at most $(|A|-1)n$ with marginal $p$, error $O(1/n)$, and finite-valued input labels (of arbitrary prescribed probabilities generated from uniforms). Singletons are immediate.

Use this construction on the quotient, obtaining a process $Y$ with marginal $p'$ and error $\beta=O(1/n)$. Let $H_g$ record the entire finite labelled forward ball used to compute $Y_g$. Write $Y_g=y(H_g)$. The parent record is computed from the records of the children and a fresh label by truncation. At siblings the records are independent. We seek an extension whose state always projects to $Y$.

Consider the compact convex polytope of kernels $k_h$ giving a law on the fibre of $y(h)$ for each positive-probability record $h$, with unconditional mixture $p$. It is nonempty by taking $p$ conditioned on the fibre. We construct a continuous self-map.

Draw child records independently with their usual law, and child states independently conditional on their records according to the kernel. Form the parent record $H$ and candidate state $W$ by applying $F$ to the child states. The unconditional law of $W$ is $p$. Call a mismatch the event $\pi W\ne y(H)$, which depends on the records and fresh label alone and has probability $\beta$. For each quotient state $a$, the mass of mismatches leaving $a$ (with $\pi W=a$) equals the mass entering $a$ (with $y(H)=a$), since both quotient marginals equal $p'$.

On a match keep $W$. On a mismatch entering $a$ draw a fresh state from the distribution of $W$ on mismatches leaving $a$. Ignore zero-mass cases. The replaced mass in each fibre is exactly restored, so the output has marginal $p$ and projects to $y(H)$. Its conditional laws given $H$ give the new kernel. This map is continuous since all conditioning denominators used are fixed positive numbers and the input spaces are finite. By Brouwer choose a fixed kernel. Freeze also its mismatch replacement laws.

## Coupling successive depths

Independently at each vertex reserve fresh randomness for a sample $Z$ from the fixed kernel at its record, another sample for mismatch replacement and a uniform $U$. Use the same randomness at all stages. Start with $X^0=Z$. At stage $j\ge1$ use $q_j=2/(j+2)$. If $U\le q_j$ put $X^j=Z$. Otherwise apply the corrected operation above to the children's $X^{j-1}$. Every stage projects to $Y$ and has the fixed conditional kernel given the record, by induction, disjoint child subtrees and the fixed point property. Only finitely many random choices and threshold tests are needed up to stage $n$.

Let $a_j=\mathbb E h(X^j,X^{j-1})$, writing $H_*$ for the metric bound previously denoted by $H$. Put $q_0=1$. The consecutive reset decisions differ with probability $q_{j-1}-q_j$. When both stages reset the states agree. When neither resets, the mismatch event is the same at both stages, and replacement on that event makes the outputs equal. Thus the expected distance in this case is bounded by the unconditional comparison of the two raw candidates, since the reset uniform is independent and replacement only removes distance. Independent child pairs with common marginal $p$ give the bound $a_{j-1}$ by the metric inequality. Hence with $a_0=0$ as a convention,

$$
a_j\le (1-q_{j-1})a_{j-1}+H_*(q_{j-1}-q_j)
\le \frac{2H_*}{j+2},
$$

the last inequality by induction. To bound the rule error of $X^n$ compare with $X^{n+1}$, obtaining $a_{n+1}+q_{n+1}+\beta=O(1/n)$. The output $X^n$ adds at most $n$ to the quotient radius, proving the induction. Taking $n=\lfloor R/(|A|-1)\rfloor$ for sufficiently large $R$ finishes the proof.
