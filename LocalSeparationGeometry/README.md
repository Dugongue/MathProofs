# A sharp corruption threshold for local separation by Hamming distance

Take two clouds of Boolean points, one accepted and one rejected. Subtract the same tiny positive amount from every distance between the clouds. How many nonnegative coordinates are needed to reproduce the resulting table, if each small sample can use its own coordinates and some entries may be wrong?

There is a transition at constant one. With the normalization below, the endpoint still characterizes polynomial-size Boolean circuits. Every larger fixed constant admits **all** Boolean families. At the endpoint the usual guarantee of a positive classification advantage by deleting erroneous rows disappears. The proof recovers it by showing that a nearly saturated collection of independent rows forces many columns very close to a small union of low-dimensional subspaces.

This gives a sufficient geometric criterion for separating P from NP. The criterion measures nonuniform circuits. We do not establish that an NP language violates the test. Two companion results concern [the placement of the point clouds](Clouds.md) and [negative literals in proofs of clique existence](Clique.md).

## 1. The test

Let $f$ be Boolean on $n\ge 1$ bits. Take any two nonempty multisets $Y$ of rejecting inputs and $X$ of accepting inputs. Count occurrences, including repetitions. Write
$$
M(y,x)=d_H(y,x)-2^{-b},\qquad D=r+n+1
$$
for integers $r,b\ge 1$. A fit assigns nonnegative vectors $u_y,v_x$ of length $r$ to the sampled occurrences. Coordinates are **arbitrary reals** in $[0,2^b]$. Put
$$
T=4(b+D),\qquad Q=10DT.
$$
The error fraction is the proportion of cells with $|u_y\cdot v_x-M(y,x)|>2^{-Q}$. A bad cell is unrestricted apart from the factor bounds. We allow new factors on every sample and never use the identities of bad cells as part of a classifier.

Let $\rho_f(r,b)$ be the supremum over all sample pairs of the minimum error fraction. Set it to zero for constant functions. The bound on coordinates can equivalently be imposed on the products of the two column maxima for each term, requiring each such product to be at most $2^{2b}$. Balance the two maxima by inverse rescaling and discard zero terms. This permits bad cells with exponentially large errors.

**Theorem 1.** For any fixed $0\le c\le 1$ a family $(f_n)$ belongs to $\mathrm P/\mathrm{poly}$ exactly when some polynomially bounded $r(n),b(n)$ satisfy
$$
\rho_{f_n}(r,b)\le \frac cD
$$
for all sufficiently large $n$. At $c=1$ the conclusion still holds if the right side is replaced by $1/(D-k)$ for any nonnegative integer $k=O(\log(n+2))$ with $2k\le D$. Only samples of a specified polynomial size are needed in the converse. The conclusions are unchanged if good cells must instead be exact or if coordinates must also be multiples of $2^{-b}$.

For every fixed $c>1$ the test with bound $c/D$ holds for **every** Boolean family with common polynomial budgets. In fact for the budgets in Section 5 the error is at most $1/(D-Cn)$ for an absolute constant $C$ and all sufficiently large $n$.

