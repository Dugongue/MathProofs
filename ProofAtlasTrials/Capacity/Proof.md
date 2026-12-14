# What information does a graph capacity algorithm recover?

[ProofAtlas](https://www.proofatlas.ai/open-problems/) #294 asks for arbitrary absolute precision on nonempty finite graphs. This note gives an equivalence, then shows why a proof using just the abstract spectral axioms would fail. The graph problem remains open here.

## 1. A computable family of sharp upper bounds

Use the graph semiring with disjoint union, strong product and the preorder given by homomorphisms on complements. A spectral point is a monotone unital semiring homomorphism to the nonnegative reals. Let $\Delta$ be their space. Write $E_n$ for the edgeless graph on $n$ vertices. Since $E_1\le G\le E_{|G|}$ for nonempty $G$, each value lies in $[1,|G|]$. The defining equalities and inequalities make $\Delta$ closed in a countable product of compact intervals. Call $f$ minimal if $g\in\Delta$ and $g\le f$ on every graph imply $g=f$.

We use two theorems. By [Zuiddam](https://arxiv.org/abs/1807.00169), the Shannon capacity $\Theta(G)=\sup_{k\ge1}\alpha(G^{\boxtimes k})^{1/k}$ equals $\min_{\Delta} f(G)$. By [Vrana, Proposition 4.3](https://arxiv.org/pdf/1903.01857#page=13), each $f$ takes the maximum on graph joins (add every cross edge). Taking a minimum **after** this maximum keeps the same spectral point in every constraint. We do not interchange the two operations.

**Theorem A.** Relative to any fixed oracle, the following are equivalent.

1. There is a uniform algorithm for $\Theta$.
2. There is a uniformly computable sequence of minimal spectral points dense in the set of all minimal points for pointwise convergence.
3. There is a uniformly upper semicomputable sequence of spectral points $f_i$ with $\inf_i f_i(G)=\Theta(G)$ on every graph.

Computability here uses rational approximations of error at most $2^{-t}$ on input of the graph, precision and, when applicable, sequence index. In (3) one need only enumerate rational strict upper bounds. There is no claim that every minimizer is computable.

**Reason for (2) implying (3).** Minimize $f(G)$ first. On this compact face minimize $\sum_{i\ge1}2^{-i} f(G_i)/|G_i|$ for a fixed effective enumeration of all nonempty finite graphs. Uniform convergence gives continuity. Any point strictly below the resulting point would improve the second minimum while retaining the first. Density now suffices. For (3) implying (1), dovetail strict upper bounds with the lower bounds from actual finite codes until the gap is small. This is the familiar one-sided issue in [Boche and Deppe](https://arxiv.org/abs/2010.06873).

### From scalar values to a single coherent point

Write $x_i=f(G_i)/|G_i|$. For a nonempty finite list $B$ of rational upper bounds $(i,b)$ put

$$
M(B)=\min_{f\in\Delta}\max_{(i,b)\in B}(x_i-b).
$$

A **single** capacity query computes this real. Choose an integer $C$ larger than all $b$ and positive, then an integer $D>0$ clearing the denominators of $1/|G_i|$ and $C-b$. Join the graphs formed, for each constraint, by the disjoint union of $D/|G_i|$ copies of $G_i$ and $E_{D(C-b)}$. For this join $J$ we have $M(B)=\Theta(J)/D-C$. In particular strict feasibility is $M(B)<0$.

Here is a selection algorithm starting in any strictly feasible $B$. Maintain a rational $0<\rho\le1$ with $M(B)\le-\rho$. At a step choose a coordinate $i$ and an integer $N\ge2$. Define

$$
m_k=\min(0,M(B\cup\{(i,2k/N)\})),\qquad 0\le k\le N.
$$

Then $m_0=0$, $m_N\le-\rho$, and the sequence decreases weakly. Some drop is at least $\rho/N$. Find a rational $u>0$ and $1\le k\le N$ with

$$
m_k< -u-\rho/(4N),\qquad m_{k-1}> -u+\rho/(4N).
$$

This is a finite-precision step. For example approximate each $m_k$ within $\rho/(16N)$, choose the largest observed drop and use the negative midpoint of its approximate endpoints. The true endpoints are each more than $\rho/(4N)$ away on the required sides.

Append $(i,2k/N)$ and subtract $u$ from **every** bound, including the new one. Call this list $B'$. Then $M(B')<-\rho/(4N)$ by translation, so we can continue with $\rho'=\rho/(4N)$. Every point meeting the new weak bounds satisfies

$$
2(k-1)/N-u < x_i\le 2k/N-u .
$$

Indeed violating the lower bound would give $m_{k-1}\le-u$ using the tightened old constraints. This simultaneous tightening is what prevents an unattainable lower endpoint from a different fibre.

At round $r\ge1$ treat coordinates $1,\ldots,r$ with $N=2^{r+1}$. The weak solution sets are nested nonempty compact sets with coordinate widths tending to zero. Their intersection is a singleton computable by the displayed intervals. It is minimal because each set is downward closed inside $\Delta$. It meets the original strict constraints because the first tightening was positive. All precisions after the initial margin is supplied have an explicit recursion.

For uniform enumeration, list all rational $B$ with candidate margins $\rho=2^{-s}$, $s\ge0$. Test if an approximation to $M(B)$ within $\rho/2$ is less than $-3\rho/2$. Upon failure substitute the fixed constraint $x_1<3$ with margin one. Every strictly feasible list succeeds for some $s$. To see density at any minimal $x$, consider the upper boxes $y_i\le b_{i,r}$ for $i\le r$ with rational $x_i<b_{i,r}<x_i+2^{-r}$. Any limit of a subsequence of selected points as $r\to\infty$ is below $x$, hence equals $x$. Compactness gives convergence. This proves (1) implying (2).

**Scope.** The forward argument works for any compact family in $[0,1]^{\mathbb N}$ with computable signed minima $M$. It also gives the distance in the sup norm from a finite rational vector of thresholds to the upward closure of the corresponding coordinate projection, namely $\max(0,M(B))$ for one constraint per coordinate. The theorem does not recover arbitrary dominated points or select an exact minimizer for a prescribed graph.

## 2. A realization theorem and a barrier

Does decidability of all finite comparisons together with spectral duality, computable rank, and the maximum rule suffice to compute the asymptotic subrank? Even jointly these properties fail in the following abstract models. We use the usual [Strassen semiring framework](https://arxiv.org/abs/1807.00169). The models below are **not** realizations by graphs.

**Theorem B.** Let $K$ be any nonempty effectively closed subset of $[0,1]^{\mathbb N}$, specified by enumerating rational open cylinders covering exactly its complement. There is a computably presented commutative semiring with a decidable Strassen preorder, computable rank and subrank, finitely many elements of each bounded rank, and a computable binary operation giving maximum at every spectral point. Its entire spectrum consists of a greatest point and an incomparable family of minimal points homeomorphic to $K$. Asymptotic subrank is the minimum of their evaluations. Computing this function is equivalent, uniformly relative to the description of $K$, to computing distances to every finite initial projection of $K$ at rational arguments in its unit cube (sup norm).

**Construction.** Use two coordinates $X_i,Y_i$ for each $i\ge1$, each in $[2,i+4]$. Write $T$ for the top corner of this box. Inside the box put

$$
A=\{T\}\cup\{(2+x_i,3-x_i)_{i\ge1}: x\in K\}.
$$

Compute nested closed sets $A_s$ with intersection $A$, retaining $T$ separately and, in the other branch, imposing the paired parametrization on the first $s$ pairs and all pairs mentioned by the exclusions printed through stage $s$, together with those exclusions on their parameters. Each stage is a union of the singleton top corner and a finite rational semialgebraic cylinder. The top is checked separately. A stage counts computation steps, so finite enumerations pose no problem.

Take the functions on the full box generated by nonnegative integer constants and the coordinates under addition, multiplication and pointwise maximum. Equality on the box is decidable by real closed field quantifier elimination on the finitely many coordinates involved. Use the least equivalent expression in a length-ordered enumeration as canonical representative. All nonzero functions are at least one everywhere. Write $H(q)=q(T)$. Define

$$
p\preceq q \quad\Longleftrightarrow\quad p\le q\ \text{pointwise on }A_{H(q)}.
$$

This comparison is decidable by the same finite procedure. It implies $H(p)\le H(q)$, so transitivity follows by nestedness. Adding the same function, multiplying by a nonzero function, or taking maximum with the same function can only increase the right-hand height. Multiplication by zero is immediate. The order on natural numbers is standard, and $p\preceq H(p)\,q$ for nonzero $q$. Thus all Strassen preorder conditions hold.

The least constant above $p$ is $H(p)$ and the greatest constant below it is $\lfloor\min_{A_{H(p)}}p\rfloor$, both computable. To see effective finiteness at bounded height $R$, distribute products and sums over maximum to express an element as a finite maximum of nonnegative integral polynomials. Each surviving monomial has value at most $R$ at $T$, so variables, exponents and coefficients range over computably finite lists. The same is true of polynomials and of subsets of this list. Zero is separate.

**Spectrum.** Every evaluation on $A$ is monotone. Conversely, for any spectral point $f$, the inequalities $2\preceq X_i,Y_i\preceq i+4$ give a coordinate tuple $z$ in the box. For $w=\max(p,q)$, use $w\ge p,q$ and $w^m\le p^m+q^m$ on the whole box. Applying $f$ and taking roots gives $f(w)=\max(f(p),f(q))$. Thus $f$ is evaluation at $z$.

If $z\notin A$, some finite projection separates it from a compact projection of $A$. Choose a rational ball around the projected $z$ disjoint even in its closure from that projection. Radius squared minus squared Euclidean distance from the centre, after clearing denominators, has the form $p-q$ for nonnegative integral polynomials, with $p(z)>q(z)$ and $p<q$ everywhere on $A$. The latter strict inequality holds already on some $A_s$ by compactness. As $q$ is nonzero, a large positive integer $b$ gives $H(bq)\ge s$ and hence $bp\preceq bq$, contradicting monotonicity. This proves the spectral assertion. The paired coordinates force incomparability, and the coordinate maps give the asserted homeomorphism.

**Limit and information content.** If $H(p)>1$, subrank at power $m$ is

$$
\left\lfloor\left(\min_{A_{H(p)^m}}p\right)^m\right\rfloor .
$$

The minima increase to $\min_A p$ by compactness. The floor costs at most a factor two before taking roots. Heights zero and one are constant cases. Thus asymptotic subrank $Q_\infty$ is exactly $\min_A p$. Since $T$ dominates all paired points, the minimum can be taken on the paired points.

For a rational $a\in[0,1]^d$, clear denominators by $D$. Form the maximum of the following $2d$ functions, $1\le i\le d$,

$$
D X_i+D(1-a_i),\qquad D Y_i+D a_i.
$$

Its $Q_\infty$ equals $D(3+\operatorname{dist}_\infty(a,\pi_d K))$. Conversely, distance queries give finite nets approximating $\pi_d K$ from a rational grid of mesh $\epsilon$. Keep grid points with estimated distance at most $2\epsilon$ using error $\epsilon/2$. These cover the projection within $\epsilon$ and are within $3\epsilon$ of it. Each expression has a computable Lipschitz bound there, obtained recursively from sums, maxima, and products using heights as bounds. Taking minima on these nets gives the desired precision.

### Two different obstructions

* Take $K$ to consist of bit sequences with $x_i=1$ whenever machine $i$ halts on blank input. It is effectively closed. Every asymptotic subrank is an integer, since all paired evaluations are integral. Yet $Q_\infty(X_i)=3$ if the machine halts and $2$ otherwise. Even error $1/4$ uniformly is impossible. The entire function has exactly the halting degree since the oracle fixes the constraints on any finite set of bits. There is a computable greatest point, and the finite-height lists are effective.
* Let $a=\sum_{i\ge1,\ i\text{ halts}}4^{-i}$, and take $K=[a,1]\times[0,1]^{\mathbb N}$. It is effectively closed by the increasing rational approximations to $a$. Now even the single value $Q_\infty(X_1)=2+a$ is noncomputable. After subtracting earlier digits, the tail following digit $i$ is at most $4^{-i}/3$, so computing $a$ would decide the halting set.

The first example can even be made multiplicative and additive at the limit by using only $X_i$, dropping $Y_i$, and retaining the bit constraints and the top point. The halting indicator vector gives a **least** evaluation, so every minimum is realized by that one point. The proof of the spectrum and limit is unchanged. The distance assertion for paired coordinates is not needed in this variant.

The undecidability here is carried by which finite comparisons become available at increasing heights. The graph case has additional combinatorics. Transferring this obstruction to actual finite graphs would require a reduction preserving the limiting minima. Neither a finite comparison algorithm nor the abstract representation gives such a reduction.
