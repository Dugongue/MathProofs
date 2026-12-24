# Recovering a Boolean circuit by descent through affine spaces

For a Boolean function on a promise in the $n$-cube, choose a multiset of negative inputs and a multiset of positive inputs. Fit the table $d_H(y,x)-2^{-b}$ by $u_y\cdot v_x$ with $u_y,v_x\in[0,2^b]^r$. Here $n,r,b\ge1$ are integers. Factors are real and may depend on the samples and on the individual occurrences. Write

$$
D=r+n+1,\quad T=4(b+D),\quad Q=10DT .
$$

A cell is bad if its absolute error exceeds $2^{-Q}$. Empty sides need no test.

**Theorem.** Fix any constant $\varepsilon>0$. A family has polynomial-size Boolean circuits correct on its promise if and only if for polynomially bounded $r,b$ every pair of nonempty samples admits a fit with bad fraction at most

$$
\frac{1}{r+1+\lceil\varepsilon n\rceil}.
$$

In the reverse implication it suffices to test just one polynomial sample size on each side. The same characterization holds if the good entries must be exact.

The shift is due to [Hrubeš, *On ε-sensitive monotone computations*](https://users.math.cas.cz/~hrubes/PDFs/Epsilon.pdf). The point of the denominator is that we can retain an arbitrarily small fixed fraction of the input dimension. For instance $r+1+\lceil n/100\rceil$ suffices. The proof neither identifies the optimal additive term nor assumes that one factorization works across different samples.

## 1. A sample either separates or loses dimension

Fix an integer $1\le h\le n$ and put $s=r+h+1$, $\eta=1/(4s)$. Suppose the sample words on both sides belong to an affine space $F$ of dimension $d$, spanned by Boolean words. Assume the bad fraction is at most $1/s$.

We prove a dichotomy.

* A test specified by at most $D$ negative words and their rounded factors has empirical acceptance rate on the positives minus that on the negatives at least $\eta$.
* An affine subspace of $F$ of dimension at most $d-h$, spanned by Boolean words, contains at least $\eta$ of the positive sample mass.

In particular only the first alternative is possible if $d<h$.

Take a Boolean origin $o\in F$ and an isometry $U$ from $\mathbb R^d$ onto the direction space of $F$. Round each $u_y$ down to the mesh $2^{-Q}$, writing $\bar u_y$. For $z=o+Uw$ define

$$
a_y=(\bar u_y,U^\top(2y-\mathbf1),2^{-b}-d_H(y,o)),
\qquad q(z,v)=(v,w,1).
$$

For Boolean $z\in F$ their pairing is $\bar u_y\cdot v+2^{-b}-d_H(y,z)$. Both vectors have norm at most $R=2^{T/2}$ for the allowed $v$, since $\|w\|\le\sqrt n$. On a good cell the absolute pairing is at most $\delta=2^{-Q+T}$ by the rounding bound $(1+r2^b)2^{-Q}$.

Order the rows by increasing bad fraction $e_y$. Select a row when its Euclidean distance to the span of earlier selections exceeds $\tau=2^{-T}$. There are at most $r+d+1$ selections. If $q$ has absolute pairing at most $\delta$ with each of a prefix of the selected rows, its projection onto their span has norm at most

$$
\xi=\delta(1+R/\tau)^D\le 2^{-Q+T+2DT}.
$$

Indeed if the preceding projection has norm $A$, the coefficient on the next orthogonal unit direction is bounded by $(\delta+RA)/\tau$. Iteration starting at zero gives the estimate.

For a threshold $t$ accept a Boolean word $z$ if some $v\in[0,2^b]^r$ satisfies

$$
|\bar u_y\cdot v+2^{-b}-d_H(y,z)|\le\delta
$$

on the selected rows with $e_y\le t$. This test requires no coordinates for $U$. Every negative sample word in that prefix is rejected. Its row lies within $\tau$ of the selected span, so feasibility would bound the absolute pairing by $R\xi+R\tau<2^{-b}$, whereas on the diagonal it is at least $2^{-b}$. Every positive column good on all these selections passes.

Write $H(t)$ for the fraction of all rows with $e_y\le t$ and $G(t)$ for the sum of the errors of selected rows up to $t$. The advantage is at least $H(t)-G(t)$. If the first alternative fails, then $(H-\eta)_+\le G$. Assign mass $w_i$ to each selected error $e_i$ in order, taking up to $e_i$ until reaching total mass $1-\eta$. This is possible at $t=1$. The resulting cumulative mass $\min(G,1-\eta)$ dominates that of the empirical error law with its lowest $\eta$ mass removed. Integration of the tails therefore gives

$$
\sum_i w_i^2\le\sum_i w_i e_i\le 1/s.
$$

Here we need only the **number** of positive weights. By Cauchy–Schwarz it is at least $s(1-\eta)^2>s-1$. Hence the first $s-1$ selections have total error less than $1-\eta$, including any initial zero errors. More than $\eta$ of the columns are good on this entire prefix.

The orthogonal complement $L$ of these selections has dimension $d-h+1$. Each such column gives a $q$ within $\xi$ of $L$ with last coordinate one. Normalize its projection onto $L$ by dividing by the last coordinate, which differs from one by at most $\xi$. The normalized vector is within $4R\xi$ of $q$. Thus the slice of $L$ with last coordinate one is nonempty and has dimension $d-h$. Projecting to $w$ and applying $w\mapsto o+Uw$ puts all the indicated Boolean columns within $4R\xi$ of one affine space of dimension at most $d-h$ in $F$.

Their actual affine span also has dimension at most $d-h$. Otherwise take $j+1$ affinely independent columns with $j=d-h+1\le n$. Some $j$ by $j$ minor of their differences from the first is a nonzero integer. Replacing each column by its approximant makes the minor zero. Each entry changes by at most $8R\xi$, and the new entries have absolute value at most two. The determinant changes by at most $j!\,j\,2^{j-1}8R\xi<1$ by expansion and the definitions of $T,Q$. This contradiction proves the dichotomy.

## 2. Conditioning without a large sample

Let $\mathcal H$ include the prefix tests above, membership in all affine spaces spanned by Boolean words, their complements and constants. Take

$$
B=10(D+1)\big(n+1+r(Q+b+2)\big),\qquad
m=\left\lceil128\eta^{-2}(B+1)\right\rceil .
$$

There are at most $2^B$ tests. One encodes at most $D$ row records with occupancy flags or at most $n+1$ spanning words and a type code. Each has circuit size polynomial in $B$. For the prefix test use polynomial-time feasibility of rational linear inequalities with the displayed bit bounds. Affine membership uses rational linear algebra.

Suppose all pairs of samples of size $m$ pass. For any two probability laws on the opposite classes in $F$, some samples of this size approximate both acceptance rates of every test within $\eta/4$. The failure probability for independent draws is at most $4\cdot2^B\exp(-m\eta^2/8)<1$ by Hoeffding's inequality. Put $\gamma=\eta/2$. By Section 1 there is either a test of true advantage at least $\gamma$ or a smaller affine space $F'$ of dimension at most $d-h$ with positive-class probability $a\ge\gamma$.

In the latter case let $b'$ be its negative-class probability. If $b'=0$, membership works. Otherwise apply the argument recursively to the two conditional laws in $F'$. **Fresh samples are permitted by the original hypothesis.** If the conditional test $g$ has advantage $u$, then $1_{F'}g$ has advantage at least $au-|a-b'|$. Membership or its complement has advantage $|a-b'|$. One choice therefore gives at least $\gamma u/2$.