The claims about shifted distance build on [Pavel Hrubeš, *On ε-sensitive monotone computations*](https://users.math.cas.cz/~hrubes/PDFs/Epsilon.pdf). The exact global shifted matrix is his construction. A related question about witnessing large nonnegative rank by small submatrices is treated in [*Hard Submatrices for Non-Negative Rank and Communication Complexity*](https://doi.org/10.4230/LIPIcs.CCC.2024.13). Here we change the factors from sample to sample and allow erroneous entries.

## 2. A circuit gives an exact fit

Use a fan-in-two Boolean circuit with $s$ gates in topological order, making the output a final gate by adding an identity if needed. For a wire $g$ let $d_g(y,x)$ be the indicator that its two evaluations differ. For a gate with predecessors $a,b'$ the matrix
$$
d_a+d_{b'}-d_g
$$
is nonnegative and has at most four row types, distinguished by the two predecessor bits at $y$. Thus it is a sum of at most four nonnegative rank-one terms, using the row indicators and the corresponding rows. Repetition of a predecessor allows unary gates. Constants have zero mismatch.

Give gate $i$ weight $4^{-i}$ and each input weight one. At each nonoutput node subtract from its weight the weights of gates using it, counted with multiplicity. The residual is nonnegative because $2\sum_{j>i}4^{-j}<4^{-i}$, also for inputs at level zero. Sum the gate matrices with their weights and add each nonoutput mismatch with its residual weight. Each mismatch uses at most two row types. Cancellation gives
$$
d_H(y,x)-4^{-s}d_{\rm out}(y,x).
$$
The last mismatch is one across opposite answers. For $b\ge 2s$ add the constant $4^{-s}-2^{-b}$ if necessary. All terms even have dyadic precision $2^{-b}$ and bounded magnitude, placing the scalar weight on the indicator side. At most $6s+2n+1$ terms suffice. Padding by zeros is harmless.

## 3. Extracting a classifier even at the endpoint

Suppose a sample admits a fit with error at most $1/(D-k)$, where $0\le k\le D/2$. We construct a short classifier whose acceptance rate on $X$ exceeds its acceptance rate on $Y$ by at least $1/D$. The description length will be polynomial in $n,r,b$ and $2^k$.

For each row let $e_y$ be its original error fraction. Round each coordinate of $u_y$ down to the mesh $2^{-Q}$, writing $\bar u_y$ for the result. Put
$$
a_y=(\bar u_y,y,1),\qquad
q(z,v)=(v,2z-\mathbf1,-|z|+2^{-b}),\qquad
\tau=2^{-T},\quad \delta=2^{-Q+T}.
$$
Here $|z|$ is Hamming weight. All $a_y$ and all $q(z,v)$ for $v\in[0,2^b]^r$ have Euclidean norm at most $R=2^{T/2}$, by bounding the norm by the sum of absolute coordinates. On a good cell,
$$
|a_y\cdot q(x,v_x)|\le (1+r2^b)2^{-Q}\le\delta.
$$
In order of increasing $e_y$, select a row whenever its distance to the span of the previously selected rows exceeds $\tau$. There are at most $D$ selected rows. Let $F(t)$ be the fraction of all rows with $e_y\le t$, and let $G(t)$ be the sum of the selected errors up to $t$.

We record a stability estimate. For any subsequence of the selected rows in selection order, if $|a_y\cdot q|\le\delta$ throughout that subsequence, then the projection of $q$ onto its span has norm at most $\delta(1+R/\tau)^D\le 2^{-Q+T+2DT}=:\xi$. Indeed each new row adds an orthogonal component of norm greater than $\tau$, even after earlier rows are skipped. If the previous projection has norm $A$, the coefficient along the new unit direction is bounded by $(\delta+RA)/\tau$. Starting at zero, the recurrence gives $A\le (\delta/R)((1+R/\tau)^j-1)$ after $j$ steps.

Given a word $z$, the classifier for threshold $t$ accepts if there is a common solution to the rational linear constraints on the selected rows up to $t$
$$
0\le v\le 2^b,\qquad |a_y\cdot q(z,v)|\le\delta .
$$
Every row up to $t$ lies within $\tau$ of their span. For any feasible $v$ such a row must have $|a_y\cdot q(z,v)|\le R\xi+\tau R<2^{-b}$ by the choices of $T,Q$. But at $z=y$ this inner product is $\bar u_y\cdot v+2^{-b}\ge 2^{-b}$. Hence every sampled negative in the prefix is rejected. Every positive column with no bad selected cell passes using its given $v_x$. Thus the advantage is at least $F(t)-G(t)$.

Suppose no threshold gives $F(t)-G(t)\ge 1/D$. We exhibit a different classifier. Set $\eta=1/D$. Remove the smallest $\eta$ mass of the empirical distribution of row errors, splitting an atom if necessary. Its remaining cumulative function is $(F-\eta)_+\le G$. Denote the selected errors in order by $e_i$. Give them masses $w_i$ by taking up to $e_i$ at each in order until the total is $1-\eta$. This is possible by the inequality at $t=1$. Pad to $D$ entries by zeros. The resulting cumulative function $\min(G,1-\eta)$ dominates the remaining empirical one. Integrating the tails gives
$$
\sum_i w_i=1-1/D,\qquad
\sum_i w_i^2\le\sum_i w_i e_i\le \frac{1}{D-k}.
$$
Since $1/(D-k)\le 1/D+2k/D^2$, we obtain
$$
\sum_i(w_i-1/D)^2\le\frac{2k+2}{D^2},
\qquad
\sum_i w_i(e_i-w_i)\le\frac{2k+2}{D^2}.
$$
The second inequality uses $\sum w_i^2\ge (1-1/D)^2/D$.

At most $8(k+1)$ indices have $|w_i-1/D|\ge 1/(2D)$, including all padding. Of the rest, at most $2(k+1)$ have $e_i>4/D$, since each such index contributes more than $1/D^2$ to the second sum. We therefore have at least $D-10(k+1)$ independent selected rows with errors at most $4/D$. Keep all such actual rows. The expected number of bad cells on them in a uniform positive column is at most four. At least half the positive columns have at most eight bad cells there.

For each such column discard its at most eight bad rows. By the stability estimate, $q(x,v_x)$ lies within $\xi$ of the orthogonal complement of the remaining rows. This subspace has dimension at most $10(k+1)+8$. Project to the middle $n$ coordinates.

An $a$-dimensional linear subspace of $\mathbb R^n$ has at most $2^a$ sign vectors within distance $\xi$ since $(n+1)\xi<1$. To see this, take a basis matrix with basis vectors as columns. Pick $a$ rows maximizing the absolute determinant. Every other row is a combination of these with coefficients of absolute value at most one by Cramer's rule. If two nearby sign vectors agree on those coordinates, their approximants in the subspace differ by at most $2\xi$ there and $2a\xi$ everywhere else. The sign vectors differ by at most $2(a+1)\xi<2$ everywhere and hence coincide. The zero subspace satisfies the same bound directly. There are at most $(D+1)^8$ possible discard sets. Consequently at least half the positive sample mass rests on at most
$$
L=(D+1)^8\,2^{10(k+1)+8}
$$
distinct words. The classifier listing just those positive words accepts at least half the positive occurrences and no negative ones. This proves the advantage claim, also when the displayed bound exceeds the size of the cube.

The two classifier types are determined by at most $D$ rows with their words and dyadic vectors, or by a list of at most $L$ words. Their definitions need neither a table of $f$ nor a procedure that finds good factors.

## 4. From sample advantage to exact circuits

For definiteness let
$$
B=20(D+L+1)\bigl(n+r(Q+b+2)+2\bigr).
$$
Using fixed-width fields with occupancy flags and a type bit gives at most $2^B$ candidate classifiers. Each has a Boolean circuit of size polynomial in $B$ by polynomial-time feasibility of rational linear programs or direct list membership. This is a nonuniform conclusion.

It suffices to assume the fit exists for all pairs of multisets with exactly
$$
m=\lceil 128D^2(B+1)\rceil
$$
occurrences on each side. For any two probability laws on negative and positive words, draw $m$ independent samples from each. Hoeffding's inequality and a union bound show that some samples estimate both acceptance rates of every candidate within $1/(4D)$, since the failure probability is at most $4\cdot 2^B\exp(-m/(8D^2))<1$. Section 3 gives a candidate with true advantage at least $1/(2D)$.

Use the finite game with classifiers against opposite pairs $(y,x)$, payoff $h(x)-h(y)$. Any distribution on pairs gives just the difference of its marginal expectations. Minimax supplies a distribution on classifiers for which every pair has expected gap at least $1/(2D)$. The smallest positive acceptance probability thus exceeds the largest negative one by at least this amount. Averaging $O(nD^2+D^2)$ independent draws approximates all word probabilities within $1/(8D)$ simultaneously for some choice, again by the union bound. A single integer threshold on the number accepting now computes $f$ exactly. This proves the converse and its sample bound.

## 5. Beyond the critical constant

For $n\ge 2$ set $m=\lceil 2\log_2(n+2)\rceil$ and $M=2^m$. For any samples, a random binary linear map $h$ from $n$ bits to $m$ bits identifies each distinct opposite pair with probability $1/M$. Choose a map with at most this fraction of coincidences. We will fit the table
$$
d_H(y,x)-2^{-b}\mathbf1_{h(y)\ne h(x)}
$$
with $M+O(n)$ nonnegative terms. It is correct outside the coincident cells.

First, **every** such linear map has a circuit with at most $C_0n$ binary gates for an absolute constant $C_0$. Split output coordinates into a bounded number of groups of at most $\max(1,\lfloor(\log_2 n)/2\rfloor)$ coordinates. Within a group, partition the input columns by their identical binary patterns. Form the parity of the input bits of each nonempty part in at most $n$ gates total. Each requested output is then a parity of at most $\max(2,\sqrt n)$ part values. Over all groups this costs $O(n+\sqrt n\log n)=O(n)$. Add fresh identity gates for the outputs so they are distinct sinks.

Apply Section 2 with all of these sinks, charging no residual at any sink. It gives an exact nonnegative factorization of
$$
d_H(y,x)-\sum_j \lambda_j\mathbf1_{h_j(y)\ne h_j(x)}
$$
with $O(n)$ terms, where $\lambda_j$ is the weight of the corresponding output gate. Choose a common $b$ larger than twice the upper bound on the gate count. The table
$$
\sum_j \lambda_j\mathbf1_{h_j(y)\ne h_j(x)}
-2^{-b}\mathbf1_{h(y)\ne h(x)}
$$
is nonnegative and has at most $M$ row types. Its entries are multiples of $2^{-b}$ in $[0,2^b]$. Adding the two tables proves the claim.

Take a common rank budget $r=M+C_1n$ with a sufficiently large fixed integer $C_1$. Since $D/M\to1$, the error $1/M$ is at most $c/D$ eventually for every fixed $c>1$. Also $D-M\le (C_1+2)n$. The construction uses no property of the target other than disjointness of the two classes.

## 6. Consequence for the separation problem

The theorem gives a finite geometric target. For a language in NP, if for every polynomial rank and scale budget there are infinitely many lengths with an opposite sample pair of the specified size resisting the endpoint fit, then $\mathrm{NP}\not\subseteq\mathrm P/\mathrm{poly}$ and hence $\mathrm P\ne\mathrm{NP}$. Conversely the nonuniform separation guarantees such a language. The samples can depend on the budget and length. Their existence for an NP language is open here.

There is a quantitative distinction between losing $O(\log n)$ in the denominator, which still permits the reconstruction, and losing a sufficiently large multiple of $n$, which permits arbitrary labels for the budgets in Section 5. The proof makes no assertion of a sharp additive transition between them.
