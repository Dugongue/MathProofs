# Exact score distributions and a sharp agreement threshold for Laplacian Bell games

Let \(G=(V,E)\) be a connected loopless graph with \(n\ge2\), positive integer edge weights \(w_e\), total weight \(W\), and weighted Laplacian \(L\). For deterministic sign assignments \(a,b\in\{-1,1\}^{V}\), use the integer score \(s(a,b)=a^\top Lb/4\). Let \(c(a)\) be the weight of the cut specified by \(a\), \(C=\max_a c(a)\), and \(\lambda\) the minimum weight of a nontrivial edge cut.

**Theorem.** For each integer \(j\) with \(0\le j<\lceil\lambda/2\rceil\), the ordered pairs of score \(C-j\) are exactly \((a,a)\) with \(c(a)=C-j\). The threshold is sharp for each integer \(\lambda\ge1\), even among arbitrarily large connected simple unweighted graphs with linearly many edges when \(\lambda\) is fixed.

For every fixed \(c_0\), if \(|E|\le c_0n\), the entire histogram
\[
 H_s=\#\{(a,b):s(a,b)=s\},\qquad -W\le s\le W ,
\]
can be computed deterministically in
\[
 (n+W)^{O_{c_0}(1)}\,2^{O_{c_0}(n(\log\log n)^2/\sqrt{\log n})}
\]
bit operations and \((n+W)^{O_{c_0}(1)}\) bits of space. In particular the unweighted algorithm is subexponential in the number of vertices. The complexity bound uses the shared-linear-summary counting routine in OpenAI’s October 25, 2026 manuscript, released October 26. [OpenAI, “A fast counting algorithm via shared linear summaries” and “Choosing the parameters”](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026/build/main_full_version.tex) · [Release history](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/history.md)

## Where the two sign assignments must agree

Put \(T=\{v:a_v\ne b_v\}\) and \(u=(a-b)/2\). The energy \(u^\top Lu\) has three types of edge contributions. Edges crossing from \(T\) to its complement contribute their weight. Edges within \(T\) contribute four times their weight precisely when \(a\) cuts them. All remaining edges contribute zero. Since \(a^\top La=4c(a)\), polarization gives the exact identity
\[
 2(C-s(a,b))=(C-c(a))+(C-c(b))
       +w(\partial T)+4c_{G[T]}(a).
\]
Every term is nonnegative, and a repeated maximum cut realizes score \(C\). If \(T\) is nonempty and proper, its boundary contributes at least \(\lambda\). If \(T=V\), then \(b=-a\) and the score is \(-c(a)\le0\). A singleton cut shows \(C\ge\lambda\), so every score in the claimed band is positive. Thus \(T=\varnothing\) throughout the band, yielding the stated bijection. For an individual threshold with deficit \(j\), the same identity localizes every possible disagreement to a set of boundary weight at most \(2j\).

**Examples attaining the first excluded score.** For \(\lambda\ge1\), join any number of copies of \(K_{\lambda+1}\) at one common vertex; all other vertices are distinct. A nontrivial cut splits at least one block, so its weight is at least \(\lambda\), attained by a nonshared singleton. Choose balanced cuts in every block, orienting them to agree at the shared vertex. This attains the global maximum \(C\) since each block contributes its own maximum. To obtain \(b\), flip one nonshared majority-side vertex of \(a\) in a single block, selecting a majority vertex of either side when tied. Such balanced cuts can be chosen with the designated nonshared vertex in the chosen side. For odd block size the cut stays maximum; for even block size it loses one edge. The disagreement singleton costs \(\lambda\) boundary edges and has no internal cut. Hence \(s(a,b)=C-\lceil\lambda/2\rceil\) with \(a\ne b\). All repeated cuts of that score still occur, so the two histogram coefficients actually differ there. The block graphs have \(1+t\lambda\) vertices and \(t\lambda(\lambda+1)/2\) edges with \(t\) blocks.

## Counting the full histogram

Choose \(B=2^{2n}+1\). For edge \(e=\{u,v\}\) set \(\sigma_e=(a_u-a_v)(b_u-b_v)/4\in\{-1,0,1\}\). On the four incident Boolean coordinate bits use the local factor \(B^{w_e(1+\sigma_e)}\). Its unique multilinear interpolation has degree at most four, integer coefficients, and at most sixteen terms. For instance it can be obtained by summing each truth-table entry times the multilinear indicator of that row. Consequently the desired factor sum equals
\[
 Z=\sum_{a,b}\prod_{e} B^{w_e(1+\sigma_e)}
   =\sum_{s=-W}^{W} H_s B^{W+s}.
\]
Each coefficient is at most \(2^{2n}<B\). Reading the base-\(B\) digits of one integer recovers the histogram without a carry. Its bit length is \(O((W+1)n)\). This transfer exploits the source routine's allowance for general rational polynomial factors, so no output bits or edge-counting circuit are appended to the \(2n\) assignment variables.

**Scope and incidence preprocessing.** Branch on the two signs of every vertex of degree greater than \(\lceil\log_2(2n)\rceil^2\), using unweighted incidence degree here. There are at most \(2c_0n/\lceil\log_2(2n)\rceil^2\) such vertices. After conditioning, each remaining variable occurs in at most that polylogarithmic cap of edge factors. Each scope has size at most four. Keep one singleton factor identically one per free variable, with its indicated scope, to ensure at least one listed incidence per free variable. Constants may be pulled out. The number \(N\) of free bits satisfies \(N=\Theta(n)\) for all sufficiently large \(n\); finitely many smaller sizes can be enumerated directly. The total degree of the product in separate incidence variables is at most \(4|E|=O_{c_0}(N)\), since the padding factors have degree zero.

