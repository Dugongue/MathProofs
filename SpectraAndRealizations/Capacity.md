# Prescribing all mixed Shannon capacities

Given a finite rational matrix, take the minimum of its row evaluations on a vector of multiplicities. This elementary operation describes a large family of exact identities for the Shannon capacity of graph products. It also gives a complete test for universal balanced linear inequalities on the logarithms of finitely many such capacities.

One application concerns a single graph. For every positive integer $d$ there is a connected graph with integer capacity $B$ whose maximum code size at length $n$ is asymptotic to

$$
3^d(\pi n)^{-d/2} B^n.
$$

When $d$ is even the ordinary generating function of these code sizes is transcendental over $\mathbb C(z)$. We obtain an exact formula at every length using a random walk.

## 1. The realization theorem

All graphs are finite, nonempty and simple. Products are strong products, sums are disjoint unions, and positive integer coefficients mean that many disjoint copies. A code is an independent set. In a product, two words must have distinct nonadjacent letters in some common position. Write $\alpha$ for the maximum code size and

$$
\Theta(X)=\lim_{k\to\infty}\alpha(X^k)^{1/k}
$$

for Shannon capacity. The limit equals the supremum by concatenation. The empty product is a single vertex. All logarithms in the capacity formulas have base two.

**Theorem 1.** Let $A=(a_{ji})$ have $m\ge1$ rows and $s\ge1$ columns, with arbitrary rational entries. For $n\in\mathbb N_0^s$ put

$$
h(n)=\min_{1\le j\le m}\sum_i a_{ji}n_i,\qquad |n|=\sum_i n_i .
$$

There exist connected diameter-two graphs $X_1,\ldots,X_s$ and an integer $R>1$ such that, simultaneously for every $n$, writing $X(n)=\prod_i X_i^{n_i}$,

$$
R^{|n|}2^{\lfloor h(n)\rfloor}\le
\alpha(X(n))\le\Theta(X(n))=R^{|n|}2^{h(n)}.
\tag{1}
$$

The construction is effective. A schedule attains capacity exactly when $h(n)$ is integral, since a nonintegral rational exponent of two gives an irrational number. A single common denominator of the entries gives a power at which **every** product attains. For an integral matrix (1) determines every independence number exactly.

For example, take $h(n)$ to be the least of $s$ coordinates. Every proper subfamily has perfectly multiplicative capacities and independence numbers. Using every channel once doubles the product of their capacities. Replacing $h$ by $k h$ gives a factor $2^k$. More generally any upward closed family of nonempty supports excluding singletons can mark exactly the products with strict gain over the individual capacities. Take one row per maximal excluded support, putting zeros on it and ones outside it, with the empty set also declared excluded.

## 2. Independent upper bounds from distinct characteristics

