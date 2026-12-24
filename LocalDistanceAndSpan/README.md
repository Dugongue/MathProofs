# Local distance fits with a specified differing bit

Suppose one tries to represent the distances between opposite answers by a sum of nonnegative products. What changes if each product has to name one input bit witnessing a difference wherever the product is positive?

With a small common downward shift, the answer is **real span program size**, even if a different fit is used on every polynomial sample and a fraction of the entries can be wrong. The direction in which each bit can be used matters. We prove that [on a subcube of CLIQUE](Clique.md) the ordinary shifted Hamming table has an exact polynomial fit, while local fits with prescribed directions fail at the critical error fraction. This holds for any prescribed set of sufficiently many one-direction edges, whatever their arrangement.

The same invariant describes [a family of algebras with a marked cohomology class](Cocycle.md). A pair of cubic border ranks completely classifies those marked algebras at fixed dimensions. Companion proofs give an [information formula for the cost of selecting a proof](Selection.md) and [a sharp bound on the number of equations needed to preserve feasibility](Equations.md). None of these results separates P from NP.

## The model

Take a Boolean function on a promise $A\subseteq\{0,1\}^n$, $n\ge1$. Write $X$ for yes words and $Y$ for no words. Fix a list $\mathcal L$ of allowed literals containing every $z_i$ and optionally any of the $\neg z_i$. A real span program has a nonzero target vector and finitely many vectors labelled by literals in the list. It accepts if the vectors whose labels are true span the target. Its size is the number of labelled vectors. Assume for every $y\in Y,x\in X$ that some allowed literal holds at $x$ and fails at $y$. This is automatic for a monotone function and also for the full list. Constant cases can be treated separately with constant outputs.

Put
$$
d_{\mathcal L}(y,x)=\sum_{\ell\in\mathcal L}(1-\ell(y))\ell(x).
$$
The full list gives Hamming distance. One direction only gives the number of bits present at $x$ and absent at $y$.

On a pair of nonempty multisets from $Y,X$, a fit consists of $r$ terms $u_j(y)v_j(x)$ with nonnegative real factors. Each term has a label $\ell_j\in\mathcal L$. Require $u_j(y)=0$ when $\ell_j(y)=1$ and $v_j(x)=0$ when $\ell_j(x)=0$. Indices denote occurrences, so repeated words may use different numbers. For a shift $\sigma>0$ a cell is good if
$$
\sum_{j=1}^r u_j(y)v_j(x)=d_{\mathcal L}(y,x)-\sigma .
$$
Only the equality may fail on a bad cell. The support rule applies everywhere.

**Theorem 1.** The following are equivalent for a family of these problems.

1. There are polynomial-size real span programs with the prescribed labels.
2. For polynomially bounded $r$ there is one exact global fit at each length, with some positive shift.
3. For polynomially bounded $r$, put $D=r+n+1$. Every pair of multisets of the size specified below admits a fit with bad fraction at most $1/(D-k)$, where $0\le k\le D/2$ is any fixed integer sequence of order $O(\log(n+2))$. The shift and every factor and label may be chosen anew on every pair.

These are nonuniform statements for sufficiently large lengths. No bound on the precision or magnitude of real coefficients is assumed. Good entries are exact. In particular the conclusion does not cover an additional small real tolerance on good entries.