**Running time.** Apply the source’s Proposition “Common counting routine” with these factors over \(\mathbb Q\). For completeness, its layout replaces incidence coordinates by degree-\(R\) polynomial rows, which return the original coordinate at zero. The Boolean sum of the resulting product has degree at most \(dR\) if the separated product degree is \(d\). At \(Q\) interpolation sites the routine determines Taylor coefficients using fixed shared measurements and groupwise enumeration. The correction subset size is at most \(\lfloor dR/Q\rfloor\). Its three exponential costs, after taking logarithms, are bounded by a constant times
\[
 N\left[\frac RQ\log\!\frac{2Q}{R}
            +\tau\log(2D+1)+\frac1r\right]
\]
when \(d=O(N)\). The parameter lemma chooses \(r\) of order \(\sqrt{\log N}/(\log\log N)^2\), \(Q\) of order \(\log N/\log\log N\), and \(R\) of order \(\sqrt{\log N}\), with \(\tau=1/(r\lceil\log_2N\rceil)\) and \(D=r^{2Q}\). Its incidence and scope requirements hold after branching and padding. The expression is \(O_{c_0}(N(\log\log N)^2/\sqrt{\log N})\). The \(2^{O_{c_0}(n/\log^2 n)}\) branches preserve this exponent. Their assignment sets are disjoint, so their integer sums add directly.

**Bit arithmetic.** Each local table entry has \(O(n(w_e+1))\) bits. After the four-bit interpolation, the sum of the absolute coefficients of a local factor is at most a constant times \(B^{2w_e}\). The source's layout rows share denominator \(d_0=(R-1)!\,Q!\), with cleared coefficients of polynomial bit length. Their substituted Taylor coefficients at the prescribed integer nodes likewise have polynomial bit length. Multiplying at most \(4|E|\) coordinate entries over a common denominator \(d_0^{4|E|}\), and multiplying the local table norms, therefore costs only polynomially many bits per resulting coefficient: the logarithm of the table-norm product is \(O(nW+|E|)\). Expansion of the bounded-degree factors and Taylor products adds at most \(O(|E|\log(\operatorname{poly}(n)))\) to the logarithmic norm beyond the substituted-entry heights. Group sums, products of at most \(r\) group sums and the streaming accumulators add polynomially many bits, since the number of summands has polynomial logarithm and every group product uses each local factor once. The final Hermite system has polynomial dimension and integer entries of polynomial bit length. Fraction-free elimination has polynomial bit cost by determinant bounds. The source retains polynomially many numbers at once. This proves the stated bit-time and space bounds, including base conversion.

**Output-size limit.** Arbitrary binary-encoded weights need a dependence on output size. Take a star with edge weights \(1,2,\ldots,2^{n-2}\) in powers-of-two order. Repeated assignments realize every cut weight from zero to \(2^{n-1}-1\), by choosing each leaf independently relative to the center. Even listing just the nonzero score bins takes exponential time in \(n\). The algorithm above gives a pseudo-polynomial bound in total edge weight; it computes the classical score histogram and makes no assertion about a quantum optimum or proof-certificate degree.

The deficit identity and agreement band were additionally checked by exact enumeration on all 771 connected labeled simple graphs with 2 through 5 vertices, covering 755,472 ordered sign pairs. The general results and the algorithm transfer are written proofs.


## A counting corollary for row-sparse permanents

Fix an integer \(d\ge2\). For every \(n\times n\) zero-one matrix with at most \(d\) ones in each row, the integer permanent can be computed deterministically in \(n^{O_d(1)}2^{O_d(n(\log\log n)^2/\sqrt{\log n})}\) bit operations and \(n^{O_d(1)}\) bits of space, for sufficiently large \(n\). Columns can have arbitrary degrees. The matrix may be given densely or by lists of distinct column indices per row in binary. Reading either representation takes polynomial time. If the row bound is zero or one, checking for one permitted column per row and distinctness of these columns suffices.

Order the permitted columns of each row. Declare \(b=\lceil\log_2 d\rceil\) Boolean variables per row to encode a zero-based index into its list, for \(N=bn\) declared variables. A clause forbidding one prescribed assignment to \(b\) bits is the disjunction of the \(b\) literals false on that assignment. Use one such clause per invalid row index. For each pair of rows and each column occurring in both lists, forbid the unique assignment to their \(2b\) bits that selects that column twice. An empty row permits an immediate output of zero. For all other rows a satisfying assignment selects exactly one permitted column and all \(n\) selected columns differ. It therefore specifies a permutation. Conversely every permutation supported on the ones specifies a unique satisfying assignment, because row lists have distinct entries and each index has a unique fixed-width encoding. The count equals the permanent.

The resulting formula has width at most \(2b\) and \(M\le n2^b+d\binom n2\) clauses, with no auxiliary variables. Apply the manuscript's fixed-width counting theorem, whose quantitative interpolation bound on \(N\) variables is \((N+M)^{O_k(1)}2^{O_k(N(\log\log N)^2/\sqrt{\log N})}\) bit operations and \((N+M)^{O_k(1)}\) bits of space for fixed width \(k\ge2\). Setting \(k=2b\) gives the asserted bound. Its polynomial dependence on \(M\) accommodates high-degree columns. The permanent itself is at most \(d^n\), with \(O_d(n)\) output bits. The fixed-\(d\) assumption keeps both the clause width and the factor between \(N\) and \(n\) bounded. [OpenAI, fixed-width counting theorem and Proposition in “Returning to a general formula”](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026/build/main_full_version.tex)
