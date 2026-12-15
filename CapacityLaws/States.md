# Common zero-error codes from ordinary Shannon capacities

Let $S$ be a nonempty finite family of confusability graphs on the same alphabet $X$ of size $d\ge1$. The unknown state stays fixed throughout the block. A common code $D\subseteq X^n$ must separate every two distinct words in every state. Separation in state $s$ means that some coordinate has distinct nonadjacent letters in $G_s$. The coordinate may depend on the state.

There is a complete rule for **all multiplicative weight inequalities on all common codes**. Each valid inequality factors into inequalities valid in individual states, using at most $d$ states. The bound is sharp. Ordinary Shannon capacities of graphs on at most $dk$ vertices determine the whole weighted capacity function within a factor $1+d/k$, uniformly over weights and the number of states. The reduction uses independent copies of letters in each individual graph.

We use the family theorem of Gargano, Körner and Vaccaro. No arithmetic conjecture, assumption of perfect graphs or finite attainment enters the results.

## 1. Weight inequalities and the factorization theorem

For positive weights $w=(w_i)_{i\in X}$ put

$$
w(v)=\prod_{j=1}^n w_{v_j},\qquad
Z_D(w)=\sum_{v\in D} w(v),\qquad
W_S(w)=\lim_{n\to\infty}\left(\max_D Z_D(w)\right)^{1/n}.
$$

Here $D$ ranges over common codes of length $n$. Concatenation makes the maximum supermultiplicative, so the limit equals the supremum. It lies between $\max_i w_i$ and $\sum_i w_i$. Write $W_s$ for the single-state function and $C_S=W_S(\mathbf1)$. For one state $C_{\{s\}}$ is the ordinary Shannon capacity $\Theta(G_s)$ in multiplicative units. All logs are natural.

Call $x>0$ admissible for a family if $Z_D(x)\le1$ for every code at every length. Equivalently $W_S(x)\le1$. In particular $x_i\le1$.

**Theorem 1 (factorization).** A vector $x>0$ is admissible for $S$ if and only if there exist a nonempty $I\subseteq S$ with $|I|\le d$, numbers $\lambda_s>0$ summing to one on $I$, and vectors $x_s$ admissible for their individual states such that

$$
x_i=\prod_{s\in I}x_{si}^{\lambda_s}\quad(i\in X).
$$

For $x=w/W_S(w)$ one can and must have $W_s(x_s)=1$ in every used state. Moreover every such factorization works simultaneously at **every** optimizing input distribution in the sense of Section 2.

Sufficiency follows immediately by Hölder's inequality on the code. Necessity says that this way of combining individual inequalities is complete, even though a common code may use entirely different coordinates to separate the same two messages in different states.

Two consequences are

$$
W_S(w)=\min_{\substack{\varnothing\ne I\subseteq S\\|I|\le d}} W_I(w)
=\min_{I,\lambda,x_s}\max_{i\in X}\frac{w_i}{\prod_{s\in I}x_{si}^{\lambda_s}},
$$

where the last minimum uses the single-state constraints above. Indeed the factorization of $w/W_S(w)$ certifies the same upper bound on $W_I(w)$, and removing states can only increase capacity.

## 2. From the family theorem to weighted capacities

