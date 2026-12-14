# When fractional witnesses recover integral ones

## 1. Three tests for an entire family

A fractional encoding of a discrete search problem can be much easier to solve than the original problem. We give sufficient conditions under which the gain survives the return to integer witnesses. They use different resources.

* **Local statistics.** Above a sharp half-density threshold on one bounded set of probes, only two successful probes and coarse rounding are needed for each sufficiently interior demand (§2).
* **Finite quotients.** Any positive lower bound on the density of successful residue probes suffices with more slack. The bound is linear in the reciprocal density. A separate randomized algorithm has polynomial overhead even given success on an unknown fraction of inputs, provided a positive lower bound is supplied (§§3–4).
* **Deterministic certificates.** At most logarithmically many probes in a lattice index suffice for a quantitative two-sided test of a universal conductor. There is also a version using short signed lifts. For any two matroids these lifts reduce to the fundamental cycles of a particular graph. Saturation of the move lattice alone implies eventual recovery, with an explicit distinction between small and large witness costs (§§5–7).

The results use addition of feasible witnesses. They apply to a translation whenever witnesses obtained by these operations decode to the original problem, with the indicated demand. A theorem about padded demands applies at the initial demand only if that demand contains the required reserve, or if a separate argument removes it. In particular no one-copy solution of Rota's conjecture is claimed here.

### Background and notation

Let $A$ be a finite list of integer columns in a real vector space with a specified lattice $\Lambda$ of rank $d\ge1$ in their span. Assume $A\subseteq\Lambda$ and define
$$
 S=\mathbf N A,\quad C=\mathbf R_{\ge0}A,\quad L=\mathbf Z A,\qquad 0\in\mathbf N .
