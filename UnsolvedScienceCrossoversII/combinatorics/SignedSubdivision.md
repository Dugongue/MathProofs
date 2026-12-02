# Exact signed spectral minimax on subdivided bipartite multigraph cores

Fix integers $2\le a\le b$, multiplicity $\mu\ge1$, and $c\ge2\mu b$. Start with the complete bipartite core $K_{a,b}$ with $\mu$ parallel copies of each edge. Subdivide every copy once, attach $c-2\mu b$ leaves to each vertex in the first part, and attach $c-2\mu a$ leaves to each vertex in the second part. Denote the resulting connected simple graph by $G$ and give its edges arbitrary signs. For a signed adjacency matrix write $\rho$ for its spectral radius.

## 1. Exact minimax for two through four core rows

For $a\in\{2,3,4\}$, the minimum over all signings is
$$
\min\rho(G)^2=c-\frac{\mu(a+b)}2+
\sqrt{\frac{\mu^2(b-a)^2}{4}+\delta},
$$
where $\delta=0$ if $\mu$ is even. For odd $\mu$ the exact table is
$$
\begin{array}{c|cccc}
 & b\equiv0\pmod4 & b\equiv1\pmod4 & b\equiv2\pmod4 & b\equiv3\pmod4\\ \hline
 a=2 & b & b+1 & b & b+1\\
 a=3 & b & b+2 & b+2 & b+1\\
 a=4 & b & b+3 & b+2 & b+1 .
\end{array}
$$
All upper bounds follow from explicit signings.

**Reduction to a rectangular integer matrix.** Put the $a+b$ core vertices on one side of the bipartition of $G$ and the subdividers and pendant leaves on the other. If $B$ is the signed rectangular incidence block, the squared nonzero adjacency eigenvalues are the positive eigenvalues of $BB^\mathsf{T}$. In the local matching-spectral equality construction the corresponding unsigned Gram matrix is $cI-L(H)$ for the core $H$. The signed extension is
$$
BB^\mathsf{T}=
\begin{pmatrix}
(c-\mu b)I_a&S\\
S^\mathsf{T}&(c-\mu a)I_b
\end{pmatrix}.
$$
Its diagonals follow from the number of incident half-edges and leaves. The $(i,j)$ entry of $S$ is the sum of the $\mu$ products of the two half-edge signs for that pair. Each entry independently ranges over $-\mu,-\mu+2,\ldots,\mu$. The singular vector coordinates of $S$ decompose $BB^\mathsf{T}$ into $2$-square blocks with these two diagonal scalars and a singular value off the diagonal, together with the surplus constant diagonal coordinates. The largest eigenvalue is the expression above with $\delta=\|S\|_{\mathrm{op}}^2$. This includes $S=0$ and proves the even-$\mu$ case exactly.

**Lower bounds in odd multiplicity.** Each entry of $S$ is odd, giving $\delta\ge b$ by a row norm. If any entry has magnitude at least three, the bound strengthens to $b+8$. We may therefore use only $\{\pm1\}$ entries when proving the table. Write $Q=SS^\mathsf{T}$. Its diagonal is $b$. For even $b$, if two rows have nonzero dot product that entry has magnitude at least two, giving $\delta\ge b+2$ by that $2$-square principal block. For $b\equiv2\pmod4$, any three rows include two whose numbers of negative signs have the same parity. Their Hamming distance is even, so their dot product equals $b$ modulo four and is nonzero. For $a=2$ the general row bound suffices.

For odd $b$ each off-diagonal dot product is odd, so $\delta\ge b+1$. If $b\equiv1\pmod4$ and some dot product has magnitude at least three, we obtain $b+3$ directly. Otherwise every pairwise dot product is $\pm1$. Its sign is positive exactly when the two row parities agree, since the dot product is $b$ minus twice their Hamming distance. Switching the row signs by those parities makes all off-diagonal coordinates of $Q$ positive. This gives $\delta=b+a-1$, which establishes the remaining lower bounds for $a\le4$.

**Attainment.** Use the first $a$ rows of the explicit $4$-square Hadamard matrix
$$
H=
\begin{pmatrix}
1&1&1&1\\
1&1&-1&-1\\
1&-1&1&-1\\
1&-1&-1&1
\end{pmatrix}.
$$
For $b=4h+r$, concatenate $h$ copies. At $r=0$ stop. At $r=1$ append the all-ones column. At $r=2$ append the all-ones column and one column splitting the rows as evenly as possible between the two signs. These two columns contribute a Gram block $2J$ on each sign class and zero cross-entries. This gives $b$ for $a=2$ and $b+2$ for $a=3,4$. At $r=3$ append three columns of $H$ restricted to the $a$ rows. This leaves $Q=(b+1)I-vv^\mathsf{T}$ for the fourth column $v$, with top eigenvalue $b+1$. Finally each $\pm1$ entry is realized by choosing the appropriate majority among the $\mu$ path sign products, independently for each core pair. $\square$