Write $\Delta_X$ for the probability simplex. A word has type $p$ if its empirical letter frequencies are $p$. For a single state let $h_s(p)$ be the limit as $\delta\downarrow0$ of the limsup in $n$ of $n^{-1}\log |D|$ maximized over state-$s$ codes whose words have types within $\delta$ of $p$ in maximum norm. This function takes values in $[0,\log d]$. We use the following external input, the [Gargano–Körner–Vaccaro family theorem as stated by Korándi, Theorem 2.1](https://korandi.org/docs/rainbowsat2.pdf#page=2), applied to the complements because the cited convention puts edges at distinguishable pairs.

$$
\log C_S=\max_{p\in\Delta_X}\min_{s\in S}h_s(p).
$$

For clarity we supply the passage to weights, including the treatment of different copies of a confusable letter.

**Lemma 2.** Each $h_s$ is concave and upper semicontinuous. For every $w>0$,

$$
\log W_S(w)=\max_{p\in\Delta_X}\left(\min_s h_s(p)+p\cdot\log w\right).
\tag{1}
$$

**Proof.** There are at most $(n+1)^d$ types. Keeping a largest type class gives, for every $p$, a sequence of single-type codes with lengths tending to infinity, types tending to $p$ and rates tending to $h_s(p)$. Conversely every such sequence has limsup rate at most $h_s(p)$ by definition. Upper semicontinuity follows by choosing one sufficiently long realizing code near each term of a converging sequence of distributions. Concavity follows by concatenating copies of two realizing codes in proportions of total lengths tending to the desired mixing weights.

For a vector $m$ of positive integers replace $i$ by $m_i$ independent copies. Distinct groups are joined completely exactly when their original vertices are adjacent. Denote the resulting graph by $G_s[m]$ and the family by $S[m]$. At **every length** the maximum unweighted code size in $S[m]$ equals $\max_D Z_D(m)$ in $S$. Lifting all words of $D$ with all possible copy labels gives the lower bound. In the opposite direction choose one copy uniformly and independently for each pair (coordinate, original letter). Keep only expanded words using the chosen copies. Their projections are distinct and form a common code, since equal original letters now have equal copies at each coordinate. Each expanded word with projection $v$ survives with probability $1/m(v)$. The expected $m$-weight of the projected code equals the original expanded code size. This proves the identity and hence

$$
C_{S[m]}=W_S(m),\qquad \Theta(G_s[m])=W_s(m).
\tag{2}
$$

Let $q$ be a distribution on copies projecting to $p$. Then the expanded single-state profile satisfies

$$
h_{s[m]}(q)\le h_s(p)+p\cdot\log m.
$$

Indeed take realizing single-type codes on the copies. All projected words of a given code have the same type $p_n$, so the selection just used retains in expectation the fraction $\exp(-n p_n\cdot\log m)$ and gives a projected code of that type. Equality holds simultaneously for all states at $q_{ia}=p_i/m_i$. To see this, lift realizing single-type codes of type $p_n$ separately for each state, requiring counts for the $m_i$ copies to divide the $np_{ni}$ occurrences of each letter as equally as possible. Balanced counts maximize the multinomial coefficient, so each original word has at least

$$
\frac{\exp(n p_n\cdot\log m)}{(n+1)^{\sum_i m_i}}
$$

lifts of that prescribed type. Their types tend to $q$, which proves the equality.

Apply the family theorem on the expanded alphabet and optimize first over $q$ projecting to $p$. This gives (1) for $m$. Positive homogeneity gives the rational case. Both sides of (1) change by at most $\|\log w-\log w'\|_\infty$ when weights change from $w$ to $w'$, by comparing word weights on the left and linear expressions on the right. This proves (1). $\square$

## 3. Proof of the factorization and simultaneous equality

Use cost coordinates and define

$$
B_S=\{a\in\mathbb R^d:W_S(e^{-a})\le1\}
=\{a:p\cdot a\ge\min_s h_s(p)\text{ for every }p\in\Delta_X\}.
$$

Exponentials and logarithms of vectors act coordinatewise. By (1), $B_S$ and the individual $B_s$ are closed, convex, upward closed and contained in the nonnegative orthant. They contain $(\log d)\mathbf1$.

For every $p\in\Delta_X$,

$$
h_s(p)=\inf_{a\in B_s}p\cdot a.
\tag{3}
$$

The lower bound on costs follows from the definition. For the reverse, strictly separate $(p,h_s(p)+\epsilon)$ from the closed convex hypograph of $h_s$ in $\Delta_X\times\mathbb R$. The vertical coefficient on the side maximizing at the separated point is positive, since the hypograph contains $(p,h_s(p))$ and extends downward. The separating affine majorant of $h_s$ takes value at most $h_s(p)+\epsilon$ at $p$. On the simplex it is $q\mapsto q\cdot a$ for its vector of vertex values, so $a\in B_s$. This argument permits boundary distributions.

In fact

$$
B_S=\operatorname{conv}\bigcup_{s\in S} B_s.
\tag{4}
$$

The right side is upward closed. It is closed as well. In a convergent sequence of mixtures combine repeated states by convexity, pass to convergent weights and take subsequential limits of all weighted summands, which are bounded by nonnegativity. Positive limiting weights give points in the corresponding $B_s$ after division. The remaining summands have nonnegative limits that can be absorbed by upward closure. Now a point outside the hull can be strictly separated below by a linear functional with nonnegative coefficients, since the hull extends upward. Normalize these coefficients to $p\in\Delta_X$. The infimum on the hull equals $\min_s h_s(p)$ by (3), so the point lies outside $B_S$. The other inclusion is immediate.

Set $r=\log W_S(w)$ and $a=r\mathbf1-\log w$. Choose any optimizer $p$ of (1). Then $a\in B_S$ and $p\cdot a=\min_s h_s(p)$. In any representation $a=\sum_s\lambda_s a_s$ from (4), every positive-weight summand must satisfy

$$
p\cdot a_s=h_s(p)=\min_t h_t(p).
\tag{5}
$$

This holds for each optimizer, as $p\cdot a_s\ge h_s(p)\ge\min_t h_t(p)$. In particular $W_s(e^{-a_s})=1$ by (1) for a singleton. Fixing one optimizer puts all used vectors in one affine hyperplane of dimension $d-1$. Carathéodory's theorem there reduces the mixture to at most $d$ points. Combining repetitions and exponentiating proves Theorem 1 at the normalized weight. For any admissible $x$ apply this to $w=x$ and multiply each resulting vector by $W_S(x)\le1$. $\square$

## 4. A uniform reduction to finite lists of ordinary graphs

For $k\ge1$ take just the ordinary capacities of the graphs $G_s[m]$ with $m\in\{1,\ldots,k\}^X$. Define

$$
U_k(w)=\max_{p\in\Delta_X}\min_{s,m}
\left(\log\Theta(G_s[m])+p\cdot\log(w/m)\right).
$$

After the list is given this is a linear program, maximizing a scalar bounded above by the displayed affine functions.

**Theorem 3.** Simultaneously for all positive $w$,

$$
0\le U_k(w)-\log W_S(w)\le\log(1+d/k).
\tag{6}
$$

The list has at most $|S|k^d$ graphs, each on at most $dk$ vertices. Errors of at most $\delta$ in the supplied log capacities add at most $\delta$ in absolute error to $U_k(w)$.

**Proof.** For a single state, (1) and (2) bound $h_s(p)$ above by $\log\Theta(G_s[m])-p\cdot\log m$, which proves the first inequality. We need the following additive bound for nonnegative increments $y$ and positive $x$.

$$
W_s(x+y)\le W_s(x)+\sum_i y_i.
\tag{7}
$$

Expand the word products of a code by the subset $J$ of positions contributing a $y$ factor. Fix the letters in $J$. The remaining words form a code because all deleted coordinates agree. Their $x$-weight is at most $W_s(x)^{n-|J|}$, with the empty block contributing at most one. Sum the $y$ weights over the fixed letters and then sum over $J$ by the binomial theorem.

Use a factorization of $w/W_S(w)$ from Theorem 1. Round each $k x_{si}$ upward to $m_{si}\in\{1,\ldots,k\}$. By (7), $\Theta(G_s[m_s])=W_s(m_s)\le k+d$. For every $p$, bound the minimum in $U_k$ by the weighted average over these pairs $(s,m_s)$. It is at most

$$
\log(1+d/k)+p\cdot\left(\log w-\sum_s\lambda_s\log x_s\right)
=\log(1+d/k)+\log W_S(w).
$$

The perturbation claim follows since both minimum and maximum preserve a uniform error bound. $\square$

In particular the ability to approximate ordinary finite-graph Shannon capacity to arbitrary accuracy is equivalent to the same ability for arbitrary finite fixed-state families. One implication uses (6), the other takes one state. The reduction supplies no procedure for evaluating the ordinary capacities themselves. It does not represent the answer as the capacity of a single finite graph.

### Prescribed counts, including distributions on faces

The same list gives a uniform bound **before** maximizing over input laws. Write $M_S(n,p_n)$ for the maximum common code size of exact type $p_n$ with denominator $n$. For every sequence of types $p_n\to p$,

$$
\lim_{n\to\infty}\frac{\log M_S(n,p_n)}{n}
=\min_s h_s(p)=:h(p),
$$

and simultaneously for all $p$,

$$
0\le\min_{s,m}\left(\log\Theta(G_s[m])-p\cdot\log m\right)-h(p)
\le\log(1+d/k).
\tag{8}
$$

To prove (8), choose a minimizing state at $p$ and by (3) an $a\in B_s$ with $p\cdot a\le h(p)+\epsilon$. Round $ke^{-a}$ upward as in Theorem 3 and let $\epsilon\downarrow0$. The lower bound is the same as in that theorem.

For the limit, define the approximate-type profile of common codes as in Section 2. It is concave and upper semicontinuous by the same concatenation and extraction arguments. Its maximum after adding any $p\cdot\log w$ equals $\log W_S(w)$. Indeed realizing single-type codes give one inequality, and a type carrying at least a fraction $(n+1)^{-d}$ of the optimal code weight gives the other by taking a subsequence of converging types. Consequently this profile equals $h$ by (1) and the separation argument of (3), since both profiles give precisely the same set of affine majorants.

It remains to pass from realizing subsequences to the prescribed counts. Fix $0<\rho<1$. Choose a realizing common code of length $\ell$, rate at least $h(p)-\rho$, and type $q$ so close to $p$ that $(1-\rho)q_i<p_i$ for every $p_i>0$, and that $q$ gives mass at most $\rho$ to letters outside the support of $p$. Fix the positions and values of all such outside letters by keeping a largest class, then delete those positions. There are at most $\exp(\ell[H_2(\rho)+\rho\log d])$ classes for $\rho<1/2$, by the binomial bound at the actual outside mass, where $H_2$ denotes binary entropy. Deletion preserves separation since those coordinates were fixed. Concatenate $\lfloor (1-\rho)n/\ell\rfloor$ copies of the resulting code. For large $n$ the count of every letter used is at most $np_{ni}$ by the strict inequalities. Append one fixed suffix supplying exactly the missing counts. This yields liminf rate at least

$$
(1-\rho)\big(h(p)-\rho-H_2(\rho)-\rho\log d\big).
$$

Let $\rho\downarrow0$. The reverse bound follows from the approximate-type definition.

**Comparison law.** For two families $S,T$ on $X$ and $c\ge0$, the following conditions are equivalent.

* At every limiting type the log rate of $S$ exceeds that of $T$ by at most $c$.
* $C_{S[m]}\le e^c C_{T[m]}$ for every positive integer multiplicity vector $m$.
* Whenever $x$ is admissible for $T$, the vector $e^{-c}x$ is admissible for $S$.

Indeed the first implies the second by (1) and (2). The second extends to all positive weights by homogeneity and continuity, giving the third. The third says $B_T+c\mathbf1\subseteq B_S$. Taking infima against $p$ gives the first by (3) and (4). Thus the largest rate advantage over all prescribed counts is also the supremum of the log capacity advantages over independent-copy expansions.

## 5. Finite-block equality and rigidity

Fix a factorization from Theorem 1 of $w/W_S(w)$, and a nonempty length-$n$ common code $D$. On its words put

$$
P(v)=w(v)/Z_D(w),\qquad Q_s(v)=x_s(v)/Z_D(x_s).
$$

Write $D_{\rm KL}(P\|Q)=\sum_v P(v)\log(P(v)/Q(v))$.

**Theorem 4.** The finite-block deficit splits exactly as

$$
n\log W_S(w)-\log Z_D(w)
=\sum_{s\in I}\lambda_s
\left(-\log Z_D(x_s)+D_{\rm KL}(P\|Q_s)\right).
$$

Every term in parentheses is a sum of nonnegative quantities. Consequently exact attainment holds if and only if $x_s(v)=P(v)$ on $D$ for every used state. For $w=\mathbf1$ this forces every word's vector of counts $b(v)$ to satisfy

$$
b(v)\cdot\log x_s=-n\log C_S\quad(s\in I).
$$

**Proof.** Take the $P$-expectation of $\log P(v)-\sum_s\lambda_s\log x_s(v)$ and substitute the factorization. Nonnegativity follows from admissibility and the relative entropy inequality, with equality in the latter exactly at equal laws. $\square$

For example, if the all-ones vector and the vectors $\log x_s$ span $\mathbb R^d$, every attaining unweighted code has a single type, uniquely determined independent of length. Its type must therefore be rational. Moreover, for any deficit $L$ the total $P$-mass of words satisfying $\log(P(v)/x_s(v))\ge t$ is at most $(L/\lambda_s+1/e)/t$ for each $t>0$. Indeed the expectation of this log ratio is at most $L/\lambda_s$, and its negative part has expectation at most $\sum_v x_s(v)/e\le1/e$ by $u\log(1/u)\le1/e$. Thus sublinear deficit forces the normalized log ratios to have vanishing positive tails at every fixed positive threshold. Negative tails below $-n\epsilon$ have mass at most $e^{-n\epsilon}$ by admissibility.

## 6. Sharpness and the cost of preserving every weight

**Theorem 5.** For each $d\ge3$, some family needs $d$ states to preserve even its unweighted capacity. In contrast, to preserve $W_S(w)$ simultaneously for all positive weights a family may require all $\binom{d}{\lfloor d/2\rfloor}$ states for $d\ge4$.

**Proof.** First take $d$ deterministic states. State $i$ reports only whether the letter equals $i$. Its profile is the binary entropy $H_2(p_i)$ in natural units. For a fixed type, each output pattern with the prescribed number of ones has a preimage of that type, and taking one word per pattern is optimal. The binomial estimate and the polynomial number of types give the profile. Some $p_i\le1/d$ and the uniform law achieves the bound, so $\log C_S=H_2(1/d)$. Removing any one state permits the uniform law on the other letters and gives at least $H_2(1/(d-1))>H_2(1/d)$.

For the second claim set $b=\lfloor d/2\rfloor$. For each $b$-subset $A$ of letters take a graph with a clique on $A$ and the remaining vertices isolated. Assign weight one on $A$ and $\epsilon>0$ elsewhere. In state $A$, words can be distinguished only by the pattern obtained by collapsing $A$ to one symbol, giving $W_S(w)\le 1+(d-b)\epsilon$. After deleting this state the two length-$b$ words formed by listing $A$ once and cyclically shifting that list are a common code for all remaining states. Indeed every other $b$-set misses some letter of $A$, which is isolated there and differs from its shifted partner. Both words have unit weight, giving capacity at least $2^{1/b}$. Small positive $\epsilon$ separates the values. This applies to every deleted state. $\square$

Thus the short factorization in Theorem 1 is local to the chosen weights. The uniform estimate in Theorem 3 retains the whole family and controls all weights at once.