The exact algebraic starting point is [Anna Gál's characterization of span program size](https://web.vu.lt/mif/s.jukna/boolean/Gal-span-programs.pdf). The shifted distance viewpoint comes from [Pavel Hrubeš, *On ε-sensitive monotone computations*](https://users.math.cas.cz/~hrubes/PDFs/Epsilon.pdf). We give the transformations and the local argument.

## From a span program to an exact nonnegative fit

For each yes word choose coefficients expressing the target $t$ as a sum of available vectors $w_j$, with unavailable coefficients zero. For each no word choose a linear functional $\phi_y$ annihilating its available vectors and taking value one at $t$. Pairing gives a sum equal to one on every pair,
$$
1=\sum_j a_j(y)b_j(x),\qquad a_j(y)=\phi_y(w_j).
$$
The factors have the required supports, but may have either sign. Rescale each pair inversely by a positive number so $|b_j|\le1$. For a label $\ell$ write $A=1-\ell(y)$ and $B=\ell(x)$. Choose a common positive $\sigma$ so small that $\sigma\sum_{j\,\mid\,\ell_j=\ell}|a_j(y)|\le A$ for each row and label. The condition at $A=0$ holds automatically. Suppressing the label restriction on the sums, write
$$
AB-\sigma\sum_j a_j b_j
=(A-\sigma\sum_j|a_j|)B
+\sigma\sum_j\big[a_j^+(B-b_j)+a_j^-(B+b_j)\big],
$$
where $a^+=\max(a,0)$ and $a^-=\max(-a,0)$. Every product is nonnegative and has the prescribed support. Summing over labels costs at most $|\mathcal L|+2s$ terms for size $s$. Restriction to samples is immediate.

## Recovering a weak test on a sample

Fix a fit as in part 3. For a row $y$ let $e_y$ be its bad fraction. Let $J$ be the set of two-direction bits and $q=|J|$. Put $p_{y,i}=1-2y_i$ on $J$ and $p_{y,i}=1-y_i$ elsewhere. Then
$$
d_{\mathcal L}(y,z)=q/2+p_y\cdot(z-\tfrac12\mathbf1_J).
$$
Every $1-\ell(y)$ is an affine function of $p_y$. Use the augmented rows
$$
a_y=(u(y),-p_y,1)\in\mathbb R^D.
$$
A good cell means $a_y\cdot(v(x),x-\tfrac12\mathbf1_J,\sigma-q/2)=0$. In order of increasing $e_y$ select each row independent of its predecessors. There are at most $D$ selections. For a threshold $t$ let $F(t)$ be the fraction of all rows of error at most $t$, and $G(t)$ the sum of selected errors at most $t$.

For the selected rows up to $t$, take their row indices as coordinates of a new span program. Use the target $\sigma\mathbf1$, and the following vectors with the indicated labels.

* For every allowed $\ell$, use $(1-\ell(y))_y$ with label $\ell$.
* For each $j$, use $(u_j(y))_y$ with label $\ell_j$.

For a nonempty prefix the program rejects every no word of that prefix, selected or otherwise. Indeed, expressing its augmented row in the selected basis induces a linear functional on the new coordinate space. Since the final entry is one, the coefficients of this relation sum to one. They reproduce every $1-\ell(y)$ as well as every $u_j(y)$. Consequently the functional takes value $\sigma$ on the target and zero on all vectors available at that no word. Every yes column good on the selected rows passes by giving coefficient one to all available literal vectors of the first kind and $-v_j(x)$ to the second kind. This test has advantage at least $F(t)-G(t)$, with advantage defined as the yes acceptance fraction minus the no acceptance fraction.

Suppose every advantage bound $F(t)-G(t)$ is less than $1/D$. The following argument gives a short list test instead. Remove the lowest $1/D$ mass of the empirical row error law, splitting an atom as needed. The remaining cumulative function $(F-1/D)_+$ is bounded by $G$. For the selected errors $e_i$ in order, allocate masses $w_i$ greedily up to $e_i$ until the total is $1-1/D$, possible since $G(1)$ suffices. Pad by zeros to $D$ entries. The allocated law has cumulative function $\min(G,1-1/D)$, so its first moment is no greater than that of the remaining empirical law. Thus
$$
\sum w_i^2\le\sum w_i e_i\le 1/(D-k).
$$
Using $1/(D-k)\le 1/D+2k/D^2$ and Cauchy–Schwarz gives
$$
\sum (w_i-1/D)^2\le(2k+2)/D^2,\qquad
\sum w_i(e_i-w_i)\le(2k+2)/D^2 .
$$
At most $8(k+1)$ weights differ from $1/D$ by at least $1/(2D)$. Of the rest, at most $2(k+1)$ have $e_i>4/D$, by the second inequality. Hence at least $D-10(k+1)$ actual independent rows have error at most $4/D$. Keep all selected rows with that property. The expected number of bad cells on them in a random yes column is at most four. At least half the yes mass has at most eight such cells.

For each such column delete its at most eight offending rows. The vector in its good-cell equation lies in a subspace of dimension at most $10(k+1)+8$. Its middle coordinates belong to a translate of the Boolean cube. An $a$-dimensional linear subspace contains at most $2^a$ such points since one can project injectively to $a$ coordinates. There are at most $(D+1)^8$ possible deletion sets. Thus half the yes mass lies on at most
$$
L=(D+1)^8\,2^{10(k+1)+8}
$$
words. Accept if the input satisfies every available literal of at least one listed word. This rejects every no word by the separation assumption. Its advantage is at least $1/2$. A conjunction of $j$ literals is a span program in $j$ independent directions targeting their sum. Disjunction is obtained by identifying the one-dimensional target lines of independent programs and retaining all other directions separately. This works because in a representation of the shared target at least one summand must supply a nonzero multiple of it.

Either way, there is a test of advantage at least $1/D$ and size at most
$$
S=2n+r+2nL .
$$

## Finite sampling with arbitrary real factors

All real programs with at most $S$ vectors may be written in dimension $S+1$ by taking the span of their vectors and target. Pad with zero vectors. For each fixed labelling, use $P=(S+1)^2$ real parameters for the square matrix including its target. All answers are determined by which of its square minors vanish, since membership is equality of two ranks. The number of minors is bounded by $H=4^{S+1}$ and their degrees by $S+1$.

There are at most $\binom{P+(S+1)H}{P}$ distinct zero patterns. Indeed for each realized support of nonvanishing minors take the product of its members. Evaluate these products at representative matrices in increasing support size. The evaluation matrix is triangular with nonzero diagonal by inclusion of supports. The products are independent in the space of polynomials of degree at most $(S+1)H$ in $P$ parameters. This proves the bound without discretizing coefficients.

Consequently choose
$$
B=1+\left\lceil\log_2\left((2n)^S\binom{P+(S+1)H}{P}\right)\right\rceil,
\qquad m=\left\lceil128D^2(B+1)\right\rceil .
$$
Both are polynomially bounded in $n,r,2^k$. Use $m$ occurrences per side in part 3. Given any laws on the two sides, some two samples simultaneously approximate all test acceptance rates on each side within $1/(4D)$. Indeed the failure probability is at most $4\cdot 2^B\exp(-m/(8D^2))$ by Hoeffding's inequality and a union bound. There is thus a test with true advantage at least $1/(2D)$.

Play the finite game of test truth tables against opposite pairs, with payoff $h(x)-h(y)$. The preceding statement applies to the marginals of any distribution on pairs. Minimax gives a mixture of tests with gap at least $1/(2D)$ on every pair. Some list of $O((n+1)D^2)$ independent draws approximates the mixture on every word within $1/(8D)$ by the same concentration argument. A single integer threshold on the number accepting separates the promise.

For completeness, thresholding these programs still gives a small span program. To demand at least $t$ successes, associate to test $j$ the vector $b_j=(1,j,\ldots,j^{t-1})$ and take outer target $(1,0,\ldots,0)$. Any $t$ of these vectors span it, and fewer cannot by Vandermonde independence including evaluation at zero. Replace the target of each inner test by $b_j$, embedding the remaining basis directions in private summands. A combination reaching the outer target must vanish in every private summand, so each test can contribute along $b_j$ only if it accepts. Conversely each accepting test can supply any multiple of its vector. The size is at most the sum of the sizes. This proves Theorem 1.

## Relation to ordinary Hamming distance

Equivalently one can keep the Hamming table. For every one-direction bit include its discarded reverse term $y_i(1-x_i)$ unchanged, outside the fitted sum. Adding those terms gives the shifted Hamming table on exactly the same good cells. They are fixed and do not count against $r$. Charging them as additional terms only makes the critical error requirement stricter. The requirement that each remaining product name an allowed difference is essential to the proof.

## Replacing a single bit by an entire local test

**Theorem 6.** Part 3 of Theorem 1 can be weakened as follows. For each term independently, require only that its column support and row support can be separated by some real span program of size at most $w$ over the allowed literals. It must accept the words with $v_j(x)\ne0$ and reject those with $u_j(y)\ne0$. Its answers elsewhere are free. A different program may be used for every term and sample. For polynomial $w$ the characterization still holds, at **the same denominator** $r+n+1-k$. Use the sample bound above with $S$ replaced by
$$
S'=2n+rw+2nL .
$$
In particular the single-length reconstruction has size polynomial in $n,r,w,2^k$.

**Proof.** Keep exactly the original augmented rows and the same greedy selections. In the prefix program allow the vector $(u_j(y))_y$ whenever its separating program accepts. Every no word in the prefix is still rejected, since each enabled vector of this kind has zero coordinate at that word as recovered by the basis relation. Every good yes column can still use all the vectors with nonzero coefficients.

To implement this rule, send the inner program's target to the desired outer vector and each complementary basis direction to a separate private space. A combination with zero private component can supply a nonzero multiple of the vector only if the inner target is available in the inner span. Conversely an accepting inner program supplies any multiple. Omit zero outer vectors. This costs at most $w$ vectors per term. The list case is unchanged and the counting argument applies directly to the composed programs, regardless of how the separators were chosen. In the other direction the exact construction uses only one literal per term. $\square$

**Consequence.** Suppose each product can choose a set of at most $b$ coordinates such that for every row and column in its two supports, some allowed literal on these coordinates holds at the column and fails at the row. The literal may depend on the pair. Take the OR over the at most $2^b$ column patterns of the conjunction of their true allowed literals on the chosen coordinates. This separates the supports, at cost at most $2b\,2^b$ vectors when both supports are nonempty. Products with empty support may be dropped. Thus even $b=O(\log n)$ gives the same characterization. Splitting each product into many separate products before applying Theorem 1 would have lost the stated error denominator.

More quantitatively, on the hard subcube of Section 2 of [the clique proof](Clique.md), use the sample size for $S'$ above. If every such sample admits this more permissive fit, then
$$
\log(n+r+2)+k+\log(w+1)=\Omega(t)
$$
by the same span lower bound. For sets of at most $b$ coordinates one may replace $\log(w+1)$ by $b+1$. In particular, when $t/\log v$ tends to infinity, polynomial rank and logarithmic $k$ force linear width in $t$ if all these tests pass. The sample size in this last quantitative statement depends on $w$ and can itself be exponential for large width.
