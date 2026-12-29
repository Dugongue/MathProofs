# Archimedean box spectra from exact finite simulations

Here we study an **archimedean variant** of the weighted comparison in the anonymous project *gln*. The original [scalar hypotheses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Scalars.lean) require a nonarchimedean comparison absolute value. In particular, its normed-domain instance uses the norm for height and the trivial absolute value for comparison. We instead allow the usual modulus as the comparison absolute value, raised to any exponent $0<\alpha\le1$. We retain an arbitrary height.

**Result.** The archimedean spectra depend only on exact finite box simulations, tensor products, direct sums and scalar prices. In particular they are independent of height, even over the integers. The proof handles complete experiments with doubly exponentially many coordinates. The crucial point is that a tiny uniform error in an answer table of small multilinear rank has an exact realization by a shared diagonal with a controlled number of tiny weights.

The definitions extended here are [images](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean), [hulls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean), [asymptotic comparisons](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean).

## 1. The finite characterization

Let $O\subseteq\mathbb C$ be a unital subring, $K$ its fraction field and $h$ any ring seminorm on $O$ with $h(1)\le1$. Write $|\cdot|$ for ordinary modulus. Use $d\ge2$ finite labelled sites, finite tensors and grouped tensor products, denoted by juxtaposition. Direct sums use disjoint labels at every site. The size-$m$ shared diagonal $\Delta_m$ is the direct sum of $m$ unit scalars.

An experiment chooses a partition of the sites into groups, retaining at each group the tuple of its site labels. It asks a finite list of joint questions. Each group selects a subset of its labels depending on the local question. The answer vector has the sum of the tensor entries in each resulting box. Additional empty groups may apply zero-one masks. This is the finite-sample formulation after aggregation by joint labels, as in [Integral box spectra, Section 1](IntegralBoxSpectra.md).

Say $T$ is **simulated by** $Q$ if every answer of $T$ is also an answer of $Q$ in the same experiment. For each partition into nonempty groups it suffices to use one complete answer table of $T$. The local questions are all subsets of the corresponding label sets, the joint list is their full Cartesian product, and each subset selects itself. Any other answer is obtained by local relabellings, selecting joint questions and applying the same empty-group masks on both sides.

Simulation is preserved by tensoring with any common factor. Enlarge each local question by the local label of the factor, simulate simultaneously, and sum over its labels against the factor entries. It also persists upon adding a common direct summand, by taking the disjoint union of the local selections in the two blocks.

On tensors over $O$, write $(T,x)\preceq\mathcal B$ if a fixed finite subcollection of the charged tensors $\mathcal B$ has the following property. For every $\epsilon>0$, all sufficiently large integers $N$ and all $0\le k\le N$, each answer $S$ of $T^k$ admits at most $e^{\epsilon N}$ answers $R_j$ in the same experiment from products of $k$ members of the subcollection with total charges $y_j$, satisfying
$$
 |\phi S|^\alpha\le\max_j e^{kx+\epsilon N-y_j}|\phi R_j|^\alpha
 \qquad(\phi\text{ over }O,\ \sum_i h(\phi_i)\le e^N).
 \tag{1}
$$
The pairing is row times column, and the empty maximum is zero. This maximum form is equivalent to the strict threshold definition by taking the infimum over thresholds. An archimedean functional $F$ is nonnegative, multiplicative, one at the unit and satisfies
$$
 (T,x)\preceq\mathcal B,\qquad F(Q)\le e^y\ \ ((Q,y)\in\mathcal B)
 \quad\Longrightarrow\quad F(T)\le e^x.
 \tag{2}
$$

**Theorem.** Every such $F$ has $F(\Delta_m)=m^r$ for some $r\ge\alpha$. For each $r\ge\alpha$, the functionals with this exponent are exactly the restrictions of $f^r$ for nonnegative functions $f$ on tensors over $K$ satisfying

* multiplicativity under grouped product and additivity under direct sum,
* $f(c)=|c|^p$ on scalars, where $p=\alpha/r$,
* $f(T)\le f(Q)$ whenever $T$ is simulated by $Q$.

The extension to $K$ is unique. In particular only the parameter $0<p\le1$ matters for the normalized functions $f$.

## 2. Necessity

Exact simulation gives comparison at equal charges, by persistence under products. The zero tensor compares to the unit at arbitrarily low charges. Powers of a nonzero scalar and powers of the unit have the same answers up to the obvious factor, giving the scalar rule $F(c)=|c|^\alpha$ by comparing both ways. Thus $F$ extends uniquely to $K$ by homogeneity, and simulation monotonicity persists by clearing common denominators. Comparing powers of diagonals by selection between consecutive powers of two gives the exponent $r=\log_2 F(\Delta_2)$. Since $\Delta_m$ simulates the scalar $m$ by folding, $r\ge\alpha$.

