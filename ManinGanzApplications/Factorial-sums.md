# Factorial subsums across missing valuation levels

**Catalogue 954, Erdős problem 404 · Partial results, written proofs and an exact finite computation**

For a prime $p$ and a positive integer $a$, put
$$
 f(a,p)=\sup_{S}\ v_p\left(\sum_{i\in S} i!\right),\qquad E(a,p)=f(a,p)-v_p(a!),
$$
where $S$ ranges over finite sets of positive integers with minimum $a$. Allow infinity. [Erdős and Graham’s question, recorded by Bloom](https://www.erdosproblems.com/forum/thread/404?embed=1) asks which pairs give finite values, how the values grow and whether one fixed start admits an infinite sequence with partial sums tending to zero $p$-adically. 

* **Fixed ordinary start.** We prove $f(1,47)\ge11{,}013{,}546{,}096$. A finite subset-sum computation covers six digits at every sufficiently deep jump, independently of its position.
* **Singular starts at every prime.** The optimal slope for any fixed pattern of offsets near $a=-2$ is three. With offsets allowed to depend on the prescribed shell $v_p(a+2)=k$, already four terms give arbitrarily high precision within each shell $k=v_p(n!)\ge2$. One can ensure the full supremum is finite for the chosen starts.
* **How many starts survive?** Put $p=47$ and $d=1-p^{-6}$. For every integer $H\ge1$, at least
$$
 \frac{p^{dH-41}}{2(H+1)^{12}}
$$
distinct classes modulo $p^H$ have $E(a,p)\ge H$ for every positive representative. The limiting set of normalized $p$-adic starts has Hausdorff dimension at least $d$. This is a lower bound on the number of ordinary starts at each precision. It does **not** supply one positive integer that survives all precisions.

## Earlier work and the method

[Idriss Olivier Bado, §§4, 6–8](https://www.sciencepubco.com/index.php/IJAMS/article/download/38547/20185/92711) proves automatic lifting across an attained valuation level, a finite obstruction near negative integers other than $-2$, and a two-term lower bound at $-2$. The paper credits Tao’s block-lifting idea in the discussion. See also the [record of computations by Lin and Kitamura](https://erdosproblems.ai/wiki/problems/factorials_binomials/E0404). The present calculations target skipped levels, the singular branch, and simultaneous control of many starting indices. No priority claim is made.

The Manin/Ganz finite-precision argument distinguishes a system of compatible lifts from unrelated witnesses at growing moduli. Here this distinction leads to two different trees. In the tree with $a$ fixed, bounded branching makes compactness work directly. For varying $a$, one must control which digits of $a$ can actually be chosen. We use a normalized polynomial with unit derivative as the extra coordinate, prove a branching bound, and bound the mass lost at unusually large jumps. No undecidability theorem for general polynomial equations is assumed to transfer to factorials.

## 1. Normalization, compactness and a finite obstruction

Write $D_0(x)=1$ and $D_j(x)=\prod_{i=1}^j(x+i)$. Set
$$
 P(x)=1+\sum_{j\ge1}\epsilon_j D_j(x),\qquad \epsilon_j\in\{0,1\},
$$
with finite support unless specified. Then $E(a,p)=\sup v_p(P(a))$. The same polynomials define a normalized question for $x\in\mathbb Z_p$. Modulo $p^H$, every $D_j$ vanishes identically on $\mathbb Z_p$ for $j\ge pH$ by counting multiples of $p$. Hence each precision test is finite and depends only on $x\bmod p^H$.

For fixed $x$, if all tests succeed, the compact space of infinite binary choices contains a simultaneous solution, since the solution sets are nested nonempty closed sets. For positive $x=a$ the support must be infinite by positivity, and the partial sums then converge to zero $p$-adically. Conversely such a sequence passes every test.

We will need Bado’s finite obstruction, for which a short proof follows. If $h\ge3$, the values $P(-h)$ are drawn from a finite set since $D_j(-h)=0$ for $j\ge h$. None vanishes. Divide by $(h-1)!$ and reverse the indices to obtain a signed sum of distinct $1/i!$ for $0\le i\le h-1$, including $i=h-1$. The terms for $0,1$ cancel if both occur. A single one dominates the entire tail from $2$ since $\sum_{i\ge2}1/i!<1$. In the remaining nonempty tail the first term dominates all subsequent terms by geometric comparison. Thus $K=\max_P v_p(P(-h))$ is finite. All starts congruent to $-h\bmod p^{K+1}$ have excess exactly $K$. Consequently every nonempty residue class passing a finite test contains an entire subprogression of starts of finite excess passing the same test, by choosing $-h$ in that class and refining the modulus.

## 2. A sharp result near the exceptional start

Put $z=x+2$. Three distinct offsets give
$$
 1+D_1(x)+D_3(x)=z^3.
$$
In particular $E(a,p)\ge3k$ if $k=v_p(a+2)$. This improves the slope of the two-term bound in Bado’s Proposition 8.1.

**Optimal fixed offsets.** Suppose $k\ge1$. To reach positive valuation, offset 1 must occur, since all offsets from 2 onward have a factor $z$. Removing this factor gives
$$
 P(x)/z=1+\sum_{j\ge2}\epsilon_j W_j(x),\qquad
 W_j(x)=\prod_{1\le i\le j,\ i\ne2}(x+i).
$$
At $x=-2$ the right side equals $1-\sum_{j\ge2}\epsilon_j(j-2)!$. It vanishes exactly when the remaining offsets are either $\{2\}$ or $\{3\}$, giving $P=z^2$ and $P=z^3$ respectively. For any other fixed pattern containing offset 1 the valuation is eventually $k$ plus a constant as $k$ grows. More quantitatively, beating $3k$ forces the nonzero integer $1-\sum\epsilon_j(j-2)!$ to be divisible by $p^k$, by reducing the quotient modulo $p^k$. The largest offset $J$ must satisfy
$$
 p^k\le1+\sum_{i=0}^{J-2} i!.
$$
In particular $J\ge(1-o(1))k/\log_p k$ at fixed $p$, by bounding the sum by $1+(J-1)(J-2)!$.

**Arbitrarily high finite excess on fixed shells.** Fix any $n$ with $k=v_p(n!)\ge2$. Use offsets $0,1,2,n+2$. Their polynomial is
$$
 P(x)=(x+2)Q(x),\qquad Q(x)=x+2+W_{n+2}(x).
$$
For $x\equiv-2\pmod p$, at least two different factors of $W_{n+2}$ are divisible by $p$, since $n\ge2p$. Thus $Q'\equiv1\pmod p$ throughout the ball and $v_p(Q(-2))=k$. Hensel lifting supplies a root $\alpha$ in this ball with $v_p(\alpha+2)=k$. Indeed the difference quotient of $Q$ between any two distinct points of the ball is $1\bmod p$. For any $H>k$, every ordinary start congruent to $\alpha\bmod p^H$ gives valuation at least $H+k$ on this pattern. The refinement in §1 gives a subprogression on which the full excess is finite and at least $H+k$. In this assertion $k$ stays fixed as $H$ grows. This is consistent with the slope bound, which fixes the pattern and lets $k$ grow.

## 3. Six digits at once for 47

Let $p=47$. Define
$$
 c_r=\prod_{i=1}^r(i-p)\quad(0\le r\le37).
$$
The subset sums of these 38 numbers fill $\mathbb Z/p^6\mathbb Z$. Two exact computations verified this. The [first verifier](lift.cpp) uses about 2.7 GB of memory. Compile with a C++17 compiler, for example with `g++ -O3 -std=c++17 lift.cpp -o lift`. The following recurrence describes the test, with $M=p^6$.

1. Start with the bit for residue zero set and all other bits clear.
2. For each $c_r$, replace the vector by its union with a cyclic translate by $c_r$ positions, using the old vector for both inputs.
3. Count set bits. Stop once every residue occurs.

Each bit represents a subset sum, since each term can be included once or omitted. For 35, 36, 37 and 38 terms the counts were 10,348,504,267, 10,761,906,175, 10,779,185,585 and **10,779,215,329**. The final count equals $47^6$.

The [second verifier](verify6.cpp) reverses the order and uses absolute values, writing shifted words to their destinations instead of reading from shifted sources. Negating one weight translates the set of subset sums because $\{0,-c\}=\{0,c\}-c$. Thus full coverage is equivalent in the two tests. The second test checks all the words of the final bit vector directly.

For a positive multiple $m$ of $p$ let $w=v_p(m!)$, $t=v_p(m+p)$ and $q=\min(t,6)$. Then
$$
 (m+r)!/m!\equiv c_r\pmod {p^q},
$$
because $m\equiv-p\pmod{p^q}$. Given any partial sum of factorials below $m$ divisible by $p^w$, the block from $m$ to $m+37$ can lift it to precision $w+q$ by dividing by $p^w$ and using the unit $m!/p^w$. The next full block begins with valuation $w+t$. Thus jumps of size at most six cause no obstruction once a full block is available.

For $a=1$, start with $1!+(p-1)!$, divisible by $p$ by Wilson’s theorem. Run the preceding induction for $m=p,2p,\ldots,p^7-p$. Only the last jump has size seven. The result reaches
$$
 v_p((p^7)!)-1=\frac{p^7-1}{p-1}-1=11{,}013{,}546{,}096.
$$
All choices use distinct indices. The calculation establishes existence without constructing the enormous sum.

## 4. Many compatible starts

Continue with $p=47$. Use $Q_0=x+2+W_{2+10p}$ from §2 and its root $x_0$ with $v_p(x_0+2)=10$. At step $j\ge0$ put
$$
 n_j=2+(11+j)p,\quad w_j=v_p(W_{n_j}(x_j)),\quad t_j=v_p(x_j+n_{j+1}).
$$
Here $x_j$ is the current root of $Q_j$ on the ball $x\equiv-2\bmod p$, and $w_0=11$ by direct factor counting. We add a subset of $W_{n_j+r}$, $0\le r\le37$, to $Q_j$. After multiplication by $x+2$ these are unused offsets of $P$. All these polynomials $W$ have derivative zero modulo $p$ throughout the ball, by the factor count in §2. Every new $Q$ still has difference quotients $1\bmod p$ and a unique root there.

Write $L_j=\log_p(j+1)$ and $b_j=11+\lceil6L_j\rceil$. Discard the node if $t_j\ge b_j$, including an infinite valuation. At every retained step $t_j<w_j$, since inductively $w_j\ge11+j$ and $\lceil6L_j\rceil\le j$ for $j\ge2$ (for $j=1$ the ceiling is 2, but $t_1=1$). In fact $t_j=1$ for $j=0,1$, as all roots stay equal to $-2$ modulo $p^{10}$.

**Branch count.** Set $q_j=\min(6,t_j)$. The ratios $W_{n_j+r}(x_j)/W_{n_j}(x_j)$ are congruent to $c_r\bmod p^{q_j}$. By §3 the new values of $Q$ at $x_j$ realize every multiple of $p^{w_j}$ modulo $p^{w_j+q_j}$. The new roots $x_{j+1}$ realize all the corresponding lifts of $x_j$ to that precision. To see this, Taylor expansion at $x_j$ gives displacement equal to the negative new value divided by the new derivative modulo $p^{w_j+q_j}$, since $w_j\ge q_j$. The derivative of each added term actually vanishes modulo $p^6$ because even after omitting a factor there remain at least ten factors divisible by $p$. The derivative in the displacement formula is therefore independent of the subset modulo $p^{q_j}$.

Select one child for each of these $p^{q_j}$ lifts, with equal probabilities. A shift by a multiple of $p^{w_j}$ preserves the valuation of $W_{n_j}$ at the root because its derivative vanishes modulo $p$, and preserves $t_j$ since $t_j<w_j$. All intervening factors are units. Hence
$$
 w_{j+1}=w_j+t_j.
$$
This proves the induction and preservation of the initial ten digits. Sibling balls of precision $w_{j+1}$ are disjoint and lie in the parent ball of precision $w_j$. All infinite paths converge, and each limiting point passes every normalized precision test using finite prefixes of its path.

**Discarded probability.** Before the first discard on a path, $t_i$ for $i<j$ is still the valuation of $x_j+n_{i+1}$, by the preceding preservation. For each $r\ge1$, divisibility by $p^r$ holds at one residue of $i$ modulo $p^{r-1}$ because $x_j\equiv-2\bmod p$. Its count for $0\le i<j$ thus differs from $j/p^{r-1}$ by at most one. Summing over $r\le b_j$ yields
$$
 w_j\le11+\frac{pj}{p-1}+b_j,\qquad
 S_j:=\sum_{i<j}q_i\ge d\frac{pj}{p-1}-6,
 \quad d=1-p^{-6}.
$$
The second estimate sums just the first six counts. Each node at step $j$ has probability $p^{-S_j}\le p^{-j}$ before testing for discard.

A first discard at $j$ requires $p^9\mid 12+j$, since $x_j\equiv-2\bmod p^{10}$. Thus $j\ge p^9-12$ and $L=L_j\ge8$. Take $i=\lfloor2L\rfloor<j$. Every ancestor at step $i$ has
$$
 w_i\le23+\frac{2pL}{p-1}+6\log_p(2L+1)\le11+6L\le b_j.
$$
For the middle inequality use $\log_p(2L+1)\le L/4$ for $L\ge8$, immediate at 8 and then by derivatives. The discard condition puts $x_j$ in the single ball $-n_{j+1}\bmod p^{b_j}$. At most one disjoint ancestor ball at step $i$ can contain such a point. The mass lost at $j$ is therefore at most $p^{-i}\le p/(j+1)^2$. Summing from $p^9-12$ on gives loss below $1/2$.

**Counting the surviving starts.** For $H\ge11$ stop each surviving path where $w_j\le H<w_{j+1}$. A given class modulo $p^H$ meets at most one such stopped node, because these nodes have disjoint balls of precisions at most $H$. Since $j\le H$,
$$
 H<w_j+b_j\le35+\frac{pj}{p-1}+12\log_p(H+1),
 \qquad S_j\ge dH-41-12\log_p(H+1).
$$
Each class has surviving mass at most $p^{41-dH}(H+1)^{12}$. The total surviving mass exceeds $1/2$, proving the stated bound. For smaller $H$ it follows from one surviving path. Every positive integer in such a class passes by §1, and each class contains a subprogression of finite excess. Finally, for any $s<d$ the bound on mass is $O_s(p^{-sH})$. Covering the surviving set by $p$-adic balls and adding their masses gives Hausdorff dimension at least $s$, hence at least $d$.

## What remains

A fixed positive integer must survive every jump without changing its digits. Even a set of very large Hausdorff dimension can avoid all positive integers. The block computation handles six digits, and higher jumps recur without bound. Neither the classification in catalogue 954 nor the existence of a fixed unbounded pair follows here.