Starting with the full cube, we obtain for every pair of laws a test with advantage at least

$$
\Delta=\gamma(\gamma/2)^{\lfloor n/h\rfloor}.
$$

The test is a conjunction of at most $1+\lfloor n/h\rfloor$ elementary tests. The sample size was independent of this recursion depth.

Apply finite minimax with payoff $g(x)-g(y)$ against opposite pairs. Only their marginal laws matter, so some mixture of these tests has expected gap at least $\Delta$ on every pair. Some list of $O((n+1)/\Delta^2)$ draws approximates all word expectations within $\Delta/4$ by the same concentration bound. A single integer threshold on the acceptance count separates the classes. This gives circuit size polynomial in $B,n,1/\Delta$. For $h=\lceil\varepsilon n\rceil$ the depth is bounded when $\varepsilon\le1$. For $\varepsilon>1$ use the stronger error requirement to apply the case $\varepsilon=1$.

## 3. From circuits back to distances

Order $l$ binary gates topologically with the output last, adding an identity gate if needed. Write $d_g$ for the mismatch indicator of a wire across a pair. A gate $g$ with predecessors $a,c$ gives a nonnegative matrix $d_a+d_c-d_g$ with at most four row types, hence at most four nonnegative products. Unary gates may repeat a predecessor. Assign input weights one and gate weights $4^{-i}$ in order. At each nonoutput node add its mismatch multiplied by the difference between its weight and the sum of its users' weights counted with multiplicity. This coefficient is nonnegative since $2\sum_{j>i}4^{-j}<4^{-i}$. Constants have zero mismatch.

Adding the weighted gate matrices and these residuals cancels every internal mismatch. On opposite answers the result is $d_H-4^{-l}$. Each residual uses at most two products. Row indicators and their corresponding rows, with the weight on the indicator, give factors within the cap for $b=2l$. At most $6l+2n$ products suffice. Restriction gives exact fits on all samples, completing the proof.