For ordinary sums we have
$$
 F\left(\sum_{i=1}^l T_i\right)\le l^r\max_i F(T_i).
 \tag{3}
$$
Take a common denominator, and assume the right side positive, the other case following since any entry can be selected. Use competitors $T_i\Delta_l$ all charged the logarithm of the right side. At power $k$ group the words in the sum by the counts of each letter. Within a group, the common diagonal labels of size $l^k$ index the words. Permuting the factor coordinates according to that label and ignoring unused labels gives each group's entire sum as one answer. The number of groups is polynomial in $k$. Thus summing the answers satisfies (1) by the ordinary triangle inequality with the tolerance there, and (2) proves (3).

Now take the $k$-th power of $T\oplus Q$ and group its direct summands by the number of copies of $T$. Put
$$
 c_j=\binom kj F(T)^{j/r} F(Q)^{(k-j)/r}.
$$
Selection gives $F(T\oplus Q)^{k/r}\ge\max_j c_j$, and (3) applied to the groups with zero padding gives an upper bound of $(k+1)\max_j c_j$. Taking roots and applying the binomial theorem establishes direct-sum additivity for $f=F^{1/r}$.

## 3. A finite table with small entries

Let $Z$ be a table on a finite Cartesian product of $g$ index sets over $K$. Suppose for each factor there is a space $V_i$ of functions of that index, spanned by zero-one functions, with dimension at most $m\ge1$, and
$$
 Z\in\bigotimes_{i=1}^g V_i,\qquad \|Z\|_\infty\le\eta
$$
in entrywise modulus.

**Table lemma.** $Z$ is a sum of at most $P_g(m)$ products of zero-one functions, each product multiplied by a scalar in $K$ of modulus at most $\eta$. Here $P_g$ is a polynomial independent of the sizes of the index sets.

Discard the immediate zero case. Choose a basis of zero-one functions in each space. For dimension $t$, choose $t$ indices maximizing the modulus of the evaluation determinant. This nonzero integer has absolute value $D\le t!$. Every evaluation row is a combination of the chosen rows with coefficients of modulus at most one, by determinant replacement. Each coefficient function on the full index set is therefore of the form $n(x)/D$ with $n(x)$ integral and $|n(x)|\le D$. Using binary digits separately for its two signs, it is a sum of at most $2(1+\log_2 D)$ zero-one functions with scalar coefficients of modulus at most one.

Interpolate in all factors simultaneously. There are at most $m^g$ nodal entries of $Z$, each multiplying a product of the corresponding coefficient functions. Expanding as just described gives the assertion, for instance with $P_g(m)=m^g[2(1+m^2)]^g$. $\square$

A sum of this kind is an answer of the shared diagonal with these scalar weights. Each term uses its own joint diagonal label and each group tests its own zero-one function for that label. For a diagonal with $l$ weights of modulus at most $\eta$, the normalized value $f$ under the theorem's three finite rules is at most $l\eta^p$.

## 4. Removing the height constraint with a uniform error

Let $\mathbb L$ denote $\mathbb R$ if $O\subseteq\mathbb R$ and $\mathbb C$ otherwise. In both cases $K$ is dense in $\mathbb L$. Suppose $(T,x)\preceq\mathcal B$ with fixed finite witnessing list. Fix any $D>0$. There is an integer $C\ge1$ such that for $N=Ck$, every fixed $0<\epsilon\le1/C$, and all sufficiently large $k$, every answer $S$ of $T^k$ admits
$$
 S=\sum_{j=1}^m c_j R_j+Z,\qquad
 m\le e^{\epsilon Ck},\qquad
 |c_j|\le 2b_j,\qquad
 \|Z\|_\infty\le e^{-Dk},
 \qquad b_j=e^{(kx+\epsilon Ck-y_j)/\alpha},
 \tag{4}
$$
over $K$, with the competitors from (1). The bound is uniform in the experiment.

In fact the entries of $S,R_j$ are bounded in modulus by $e^{Ak}$ for a fixed $A$, by the entrywise absolute sums of the original tensors. Increasing $A$ if necessary also gives $b_j\le e^{Ak}$ for $\epsilon C\le1$. We claim that for all rows $\phi$ over $\mathbb L$,
$$
 |\phi S|\le \max_j b_j|\phi R_j|+e^{-(D+1)k}\|\phi\|_1 .
 \tag{5}