$$
A witness for $z\in S$ is a vector of nonnegative integer coefficients. We allow binary multiplicities. Write $c$ for a **conductor** if $c+(C\cap\Lambda)\subseteq S$. In particular $c\in S$. The general existence of a conductor for an affine semigroup relative to its own lattice is classical. See [Aliev and Henk, *On Feasibility of Integer Knapsacks*](https://arxiv.org/abs/0911.4186) for the geometry of deep feasible demands. We seek quantitative, transferable certificates, including reductions in the number of **exact** decomposition problems one must solve. We give the proofs rather than assume a particular bound on holes. No claim of priority is made.

Local congruence tests alone recover exactly $L$. Indeed in a finite quotient nonnegative sums of the columns form the subgroup they generate. If $B$ is any independent sublist of size $d$ and $\Delta=[\Lambda:\mathbf Z B]$, then $\Delta\Lambda\subseteq\mathbf Z B$ by Lagrange's theorem. Thus membership in $L$ is already equivalent to feasibility modulo $\Delta\Lambda$. No ambient conductor can exist if $L\ne\Lambda$, since differences of points in $C\cap\Lambda$ generate $\Lambda$ by translating into the cone along an interior lattice vector. We can always work in $L$ instead if this is the desired lattice. In §§3–5 we use $\Lambda=L$.

## 2. Rounding and the half-density threshold

The following lemma also works for an infinite system. Let $S$ be the additive monoid of demands admitting witnesses in an abelian group, with a procedure for combining witnesses. Let $D$ be a family of demands for which an inexpensive procedure returns a feasible $s$ and an error $u$ with $z=s+u$ for $z\in D$. Let $\mu$ be a distribution on perturbations and let $w$ be a fixed demand. A solver on $w+v$ can fail and must return an exact witness whenever it declares success. Suppose its mean success probability under $v\sim\mu$ is at least $\alpha$. Put
$$
 \eta=\sup_{u\text{ possible}}\|\mu-\mathcal L(u-v)\|_{\rm TV}.
$$
If $2\alpha>1+\eta$, **every** demand $2w+z$, $z\in D$, has a witness, found in at most $1/(2\alpha-1-\eta)$ expected trials. Here a trial uses two solver calls. Indeed query $w+v$ and $w+u-v$. Their marginal success probabilities are at least $\alpha$ and $\alpha-\eta$, so both succeed with probability at least $2\alpha-1-\eta$ by the union bound. Add the three witnesses. Use independent fresh trials. This argument handles randomized solvers with verification and requires no independence between the two success events in a trial.

For $u$ in a lattice with coordinates of absolute value at most $R$ in $q$ positions, a uniform box $[-b,b]^q\cap\mathbf Z^q$ gives
$$
 \eta\le 1-(1-R/(2b+1))^q\le qR/(2b+1)
$$
when $R\le2b+1$, by intersecting translated intervals. A smoother law saves a square root in the dimension. Draw each coordinate independently on $-b,\ldots,b$ with probabilities proportional to $(b+1-|i|)^2$. Then
$$
 \eta\le\frac{\sqrt3}{b+1}\sup_u\|u\|_2 .
$$
To prove this, the square root of a one-dimensional mass function is a tent vector normalized in $\ell_2$. Its squared distance from a unit shift is $2(b+1)$ divided by $(b+1)^2+2\sum_{i=1}^b i^2$, at most $3/(b+1)^2$. Use the triangle inequality for larger shifts. Squared distances between the product square roots are at most the sum of the marginal squared distances since their inner products multiply and belong to $[0,1]$. Finally Cauchy–Schwarz bounds total variation by the distance of square roots. Both laws are symmetric, so the reflection in $u-v$ costs nothing. The tent distribution uses only rational probabilities.

These statements are reductions. The existence of many solutions with no means of finding any may yield an existence theorem only. The example in §7 shows that a threshold below one half fails in general.

## 3. Arbitrarily low density on finite residue spaces

Let $B=(b_1,\ldots,b_d)$ be independent columns of $A$. Use $B$ also for the coordinate isomorphism. Let
$$
 G=L/\mathbf Z B,\quad \Delta=|G|,\quad w_B=\sum_i b_i,\quad
 \beta=\max_{a\in A}\|B^{-1}a\|_\infty .
$$
A maximum-volume $B$ has $\beta=1$ by replacement of one column. For an explicitly listed input one can find $\beta\le2$ by replacing a column whenever a coordinate exceeds two in magnitude. Each step more than doubles the determinant, giving polynomially many steps by the elementary determinant bound in lattice coordinates.

Each $g\in G$ has a unique representative $p_g\in B[0,1)^d\cap L$ by subtracting floors. These are the probes. Choose a fixed translation $h\in L$, not necessarily feasible. Suppose
$$
 X=\{g:h+p_g\in S\},\qquad |X|\ge\alpha\Delta,\qquad 0<\alpha\le1 .
$$

**Theorem.** Put $m=\lceil1/\alpha\rceil$. Then a conductor is
$$
 m h+\big\lceil d\beta+m(1+\beta)\big\rceil w_B. \tag{1}
$$
In particular, a positive fraction of successful probes at the same translate forces a common reserve independent of the determinant and the total number of columns, once the rank and $\beta$ are fixed.

**Proof.** Let $U$ consist of zero and the residue classes of the columns. We claim $m(X+U)=G$, where a multiple denotes a sumset. Otherwise let $H$ be the proper stabilizer subgroup of $m(X+U)$. In $G/H$ the image of $X$ is proper. Adding $U$ increases its size by at least one, since $U$ contains zero and generates. By [Kneser's addition theorem](https://arxiv.org/abs/1303.3539), the image of $m(X+U)$ has size at least
$$
 m\big(|(X+U+H)/H|-1\big)+1
 \ge m |(X+H)/H|+1>|G/H|.
$$
Here every intermediate sumset in the quotient has trivial stabilizer since its stabilizer would also preserve the final sumset. This contradiction proves the claim.

For $z\in C\cap L$, choose a nonnegative real expression with at most $d$ columns by conic Carathéodory, and round each coefficient down. Call the removed integer sum $s\in S$ and the residual $v=z-s$. Thus $\|B^{-1}v\|_\infty\le d\beta$. Write the class of $v$ as a sum of $m$ elements of $X$ and $m$ elements of $U$. Let $P$ denote the sum of their probe representatives for $X$ and their actual columns or zeros for $U$. Now $mh+P\in S$ and $v-P\in\mathbf Z B$. Each coordinate of $B^{-1}(v-P)$ is at least $-d\beta-m(1+\beta)$. Add the prescribed number of copies of $w_B$ and use the resulting nonnegative integer coefficients on $B$, together with $s$ and the witnesses for $mh+P$. This gives (1). $\square$

**Sharp density order.** Take the columns $(1,0),(1,1),(1,N)$, $N\ge3$, with the two extremes as $B$. Here $\beta=1$, $\Delta=N$, and the nonzero probes are $(1,r)$ for $1\le r<N$. An integral point $(l,qN+r)$ with $0\le r<N$, $q\ge0$, belongs to $S$ exactly if $l\ge q+r$, since taking as many $N$'s as possible minimizes the number of positive summands. Thus at $h=tw_B$ with $0\le t\le N-2$ the density is $(t+2)/N$ and the least conductor on the $w_B$ ray is $(N-2)w_B$. Taking $t=0$ forces order $1/\alpha$ even in rank two. All these gaps survive every congruence test.

**A refinement by decoupling the cost of the basis.** Suppose all columns have common height one under a linear functional and let $D_G$ be the maximum directed word length needed to reach an element of $G$ from zero using column residues. If $\tau$ is the least nonnegative integer with $\tau w_B$ a conductor, then
$$
 D_G/d-1\le \tau\le\lceil \beta(d+D_G)\rceil.
$$
For the lower bound use the decomposition of $\tau w_B+p_g$ and count its summands by height. For the upper bound repeat the proof of (1), representing the class of $v$ directly by at most $D_G$ columns. This relates the depth at which fractional and modular tests suffice to a directed diameter rather than the cardinality of the entire quotient.

## 4. A randomized algorithm using only successful calls

The sumset proof of (1) might require enumerating a very large group. Here we avoid this at the cost of a larger reserve. Suppose a verified solver on $h+p_g$ succeeds with probability $f(g)\in[0,1]$ and its mean over uniform $g$ is $\alpha_0\ge\alpha>0$. The lower bound $\alpha$ is supplied as a rational number, with all lattice inputs given in integer coordinates. The solver can abstain arbitrarily on difficult inputs. We assume independent sampling and solver coins. Define
$$
 q=\lceil4/\alpha\rceil,\quad
 j=\lceil\log_2(4/\alpha)\rceil,\quad
 m=2+4j(2q-1),\qquad l=dq^2 j .
$$
**Theorem.** For every $z\in C\cap L$ a witness for
$$
 z+mh+\left\lceil d\beta+m+l\beta\right\rceil w_B \tag{2}
$$
can be found by a Las Vegas algorithm with at most $(16j+12)/\alpha$ expected solver calls. The additional work for an explicitly listed $A$ is polynomial in the bit length of the input, the returned witnesses and $1/\alpha$, in expected time. This is an average-to-worst-case reduction for exact integral decomposition with a common, explicit shift of the output demand. The number of calls is independent of the lattice index and rank.

**Proof.** Write $r$ for the class of the residual $v$ of §3. In one block of trials, by rejection sampling draw $8j+1$ independent successful residues with law $\mu(g)=f(g)/(\Delta\alpha_0)$ and keep their witnesses. Call one residue $Y$ and arrange the rest as $4j$ pairs $(A_i,B_i)$. For each trial independently choose a sum of residues $T$ using these fixed pairs and fresh random multipliers as follows.

* For each pair add $U_i A_i+(2q-1-U_i)B_i$ with $U_i$ uniform from $0$ through $2q-1$. Reusing witnesses with these multiplicities keeps the total number of copies constant.
* For each prime $p\le q$ select at most $d$ columns whose residues span $G/pG$. This is possible since $L$ has rank $d$, by ordinary linear algebra modulo $p$ after including $B$. For each selected column add a uniform multiple from $0$ through $q-1$ of its residue. Repeat this second step $j$ times. It uses at most $l$ columns counted with multiplicity.

All multipliers are independent. Ask for a witness at the remaining residue $r-Y-T$. On success the witnesses used have exactly $m$ copies of $h$, and their probe representatives together with the added columns sum to the desired class $r$. As in §3 the coordinate cost of correcting the difference is at most $d\beta+m+l\beta$. This gives (2). After $q$ unsuccessful trials discard the entire block and repeat from scratch.

To bound the success probability we must account for reusing the same successful calls. Conditional on the sampled pairs, write $P$ for the law of $T$. For a character $\chi$ put $\widehat P(\chi)=\mathbf E_P\chi$. We claim that for every nonconstant character
$$
 \mathbf E_{\rm pairs}|\widehat P(\chi)|^2\le 4^{-j}.
$$
The factors of the conditional Fourier coefficient multiply by independence.

1. If $\chi$ has order $a\ge q$, any arc occupying fraction $\alpha/4$ of the circle has preimage of uniform mass at most $\alpha/4+1/a\le\alpha/2$. Its mass under $\mu$ is at most $1/2$. Conditional on $B_i$, with probability at least $1/2$ the phase of $\chi(A_i-B_i)$ is thus at distance at least $\pi\alpha/4$ from zero modulo $2\pi$. On this event the magnitude of the factor obtained by averaging over $U_i$ is at most $1/(2q\sin(\pi\alpha/8))\le1/2$, by a geometric sum and the sine chord bound. The expected squared magnitude is at most $5/8$. The independent pairs give at most $(5/8)^{4j}\le4^{-j}$.
2. If $1<a<q$, take a prime $p\mid a$. The character $\chi^{a/p}$ is nontrivial on $G/pG$, so at least one selected column has $\chi$-value of order $b$ with $2\le b\le a$. Its multiplier contributes Fourier magnitude at most $1/(q\sin(\pi/b))\le b/(2q)\le1/2$. The $j$ repetitions give the required squared bound even for fixed pairs.

For fixed pairs put $F(s)=\mathbf E_P f(s-T)$. Using Fourier coefficients of functions normalized by uniform averaging, Parseval gives
$$
 \mathbf E_{\rm pairs}\mathbf E_{s\text{ uniform}} |F(s)-\alpha_0|^2
 =\sum_{\chi\ne1}|\widehat f(\chi)|^2\mathbf E_{\rm pairs}|\widehat P(\chi)|^2
 \le 4^{-j}\mathbf E_{s\text{ uniform}} f(s)^2
 \le 4^{-j}\alpha_0.
$$
The independent $r-Y$ has density at most $1/\alpha_0$ relative to uniform. Thus the mean squared deviation at $r-Y$ is at most $4^{-j}\le\alpha^2/16$. With probability at least $3/4$ over the initial successful calls, $F(r-Y)\ge\alpha/2$. Conditional on these good calls the trials are independent with that lower bound on success. The block succeeds with probability at least $(3/4)(1-e^{-2})>1/2$. A block costs at most $(8j+1)/\alpha+q\le(8j+6)/\alpha$ expected calls, proving the bound by renewal.

No list of characters is needed by the algorithm. Uniform residues can be drawn in Smith coordinates, probe representatives by integer floors, and the initial fractional expression by a basic feasible linear program. All quantities manipulated outside the solver have polynomial bit complexity with binary multiplicities. Standard background includes [Kannan and Bachem on polynomial Smith and Hermite forms](https://doi.org/10.1137/0208040). This proves the theorem.

## 5. Logarithmically many deterministic probes

Let $g_1,\ldots,g_a$ be generators giving a direct cyclic decomposition $G=\bigoplus_i \mathbf Z/m_i$ in Smith coordinates, omitting trivial factors. Use the list
$$
 \mathcal P=\{p_{2^j g_i}:0\le j<\lceil\log_2 m_i\rceil,\ 1\le i\le a\}
$$
and write $b=\sum_i\lceil\log_2 m_i\rceil\le2\log_2\Delta$. Every residue is the sum of the classes of some sublist.

For any $h\in L$, suppose $h$ and all $h+p$ for $p\in\mathcal P$ are feasible. Then
$$
 b h+\lceil d\beta+b\rceil w_B
 \quad\text{is a conductor}. \tag{3}
$$
Indeed use the binary digits of the residual class in §3, taking the witness for $h$ instead for every unused probe. The correction has cost at most $d\beta+b$ in each coordinate. If $\Delta=1$ the list is empty and no solver is required. Conversely if $h$ itself is a conductor every probe test passes. In particular at $h=t w_B$ the $b+1$ tests distinguish the cases $\tau\le t$ and $\tau>bt+\lceil d\beta+b\rceil$ with a gap between them. The witnesses are reusable advice for all subsequent demands, without any further integral feasibility calls.

One can also use arbitrary signed decompositions of these probes. For each $p$ write $p=u_p-v_p$ with $u_p,v_p\in S$ and put $v_*=\sum_p v_p$. Then
$$
 v_*+\lceil d\beta+b\rceil w_B
 \quad\text{is a conductor}.
$$
Swap each needed $v_p$ for $u_p$ and keep each unused $v_p$. Such signed representations always exist in $L$. For polynomial bounds their costs, including the depth of their sum within the desired demand, are essential. The methods below give a different signed criterion with no determinant factor for an important class.

## 6. Two arbitrary matroids

Let $M,N$ be rank-$r$ matroids, $r\ge1$, on the same finite set $E$ of size $n$, with at least one common basis. Let $S$ be generated by common basis vectors, $C$ their cone. Fix a nonzero integral anchor $w\in C$ and work on the smallest face $C_0$ containing it. The degree of a cone point $z$ is $z(E)/r$. Put $t=\deg w$. We assume $t$ is integral, which is necessary for an integral decomposition. Use as lattice $\Lambda_0$ the integer vectors in the linear span of $C_0$ with integer degree. The degree condition avoids a separate elementary divisibility obstruction.

The following cycle test is independent of the numbers of candidate common bases and of their denominators in a fractional decomposition. Write $\sigma$ for the minimum integer $a\ge0$ with
$$
 a w+(C_0\cap\Lambda_0)\subseteq S ,
$$
taking infinity if there is none.

**Building the graph.** The classical matroid intersection theorem identifies the common basis polytope with the intersection of the two base polytopes. A reference for these matroid facts is Schrijver, *Combinatorial Optimization*, Chapters 40–41. In each base polytope take the smallest face through $w/t$. Each is itself a matroid base polytope, of $M_0,N_0$ say. Indeed, expose the face by weights and use greedy maximization. Tight initial weight sets give the direct sum of the successive restriction-contraction minors. The intersection of these faces is the degree-one section of $C_0$, since $w/t$ lies in the relative interior of each and hence of their intersection in the intersection of their affine spans.

Form a bipartite multigraph with the components of $M_0$ on one side and those of $N_0$ on the other. Each element is an edge joining its two components. Include singleton components. Choose a spanning forest and orient all edges left to right. To each of the $q$ nonforest edges associate its fundamental cycle vector $f_i$ with alternating signs, normalized to be $+1$ on its nonforest edge. Parallel edges give two-edge cycles.

The affine span of a matroid base polytope fixes exactly the component totals. Indeed exchanges give the differences of coordinate units of elements in a common circuit by extending a circuit minus one element to a basis, and these differences span all zero-component-sum directions. Thus degree-zero differences in the common affine span are precisely the circulations of this graph. The fundamental cycles form an integral basis for them. Subtract the indicated nonforest coordinates and use the fact that a forest carries no nonzero circulation. In particular a common basis vector on the face and the $f_i$ generate $\Lambda_0$ over the integers.

**Theorem.** For each $i$ let $l_i$ be the smallest $l$ such that $f_i$ is the difference of two sums of $l$ common basis vectors on the face. Use infinity for an impossible lift. Set $B_*=\sum_i l_i$ and, when $q>0$, put
$$
 D=\left\lceil\sqrt{2(q+1)\log(4(q+1))}\right\rceil .
$$
Then
$$
 \sigma<\infty\quad\Longleftrightarrow\quad B_*<\infty ,
 \qquad
 \max_i l_i\le(\sigma+n)t,\qquad
 \sigma\le 2rD B_* .
 \tag{4}
$$
For $q=0$ the face is a ray and $\sigma=0$. The same equivalence holds with $B_*<\infty$ replaced by modular feasibility of the cycle moves in the common-basis lattice. A single modulus suffices, computable from any independent sublist of the face generators spanning their real linear span by §1. This is a finite criterion, with no assumption that all bases can be enumerated efficiently.

**Proof of necessity.** The cone $C_0$ is given by nonnegativity and rank bounds $z(A)\le\deg(z)r_P(A)$ in each of $P=M_0,N_0$. At $w$ every slack is either at least one or identically zero on the face. Therefore $nw+f_i\in C_0$ since each movement changes any bound by at most $n$, and preserves every identity of the face. Apply the conductor property to $nw+f_i$ and $nw$ and subtract the two decompositions, both of size $(\sigma+n)t$. Any decomposition of a point on a face uses only generators on that face. This proves the first inequality. Membership in the signed lattice is precisely existence of a signed decomposition. The two sides have equal size by the degree condition.

**Rounding for sufficiency.** A fractional expression of an integral-degree point on the face uses at most $q+1$ generators by Carathéodory since the degree-one dimension is $q$. Keep the integer parts. The remaining weights sum to an integer $d'\le q+1$. If positive, sample $d'$ bases independently according to the normalized remaining weights. At each of the $q$ nonforest edges the rounded error is a signed deviation of a binomial count from its mean. By Hoeffding's inequality the probability of exceeding $D$ in absolute value anywhere is at most $2q\exp(-2D^2/(q+1))<1/2$. Thus an exact-degree rounding exists with residual $\sum_i c_i f_i$ and $|c_i|\le D$. It can be found by sampling with verification given the sparse expression. For exact arithmetic one may use $\lceil\log_2(4(q+1))\rceil$ instead of $\log(4(q+1))$ in the definition of $D$ and all resulting bounds.

Take $D$ copies of each side of each lift as a reserve with aggregate vector $v$. Its degree is $2D B_*$.
At $a=2rD B_*$ one has $aw-v\in C_0$. Each rank gap of $w$ that is not identically zero is at least one, while a basis spends at most $r$ units of rank slack. A positive coordinate of $w$ is also at least one and a basis spends at most one unit there. All face identities hold for $v$. These checks prove the cone condition. For arbitrary $z\in C_0\cap\Lambda_0$ apply rounding to $aw-v+z$. In the reserve exchange $|c_i|$ copies of one side for its mate with the required sign for each $i$. The new aggregate is $v+\sum_i c_i f_i$, giving precisely $aw+z$. This proves (4).

For fixed $n,r,t$ this characterizes polynomially bounded interior recovery by polynomially bounded signed lift sizes, with the quantitative losses in (4). In varying families this statement uses $n,r,t$ as numerical size parameters. If $t$ has a large binary encoding one must retain the factor $t$ in the first bound. The upper bound continues to hold if the lengths supplied are not minimal. It is enough that the actual target minus the chosen reserve belongs to the cone. In particular if all positive rank and coordinate slacks of an integral-degree target on this face are at least $2rD B_*$ it is feasible without any added demand.

One can remove the logarithm inside $D$ at the cost of a larger absolute constant. Use [Lovett and Meka, Theorem 4](https://arxiv.org/pdf/1203.5747#page=3) on the at most $q+1$ fractional parts, scaled to $[-1,1]$. At a step with $m$ active variables give each of the $q$ edge-count rows and one total-count row threshold $4\sqrt{\log(16(q+1)/m)}$. Their exponential budget is $m/16$. Thus at least half the active variables can be taken to endpoints, with each row change in the original weights at most $2\sqrt{m\log(16(q+1)/m)}$. The exact endpoint form follows by taking a convergent subsequence as the tolerance tends to zero. After step $i$ at most $(q+1)2^{-i}$ variables remain and $x\log(16(q+1)/x)$ is increasing here. Summing from $i=0$ bounds the total change per row by
$$
 2\sqrt{q+1}\sum_{i\ge0} 2^{-i/2}\sqrt{\log16+i\log2}.
$$
To restore the original degree, add or remove the excess number of bases, at most doubling the displayed bound. Thus one may take $D=\lceil 128\sqrt{q+1}\rceil$ instead, since $\sqrt{\log16+i\log2}\le i+2$ and the resulting geometric series suffices. The direct sampling proof has the benefit of requiring no discrepancy algorithm.

### A distributed alternative

An exact solver working only on typical nearby demands is another way to supply the missing movement. For $q>0$, take $w$ itself as centre and sample independent tent coefficients $V_i$ with radius $b$ as in §2. Suppose there is a verified solver succeeding with probability at least $1/2+\varepsilon$ on
$$
 w+\sum_i V_i f_i,\qquad b+1\ge\sqrt{3q}\,D/\varepsilon.
$$
Then $\sigma\le2$. Indeed round any $z$ as above and use §2 with the nonforest error coordinates. At most $1/\varepsilon$ expected trials suffice given a sparse fractional expression. This also works with an anchor other than $w$ and covers every original demand that dominates twice that anchor in the cone order. The random probes need not all satisfy the fractional constraints. A failure on an infeasible input counts as a failure.

## 7. Sharpness and boundaries

Take $M$ the graphic matroid of the complete graph on four vertices and $N$ the partition matroid selecting one from each pair of opposite edges. Write $s_i$ for the edge from 0 to $i$ and $t_i$ for its opposite, $1\le i\le3$. The common bases are the four stars. Indeed a three-edge spanning tree that is not a star is a path whose end edges are opposite. A demand of degree $l$ with multiplicities $x_i$ on $t_i$ and $l-x_i$ on $s_i$ has a unique expression in stars. If $u_0,u_1,u_2,u_3$ are the multiplicities of the stars at their named vertices, then
$$
 u_0=l-\tfrac12\sum_i x_i,\qquad
 u_i=\tfrac12\sum_j x_j-x_i\quad(i=1,2,3).
$$
Thus on this cone integral-degree lattice demands are feasible precisely when $\sum_i x_i$ is even. At $l=4m$ and $x_i=2m$ we are in the relative interior with all $u_i=m$. The graph of §6 has three pairs of parallel edges and the fundamental moves change one $x_i$ at a time. Each fails the parity test, so no conductor exists in the ambient lattice.

For any large radius $b$ take $m\ge2b$. All perturbations $|x_i-2m|\le b$ lie in the cone. Under the uniform box their integral feasibility probability differs from one half by exactly $1/(2(2b+1)^3)$, by multiplying three parity biases. The shift loss tends to zero for the bounded rounding errors of §6, yet there is no ambient conductor. Consequently no fixed success threshold strictly below one half can replace the threshold in §2, even for this matroid pair. The quotient method of §3 first passes to the subgroup with the correct parity. In that subgroup every point in the cone is already feasible.

Finally, a fractional, modular or approximate witness that cannot be added, or an encoding that loses the specified demand when a reserve is used, is outside these theorems. The cost of verified search on the probes must be charged. A high density of solutions does not itself supply such an algorithm. The [finite checks](Check.py) exercise the quotient arguments, density threshold and cycle obstruction in small instances.