## 2. Threshold rigidity and gap in every size

For odd $\mu$, the lower bound $\delta\ge b$ at even $b$ is attained exactly when there is a partial Hadamard matrix of $a$ rows and $b$ columns. Every attaining $S$ is itself such a matrix. If this bound is unattainable, $\delta\ge b+2$.

For odd $b$, the lower bound $\delta\ge b+1$ is attained exactly when there is a partial Hadamard matrix of $a$ rows and $b+1$ columns. Every attaining $S$ is obtained by deleting one column of such a matrix. When $a=b$, all attaining matrices arise by deleting one row and one column of a Hadamard matrix of order $b+1$. If the bound is unattainable, $\delta\ge b+2$, strengthening to $\delta\ge b+3$ when $b\equiv3\pmod4$. In particular the thresholds are explicitly attainable for all $a\le b$ when $b$ is a power of two in the even case or one less than a power of two in the odd case.

**Proof.** The diagonal bound excludes any entry of magnitude at least three at threshold. When $b$ is even, $\delta=b$ forces $Q=bI$ since $Q\le bI$, both sides have the same diagonal, and a positive semidefinite matrix with zero diagonal vanishes. Conversely this row-orthogonality gives the threshold. The lower bound from a nonzero even dot product gives the gap.

For odd $b$, attainment forces $(b+1)I-Q$ to be positive semidefinite with diagonal one. Its $2$-square principal minors bound the off-diagonal magnitudes by one, so their odd values are exactly $\pm1$. Represent it as a Gram matrix of unit vectors. Every pair has inner product of absolute value one, so they are collinear and the matrix equals $vv^\mathsf{T}$ for a sign vector $v$. Appending this column to $S$ gives a partial Hadamard matrix. Conversely removing a column from a partial Hadamard matrix gives $Q=(b+1)I-vv^\mathsf{T}$ and top eigenvalue $b+1$ because $a\ge2$. For $a=b$, normalize the $b$ orthogonal rows of length $b+1$. The projection onto their orthogonal complement has rank one and diagonal $1/(b+1)$, as each entry of the original normalized rows has squared magnitude $1/(b+1)$. A spanning unit vector of the complement therefore has every coordinate of magnitude $1/\sqrt{b+1}$, giving the final Hadamard row after scaling.

To prove the gap, suppose every dot product has absolute value one, since a larger product already gives $b+3$. If every triangle in the complete graph of dots has negative product, switching by the signs relative to the first row makes all off-diagonal dots $-1$. This includes $a=2$, with no triangle condition needed. Then the row-completion criterion holds. Otherwise a triangle has positive product and can be switched to all positive signs. Its three-row principal Gram block has top eigenvalue $b+2$. When $b\equiv3\pmod4$, the sign of a unit-magnitude dot is negative exactly when the row parities agree. Thus the all-unit case always has negative triangle products, so an unattainable threshold requires some dot product of magnitude at least three. The explicit powers-of-two cases follow from the recursion $H_{2m}=\left(\begin{smallmatrix}H_m&H_m\\H_m&-H_m\end{smallmatrix}\right)$ starting at $H_1=[1]$. $\square$

## Scope and sources

These are complete written proofs. The signed minimax question and degree-two path families come from ARXC-30055. The local matching-spectral construction supplies the core degrees and complementary Gram diagonals. Signed subdivision through incidence matrices has prior literature. The results here concern exact minimization over all sign choices with arbitrary bundle multiplicity and the specified leaf pattern. Threshold classification in all dimensions leaves the value above the gap open outside the explicitly solved cases. Priority is unverified.

- [ARXC-30055 signed-spectrum minimax submission](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/ARXC-30055/noeloo6-sparsest-symmetry-and-cycle-minimax.json)
- [Belardo, Cioabă, Koolen and Wang, §3.4](https://arxiv.org/abs/1907.04349)
- [Local sharp matching-spectral construction](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/KenWuCrossovers/MatchingCycleRankExtrema.md)
- [Spectra of subdivisions of signed graphs, signed R-graphs and related products](https://research.matf.bg.ac.rs/handle/123456789/1388?mode=simple)