$$
Assume $\|\phi\|_1=1$. The vector of its $m+1$ pairings is a convex combination of the evaluation vectors at individual coordinates multiplied by scalars of modulus one. By real Carathéodory it has such an expression using at most $2(m+1)+1$ terms. Thus we may replace $\phi$ by a row supported on that many coordinates with $\ell^1$ norm at most one, without changing those pairings.

Take an integer $M=\lceil e^{Bk}\rceil$ with $B>2A+D+4$. Multiply the sparse row by $M$ and round its entries in the real basis $1$, or in the real basis $1,u$ for a fixed nonreal $u\in O$ in the complex case. Use integer coordinates, so the resulting row is over $O$. Its total height is $O((m+1)M)$ with constants depending only on the basis and its heights. Choose $C>B+3$ and use $m\le e^k$. Then this height is at most $e^{Ck}$ for large $k$. Dividing back by $M$, the total rounding error in $\ell^1$ is $O((m+1)/M)$. Thus (1) on the rounded row, after taking the $\alpha$-th root and dividing by $M$, gives (5), since the total error is at most $O((m+1)e^{2Ak}/M)$.

By finite-dimensional convex separation, (5) says that $S$ lies in the sum of the two compact convex sets
$$
 \left\{\sum_j z_jR_j : \sum_j |z_j|/b_j\le1\right\},\qquad
 \left\{Z : \|Z\|_\infty\le e^{-(D+1)k}\right\}
$$
over $\mathbb L$. Indeed their support functions add to the right side of (5) on the real part of any row pairing. Approximate each $z_j$ by an element $c_j$ of $K$ sufficiently closely to get (4), using the extra factor two and the available error margin. This proves the claim.

## 5. Exact simulation at powers

Suppose $f$ satisfies the three finite rules. Put $F=f^r$ and assume $F(Q)\le e^y$ on the competitors in (2). We prove $F(T)\le e^x$.

At power $k$ apply Section 4 to the complete answer table of each partition of the sites. For one partition use (4), writing $Q_j$ for the competitor product giving $R_j$. Both $S$ and all $R_j$ belong to a tensor product of spaces spanned locally by zero-one functions. For each tensor these local functions are the indicators of selection of each individual grouped label as the question varies. The total number at any group, over all these tensors, is at most $(m+1)L^k$ with $L$ fixed by the shapes in the finite list and $T$. Since $m\le e^k$, the table lemma therefore realizes $Z$ with at most $e^{Hk}$ diagonal weights of modulus at most $e^{-Dk}$, for some fixed $H$ independent of $D,C,\epsilon$.

Use the direct sum of this diagonal and all $c_j Q_j$ for this partition. By taking the local selections independently inside the separate blocks, its answer is exactly $S$. Now take a further direct sum over all partitions, using empty selections on unused blocks. The resulting tensor simulates $T^k$ by Section 1. The number $P$ of partitions is fixed. Consequently
$$
 \begin{aligned}
 f(T)^k
 &\le P\left(2^p e^{\epsilon Ck} e^{(kx+\epsilon Ck)/r}
                    + e^{(H-pD)k}\right).
 \end{aligned}
$$
Here $|c_j|^p f(Q_j)\le2^p e^{(kx+\epsilon Ck)/r}$ follows from the definition of $b_j$ and the competitor bounds.

Choose $D$ with $H-pD<x/r$, then fix $C$ from Section 4. Take $k$-th roots and let $\epsilon$ decrease to zero. This gives $f(T)\le e^{x/r}$ and proves the theorem. $\square$

## 6. Continuity and an example

In each fixed shape
$$
 |f(T)-f(Q)|\le\sum_i |T_i-Q_i|^p.
$$
Indeed an ordinary sum is simulated by the direct sum, and each entry can be isolated as a zero-padded scalar summand. Thus the extension to the closure $\mathbb L$ is unique and continuous. It satisfies the three finite rules. To see simulation monotonicity, fix the zero-one choices witnessing the finitely many complete-table identities for a pair of tensors over $\mathbb L$. Those identities are homogeneous linear equations with integer coefficients in the two tensors. Solutions over $K$ are dense in their solution space over $\mathbb L$ by elimination. Apply continuity. This proves that restriction induces a bijection from the spectrum over $\mathbb L$ to that over $K$.

At $p=1$ the sum of the moduli of the entries is one example. Exact simulation persists under powers, and merging all sites sees subset sums of entries. The maximum modulus of a subset sum is within a universal constant factor of the sum of the moduli, by choosing entries in one of four closed quadrants with the largest mass and projecting onto its bisector. Taking roots proves monotonicity. Thus the archimedean comparison is nonvacuous even at its smallest diagonal exponent. These are informal proofs about the stated variant.