We need $m$ complementary graph pairs indexed by $j$. For each pair we want two price assignments, either of which bounds products by the product of the prices. Crucially we can switch just one pair at a time while keeping the others fixed. We give the construction using the orthogonality graphs and Hadamard matrices studied in [Briët, Buhrman, Laurent, Piovesan and Scarpa, *Zero-error source-channel coding with entanglement*](https://ir.cwi.nl/pub/21679/21679B.pdf).

Choose an odd prime $p\equiv1\bmod 4$, put $q=p^2$ and $N=4q$. On the even-weight binary strings of length $N$, identify every string with its complement. The resulting set has $t=2^{N-2}$ elements. Let $G$ join classes at Hamming distance $2q$ and let $H$ be its complement. Distance $2q$ is independent of representatives. Translations by even strings act transitively. Put

$$
a=\sum_{\substack{0\le i\le q-1\\i\ {\rm even}}}\binom Ni,\qquad b=N.
$$

**The first certificate.** In characteristic $p$, $G$ has a matrix of rank at most $a$ with ones on the diagonal and zeros on distinguished pairs. In fact on sign strings take the indicator that the Hamming distance $u$ is divisible by $q$. On our even representatives this means equality of classes or distance $2q$. Modulo $p$ the indicator is

$$
\binom{u-1}{q-1}.
$$

For $u>0$ this follows by taking the coefficient of $z^{q-1}$ in $(1+z)^{u-1}$, using $(1+z)^q=1+z^q$ over the field. At $u=0$ the coefficient in the inverse series is also one.

For fixed row this function on the full sign cube has degree at most $q-1$ in the column signs. Indeed the coefficient comes from $(1+z)^{-1}\prod_{\ell=1}^N(1+z d_\ell)$ where $d_\ell$ is the affine indicator of a mismatch. Simultaneously negating all column signs leaves the function unchanged since $q\mid N$. Averaging the polynomial with its negated-input version leaves only even degrees. This gives the stated rank bound by counting squarefree monomials. The even strings of weight at most $q-1$ give $a$ independent vertices of $G$.

**The second certificate.** In any odd characteristic different from $p$, the Gram matrix of sign representatives divided by $N$ gives the corresponding bound $b$ for $H$. A Hadamard matrix of order $4p^2$ exists by the theorem of Xia and Liu [quoted here as Theorem 2.4](https://ir.cwi.nl/pub/21679/21679B.pdf). Normalize its first row to all ones using column signs. Its rows are even and pairwise orthogonal, giving $b$ independent vertices in $H$.

**Product prices.** The two assignments are

| Field characteristic | $G$ | $H$ |
|---|---:|---:|
| $p$ | $a$ | $t/a$ |
| Any other odd prime | $t/b$ | $b$ |

For any collection of pairs from distinct primes, fix one odd characteristic throughout. In each coordinate where a rank certificate was given in that field, use it. In all other coordinates restrict to independent uniform translates of a clique obtained from the independent set in the opposite graph. A letter survives with probability equal to the reciprocal price. Projecting away the restricted positions gives an injective code on the certified positions. The tensor product of the certifying matrices restricts to the identity on that code, so its size is bounded by the product of the ranks. Taking expectations proves the simultaneous price bound. In either assignment the diagonal on $GH$ sends $t$ messages and meets the bound.

Choose $m$ distinct such primes large enough that $t/(ab)>2$ for each. This is possible since

$$
a\le 3^{N/4}(1+1/3)^N
$$

by weighting the binomial sum, and $3^{1/4}(4/3)<2$. There are infinitely many primes congruent to one modulo four, as seen by taking an odd prime factor of one plus the square of twice the product of any proposed finite list.

Write subscripts for the pairs. We can use the prices

$$
p(G_j)=(t_j/b_j)2^{-x_j},\qquad p(H_j)=b_j2^{x_j}
\tag{2}
$$

at $x=0$ and every $x=u e_j$ with $0\le u\le1$. Indeed the first comes from an unused odd characteristic, and the latter by geometric interpolation with characteristic $p_j$. At all these points any product containing equal numbers of $G_j,H_j$ for each $j$ meets its price by pairing diagonally. Disjoint copies contribute their multiplicity to the price by partitioning the code according to copy labels.

## 3. Taking a minimum

In a join all letters from different parts are adjacent. If the individual parts have prices bounding arbitrary products including repetitions, then the largest price in each join bounds products of joins in the same way.

To prove this, take $h$ copies of a given code and partition by total counts $c_j$ of the finitely many part types. For one class of size $M$, allocate a separate slot per position and part, leaving blanks in all slots except the chosen ones. Two different words are distinguished in a common filled slot. Drop unused types and pad each type to $b c_j$ slots for a common integer $b\ge2$. Write $U$ for the product with multiplicities $c_j$. Concatenate $l$ class words and fill all blank slots in type order with a maximum code on $U^{(b-1)l}$. The same outer word has a fixed blank pattern, so

$$
M^l\alpha(U^{(b-1)l})\le\alpha(U^{bl}).
$$

Roots and limits give $M\le\Theta(U)$, bounded by the product of its prices. This is at most the product of the original join maxima raised to $h$. The number of classes is polynomial in $h$, proving the assertion by taking $h$th roots.

Let $L$ clear the denominators in $A$, let $K>1+\max |a_{ji}|$ be an integer, and let $D=2LK$. For channel $i$ offer a join of parts indexed by the following independent choices of integers

$$
-K\le k\le K,\qquad 0\le d_j\le D\quad(1\le j\le m).
$$

Put $v_j=L(a_{ji}-k)-d_j$. The part contains $v_j$ factors $H_j$ when $v_j\ge0$, and $-v_j$ factors $G_j$ otherwise, in strong product over all $j$. Take enough disjoint copies of the product to give it price $R2^k$ at $x=0$. The unscaled prices in (2) at zero are rational, so a sufficiently divisible common integer $R$ works and can ensure at least two copies everywhere. These joins are connected of diameter two.

At $x=e_j/L$ the part has price

$$
R2^{k+v_j/L}=R2^{a_{ji}-d_j/L}\le R2^{a_{ji}}.
$$

The bound for joins, applied for each row in turn, proves the upper bound, including under repetitions.

For a nonempty schedule choose the $|n|$ integers $k$ to sum to $\lfloor h(n)\rfloor$. This is possible by their range. For each $j$ choose the corresponding $|n|$ integers $d_j$ to sum to

$$
L\left(\sum_i a_{ji}n_i-\lfloor h(n)\rfloor\right).
$$

This is an integer between zero and $D|n|$, so the choices exist independently. Now every total $v_j$ is zero. The selected product therefore sends its full price at zero by the diagonals. This proves the lower bound. Repeating the schedule $L$ times removes the rounding and proves Theorem 1.

## 4. A complete test for balanced inequalities

Fix a finite list of distinct nonzero schedules $n^1,\ldots,n^r$. A linear inequality $\sum_\ell c_\ell f(n^\ell)\ge0$ is balanced when $\sum_\ell c_\ell n^\ell=0$. In multiplicative form the two sides use the same total number of copies of each channel, counting exponents as weights.

**Theorem 2.** A balanced inequality holds for

$$
f(n)=\log_2\Theta\left(\prod_i Y_i^{n_i}\right)
$$

on every family of graphs precisely when it holds for every real table $y=(y_1,\ldots,y_r)$ satisfying

$$
y_j\ge\sum_\ell \lambda_\ell y_\ell
\quad\text{whenever}\quad
\lambda_\ell\ge0,\qquad\sum_\ell\lambda_\ell n^\ell=n^j .
\tag{3}
$$

This is a finite linear programming test, since each set of weights is a bounded rational polytope and its vertices suffice. A failed inequality already fails on connected diameter-two graphs for which every product attains its capacity in one use.

**Proof.** True log capacities obey (3) by clearing denominators, using $\Theta(G^k)=\Theta(G)^k$ and multiplying codes for the supermultiplicative bound. If an inequality fails on a table satisfying (3), it fails on a rational such table by rational polyhedrality. For each $j$, maximize $\sum_\ell\lambda_\ell y_\ell$ under the constraints in (3). The value is exactly $y_j$ since the $j$th unit vector works. Linear programming duality supplies a rational row $a_j$ with

$$
a_j\cdot n^\ell\ge y_\ell,\qquad a_j\cdot n^j=y_j .
$$

Thus the minimum of these rows interpolates the whole table. Scale by a common positive denominator to make all rows integral and apply Theorem 1. The additive shift $|n|\log_2 R$ cancels by balance, proving the assertion.

In particular the tables of gains

$$
\log_2\frac{\Theta(X(n))}{\prod_i\Theta(X_i)^{n_i}}
$$

on lists containing every unit vector realize **every rational table** satisfying (3) and vanishing at those vectors. Here use the rational rows directly. If the gains are integral at the listed schedules then those products attain, even if the dual rows require denominators.

## 5. Disjoint unions and positive polynomials

The same graphs evaluate every nonzero polynomial $P$ with nonnegative integer coefficients. For the probability simplex $\Delta_m$ we have

$$
\Theta(P(X_1,\ldots,X_s))=
\min_{\lambda\in\Delta_m}
P\left(\left(R 2^{\sum_j\lambda_j a_{ji}}\right)_{i=1}^s\right).
\tag{4}
$$

Write the polynomial as a list of monomials with repetitions, with exponent vectors $u_1,\ldots,u_l$. Put $c_{jr}=R^{|u_r|}2^{a_j\cdot u_r}$. At power $N$ expand the disjoint union into words $w$ of $N$ monomials. By (1) the independence number is between one half and one times

$$
\sum_w \min_j\prod_{k=1}^N c_{j,w_k}.
$$

If $A$ is integral this last expression is exact. The minimum is bounded above by any weighted geometric mean, giving the desired upper bound after taking roots.

For the lower bound minimize $Z(\lambda)=\sum_r \prod_j c_{jr}^{\lambda_j}$ on the simplex and put $p_r=\prod_j c_{jr}^{\lambda_j}/Z$ at a minimizer. Differentiation toward each vertex gives

$$
\sum_r p_r\log_2 c_{jr}\ge \sum_r p_r\log_2(p_r Z)
$$

for each $j$. Keep just words with symbol counts $N p_r+O(1)$ summing to $N$. By the multinomial formula and Stirling's estimate, their number has $N$th root tending to $2^{-\sum_r p_r\log_2 p_r}$. Combining with the derivative inequalities gives lower limit at least $Z$, proving (4).

## 6. Random walks in independence numbers

**Theorem 3.** For every finitely supported rational probability distribution on $\mathbb Z^d$ there is a connected diameter-two graph $F$ and positive integer $B$ such that for the walk $S_n$ started at zero with independent steps of this law,

$$
\alpha(F^n)=B^n\mathbb E\,2^{-\|S_n\|_1}
\quad(n\ge0).
\tag{5}
$$

If the mean is zero then $\Theta(F)=B$. If in addition the differences of support points generate $\mathbb Z^d$, with $d\ge1$, write $\Sigma$ for the covariance matrix. Then

$$
\alpha(F^n)\sim\frac{3^d B^n}{(2\pi n)^{d/2}\sqrt{\det\Sigma}} .
\tag{6}
$$

**Proof.** Index the columns by the steps $u_i$, the rows by all sign vectors $\sigma\in\{-1,1\}^d$, and put $a_{\sigma i}=\sigma\cdot u_i$. The minimum is the negative of the $\ell^1$ norm of the total step. Write probabilities as $b_i/b$ with positive integers summing to $b$ in the numerator. The disjoint union $\sum_i b_i X_i$ satisfies (5) with $B=bR$ by the exact expansion in Section 5. Adjoin one universal vertex to make the graph connected of diameter two. Replacing the new letter by a fixed old one preserves every distinction in any power, so this leaves the independence numbers unchanged. When the mean is zero, $\mathbb E\|S_n\|_1=O(\sqrt n)$ by second moments. Jensen's inequality in (5) gives the capacity assertion.

For completeness, let $\phi(t)=\mathbb E\exp(\mathrm i\, t\cdot S_1)$. On the frequency torus its modulus is one only at zero by the difference assumption, which also makes $\Sigma$ positive definite. Around zero,

$$
\phi(t)=1-\tfrac12 t^\top\Sigma t+O(\|t\|^3),
\qquad |\phi(t)|\le\exp(-c\|t\|^2)
$$

for some $c>0$. In the Fourier inversion integral for $\Pr(S_n=z)$ the part outside this neighborhood is exponentially small. Rescaling $t$ by $1/\sqrt n$ and using the displayed Gaussian majorant gives

$$
n^{d/2}\Pr(S_n=z)\longrightarrow
(2\pi)^{-d/2}(\det\Sigma)^{-1/2}
$$

for each fixed $z$, with a uniform bound over all $z$. Dominated convergence and $\sum_z2^{-\|z\|_1}=3^d$ now give (6).

Take independent coordinates with probabilities $1/4,1/2,1/4$ on $-1,0,1$. The covariance is $I/2$, giving the opening example. Each coordinate at time $n$ has the law of a binomial variable with parameters $2n,1/2$ minus $n$, so the exact count divided by $B^n$ is

$$
\left(4^{-n}\sum_{j=-n}^n 2^{-|j|}\binom{2n}{n+j}\right)^d .
$$

For even $d=2l\ge2$ the generating function $Q(z)=\sum_n\alpha(F^n)z^n$ is transcendental over $\mathbb C(z)$. If $Q$ were algebraic, so would be

$$
T(x)=\left(x\frac{d}{dx}\right)^{l-1}Q(x/B),
$$

since implicit differentiation preserves algebraicity in characteristic zero. Its coefficients are asymptotic to $C/n$ for $C>0$, so comparison with $\sum_{n\ge1} x^n/n$ gives $T(x)\sim C\log(1/(1-x))$ as $x$ increases to one, using natural logarithms here. In a polynomial relation for $T$ divide the coefficient polynomials by their common power of $1-x$. Terms still vanishing at one tend to zero even after multiplication by any fixed power of $T$. Among the others the highest power of $T$ dominates, a contradiction.

These written proofs concern ordinary finite graph capacity. The transcendence conclusion concerns a generating function. The graph in that conclusion has integer capacity.

## 7. The different answer for finite code sizes

For finite codes the fractional combinations in Section 4 give way to ordinary sums. Here is the exact result.

**Theorem 4.** Let $E\subset\mathbb N_0^s$ be a finite downward closed set containing zero and all unit vectors. Let $f:E\to\mathbb Z$ satisfy $f(0)=0$ and

$$
f(u+v)\ge f(u)+f(v)\qquad (u,v,u+v\in E).
$$

There are connected diameter-two graphs and positive integers $R,K$ for which

$$
\alpha(X(n))=R^{|n|}2^{f(n)}\qquad (n\in E),
\qquad
\Theta(X(n))=(R2^K)^{|n|}\qquad (n\in\mathbb N_0^s).
$$

Consequently a balanced linear inequality on the logarithms of finite code sizes holds universally if and only if it follows from superadditivity and the value at zero. Indeed every failed inequality has a rational counterexample in this rational polyhedral cone, which can be scaled to integers. Balance cancels the shift as before. In particular the entire initial list of independence numbers of powers of one graph can be prescribed in these units.

**Proof.** We first record a weighted version of the join bound in Section 3. For any product of joins and any code $C$,

$$
\sum_{w\in C}\prod_i p(B_i(w))^{-1}\le 1 ,
\tag{7}
$$

where $B_i(w)$ denotes the part chosen by word $w$ at position $i$ and $p$ is any price assignment bounding all products of parts. Indeed in the $h$-fold repetition each count class has size at most the product of its part prices by that proof. So each class contributes at most one to the $h$th power of the left side. Taking roots gives (7).

Choose positive integers $K$ and $T$ with $K>\max_{n\in E}|f(n)|$ and $T>\max_{n\in E}|n|+1$. List the following vectors $g$, each with a reward $r_g$.

* For every nonzero $g\in E$ use $r_g=f(g)$.
* For every unit vector $e_i$ also include $g=Te_i$ with $r_g=TK$.

For a vector $g$ make a list of $|g|$ positions containing channel $i$ exactly $g_i$ times. Give the first $|g|-1$ positions distinct fresh unit vectors and the last the negative of their sum. These vectors, called $v$, live in a common dimension $D\ge1$ using disjoint coordinates for different lists. Give each position an integer $k$ of magnitude at most $K$ so that the sum on the list is $r_g$. Offer a separate part with label $(v,k)$ on the channel at each position of each list.

A selection from these offers has zero total vector exactly when all positions of each list occur with equal multiplicities within that list. Hence on schedules in $E$ a zero total implies that the total of the $k$ values is at most $f(n)$. The long lists cannot occur and every partial sum of the other vectors $g$ belongs to $E$ by downward closure. The list for $n$ itself gives equality when $n\ne0$.

Choose an integer $M$ with

$$
2^M>2D\cdot 2^{K(T+1)} .
$$

In Section 2 choose $D$ primes so large that each $t_j/(a_jb_j)>2^{2DM}$. Formula (2) is now valid throughout the simplex $x\ge0,\ \sum_j x_j\le 2DM$ by geometric interpolation, since each axis intercept and the origin are valid. This contains $x_*=(M,\ldots,M)$ and $x_*\pm M e_j$ for all $j$.

For each offer form its part using $v$ as in Section 3. Choose a common integer $R$ so that by taking at least two disjoint copies of each product one obtains price $R2^k$ at $x_*$. This is possible because these prices before scaling are rational. At $x_*+y$ the new price is $R2^{k+v\cdot y}$. Join all the parts per channel. There are at least two parts per channel by the long lists, ensuring diameter two.

Fix $n\in E$ and average (7) at the $2D$ indicated neighbors of $x_*$. A word with total vector $V$ and total reward $k'$ contributes

$$
R^{-|n|}2^{-k'}\frac{1}{2D}\sum_{j=1}^D
\left(2^{MV_j}+2^{-MV_j}\right).
$$

If $V=0$, this is at least $R^{-|n|}2^{-f(n)}$. If $V\ne0$, the average factor exceeds $2^{K(T+1)}$ since some $|V_j|\ge1$. As $k'\le K|n|$ and $f(n)>-K$, this gives the same bound. Summing proves the upper bound on code size. The matching lower bound comes from the zero-total selection for $n$, which attains its price by the diagonal codes.

Finally every part costs at most $R2^K$ at the center, and every channel attains this rate at length $T$ by its long list. Multiplying these codes proves the capacity formula at every schedule. This completes the finite comparison.
